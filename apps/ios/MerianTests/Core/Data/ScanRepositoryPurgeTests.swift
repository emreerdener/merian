import Foundation
@testable import Merian
import SwiftData
import Testing

@MainActor
@Suite(
    "Scan Repository Account Purge",
    .sharedProcessState(.offlineQueueManager)
)
struct ScanRepositoryPurgeTests {
    @Test func repositoryCompletionRechecksScopeBeforeResetsOrJournalAdvancement() async throws {
        let schema = Schema(CurrentSchema.models)
        let container = try ModelContainer(for: schema, configurations: [ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)])
        let context = ModelContext(container), repository = ScanRepository()
        let source = UUID(), destination = UUID()
        let generation = repository.libraryRestoration.begin(accountID: source)
        repository.libraryRestoration.finish(generation: generation, complete: true)
        var journal = LibrarySignOutJournal(sourceUserID: source)
        journal.phase = .sourceCleared
        var data: Data? = try JSONEncoder().encode(journal)
        let store = LibrarySignOutJournalStore(dependencies: .init(read: { data }, write: { data = $0; return true }, remove: { data = nil }))
        var current = true, loseAuthority = true, derivedResets = 0, acknowledgements = 0, destinations = 0
        var session: AuthTransitionSession?
        let scope = try #require(store.recoveryScope(expected: journal, validateContext: { current }))
        let suite = "merian.tests.repository-scope." + UUID().uuidString
        let defaults = try #require(UserDefaults(suiteName: suite)); defer { defaults.removePersistentDomain(forName: suite) }
        let recovery = LibrarySignOutRecoveryCoordinator(store: store, dependencies: .init(
            currentSession: { session }, clearSourceSession: { _ in Issue.record("Source already cleared"); return false },
            clearLibrary: { expected in
                #expect(expected == journal)
                let completed = await repository.purgeAllData(modelContext: context, userDefaults: defaults,
                    resetDerivedState: { derivedResets += 1 },
                    resetRuntimeState: { if loseAuthority { current = false } }, validateAuthorization: { scope.allowsLibraryPurge })
                if completed { acknowledgements += 1 }
                return completed
            }, createDestination: {
                destinations += 1; session = .init(userID: destination, isAnonymous: true); return session
            }, completePurchases: { _ in true }))
        #expect(await recovery.resume() == false)
        #expect(derivedResets == 0 && acknowledgements == 0 && destinations == 0)
        #expect(repository.libraryRestoration.status == .complete && repository.libraryRestoration.accountID == source)
        #expect(try store.load() == journal)
        current = true; loseAuthority = false
        #expect(await recovery.resume())
        #expect(derivedResets == 1 && acknowledgements == 1 && destinations == 1)
        #expect(repository.libraryRestoration.status == .notStarted && repository.libraryRestoration.accountID == nil)
        #expect(try store.load() == nil)
    }

    @Test(arguments: ["before", "photo", "reanalysis"])
    func lostDestructiveAuthorityStopsLaterPurgeStages(boundary: String) async throws {
        let schema = Schema(CurrentSchema.models)
        let container = try ModelContainer(for: schema, configurations: [ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)])
        let context = ModelContext(container)
        context.insert(OfflineJobRecord(id: "synthetic-authority-sentinel", kind: .scanIngestion)); try context.save()
        let suite = "merian.tests.authorized-purge." + UUID().uuidString
        let defaults = try #require(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }
        FieldNotesStore.setFieldNotes("Synthetic note", for: "fixture", userDefaults: defaults)
        var current = boundary != "before", resets = 0, erasures = 0
        let result = await ScanLibraryPurgeService.purge(modelContext: context, userDefaults: defaults,
            resetRuntimeState: { resets += 1 }, erasePhotoPreparation: {
                await Task.yield(); if boundary == "photo" { current = false }
            }, validateAuthorization: { current }, eraseReanalysis: {
                erasures += 1; await Task.yield(); if boundary == "reanalysis" { current = false }
            })
        #expect(!result && resets == 0 && erasures == (boundary == "reanalysis" ? 1 : 0))
        #expect(try context.fetchCount(FetchDescriptor<OfflineJobRecord>()) == (boundary == "reanalysis" ? 0 : 1))
        #expect(FieldNotesStore.hasStoredValues(userDefaults: defaults))
        current = true
        #expect(await ScanLibraryPurgeService.purge(modelContext: context, userDefaults: defaults,
            resetRuntimeState: { resets += 1 }, validateAuthorization: { current }, eraseReanalysis: {}))
        #expect(resets == 1 && !FieldNotesStore.hasStoredValues(userDefaults: defaults))
    }

    @Test func photoPreparationRequiresOwnerCleanupBeforeLegacyPurge() async throws {
        let h = try PhotoPreparationTestHarness(); defer { h.cleanup() }
        let owner = try h.owner(), bytes = PhotoPreparationTestHarness.image()
        let handle = try await owner.acquire(packageID: UUID(), draftGeneration: UUID(), ordinal: 0,
            sourceKind: "picker", load: { bytes })
        let context = ModelContext(h.container)
        context.insert(OfflineJobRecord(id: "synthetic-purge-sentinel", kind: .scanIngestion))
        try context.save()
        let name = "nco1-purge-" + UUID().uuidString
        let defaults = try #require(UserDefaults(suiteName: name))
        defer { defaults.removePersistentDomain(forName: name) }
        var resets = 0, laterErasure = 0
        #expect(!(await ScanLibraryPurgeService.purge(modelContext: context, userDefaults: defaults,
            resetRuntimeState: { resets += 1 }, eraseReanalysis: { laterErasure += 1 })))
        #expect(resets == 0 && laterErasure == 0)
        #expect(try context.fetchCount(FetchDescriptor<OfflineJobRecord>()) == 1)
        #expect(try await owner.originalData(handle) == bytes)
        #expect(!(await ScanLibraryPurgeService.purge(modelContext: context, userDefaults: defaults,
            resetRuntimeState: { resets += 1 }, erasePhotoPreparation: { throw PhotoPreparationFailure.cleanupPending },
            eraseReanalysis: { laterErasure += 1 })))
        #expect(try context.fetchCount(FetchDescriptor<OfflineJobRecord>()) == 1)
        #expect(await ScanLibraryPurgeService.purge(modelContext: context, userDefaults: defaults,
            resetRuntimeState: { resets += 1 }, erasePhotoPreparation: { try await owner.purge() },
            eraseReanalysis: { laterErasure += 1 }))
        #expect(resets == 1 && laterErasure == 1)
        #expect(try !PhotoPreparationRepository.hasLiabilities(in: ModelContext(h.container)))
    }

    @Test func purgeRemovesSpeciesPreferencesAndCompatibilityValues() async throws {
        let schema = Schema(CurrentSchema.models)
        let configuration = ModelConfiguration(
            schema: schema,
            isStoredInMemoryOnly: true
        )
        let container = try ModelContainer(
            for: schema,
            configurations: [configuration]
        )
        let context = ModelContext(container)
        context.insert(
            UserSpeciesPreference(
                ownerUserID: speciesPreferenceTestUserID,
                scientificName: "Quercus macrocarpa",
                preferredCommonName: "Bur Oak"
            )
        )
        context.insert(
            CapturedMediaEntry(
                orderIndex: 0,
                item: .description(
                    ObservationContext(freeText: "Private observation")
                )
            )
        )
        context.insert(
            OfflineJobRecord(
                id: "species-preference-job",
                kind: .speciesPreferenceSync
            )
        )
        context.insert(
            OfflineQueueEvent(
                jobId: "species-preference-job",
                kind: .queued,
                message: "Pending account work"
            )
        )
        _ = try ObservationHistoryEnrollmentIntent.stage(observationID: UUID(), ownerID: speciesPreferenceTestUserID, context: context)
        context.insert(OfflineJobRecord(id: ObservationHistoryEnrollmentIntent.jobID(UUID().uuidString), kind: .future, status: .cancelled))
        let scan = LocalScanRecord(id: "purge-history", speciesId: "fixture", scientificName: "Fixture", commonName: "Fixture")
        context.insert(scan)
        context.insert(try LocalAnalysisRecord(
            analysisID: UUID(), observationID: scan.id,
            ownerAccountID: speciesPreferenceTestUserID, completedAt: Date(),
            resultSnapshotData: Data("{\"private_evidence\":\"synthetic\"}".utf8)
        ))
        // Deliberately orphaned state proves account purge is exhaustive even
        // when no parent cascade can reach a partially admitted historical row.
        context.insert(try LocalAnalysisStateRecord(analysisID: UUID(), observationID: UUID().uuidString,
            ownerAccountID: speciesPreferenceTestUserID, observationStateRevision: 1,
            reviewRevision: 0, reviewSnapshotData: Data("{}".utf8)))
        try context.save()

        let suiteName = "merian.tests.account-purge.\(UUID().uuidString)"
        let defaults = UserDefaults(suiteName: suiteName) ?? .standard
        defaults.removePersistentDomain(forName: suiteName)
        defer { defaults.removePersistentDomain(forName: suiteName) }
        ExploreShareStateStore.setSharedPostId(
            "explore-post",
            for: "scan-id",
            userDefaults: defaults
        )
        FieldNotesStore.setFieldNotes(
            "Private note",
            for: "scan-id",
            userDefaults: defaults
        )
        SpeciesPreferredNameStore.setLegacyPreferredName(
            "White Oak",
            for: "Quercus alba",
            userDefaults: defaults
        )
        SpeciesPreferredNameStore.markPendingCloudDelete(
            for: "Quercus rubra",
            ownerUserID: speciesPreferenceTestUserID,
            userDefaults: defaults
        )
        SpeciesPreferredNameStore.recordSyncFailure(
            "Unavailable",
            ownerUserID: speciesPreferenceTestUserID,
            userDefaults: defaults
        )
        defaults.set("dark", forKey: UserDefaultsKeys.themeMode)

        var resetCount = 0
        var runtimeResetCount = 0
        let didPurge = await ScanRepository.shared.purgeAllData(
            modelContext: context,
            userDefaults: defaults,
            resetDerivedState: { resetCount += 1 },
            resetRuntimeState: { runtimeResetCount += 1 }
        )

        #expect(didPurge)
        #expect(try context.fetchCount(FetchDescriptor<LocalAnalysisStateRecord>()) == 0)
        #expect(try context.fetchCount(FetchDescriptor<LocalAnalysisRecord>()) == 0)
        #expect(try context.fetchCount(FetchDescriptor<LocalScanRecord>()) == 0)
        #expect(resetCount == 1)
        #expect(runtimeResetCount == 1)
        #expect(
            try context.fetch(FetchDescriptor<UserSpeciesPreference>())
                .isEmpty
        )
        #expect(
            try context.fetch(FetchDescriptor<CapturedMediaEntry>()).isEmpty
        )
        #expect(
            try context.fetch(FetchDescriptor<OfflineJobRecord>()).isEmpty
        )
        #expect(
            try context.fetch(FetchDescriptor<OfflineQueueEvent>()).isEmpty
        )
        #expect(!ExploreShareStateStore.hasStoredValues(
            userDefaults: defaults
        ))
        #expect(!FieldNotesStore.hasStoredValues(userDefaults: defaults))
        #expect(!SpeciesPreferredNameStore.hasStoredAccountData(
            userDefaults: defaults
        ))
        #expect(
            defaults.string(forKey: UserDefaultsKeys.themeMode) == "dark"
        )

        #expect(await ScanRepository.shared.purgeAllData(
            modelContext: context,
            userDefaults: defaults,
            resetDerivedState: { resetCount += 1 },
            resetRuntimeState: { runtimeResetCount += 1 }
        ))
        #expect(resetCount == 2)
        #expect(runtimeResetCount == 2)
    }

    @Test func fileFailureKeepsPreferencesAndRuntimeUntilSuccessfulRetry() async throws {
        let schema = Schema(CurrentSchema.models)
        let container = try ModelContainer(for: schema, configurations: [ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)])
        let context = ModelContext(container)
        context.insert(OfflineJobRecord(id: "orphaned-child", kind: .observationReanalysisSync))
        try context.save()
        let suite = "merian.tests.file-purge.\(UUID().uuidString)"
        let defaults = try #require(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }
        FieldNotesStore.setFieldNotes("Synthetic note", for: "fixture", userDefaults: defaults)
        var resets = 0, erasures = 0
        let failed = await ScanLibraryPurgeService.purge(modelContext: context, userDefaults: defaults,
            resetRuntimeState: { resets += 1 }, eraseReanalysis: {
                erasures += 1
                #expect(try context.fetchCount(FetchDescriptor<OfflineJobRecord>()) == 0)
                #expect(FieldNotesStore.hasStoredValues(userDefaults: defaults))
                throw CocoaError(.fileWriteUnknown)
            })
        #expect(!failed && resets == 0 && erasures == 1)
        #expect(FieldNotesStore.hasStoredValues(userDefaults: defaults))
        let completed = await ScanLibraryPurgeService.purge(modelContext: context, userDefaults: defaults,
            resetRuntimeState: { resets += 1 }, eraseReanalysis: { erasures += 1 })
        #expect(completed && resets == 1 && erasures == 2)
        #expect(!FieldNotesStore.hasStoredValues(userDefaults: defaults))
    }

    /// The rows name the files, so the files go first and the rows wait for them.
    @Test func mediaIsErasedBeforeItsRowsAndLostAuthorityKeepsThem() async throws {
        let schema = Schema(CurrentSchema.models)
        let container = try ModelContainer(for: schema, configurations: [ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)])
        let context = ModelContext(container)
        let record = LocalScanRecord(id: UUID().uuidString, speciesId: "fixture", scientificName: "Fixture", commonName: "Fixture")
        record.replaceCapturedMedia(with: [.image(.documents("synthetic-purge-photo.webp"))])
        context.insert(record); try context.save()
        let suite = "merian.tests.media-purge." + UUID().uuidString
        let defaults = try #require(UserDefaults(suiteName: suite)); defer { defaults.removePersistentDomain(forName: suite) }
        var current = true, erased: [[String]] = []
        func purge() async -> Bool {
            await ScanLibraryPurgeService.purge(modelContext: context, userDefaults: defaults, resetRuntimeState: {},
                validateAuthorization: { current }, eraseMedia: { paths in
                    #expect((try? context.fetchCount(FetchDescriptor<LocalScanRecord>())) == 1)
                    erased.append(paths); if erased.count == 1 { current = false }
                }, eraseReanalysis: {})
        }
        #expect(await purge() == false)
        #expect(try context.fetchCount(FetchDescriptor<LocalScanRecord>()) == 1)
        current = true
        #expect(await purge())
        #expect(erased == [["synthetic-purge-photo.webp"], ["synthetic-purge-photo.webp"]])
        #expect(try context.fetchCount(FetchDescriptor<LocalScanRecord>()) == 0)
    }

    @Test(arguments: [false, true])
    func everySharedMediaRecordBlocksBeforeAnyPurgeCallback(saved: Bool) async throws {
        for row in sharedMediaPurgeBlockers() {
            let schema = Schema(CurrentSchema.models)
            let container = try ModelContainer(for: schema, configurations: [ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)])
            let context = ModelContext(container)
            context.autosaveEnabled = false
            context.insert(OfflineJobRecord(id: "shared-storage-purge-sentinel", kind: .scanIngestion))
            try context.save()
            context.insert(row)
            if saved { try context.save() }
            let suite = "merian.tests.shared-purge." + UUID().uuidString
            let defaults = try #require(UserDefaults(suiteName: suite))
            defer { defaults.removePersistentDomain(forName: suite) }
            FieldNotesStore.setFieldNotes("Synthetic note", for: "fixture", userDefaults: defaults)
            var callbacks = 0
            let result = await ScanLibraryPurgeService.purge(modelContext: context, userDefaults: defaults,
                resetRuntimeState: { callbacks += 1 }, erasePhotoPreparation: { callbacks += 1 },
                eraseReanalysis: { callbacks += 1 })
            #expect(!result && callbacks == 0)
            #expect(try SharedMediaStorageRepository.hasLiabilities(in: context))
            #expect(try context.fetchCount(FetchDescriptor<OfflineJobRecord>()) == 1)
            #expect(FieldNotesStore.hasStoredValues(userDefaults: defaults))
        }
    }

    private func sharedMediaPurgeBlockers() -> [any PersistentModel] {
        [
            SharedMediaOrdinaryArtifactRecord(id: UUID(), inventoryID: UUID(), inventoryGeneration: UUID(),
                ownerID: UUID(), recipientScanID: UUID(), submissionGeneration: UUID(), mediaID: UUID(), itemIndex: 0,
                roleRaw: "unknown", frameIndex: nil, allocationID: UUID(), referenceID: UUID(), leaseID: UUID(),
                writerEpoch: UUID(), requestData: Data(), requestSHA256: "synthetic"),
            SharedMediaOrdinaryTransferRecord(id: UUID(), inventoryID: UUID(), inventoryGeneration: UUID(),
                ownerID: UUID(), sourceAssetID: UUID(), sourceReferenceID: UUID(), recipientScanID: UUID(),
                submissionGeneration: UUID(), writerEpoch: UUID(), requestData: Data(), requestSHA256: "synthetic"),
            SharedMediaOrdinarySubmissionRecord(inventoryID: UUID(), inventoryGeneration: UUID(), ownerID: UUID(),
                recipientScanID: UUID(), submissionGeneration: UUID(), jobID: "synthetic", eventID: UUID(), writerEpoch: UUID(),
                formatRaw: "unknown", requestData: Data(), requestSHA256: "synthetic", observationSHA256: "synthetic"),
            SharedMediaReceivingIntentRecord(packageID: UUID(), inventoryID: UUID(),
                inventoryGeneration: UUID(), ownerID: UUID(), draftGeneration: UUID(),
                operationID: UUID(), preparedData: Data("synthetic-prepared".utf8),
                preparedSHA256: String(repeating: "a", count: 64)),
            SharedMediaAcquisitionReceiptRecord(operationID: UUID(), inventoryID: UUID(),
                inventoryGeneration: UUID(), ownerID: UUID(), requestFingerprint: String(repeating: "a", count: 64),
                packageID: UUID(), assetID: UUID(), requestData: Data("synthetic-request".utf8)),
            SharedMediaConsumerRecord(id: UUID(), kindRaw: "queue", consumerID: "fixture", originQueueID: "fixture",
                observationID: "fixture", inventoryID: UUID(), inventoryGeneration: UUID(), ownerID: UUID(),
                packageID: UUID(), draftGeneration: UUID(), frozenPackageRevision: 1,
                contractVersion: PhotoPreparationPolicy.contract, digestVersion: 1,
                cohortSHA256: String(repeating: "a", count: 64), executionKindRaw: "ordinaryV1", inferenceGeneration: UUID()),
            SharedMediaPendingMembershipRecord(packageID: UUID(), inventoryID: UUID(), inventoryGeneration: UUID(),
                ownerID: UUID(), draftGeneration: UUID(), membersData: Data()),
            SharedMediaNativeErasurePageRecord(operationID: UUID(), inventoryID: UUID(), inventoryGeneration: UUID(),
                ownerID: UUID(), profileSHA256: "synthetic", kindRaw: "header", ordinal: 0,
                bodyData: Data(), bodySHA256: "synthetic"),
            SharedMediaCaptureDraftJournalRecord(generation: UUID(), inventoryID: UUID(), inventoryGeneration: UUID(),
                ownerID: UUID(), scanID: UUID(), rootBindingSHA256: "synthetic", bodyData: Data(), bodySHA256: "synthetic"),
            SharedMediaMembershipBootstrapRecord(inventoryID: UUID(), inventoryGeneration: UUID()),
            SharedMediaAssetReferenceCountRecord(assetID: UUID(), assetGeneration: UUID(), inventoryID: UUID(),
                inventoryGeneration: UUID(), ownerID: UUID(), liveCount: 1),
            SharedMediaDerivativePairRecord(id: UUID(), nonce: UUID(), inventoryID: UUID(), inventoryGeneration: UUID(), expectedInventoryRevision: 0, ownerID: UUID(), packageID: UUID(), draftGeneration: UUID(), originalReferenceID: UUID(), originalReferenceRevision: 0, originalAssetID: UUID(), originalAssetGeneration: UUID(), ordinal: 0, expectedPackageRevision: 0, aiWorkID: UUID(), displayWorkID: UUID()),
            SharedMediaDerivativeWorkRecord(id: UUID(), pairID: UUID(), roleRaw: "aiInput", assetID: UUID(), assetGeneration: UUID(), referenceID: UUID(), leaseID: UUID(), writerEpoch: UUID(), byteCount: 1, sha256: String(repeating: "a", count: 64), contentType: "image/jpeg"),
            SharedMediaInventoryRecord(id: UUID(), rootIdentity: "fixture", storeIdentity: "fixture",
                generation: UUID(), revision: 0, modeRaw: "qualification", phaseRaw: "closed", cursor: ""),
            SharedMediaAllocationRecord(id: UUID(), inventoryID: UUID(), accountID: nil, packageID: nil,
                namespaceRaw: "fixture", fileToken: "fixture", poolRaw: "durable", stateRaw: "retiring",
                materializedBytes: 0, reservedBytes: 1, physicalIdentity: nil),
            SharedMediaReferenceRecord(id: UUID(), allocationID: UUID(), accountID: nil,
                ownerID: "fixture", roleRaw: "source", stateRaw: "live", revision: 0),
            SharedMediaLeaseRecord(id: UUID(), allocationID: UUID(), processEpoch: UUID(),
                purposeRaw: "unknown", stateRaw: "unknown"),
            SharedMediaInboxSourceRecord(id: UUID(), inventoryID: UUID(), generation: UUID(),
                receivedAt: Date(), rootIdentity: "fixture", maximumBytes: 1, workID: UUID(), writerEpoch: UUID()),
            SharedMediaInboxHandoffRecord(id: UUID(), nonce: UUID(), sourceID: UUID(), sourceGeneration: UUID(),
                sourceRevision: 0, inventoryGeneration: UUID(), expectedInventoryRevision: 0,
                ownerID: UUID(), packageID: UUID(), draftGeneration: UUID(), assetID: UUID(),
                assetGeneration: UUID(), referenceID: UUID(), leaseID: UUID(), sourceHoldID: UUID(),
                ordinal: 0, byteCount: 1, sha256: String(repeating: "a", count: 64), writerEpoch: UUID())
        ]
    }

    @Test func purgeInventoryTracksEveryCurrentSchemaEntity() {
        let purgedModelTypes: [any PersistentModel.Type] = [
            LocalScanRecord.self,
            LocalAnalysisRecord.self,
            LocalAnalysisStateRecord.self,
            OfflineQueuedScan.self,
            CapturedMediaEntry.self,
            ScanCollection.self,
            PendingCloudDeletionTask.self,
            UserSpeciesPreference.self,
            OfflineJobRecord.self,
            OfflineQueueEvent.self,
            ActiveOfflineQueuedScanGoalHint.self,
            // Released by the explicit P1 owner before ordinary row erasure.
            PhotoPreparationRecord.self, PhotoPreparationAsset.self,
            PhotoPreparationReference.self, PhotoPreparationLease.self
        ]

        // Shared owners require their own release protocol: these rows block purge
        // before callbacks. The test above exercises saved and unsaved liabilities.
        let blockedModelTypes = sharedMediaPurgeBlockers().map { type(of: $0) }
        let purged = Set(purgedModelTypes.map(ObjectIdentifier.init))
        let blocked = Set(blockedModelTypes.map(ObjectIdentifier.init))
        #expect(purged.isDisjoint(with: blocked))
        #expect(purged.union(blocked) == Set(CurrentSchema.models.map(ObjectIdentifier.init)),
            "Every active-schema entity must be purged by its owner or block purge")

        let purgedModelNames = [
            "CapturedMediaEntry",
            "LocalScanRecord",
            "LocalAnalysisRecord",
            "LocalAnalysisStateRecord",
            "ScanCollection",
            "OfflineQueuedScan",
            "ActiveOfflineQueuedScanGoalHint",
            "PendingCloudDeletionTask",
            "UserSpeciesPreference",
            "OfflineJobRecord",
            "OfflineQueueEvent"
        ]
        let source: String
        do {
            source = try String(
                contentsOf: repositoryRoot()
                    .appendingPathComponent(
                        "apps/ios/Merian/Core/Data/Database/ScanLibraryPurgeService.swift"
                    ),
                encoding: .utf8
            )
        } catch {
            Issue.record(error)
            return
        }

        for modelName in purgedModelNames {
            #expect(source.contains(
                "try modelContext.delete(model: \(modelName).self)"
            ))
        }
        #expect(
            source.components(
                separatedBy: "try modelContext.delete(model:"
            ).count - 1 == purgedModelNames.count,
            "The purge implementation and active-schema inventory diverged"
        )
    }

    private func repositoryRoot() throws -> URL {
        var candidate = URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent()
        for _ in 0..<12 {
            if FileManager.default.fileExists(
                atPath: candidate.appendingPathComponent("project.yml").path
            ) {
                return candidate
            }
            candidate.deleteLastPathComponent()
        }
        throw CocoaError(.fileNoSuchFile)
    }
}
