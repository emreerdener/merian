import Foundation
@testable import Merian
import SwiftData
import Testing

@MainActor
struct LibraryMutationInventoryTests {
    @Test func photoPreparationIncludingOrphanRowsBlocksLibraryReplacement() async throws {
        let h = try PhotoPreparationTestHarness(); defer { h.cleanup() }
        let defaultsName = "nco1-inventory-" + UUID().uuidString
        let defaults = try #require(UserDefaults(suiteName: defaultsName))
        defer { defaults.removePersistentDomain(forName: defaultsName) }
        let owner = try h.owner(), bytes = PhotoPreparationTestHarness.image()
        let handle = try await owner.acquire(packageID: UUID(), draftGeneration: UUID(), ordinal: 0,
            sourceKind: "picker", load: { bytes })
        #expect(!(try LibraryMutationInventory.read(from: h.container, sourceUserID: UUID(), userDefaults: defaults)).isReady)
        #expect(!(try LibraryMutationInventory.isEmptyLibrary(in: h.container, userDefaults: defaults)))
        let context = ModelContext(h.container)
        try context.delete(model: PhotoPreparationRecord.self)
        try context.save()
        // Even malformed ownership cannot disappear from readiness accounting.
        #expect(!(try LibraryMutationInventory.read(from: h.container, sourceUserID: handle.ownerID, userDefaults: defaults)).isReady)
    }

    @Test func upgradeProofCannotAssignSourceLibraryToUnacknowledgedDestination() {
        let source = UUID(), destination = UUID()
        #expect(LibraryAccountOwnershipPolicy.canAdoptUnmarkedLibrary(session: source, pendingSourceIDs: [source.uuidString]))
        #expect(!LibraryAccountOwnershipPolicy.canAdoptUnmarkedLibrary(session: destination, pendingSourceIDs: [source.uuidString]))
        #expect(!LibraryAccountOwnershipPolicy.canAdoptUnmarkedLibrary(session: nil, pendingSourceIDs: [source.uuidString]))
        #expect(!LibraryAccountOwnershipPolicy.canAdoptUnmarkedLibrary(session: source, pendingSourceIDs: ["invalid"]))
        #expect(!LibraryAccountOwnershipPolicy.canAdoptUnmarkedLibrary(session: source, pendingSourceIDs: [source.uuidString, destination.uuidString]))
        #expect(LibraryAccountOwnershipPolicy.canAdoptUnmarkedLibrary(session: destination, pendingSourceIDs: []))
    }

    @Test func firstLaunchFavoritesDoesNotBlockAnonymousBootstrap() throws {
        let harness = try Harness()
        #expect(try LibraryMutationInventory.isEmptyLibrary(in: harness.container, userDefaults: harness.defaults))
        let favorites = ScanCollection(name: "Favorites")
        harness.context.insert(favorites)
        try harness.context.save()
        #expect(try LibraryMutationInventory.isEmptyLibrary(in: harness.container, userDefaults: harness.defaults))
        favorites.isPendingDeletion = true
        try harness.context.save()
        #expect(!(try LibraryMutationInventory.isEmptyLibrary(in: harness.container, userDefaults: harness.defaults)))
        favorites.isPendingDeletion = false
        harness.context.insert(ScanCollection(name: "My collection"))
        try harness.context.save()
        #expect(!(try LibraryMutationInventory.isEmptyLibrary(in: harness.container, userDefaults: harness.defaults)))
    }

    @Test func legacyBridgeNoteOnExistingScanRequiresExactDurableAcknowledgment() throws {
        let harness = try Harness()
        let record = LocalScanRecord(id: UUID().uuidString, speciesId: "fixture", scientificName: "Fixture", commonName: "Fixture")
        harness.context.insert(record)
        try harness.context.save()
        FieldNotesStore.setFieldNotes("Synthetic legacy note", for: record.id, userDefaults: harness.defaults)
        #expect(try harness.inventory().localOnlyChanges == 1)
        try LibraryDetailsSyncService.stageLegacyDetails(context: harness.context, ownerID: harness.owner, userDefaults: harness.defaults)
        #expect(record.fieldNotes == "Synthetic legacy note")
        #expect(!(try harness.inventory()).isReady)
        let job = try #require(harness.context.fetch(FetchDescriptor<OfflineJobRecord>()).first)
        job.status = .complete
        try harness.context.save()
        #expect(try harness.inventory().isReady)
    }

    @Test func remoteClearedNotesSupersedeStaleLegacyBridge() throws {
        let harness = try Harness()
        let record = LocalScanRecord(speciesId: "fixture", scientificName: "Fixture", commonName: "Fixture")
        harness.context.insert(record)
        try LibraryDetailsSyncService.stage(record, ownerID: harness.owner, context: harness.context)
        let job = try #require(harness.context.fetch(FetchDescriptor<OfflineJobRecord>()).first)
        job.id = "library-details:baseline:\(record.id)"
        job.status = .complete
        try harness.context.save()
        FieldNotesStore.setFieldNotes("Stale bridge note", for: record.id, userDefaults: harness.defaults)
        #expect(try harness.inventory().isReady)
        try LibraryDetailsSyncService.stageLegacyDetails(context: harness.context, ownerID: harness.owner, userDefaults: harness.defaults)
        #expect(record.fieldNotes == nil)
        #expect(try harness.context.fetchCount(FetchDescriptor<OfflineJobRecord>()) == 1)
    }

    @Test(arguments: [OfflineJobStatus.pending, .complete])
    func tagOnlyOperationImportsLegacyNoteBeforeAcknowledgment(status: OfflineJobStatus) async throws {
        let harness = try Harness()
        let record = LocalScanRecord(speciesId: "fixture", scientificName: "Fixture", commonName: "Fixture")
        record.customTags = ["tag"]
        harness.context.insert(record)
        try LibraryDetailsSyncService.stage(record, ownerID: harness.owner, context: harness.context)
        let original = try #require(harness.context.fetch(FetchDescriptor<OfflineJobRecord>()).first)
        original.status = status
        try harness.context.save()
        FieldNotesStore.setFieldNotes("Legacy note", for: record.id, userDefaults: harness.defaults)
        #expect(!(try harness.inventory()).isReady)
        var sent: [LibraryDetailsSyncService.Mutation] = []
        await LibraryDetailsSyncService.drainPending(
            context: harness.context, ownerID: harness.owner, userDefaults: harness.defaults,
            isCurrent: { true }, send: { sent.append($0) }
        )
        #expect(record.fieldNotes == "Legacy note")
        #expect(sent.last?.fieldNotes == "Legacy note")
        #expect(try harness.inventory().isReady)
        #expect(try harness.context.fetchCount(FetchDescriptor<OfflineJobRecord>()) == 2)
        try LibraryDetailsSyncService.stageLegacyDetails(context: harness.context, ownerID: harness.owner, userDefaults: harness.defaults)
        #expect(try harness.context.fetchCount(FetchDescriptor<OfflineJobRecord>()) == 2)
    }

    @Test(arguments: [false, true])
    func legacyImportPreservesImmutableDesiredStateDespiteStaleProjection(isFavorite: Bool) async throws {
        let harness = try Harness()
        let record = LocalScanRecord(speciesId: "fixture", scientificName: "Fixture", commonName: "Fixture")
        record.customTags = ["new-tag"]
        harness.context.insert(record)
        if isFavorite {
            let favorites = ScanCollection(name: "Favorites")
            harness.context.insert(favorites)
            record.collections = [favorites]
        }
        try LibraryDetailsSyncService.stage(record, ownerID: harness.owner, context: harness.context)
        record.customTags = ["stale-tag"]
        record.collections = []
        try harness.context.save()
        try LibraryDetailsSyncService.stageLegacyDetails(context: harness.context, ownerID: harness.owner, userDefaults: harness.defaults)
        #expect(try harness.context.fetchCount(FetchDescriptor<OfflineJobRecord>()) == 1)
        FieldNotesStore.setFieldNotes("Legacy note", for: record.id, userDefaults: harness.defaults)
        var sent: [LibraryDetailsSyncService.Mutation] = []
        await LibraryDetailsSyncService.drainPending(
            context: harness.context, ownerID: harness.owner, userDefaults: harness.defaults,
            isCurrent: { true }, send: { sent.append($0) }
        )
        #expect(sent.count == 2)
        #expect(sent.allSatisfy { $0.tags == ["new-tag"] })
        #expect(sent.last?.fieldNotes == "Legacy note")
        #expect(sent.allSatisfy { $0.isFavorite == isFavorite })
        #expect(record.customTags == ["new-tag"])
        #expect(try harness.inventory().isReady)
    }

    @Test func drainIncludesEditArrivingDuringServerRequest() async throws {
        let harness = try Harness()
        let record = LocalScanRecord(speciesId: "fixture", scientificName: "Fixture", commonName: "Fixture", fieldNotes: "First")
        harness.context.insert(record)
        try LibraryDetailsSyncService.stage(record, ownerID: harness.owner, context: harness.context)
        try harness.context.save()
        var sent: [LibraryDetailsSyncService.Mutation] = []
        await LibraryDetailsSyncService.drainPending(
            context: harness.context, ownerID: harness.owner, userDefaults: harness.defaults,
            isCurrent: { true }, send: { mutation in
                sent.append(mutation)
                if sent.count == 1 {
                    record.fieldNotes = "Second"
                    try LibraryDetailsSyncService.stage(record, ownerID: harness.owner, context: harness.context)
                    try harness.context.save()
                }
            }
        )
        #expect(sent.map(\.fieldNotes) == ["First", "Second"])
        #expect(Set(sent.map(\.operationID)).count == 2)
        #expect(try harness.inventory().isReady)
    }

    @Test(arguments: [Optional<String>.none, Optional("Edited notes")])
    func initialNotesSeedPrecedesLaterMutationWhenClockMovesBackwards(laterNotes: String?) async throws {
        let harness = try Harness()
        let record = LocalScanRecord(speciesId: "fixture", scientificName: "Fixture", commonName: "Fixture", fieldNotes: "Submitted description")
        harness.context.insert(record)
        try LibraryDetailsSyncService.stageLegacyDetails(context: harness.context, ownerID: harness.owner, userDefaults: harness.defaults)
        let seed = try #require(harness.context.fetch(FetchDescriptor<OfflineJobRecord>()).first)
        let seedBytes = seed.metadataJSON
        seed.createdAt = Date().addingTimeInterval(3600)
        try harness.context.save()
        record.fieldNotes = laterNotes
        try LibraryDetailsSyncService.stage(record, ownerID: harness.owner, context: harness.context)
        try harness.context.save()
        // Refetch rather than relying on in-memory Date precision. The ordering
        // must survive the persisted SwiftData representation and a restart.
        let restarted = ModelContext(harness.container)
        let saved = try restarted.fetch(FetchDescriptor<OfflineJobRecord>())
        let savedSeed = try #require(saved.first { $0.id == seed.id })
        let later = try #require(saved.first { $0.id != seed.id })
        #expect(later.createdAt > savedSeed.createdAt)
        #expect(savedSeed.metadataJSON == seedBytes)
        var sent: [LibraryDetailsSyncService.Mutation] = []
        await LibraryDetailsSyncService.drainPending(
            context: restarted, ownerID: harness.owner, userDefaults: harness.defaults,
            isCurrent: { true }, send: { sent.append($0) }
        )
        #expect(sent.map(\.fieldNotes) == ["Submitted description", laterNotes])
        #expect(try restarted.fetch(FetchDescriptor<LocalScanRecord>()).first?.fieldNotes == laterNotes)
        #expect(try harness.inventory().isReady)
    }

    @Test func failedAcknowledgmentSaveRetriesSameImmutableOperation() async throws {
        let harness = try Harness()
        let record = LocalScanRecord(speciesId: "fixture", scientificName: "Fixture", commonName: "Fixture", fieldNotes: "Note")
        harness.context.insert(record)
        try LibraryDetailsSyncService.stage(record, ownerID: harness.owner, context: harness.context)
        try harness.context.save()
        var sent: [UUID] = []
        await LibraryDetailsSyncService.drainPending(
            context: harness.context, ownerID: harness.owner, userDefaults: harness.defaults,
            isCurrent: { true }, send: { sent.append($0.operationID) }, save: { _ in throw FixtureError.unavailable }
        )
        #expect(!(try harness.inventory()).isReady)
        #expect(try harness.context.fetch(FetchDescriptor<OfflineJobRecord>()).first?.status == .pending)
        await LibraryDetailsSyncService.drainPending(
            context: harness.context, ownerID: harness.owner, userDefaults: harness.defaults,
            isCurrent: { true }, send: { sent.append($0.operationID) }
        )
        #expect(sent.count == 2)
        #expect(sent.first == sent.last)
        #expect(try harness.inventory().isReady)
    }

    @Test func cancelledJobIsNotRevivedByLateServerAcknowledgment() async throws {
        let harness = try Harness()
        let record = LocalScanRecord(speciesId: "fixture", scientificName: "Fixture", commonName: "Fixture", fieldNotes: "Note")
        harness.context.insert(record)
        try LibraryDetailsSyncService.stage(record, ownerID: harness.owner, context: harness.context)
        try harness.context.save()
        let job = try #require(harness.context.fetch(FetchDescriptor<OfflineJobRecord>()).first)
        await LibraryDetailsSyncService.drainPending(
            context: harness.context, ownerID: harness.owner, userDefaults: harness.defaults,
            isCurrent: { true }, send: { _ in
                job.status = .cancelled
                try harness.context.save()
            }
        )
        #expect(job.status == .cancelled)
    }

    @Test func ambiguousServerResponseRetainsOperationForIdempotentRetry() async throws {
        let harness = try Harness()
        let record = LocalScanRecord(speciesId: "fixture", scientificName: "Fixture", commonName: "Fixture", fieldNotes: "Note")
        harness.context.insert(record)
        try LibraryDetailsSyncService.stage(record, ownerID: harness.owner, context: harness.context)
        try harness.context.save()
        var sent: [UUID] = []
        await LibraryDetailsSyncService.drainPending(
            context: harness.context, ownerID: harness.owner, userDefaults: harness.defaults,
            isCurrent: { true }, send: { mutation in
                sent.append(mutation.operationID)
                throw FixtureError.unavailable
            }
        )
        #expect(!(try harness.inventory()).isReady)
        await LibraryDetailsSyncService.drainPending(
            context: harness.context, ownerID: harness.owner, userDefaults: harness.defaults,
            isCurrent: { true }, send: { sent.append($0.operationID) }
        )
        #expect(sent.count == 2)
        #expect(sent.first == sent.last)
        #expect(try harness.inventory().isReady)
    }

    @Test func cancelledDrainRequestsRetryWithoutSending() async throws {
        let harness = try Harness()
        var retryCount = 0
        var sendCount = 0
        await Task { @MainActor in
            withUnsafeCurrentTask { $0?.cancel() }
            await LibraryDetailsSyncService.drainPending(
                context: harness.context, ownerID: harness.owner, userDefaults: harness.defaults,
                isCurrent: { true }, requestRetry: { retryCount += 1 }, send: { _ in sendCount += 1 }
            )
        }.value
        #expect(retryCount == 1)
        #expect(sendCount == 0)
    }

    @Test func staleOwnerCannotCommitServerAcknowledgment() async throws {
        let harness = try Harness()
        let record = LocalScanRecord(speciesId: "fixture", scientificName: "Fixture", commonName: "Fixture", fieldNotes: "Note")
        harness.context.insert(record)
        try LibraryDetailsSyncService.stage(record, ownerID: harness.owner, context: harness.context)
        try harness.context.save()
        var current = true
        await LibraryDetailsSyncService.drainPending(
            context: harness.context, ownerID: harness.owner, userDefaults: harness.defaults,
            isCurrent: { current }, send: { _ in current = false }
        )
        #expect(!(try harness.inventory()).isReady)
    }

    private enum FixtureError: Error { case unavailable }

    @Test func ownershipMismatchRequiresRecoveryUnlessStoreIsProvenEmpty() {
        let source = UUID(), other = UUID()
        #expect(LibraryAccountOwnershipPolicy.requiresRecovery(owner: source, session: other, libraryIsEmpty: false))
        #expect(LibraryAccountOwnershipPolicy.requiresRecovery(owner: source, session: nil, libraryIsEmpty: false))
        #expect(!LibraryAccountOwnershipPolicy.requiresRecovery(owner: source, session: nil, libraryIsEmpty: true))
        #expect(!LibraryAccountOwnershipPolicy.requiresRecovery(owner: source, session: other, libraryIsEmpty: true))
        #expect(!LibraryAccountOwnershipPolicy.requiresRecovery(owner: source, session: source, libraryIsEmpty: false))
    }

    @Test func failedAndUnknownJobsCannotAuthorizeCleanup() throws {
        let harness = try Harness()
        let job = OfflineJobRecord(id: "fixture", kind: .future)
        job.status = .needsAttention
        harness.context.insert(job)
        try harness.context.save()
        let inventory = try harness.inventory()
        #expect(!inventory.isReady)
        #expect(inventory.issue == .needsAttention)
        job.statusRaw = "unrecognized-future-state"
        try harness.context.save()
        #expect(!(try harness.inventory()).isReady)
    }

    /// An old upload or a History hold can stay beside a scan the account
    /// already has online. Signing out loses nothing with either.
    @Test func leftoversOfASavedScanNeverHoldSignOut() throws {
        let harness = try Harness(), id = UUID(), key = id.uuidString.lowercased()
        let row = OfflineQueuedScan(id: key)
        harness.context.insert(row)
        harness.context.insert(OfflineJobRecord(id: OfflineQueueManager.scanIngestionJobId(scanId: key),
            kind: .scanIngestion, subjectId: key, status: .needsAttention))
        try harness.context.save()
        let unsent = try harness.inventory(erases: true)
        #expect(unsent.queuedScans == 1 && unsent.attentionJobs == 1 && unsent.issue == .needsAttention)

        harness.context.insert(LocalScanRecord(id: key, speciesId: "fixture", scientificName: "Fixture", commonName: "Fixture"))
        _ = try ObservationHistoryEnrollmentIntent.stage(observationID: id, ownerID: harness.owner, context: harness.context)
        try harness.context.save()
        let signOut = try harness.inventory(erases: true)
        #expect(signOut.isReady && signOut.heldBy.isEmpty, "\(signOut)")
        // A library that moves to another account takes them along and waits.
        let moving = try harness.inventory()
        #expect(moving.queuedScans == 1 && moving.attentionJobs == 2 && moving.issue == .needsAttention, "\(moving)")

        // A note that exists only on the waiting scan would be lost.
        row.fieldNotes = "Synthetic unsent note"
        try harness.context.save()
        let noted = try harness.inventory(erases: true)
        #expect(noted.queuedScans == 1 && noted.attentionJobs == 1, "\(noted)")
    }

    /// The server credits a Field Trip goal when its scan arrives. The note the
    /// phone keeps must not outlast that and hold the account on its own.
    @Test func goalNoteHoldsSignOutOnlyWithAnUnsentScan() throws {
        let harness = try Harness(), waiting = UUID().uuidString.lowercased(), finished = UUID().uuidString.lowercased()
        for id in [waiting, finished, UUID().uuidString.lowercased()] {
            harness.context.insert(ActiveOfflineQueuedScanGoalHint(scanId: id, userFieldTripId: UUID().uuidString, itemId: UUID().uuidString))
        }
        for id in [waiting, finished] { harness.context.insert(OfflineQueuedScan(id: id)) }
        harness.context.insert(LocalScanRecord(id: finished, speciesId: "fixture", scientificName: "Fixture", commonName: "Fixture"))
        try harness.context.save()
        let unsent = try harness.inventory(erases: true)
        #expect(unsent.queuedScans == 1 && unsent.goalHints == 1 && unsent.issue == .pendingChanges, "\(unsent)")

        harness.context.insert(LocalScanRecord(id: waiting, speciesId: "fixture", scientificName: "Fixture", commonName: "Fixture"))
        try harness.context.save()
        let signOut = try harness.inventory(erases: true)
        #expect(signOut.isReady && signOut.heldBy.isEmpty, "\(signOut)")
        #expect(try harness.inventory().goalHints == 3)
    }

    @Test func deletingAScanTakesItsGoalNote() throws {
        let harness = try Harness(), id = UUID().uuidString.lowercased()
        let record = LocalScanRecord(id: id, speciesId: "fixture", scientificName: "Fixture", commonName: "Fixture")
        harness.context.insert(record)
        harness.context.insert(ActiveOfflineQueuedScanGoalHint(scanId: id, userFieldTripId: UUID().uuidString, itemId: UUID().uuidString))
        try harness.context.save()
        _ = try LocalScanErasure.stage(record, origin: .explicitUserDeletion, requestingAccountID: harness.owner, context: harness.context)
        try harness.context.save()
        #expect(try harness.context.fetchCount(FetchDescriptor<ActiveOfflineQueuedScanGoalHint>()) == 0)
    }

    @Test(arguments: ["other account", "damaged", "selection"])
    func onlyAnIntactHistoryHoldOfThisAccountLeavesSignOutFree(_ kind: String) throws {
        let harness = try Harness(), id = UUID(), key = id.uuidString.lowercased()
        harness.context.insert(LocalScanRecord(id: key, speciesId: "fixture", scientificName: "Fixture", commonName: "Fixture"))
        if kind == "selection" {
            harness.context.insert(OfflineJobRecord(id: ObservationHistorySelectionIntent.prefix + key, kind: .future,
                subjectId: key, status: .needsAttention))
        } else {
            _ = try ObservationHistoryEnrollmentIntent.stage(observationID: id,
                ownerID: kind == "damaged" ? harness.owner : UUID(), context: harness.context)
            if kind == "damaged" {
                try harness.context.fetchOfflineJob(id: ObservationHistoryEnrollmentIntent.jobID(key))?.metadataJSON = "{}"
            }
        }
        try harness.context.save()
        let signOut = try harness.inventory(erases: true)
        #expect(signOut.attentionJobs == 1 && signOut.issue == .needsAttention, "\(signOut)")
    }

    @Test func detailsRequireAcknowledgmentForExactOwnerAndPayload() throws {
        let harness = try Harness()
        let record = LocalScanRecord(id: UUID().uuidString, speciesId: "fixture", scientificName: "Fixture", commonName: "Fixture")
        record.fieldNotes = "Synthetic private note"
        harness.context.insert(record)
        try LibraryDetailsSyncService.stage(record, ownerID: harness.owner, context: harness.context)
        try harness.context.save()
        #expect(!(try harness.inventory()).isReady)
        let job = try #require(harness.context.fetch(FetchDescriptor<OfflineJobRecord>()).first)
        job.status = .complete
        try harness.context.save()
        #expect(try harness.inventory().isReady)
        #expect(!(try LibraryMutationInventory.read(from: harness.container, sourceUserID: UUID(), userDefaults: harness.defaults)).isReady)
        record.fieldNotes = "Changed without acknowledgment"
        try harness.context.save()
        #expect(!(try harness.inventory()).isReady)
    }

    @Test func legacyBridgeOnlyNotesBlockCleanup() throws {
        let harness = try Harness()
        FieldNotesStore.setFieldNotes("Synthetic note", for: "missing-scan", userDefaults: harness.defaults)
        let held = try harness.inventory()
        #expect(held.localOnlyChanges == 1 && held.heldBy == ["legacyNotes": 1])
    }

    @Test func restorationFailureAndStaleCompletionCannotReportComplete() {
        let state = LibraryRestorationState()
        let old = state.begin(accountID: UUID())
        let current = state.begin(accountID: UUID())
        state.finish(generation: old, complete: true)
        #expect(state.status == .restoring)
        state.finish(generation: current, complete: false)
        #expect(state.status == .needsAttention)
    }

    @MainActor private final class Harness {
        let owner = UUID()
        let suite = "merian.tests.library-inventory.\(UUID().uuidString)"
        let container: ModelContainer
        let context: ModelContext
        let defaults: UserDefaults
        init() throws {
            let schema = Schema(CurrentSchema.models)
            container = try ModelContainer(for: schema, configurations: [ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)])
            context = ModelContext(container)
            defaults = UserDefaults(suiteName: suite)!
        }
        deinit { defaults.removePersistentDomain(forName: suite) }
        func inventory(erases: Bool = false) throws -> LibraryMutationInventory {
            try LibraryMutationInventory.read(from: container, sourceUserID: owner, userDefaults: defaults, erasesSharedMedia: erases)
        }
    }
}
