import Foundation
import SwiftData

/// Inventory runs after producer admission closes. Runnable counts deliberately
/// exclude failed work and must never authorize an identity replacement.
struct LibraryMutationInventory: Equatable, Sendable {
    let queuedScans: Int
    let pendingJobs: Int
    let attentionJobs: Int
    let pendingDeletions: Int
    let collectionTombstones: Int
    let goalHints: Int
    var localOnlyChanges: Int = 0
    /// What holds the library, by kind and number only, for the local log.
    var heldBy: [String: Int] = [:]

    var isReady: Bool {
        queuedScans == 0 && pendingJobs == 0 && attentionJobs == 0
            && pendingDeletions == 0 && collectionTombstones == 0 && goalHints == 0 && localOnlyChanges == 0
    }

    var issue: LibraryTransitionIssue? {
        guard !isReady else { return nil }
        return attentionJobs > 0 || localOnlyChanges > 0 ? .needsAttention : .pendingChanges
    }

    /// The reason the live library cannot move to another account yet. A caller
    /// that erases shared media before the next account opens it waits only for
    /// unfinished work there, not for the records finished captures leave.
    @MainActor
    static func transitionIssue(sourceUserID: UUID?, erasesSharedMedia: Bool = false) -> LibraryTransitionIssue? {
        guard let context = OfflineQueueManager.shared.modelContext else { return .unreadable }
        do {
            let inventory = try read(from: context.container, sourceUserID: sourceUserID, erasesSharedMedia: erasesSharedMedia)
            if !inventory.isReady { SharedMediaOpeningDiagnostics.accountChangeHeld(by: inventory.heldBy) }
            return inventory.issue
        } catch {
            SharedMediaOpeningDiagnostics.accountChangeHeld(by: ["unreadable": 1])
            return .unreadable
        }
    }

    /// Readiness is not absence: completed input receipts and an empty namespace
    /// still require the existing journal-backed outgoing-library purge.
    @MainActor
    static func hasInputOwnership(in container: ModelContainer, documents: URL = .documentsDirectory) throws -> Bool {
        if try ObservationReanalysisInputPersistence.hasOwnership(context: ModelContext(container)) { return true }
        return try ObservationReanalysisFileStore.inputNamespaceIsPresent(documents: documents)
    }

    /// First launch seeds one empty Favorites collection before Auth finishes.
    /// It is presentation scaffolding, not evidence of an outgoing library.
    @MainActor
    static func isEmptyLibrary(in container: ModelContainer, userDefaults: UserDefaults = .standard,
                               inputDocuments: URL = .documentsDirectory) throws -> Bool {
        let context = ModelContext(container)
        guard try read(from: container, userDefaults: userDefaults).isReady,
              try !hasInputOwnership(in: container, documents: inputDocuments),
              try context.fetchCount(FetchDescriptor<LocalScanRecord>()) == 0 else { return false }
        let collections = try context.fetch(FetchDescriptor<ScanCollection>())
        return collections.isEmpty || (collections.count == 1
            && collections[0].name == "Favorites"
            && !collections[0].isPendingDeletion
            && (collections[0].scans?.isEmpty ?? true))
    }

    @MainActor
    static func read(from container: ModelContainer, sourceUserID: UUID? = nil, userDefaults: UserDefaults = .standard,
                     erasesSharedMedia: Bool = false) throws -> Self {
        let context = ModelContext(container)
        let complete = OfflineJobStatus.complete.rawValue
        let cancelled = OfflineJobStatus.cancelled.rawValue
        let attention = OfflineJobStatus.needsAttention.rawValue
        // Local desired state must match an operation-specific acknowledgment,
        // including legacy details not yet represented by a durable outbox.
        let records = try context.fetch(FetchDescriptor<LocalScanRecord>())
        let jobs = try context.fetch(FetchDescriptor<OfflineJobRecord>())
        let tagJobs = jobs.filter { $0.id.hasPrefix("library-details:") }
        var heldBy: [String: Int] = [:], localOnlyChanges = 0
        func hold(_ kind: String, _ count: Int) {
            guard count > 0 else { return }
            localOnlyChanges += count; heldBy[kind, default: 0] += count
        }
        for job in jobs where job.status != .complete && job.status != .cancelled {
            heldBy["job.\(job.kind.rawValue).\(job.status.rawValue)", default: 0] += 1
        }
        var acknowledged: [String: [LibraryDetailsSyncService.Mutation]] = [:]
        var acknowledgedNotes: [String: [String?]] = [:]
        for job in tagJobs {
            guard job.status == .complete, let json = job.metadataJSON,
                  let mutation = try? JSONDecoder().decode(LibraryDetailsSyncService.Mutation.self, from: Data(json.utf8)),
                  mutation.ownerID == sourceUserID else { continue }
            acknowledged[mutation.scanID, default: []].append(mutation)
            if mutation.fieldNotes != nil || job.id.hasPrefix("library-details:baseline:") {
                acknowledgedNotes[mutation.scanID, default: []].append(mutation.fieldNotes)
            }
        }
        hold("libraryDetails", records.filter { record in
            let favorite = record.collections?.contains { $0.name == "Favorites" } == true
            guard record.fieldNotes?.isEmpty == false || !record.customTags.isEmpty || favorite else { return false }
            return !(acknowledged[record.id] ?? []).contains { mutation in
                mutation.tags == record.customTags && mutation.fieldNotes == record.fieldNotes && mutation.isFavorite == favorite
            }
        }.count)
        let localNotes = Dictionary(records.compactMap { record in
            record.fieldNotes.map { (record.id, $0.trimmingCharacters(in: .whitespacesAndNewlines)) }
        }, uniquingKeysWith: { first, _ in first })
        // Once restored/acknowledged, the model supersedes the legacy bridge,
        // including a remote clear. Unknown/orphaned bridge values still block.
        let authoritativeScanIDs = Set(records.filter { acknowledgedNotes[$0.id]?.contains($0.fieldNotes) == true }.map(\.id))
        hold("legacyNotes", FieldNotesStore.unrepresentedValueCount(
            scanNotes: localNotes, authoritativeScanIDs: authoritativeScanIDs, userDefaults: userDefaults
        ))
        let preferences = try context.fetch(FetchDescriptor<UserSpeciesPreference>())
        if let sourceUserID {
            let acknowledged = SpeciesPreferredNameStore.acknowledgedValues(ownerUserID: sourceUserID, userDefaults: userDefaults)
            hold("speciesNames", preferences.filter {
                $0.ownerUserId != sourceUserID.uuidString.lowercased() || acknowledged[$0.scientificName] != $0.preferredCommonName
            }.count)
            hold("speciesNameDeletes", SpeciesPreferredNameStore.pendingDeleteDates(ownerUserID: sourceUserID, userDefaults: userDefaults).count)
        } else {
            hold("speciesNames", preferences.count)
        }
        // Any P1 row, including an orphan or incomplete lease, blocks identity
        // replacement even though P1 cannot create a runnable queue job.
        try hold("photoPreparation", context.fetchCount(FetchDescriptor<PhotoPreparationRecord>())
            + context.fetchCount(FetchDescriptor<PhotoPreparationAsset>())
            + context.fetchCount(FetchDescriptor<PhotoPreparationReference>())
            + context.fetchCount(FetchDescriptor<PhotoPreparationLease>()))
        // Any SMA row, including orphaned references or leases, requires its
        // owner, unless that owner erases the store as part of this transition.
        if erasesSharedMedia {
            let unfinished = try SharedMediaStorageLookup.unfinishedWork(in: context)
            hold("sharedMedia", unfinished.isEmpty ? 0 : 1)
            for (kind, count) in unfinished { heldBy["sharedMedia." + kind] = count }
        } else if try SharedMediaStorageRepository.hasLiabilities(in: context) { hold("sharedMedia", 1) }
        var pendingJobCount = try context.fetchCount(FetchDescriptor<OfflineJobRecord>(
            predicate: #Predicate { $0.statusRaw != complete && $0.statusRaw != cancelled }
        ))
        if try ObservationReanalysisInputPersistence.hasQuiescentControl(context: context) {
            guard pendingJobCount > 0 else { throw ObservationHistoryError.resultConflict }
            pendingJobCount -= 1
            heldBy["idleControlJob"] = 1 // One of the jobs listed above, which holds nothing.
        }
        let finishedCaptures = try erasesSharedMedia ? SharedMediaStorageLookup.finishedCaptureQueueRows(in: context) : 0
        var inventory = try Self(
            queuedScans: context.fetchCount(FetchDescriptor<OfflineQueuedScan>()) - finishedCaptures,
            pendingJobs: pendingJobCount,
            attentionJobs: context.fetchCount(FetchDescriptor<OfflineJobRecord>(
                predicate: #Predicate { $0.statusRaw == attention }
            )),
            pendingDeletions: context.fetchCount(FetchDescriptor<PendingCloudDeletionTask>()),
            collectionTombstones: context.fetchCount(FetchDescriptor<ScanCollection>(
                predicate: #Predicate { $0.isPendingDeletion }
            )),
            goalHints: context.fetchCount(FetchDescriptor<ActiveOfflineQueuedScanGoalHint>()),
            localOnlyChanges: localOnlyChanges
        )
        for (kind, count) in [("queuedScans", inventory.queuedScans), ("pendingDeletions", inventory.pendingDeletions),
                              ("collectionTombstones", inventory.collectionTombstones), ("goalHints", inventory.goalHints)] where count > 0 {
            heldBy[kind] = count
        }
        inventory.heldBy = heldBy
        return inventory
    }
}
