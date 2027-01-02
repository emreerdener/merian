import Foundation
import os
import SwiftData

// MARK: - SwiftData Asynchronous Actors

/// Executes bulk historical reconciliation in an actor-isolated SwiftData context
/// without giving the main actor persistence ownership.
@ModelActor
actor HistoricalDatabaseActor {
    private var scanTransactionContext: ModelContext?
    private var activeContext: ModelContext { scanTransactionContext ?? modelContext }

    /// Scans saved from a page, and those left for the main thread.
    struct PageOutcome: Sendable {
        var newRecords = 0
        var remainingIDs: Set<String> = []
    }

    // MARK: - Paged API (primary entry points from syncHistoricalScansDown)

    /// Brings one page into the library without holding up the screen.
    ///
    /// SwiftData runs an actor's work on the thread that asks for it, so the
    /// reading, comparing and adding is asked for from a background task. It
    /// also saves a whole row at a time: a background save could put back the
    /// old note of a scan that is being edited on screen. Scans that changed in
    /// the cloud are therefore updated from the main thread, where no edit can
    /// fall between reading a scan and saving it. Most syncs change none.
    @MainActor
    static func reconcile(_ page: [HistoricalScanResponse], in container: ModelContainer) async throws -> Int {
        let background = Task.detached(priority: .userInitiated) {
            try await HistoricalDatabaseActor(modelContainer: container).saveNewScans(from: page)
        }
        let outcome = try await withTaskCancellationHandler {
            try await background.value
        } onCancel: {
            background.cancel()
        }
        let remaining = page.filter { outcome.remainingIDs.contains($0.id) }
        MerianLog.data.info("Library page saved: \(outcome.newRecords, privacy: .public) in background, \(remaining.count, privacy: .public) on main")
        guard !remaining.isEmpty else { return outcome.newRecords }
        return try await outcome.newRecords + HistoricalDatabaseActor(modelContainer: container).reconcileScanPage(responses: remaining)
    }

    /// Saves the page's new scans and changes nothing that is already saved.
    private func saveNewScans(from responses: [HistoricalScanResponse]) throws -> PageOutcome {
        try reconcilePage(responses, updatesSavedScans: false)
    }

    /// Reconciles a single page of remote scan responses against local state.
    ///
    /// Computes the existing-ID set fresh each call via a chunked `FetchDescriptor` with
    /// `propertiesToFetch = [\.id]` (ID-only column projection). Delegates to
    /// `updateExistingScans` for records already present locally and `ingestScans` for new ones.
    ///
    /// - Returns: The number of new `LocalScanRecord` rows inserted from this page.
    @discardableResult
    func reconcileScanPage(
        responses: [HistoricalScanResponse]
    ) throws -> Int {
        try reconcilePage(responses, updatesSavedScans: true).newRecords
    }

    private func reconcilePage(_ responses: [HistoricalScanResponse], updatesSavedScans: Bool) throws -> PageOutcome {
        try ConfirmedSpeciesReviewPersistence.transaction {
            openScanTransaction()
            defer { scanTransactionContext = nil }
            let working = try unfinishedCaptures(among: responses)
            var filled: Set<String> = []
            let eligible = try responses.filter {
                guard !working.contains($0.id.lowercased()) else { return false }
                let lower = $0.id.lowercased(), upper = $0.id.uppercased()
                var pending = FetchDescriptor<PendingCloudDeletionTask>(predicate: #Predicate { $0.scanId == lower || $0.scanId == upper })
                pending.fetchLimit = 1
                guard try activeContext.fetch(pending).isEmpty else { return false }
                guard try ObservationHistoryEnrollmentIntent.protects($0.id, context: activeContext) else { return true }
                if try fillMissingMedia($0) { filled.insert($0.id) }
                return false
            }
            if updatesSavedScans, activeContext.hasChanges { try saveHistoricalContext("fillMissingMedia") }
            var outcome = try reconcileOwnedScanPage(responses: eligible, updatesSavedScans: updatesSavedScans)
            outcome.remainingIDs.formUnion(filled)
            return outcome
        }
    }

    private func openScanTransaction() {
        scanTransactionContext = ModelContext(modelContainer)
        scanTransactionContext?.autosaveEnabled = false
    }

    /// Captures this phone is still working on. The server can list one before
    /// its result arrives here. Saving that copy would lock the capture, which
    /// creates its own library record together with its result and allowance.
    private func unfinishedCaptures(among responses: [HistoricalScanResponse]) throws -> Set<String> {
        let ids = responses.map { $0.id.lowercased() }
        let queued = try activeContext.fetch(FetchDescriptor<OfflineQueuedScan>(predicate: #Predicate { ids.contains($0.id) }))
            .filter { SharedMediaConsumerAuthority.isFinishedCapture(raw: $0.mediaAuthorityRaw, consumerID: $0.sharedMediaConsumerID) }
            .map(\.id)
        guard !queued.isEmpty else { return [] }
        let saved = try activeContext.fetch(FetchDescriptor<LocalScanRecord>(predicate: #Predicate { queued.contains($0.id) })).map(\.id)
        return Set(queued).subtracting(saved)
    }

    /// History owns a protected scan's identification, so sync never edits it.
    /// A finished scan saved without any media may still take its own media.
    private func fillMissingMedia(_ response: HistoricalScanResponse) throws -> Bool {
        let id = response.id
        var query = FetchDescriptor<LocalScanRecord>(predicate: #Predicate { $0.id == id })
        query.fetchLimit = 1
        guard let record = try activeContext.fetch(query).first, record.capturedMediaSnapshot.items.isEmpty else { return false }
        let items = CapturedMediaSnapshot.cloudHydratedItems(
            capturedMediaItems: response.capturedMediaItems,
            imageStorageURLs: response.image_storage_urls,
            videoStorageURLs: response.video_storage_urls,
            audioStorageURLs: response.audio_storage_urls,
            observationContext: response.user_observation_context?.observationContext
        )
        guard !items.isEmpty else { return false }
        record.replaceCapturedMedia(with: items)
        return true
    }

    private func reconcileOwnedScanPage(responses: [HistoricalScanResponse], updatesSavedScans: Bool) throws -> PageOutcome {
        do {
            try Task.checkCancellation()
            for response in responses { _ = try HistoricalPrimaryIdentification.validate(response) }
            let recoveryCount = LocalScanMediaRecoveryResolver
                .registerRecoveryMappings(for: responses)
            if recoveryCount > 0 {
                MerianLog.data.info(
                    "Historical media recovery registered \(recoveryCount, privacy: .public) scan image mapping(s)."
                )
            }
            let responseIds = responses.map { $0.id }
            var existingIds = Set<String>()

            let chunkSize = 500
            for chunkStart in stride(from: 0, to: responseIds.count, by: chunkSize) {
                try Task.checkCancellation()
                let chunk = Array(responseIds[chunkStart..<min(chunkStart + chunkSize, responseIds.count)])
                // propertiesToFetch: [\.id] loads only the id column — no full record fault.
                // fetchIdentifiers + model(for:) previously faulted complete LocalScanRecord objects
                // just to extract the id string, loading all columns for every existing record.
                var descriptor = FetchDescriptor<LocalScanRecord>(
                    predicate: #Predicate { chunk.contains($0.id) }
                )
                descriptor.propertiesToFetch = [\.id]
                for record in try activeContext.fetch(descriptor) {
                    existingIds.insert(record.id)
                }
            }

            let changedIDs = try updateExistingScans(responses: responses, existingIds: existingIds, saves: updatesSavedScans)

            var outcome = PageOutcome()
            var missingScans = responses.filter {
                !existingIds.contains($0.id)
            }
            if !updatesSavedScans {
                // Start clean: nothing compared above may be saved with the new
                // scans. Favorites share one folder, so they wait as well.
                openScanTransaction()
                outcome.remainingIDs = changedIDs.union(
                    missingScans.filter { $0.library_details?.is_favorite == true }.map(\.id)
                )
                missingScans.removeAll { outcome.remainingIDs.contains($0.id) }
            }
            if !missingScans.isEmpty { outcome.newRecords = try ingestScans(missingScans: missingScans) }
            return outcome
        } catch is CancellationError {
            activeContext.rollback()
            throw CancellationError()
        } catch {
            activeContext.rollback()
            MerianLog.data.error(
                "reconcileScanPage: local reconciliation failed: \(error, privacy: .private)"
            )
            throw error
        }
    }

    /// Reconciles the full remote collection list against local state
    func syncCollectionsDown(
        remoteCollections: [CloudCollectionResponse]
    ) throws {
        do {
            try HistoricalCollectionReconciler(context: activeContext).reconcile(remoteCollections: remoteCollections)
        } catch is CancellationError {
            activeContext.rollback()
            throw CancellationError()
        } catch {
            activeContext.rollback()
            MerianLog.data.error(
                "syncCollectionsDown: local reconciliation failed: \(error, privacy: .private)"
            )
            throw error
        }
    }

    // MARK: - Private Helpers

    /// Returns the scans that differ from the cloud, and updates them if asked.
    private func updateExistingScans(
        responses: [HistoricalScanResponse],
        existingIds: Set<String>,
        saves: Bool
    ) throws -> Set<String> {
        // Only fetch records that are both local and in the remote response.
        let responseIds = responses.map { $0.id }.filter { existingIds.contains($0) }
        guard !responseIds.isEmpty else { return [] }
        var changedIDs: Set<String> = []

        // Build a per-chunk response lookup so each stride can resolve its own slice
        // without scanning the full responses array.
        let responseLookup: [String: HistoricalScanResponse] = Dictionary(
            uniqueKeysWithValues: responses.compactMap { existingIds.contains($0.id) ? ($0.id, $0) : nil }
        )

        // Reuse one encoder across bounded chunks.
        let encoder = JSONEncoder()

        // Fetch, merge, save and release at most 500 records per chunk.
        let chunkSize = 500
        for chunkStart in stride(from: 0, to: responseIds.count, by: chunkSize) {
            try Task.checkCancellation()
            let chunkIds = Array(responseIds[chunkStart..<min(chunkStart + chunkSize, responseIds.count)])

            let descriptor = FetchDescriptor<LocalScanRecord>(predicate: #Predicate { chunkIds.contains($0.id) })
            let chunkRecords = try activeContext.fetch(descriptor)
            let chunkLookup = Dictionary(uniqueKeysWithValues: chunkRecords.map { ($0.id, $0) })

            var chunkDidUpdate = false
            for id in chunkIds {
                guard let existing = chunkLookup[id], let res = responseLookup[id] else { continue }
                var didUpdate = false
                defer {
                    if didUpdate { changedIDs.insert(id); chunkDidUpdate = true }
                }

                try HistoricalPrimaryIdentification.validateMerge(res, into: existing)
                let dictRefImage = ExternalReferenceImagePolicy.sanitizedURLList(
                    res.species_dictionary?.reference_image_url
                )

                let existingMediaSnapshot = existing.capturedMediaSnapshot
                let hydratedItems = CapturedMediaSnapshot.cloudHydratedItems(
                    capturedMediaItems: res.capturedMediaItems,
                    imageStorageURLs: res.image_storage_urls,
                    videoStorageURLs: res.video_storage_urls,
                    audioStorageURLs: res.audio_storage_urls,
                    observationContext:
                        res.user_observation_context?.observationContext
                )
                let newItems = CapturedMediaSnapshot.preservingExistingNonVisualItems(
                    in: hydratedItems,
                    from: existingMediaSnapshot
                )
                if CloudMediaReplacementPolicy.shouldReplace(
                    existing: existingMediaSnapshot,
                    hydratedItems: newItems,
                    imageStorageURLs: res.image_storage_urls,
                    videoStorageURLs: res.video_storage_urls
                ) {
                    existing.replaceCapturedMedia(with: newItems)
                    didUpdate = true
                }
                if existing.referenceImageUrl != dictRefImage {
                    existing.referenceImageUrl = dictRefImage; didUpdate = true
                }
                if let newLoc = res.semantic_location, existing.locationName != newLoc {
                    existing.locationName = newLoc; didUpdate = true
                }
                if existing.gpsLatitude == nil, let remoteLat = res.gps_lat_exact, let remoteLon = res.gps_long_exact {
                    existing.gpsLatitude = remoteLat
                    existing.gpsLongitude = remoteLon
                    existing.gpsElevation = res.gps_elevation
                    didUpdate = true
                }
                if let remoteCreatedAt = parseHistoricalDate(res.created_at),
                   existing.timestamp != remoteCreatedAt {
                    existing.timestamp = remoteCreatedAt
                    didUpdate = true
                }
                if let remoteCaptureDate = parseHistoricalDate(res.timestamp),
                   existing.captureDate != remoteCaptureDate {
                    existing.captureDate = remoteCaptureDate
                    didUpdate = true
                }
                if let newReasoning = res.ai_reasoning, existing.aiReasoning != newReasoning {
                    existing.aiReasoning = newReasoning; didUpdate = true
                }
                if let isBiological = res.is_biological_subject,
                   existing.isBiological != isBiological {
                    existing.isBiological = isBiological
                    didUpdate = true
                }
                let dict = res.species_dictionary
                if let newHabitat = dict?.habitat_description, existing.habitatDescription != newHabitat {
                    existing.habitatDescription = newHabitat; didUpdate = true
                }
                if let newSize = res.estimated_size_cm, existing.estimatedSizeCm != newSize {
                    existing.estimatedSizeCm = newSize; didUpdate = true
                }
                if let newKingdom = dict?.kingdom, existing.taxonomyKingdom != newKingdom {
                    existing.taxonomyKingdom = newKingdom; didUpdate = true
                }
                if let newPhylum = dict?.phylum, existing.taxonomyPhylum != newPhylum {
                    existing.taxonomyPhylum = newPhylum; didUpdate = true
                }
                if let newClass = dict?.`class`, existing.taxonomyClass != newClass {
                    existing.taxonomyClass = newClass; didUpdate = true
                }
                if let newOrder = dict?.order, existing.taxonomyOrder != newOrder {
                    existing.taxonomyOrder = newOrder; didUpdate = true
                }
                if let newFamily = dict?.family, existing.taxonomyFamily != newFamily {
                    existing.taxonomyFamily = newFamily; didUpdate = true
                }
                if let newGenus = dict?.genus, existing.taxonomyGenus != newGenus {
                    existing.taxonomyGenus = newGenus; didUpdate = true
                }
                if let newLife = res.life_stage, existing.lifeStage != newLife {
                    existing.lifeStage = newLife; didUpdate = true
                }
                if let newRepro = res.reproductive_condition, existing.reproductiveCondition != newRepro {
                    existing.reproductiveCondition = newRepro; didUpdate = true
                }
                if let newSex = res.sex, existing.sex != newSex {
                    existing.sex = newSex; didUpdate = true
                }
                if let newSexConfidence = res.sex_confidence, existing.sexConfidence != newSexConfidence {
                    existing.sexConfidence = newSexConfidence; didUpdate = true
                }
                if let newSexEvidence = res.sex_evidence, existing.sexEvidence != newSexEvidence {
                    existing.sexEvidence = newSexEvidence; didUpdate = true
                }
                if let newIndiv = res.individual_count, existing.individualCount != newIndiv {
                    existing.individualCount = newIndiv; didUpdate = true
                }
                if let newInter = res.ecological_interactions, existing.ecologicalInteractions != newInter {
                    existing.ecologicalInteractions = newInter; didUpdate = true
                }
                if let newTier = res.inference_tier, existing.inferenceTier != newTier {
                    existing.inferenceTier = newTier; didUpdate = true
                }
                if res.library_details == nil, let newTags = res.custom_tags, existing.customTags != newTags {
                    existing.customTags = newTags; didUpdate = true
                }
                if try restoreLibraryDetails(res, into: existing) { didUpdate = true }
                if existing.candidatesData == nil, let cloudCandidates = res.candidates, !cloudCandidates.isEmpty {
                    existing.candidatesData = try? encoder.encode(cloudCandidates.map {
                        IdentificationCandidate(scientificName: $0.scientific_name, commonName: $0.common_name, confidenceScore: $0.confidence_score, distinguishingFeature: $0.distinguishing_feature)
                    })
                    didUpdate = true
                }
                if existing.petIdentificationData == nil, let petIdentification = res.pet_identification {
                    existing.petIdentificationData = try? encoder.encode(petIdentification)
                    didUpdate = true
                }
                if let petLabel = res.pet_identification?.label.trimmingCharacters(in: .whitespacesAndNewlines),
                   !petLabel.isEmpty,
                   !existing.semanticTags.contains(where: { $0.localizedCaseInsensitiveCompare(petLabel) == .orderedSame }) {
                    existing.semanticTags.append(petLabel)
                    didUpdate = true
                }
                if existing.primaryIdentification == nil && res.primary_identification == nil {
                    if let override = res.user_identification_override, existing.userIdentificationOverride != override {
                        existing.userIdentificationOverride = override; didUpdate = true
                    }
                    if res.user_confirmed_identification == true && !existing.userConfirmedIdentification {
                        existing.userConfirmedIdentification = true; didUpdate = true
                    }
                }
                if try HistoricalPrimaryIdentification.mergeAIIdentificationReview(res, into: existing) {
                    didUpdate = true
                }
                if try ConfirmedSpeciesReviewPersistence.merge(res.confirmedSpeciesReview, into: existing) { didUpdate = true }
                if try HistoricalPrimaryIdentification.merge(res, into: existing) { didUpdate = true }
                if let provenance = res.identification_provenance {
                    let data = IdentificationResultProvenance(dto: provenance).data
                    if existing.identificationProvenanceData != data {
                        existing.identificationProvenanceData = data
                        didUpdate = true
                    }
                }
                if existing.imageQualityScore == nil, let newScore = res.image_quality_score {
                    existing.imageQualityScore = newScore
                    didUpdate = true
                }
            }

            // Save and drop all chunk object references so ARC can immediately reclaim
            // the faulted LocalScanRecord heap before the next stride loads its 500 objects.
            if saves, chunkDidUpdate {
                try Task.checkCancellation()
                try saveHistoricalContext("updateExistingScans chunk")
            }
        }
        return changedIDs
    }

    private func ingestScans(
        missingScans: [HistoricalScanResponse]
    ) throws -> Int {
        let checkpointInterval = HistoricalSyncPolicy.ingestCheckpointInterval
        // Hoist encoder outside the loop — JSONEncoder allocation is non-trivial (Obj-C init,
        // key strategy setup, etc.) and creating one per scan across thousands of records adds
        // measurable GC pressure on the @ModelActor thread.
        let encoder = JSONEncoder()
        var insertedCount = 0
        for (index, scan) in missingScans.enumerated() {
            try Task.checkCancellation()
            let exifDate = parseHistoricalDate(scan.timestamp)
            guard let parsedDate = exifDate else {
                MerianLog.data.error("ingestScans: unparseable timestamp '\(scan.timestamp ?? "nil")' for scan \(scan.id) — skipping")
                continue
            }
            let discoveryDate = parseHistoricalDate(scan.created_at) ?? parsedDate

            let dict = scan.species_dictionary
            let primary = try HistoricalPrimaryIdentification.validate(scan)
            let sciName = primary?.value?.scientificName ?? dict?.scientific_name ?? "Unknown Subject"
            let cName: String = {
                if let primary = primary?.value { return primary.commonName ?? primary.scientificName ?? "Unknown Subject" }
                guard let names = dict?.common_names else { return sciName }
                return names["en"].flatMap { $0 } ?? names.compactMap { $0.value }.first ?? sciName
            }()
            let wikiExtract = dict?.wikipedia_overview

            let semanticPetTags = [scan.pet_identification?.label].compactMap {
                $0?.trimmingCharacters(in: .whitespacesAndNewlines)
            }.filter { !$0.isEmpty }
            let semanticTags: [String] = [cName, sciName] + semanticPetTags + (scan.colors ?? []) + (dict?.group_tags ?? [])
            let candidatesData: Data? = scan.candidates.flatMap { entries in
                try? encoder.encode(entries.map {
                    IdentificationCandidate(scientificName: $0.scientific_name, commonName: $0.common_name, confidenceScore: $0.confidence_score, distinguishingFeature: $0.distinguishing_feature)
                })
            }
            let petIdentificationData: Data? = scan.pet_identification.flatMap {
                try? encoder.encode($0)
            }

            let record = LocalScanRecord(
                id: scan.id,
                speciesId: primary != nil && primary?.value?.resolution != .species ? "" : UUID().uuidString,
                scientificName: sciName,
                commonName: cName,
                timestamp: discoveryDate,
                captureDate: parsedDate,
                semanticTags: semanticTags,
                hazardType: dict?.hazard_type ?? "none",
                isBiological: scan.is_biological_subject ?? true,
                isLiveCapture: scan.is_live_capture ?? true,
                isInvasive: scan.is_invasive ?? false,
                invasiveStatusRegion: scan.invasive_status_region,
                invasiveRationale: scan.invasive_rationale,
                invasiveConfidence: scan.invasive_confidence,
                ecologyType: scan.ecology_type ?? "unknown",
                wikipediaUrl: dict?.wikipedia_url,
                wikipediaOverview: wikiExtract,
                referenceImageUrl: ExternalReferenceImagePolicy.sanitizedURLList(
                    dict?.reference_image_url
                ),
                confidenceScore: scan.ai_confidence_score,
                isLocallyArchived: false,
                taxonomyKingdom: dict?.kingdom,
                taxonomyPhylum: dict?.phylum,
                taxonomyClass: dict?.class,
                taxonomyOrder: dict?.order,
                taxonomyFamily: dict?.family,
                taxonomyGenus: dict?.genus,
                locationName: scan.semantic_location,
                weatherCondition: scan.weather_condition,
                weatherTemperatureF: scan.weather_temperature_f,
                candidatesData: candidatesData,
                iucnRedListStatus: dict?.iucn_red_list_status,
                gpsLatitude: scan.gps_lat_exact,
                gpsLongitude: scan.gps_long_exact,
                gpsElevation: scan.gps_elevation,
                aiReasoning: scan.ai_reasoning,
                habitatDescription: dict?.habitat_description,
                estimatedSizeCm: scan.estimated_size_cm,
                lifeStage: scan.life_stage,
                reproductiveCondition: scan.reproductive_condition,
                sex: scan.sex,
                sexConfidence: scan.sex_confidence,
                sexEvidence: scan.sex_evidence,
                individualCount: scan.individual_count,
                ecologicalInteractions: scan.ecological_interactions,
                inferenceTier: scan.inference_tier ?? "flash",
                identificationProvenanceData: scan.identification_provenance.map {
                    IdentificationResultProvenance(dto: $0).data
                },
                primaryIdentificationData: primary?.data,
                confirmedSpeciesIdentityData: try scan.confirmedSpeciesReview?.storedData(),
                aiIdentificationReviewData: try LocalAIIdentificationReview(authority: scan.aiIdentificationReview).storedData(),
                customTags: scan.custom_tags ?? [],
                hasBeenViewed: true,
                userIdentificationOverride: scan.user_identification_override,
                userConfirmedIdentification: scan.user_confirmed_identification ?? false,
                imageQualityScore: scan.image_quality_score,
                petIdentificationData: petIdentificationData,
                confirmedSpeciesId: scan.confirmedSpeciesReview?.confirmedSpeciesID,
                userReviewStateRaw: scan.confirmedSpeciesReview?.userReviewState.rawValue
            )
            
            let newItems = CapturedMediaSnapshot.cloudHydratedItems(
                capturedMediaItems: scan.capturedMediaItems,
                imageStorageURLs: scan.image_storage_urls,
                videoStorageURLs: scan.video_storage_urls,
                audioStorageURLs: scan.audio_storage_urls,
                observationContext:
                    scan.user_observation_context?.observationContext
            )
            record.replaceCapturedMedia(with: newItems)

            activeContext.insert(record)
            _ = try restoreLibraryDetails(scan, into: record)
            insertedCount += 1

            if (index + 1).isMultiple(of: checkpointInterval) {
                try Task.checkCancellation()
                try saveHistoricalContext(
                    "ingestScans checkpoint at index \(index)"
                )
            }
        }

        try Task.checkCancellation()
        try saveHistoricalContext("ingestScans final")
        return insertedCount
    }

    /// Returns false when this phone already holds these exact details.
    private func restoreLibraryDetails(_ response: HistoricalScanResponse, into record: LocalScanRecord) throws -> Bool {
        guard let details = response.library_details else { return false }
        let scanID = record.id
        let jobs = try activeContext.fetch(FetchDescriptor<OfflineJobRecord>(predicate: #Predicate { $0.subjectId == scanID }))
        guard !jobs.contains(where: {
            $0.id.hasPrefix("library-details:") && $0.status != .complete && $0.status != .cancelled
        }) else { return false }
        let baselineID = "library-details:baseline:\(record.id.lowercased())"
        let tags = response.custom_tags ?? []
        let restored = jobs.first { $0.id == baselineID && $0.status == .complete }?.metadataJSON.flatMap {
            try? JSONDecoder().decode(LibraryDetailsSyncService.Mutation.self, from: Data($0.utf8))
        }
        let isFavorite = record.collections?.contains { $0.name == "Favorites" } == true
        if let restored, restored.ownerID == details.owner_id,
           [record.fieldNotes, restored.fieldNotes].allSatisfy({ $0 == details.field_notes }),
           [record.customTags, restored.tags].allSatisfy({ $0 == tags }),
           [isFavorite, restored.isFavorite].allSatisfy({ $0 == details.is_favorite }) { return false }
        record.fieldNotes = details.field_notes
        record.customTags = tags
        let favorites = try activeContext.fetch(FetchDescriptor<ScanCollection>(predicate: #Predicate { $0.name == "Favorites" }))
        var collections = record.collections ?? []
        collections.removeAll { $0.name == "Favorites" }
        if details.is_favorite {
            let favorite = favorites.first ?? ScanCollection(name: "Favorites")
            if favorites.isEmpty { activeContext.insert(favorite) }
            collections.append(favorite)
        }
        record.collections = collections
        let mutation = LibraryDetailsSyncService.Mutation(
            ownerID: details.owner_id, scanID: record.id, tags: record.customTags,
            operationID: UUID(), fieldNotes: details.field_notes, isFavorite: details.is_favorite
        )
        let baseline = try activeContext.ensureOfflineJobRecord(
            id: baselineID, kind: .future, subjectId: record.id
        )
        baseline.metadataJSON = String(bytes: try JSONEncoder().encode(mutation), encoding: .utf8)
        baseline.status = .complete
        baseline.updatedAt = Date()
        return true
    }

    private func saveHistoricalContext(_ logContext: String) throws {
        do {
            try activeContext.save()
        } catch {
            activeContext.rollback()
            MerianLog.data.error("\(logContext, privacy: .public): save failed; rolled back context: \(error, privacy: .private)")
            throw error
        }
    }

    private func parseHistoricalDate(_ timestamp: String?) -> Date? {
        guard let timestamp else { return nil }
        if timestamp.contains(".") {
            return DateUtilities.iso8601FractionalFormatter.date(from: timestamp)
                ?? DateUtilities.iso8601Formatter.date(from: timestamp)
        }
        return DateUtilities.iso8601Formatter.date(from: timestamp)
            ?? DateUtilities.iso8601FractionalFormatter.date(from: timestamp)
    }

}
