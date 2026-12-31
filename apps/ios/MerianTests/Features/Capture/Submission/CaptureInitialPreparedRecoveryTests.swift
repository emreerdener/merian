import Foundation
@testable import Merian
import SwiftData
import Testing
import UIKit

@Suite("Initial Capture prepared output recovery", .serialized)
@MainActor
struct CaptureInitialPreparedRecoveryTests {
    @Test(arguments: [false, true])
    func coldHandoffNeverNeedsToRerenderAFrozenSubmission(_ partial: Bool) async throws {
        let store = try await SharedMediaCaptureArtifactWriterTests.Store(), owner = try await store.open()
        let session = CaptureInitialDraftSession(identity: .init(ownerID: store.base.ownerID,
            scanID: store.input.scanID, generation: store.input.submissionGeneration), requireCurrent: {}, resolveOwner: { owner })
        let bytes = try image()
        let recipe = SharedMediaNativePreparationRecipe(format: .selectedStillImage, isPro: false,
            cropDisplaySize: 100, quarterTurns: 0, scale: 1, offsetX: 0, offsetY: 0,
            sourceSelection: .init(x: 0.2, y: 0.2, width: 0.6, height: 0.6, source: .userSelection))
        var items: [CaptureInitialEvidencePreparation.Item] = []
        for _ in 0..<2 {
            let source = try await session.retain(itemID: UUID(), bytes: bytes, role: .sourceImage,
                contentType: "image/jpeg", context: .init(origin: .imported, cameraVerticalCenter: nil), review: .photo(recipe))
            items.append(.photo(source, recipe))
        }
        items.append(.description("Synthetic preparation recovery note"))
        let plan = try await session.prepare(items: items), input = try SharedMediaCaptureSubmissionContextTests.context(plan)
        if partial {
            try owner.configureCaptureArtifactWritingForTesting { point in
                if point == .afterReadySave { throw SharedMediaStorageFailure.unavailable }
            }
        } else {
            try owner.configureCaptureSubmissionWritingForTesting { point in
                if point == .beforeSave { throw SharedMediaStorageFailure.unavailable }
            }
        }
        await #expect(throws: (any Error).self) { _ = try await session.accept(context: input) }
        let read = ModelContext(store.container); read.autosaveEnabled = false
        let saved = try #require(try SharedMediaCaptureDraftJournalReceipt.matching(scanID: plan.scanID,
            generation: plan.generation, context: read))
        #expect(saved.value.phase == .preparing)
        #expect(try read.fetchCount(FetchDescriptor<SharedMediaOrdinarySubmissionRecord>()) == 0)
        #expect(try read.fetchCount(FetchDescriptor<OfflineQueuedScan>()) == 0)
        let preparedRows = try store.rows().filter { $0.roleRaw == "prepared_image" }
        #expect(preparedRows.count == (partial ? 1 : 2))
        #expect(preparedRows.allSatisfy { $0.phaseRaw == "ready" })
        let retainedIDs = preparedRows.map(\.id)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
        var cold = try await store.open()
        try await cold.resumeAppCaptureRoot()
        var reopened = try await CaptureInitialDraftSession.reopen(saved, requireCurrent: {}, resolveOwner: { cold })
        #expect(reopened.frozenPlan == plan)
        if partial {
            await #expect(throws: (any Error).self) { _ = try await reopened.accept(context: input) }
            let after = ModelContext(store.container); after.autosaveEnabled = false
            #expect(try after.fetchCount(FetchDescriptor<SharedMediaOrdinarySubmissionRecord>()) == 0)
            #expect(try after.fetchCount(FetchDescriptor<OfflineQueuedScan>()) == 0)
        } else {
            let accepted = try await reopened.accept(context: input)
            #expect(try await reopened.accept(context: input) == accepted)
            let after = ModelContext(store.container); after.autosaveEnabled = false
            #expect(try after.fetchCount(FetchDescriptor<OfflineQueuedScan>()) == 1)
        }
        let afterIDs = try store.rows().filter { $0.roleRaw == "prepared_image" }.map(\.id)
        #expect(Set(afterIDs) == Set(retainedIDs))
        if partial {
            for boundary in SharedMediaCaptureSourceDiscardBoundary.allCases {
                try cold.configureCaptureSourceDiscardForTesting { point in
                    if point == boundary { throw SharedMediaStorageFailure.unavailable }
                }
                await #expect(throws: (any Error).self) { try await reopened.abortPreparation() }
                let read = ModelContext(store.container); read.autosaveEnabled = false
                let held = try #require(try SharedMediaCaptureDraftJournalReceipt.matching(scanID: plan.scanID,
                    generation: plan.generation, context: read))
                #expect(held.value.phase == .abortingPreparation)
                #expect(held.value.items == saved.value.items && held.value.sources == saved.value.sources)
                #expect(try read.fetchCount(FetchDescriptor<SharedMediaOrdinarySubmissionRecord>()) == 0)
                #expect(await cold.invalidateAndAwaitForAccountTransition())
                cold = try await store.open()
                try await cold.resumeAppCaptureRoot()
                reopened = try await CaptureInitialDraftSession.reopen(held, requireCurrent: {}, resolveOwner: { cold })
                await #expect(throws: (any Error).self) { _ = try await reopened.accept(context: input) }
                await #expect(throws: (any Error).self) { _ = try await reopened.prepare(items: items) }
                let source = try #require(reopened.sources.first)
                await #expect(throws: (any Error).self) { _ = try await reopened.read(source.input) }
            }
            try await reopened.abortPreparation()
            #expect(reopened.journal?.value.phase == .editing)
            #expect(reopened.journal?.value.items == saved.value.items)
            #expect(reopened.frozenPlan == nil)
            let retired = try store.rows().filter { $0.roleRaw == "prepared_image" }
            #expect(retired.allSatisfy { $0.phaseRaw == "released" })
            for row in retired {
                let artifact = try SharedMediaCaptureArtifactLedger.auditReceipt(row)
                #expect(artifact.retirement?.version == 2)
                #expect(artifact.retirement?.releasedRevision != nil)
            }
            for source in reopened.sources { #expect(try await reopened.read(source.input) == bytes) }
            let next = try await reopened.prepare(items: items)
            #expect(next.scanID == plan.scanID && next.generation == plan.generation)
            #expect(Set(next.uploads.filter { $0.role == .preparedImage }.map(\.artifact.mediaID))
                .isDisjoint(with: Set(plan.uploads.filter { $0.role == .preparedImage }.map(\.artifact.mediaID))))
            let nextContext = try SharedMediaCaptureSubmissionContextTests.context(next)
            let accepted = try await reopened.accept(context: nextContext)
            #expect(try await reopened.accept(context: nextContext) == accepted)
            let after = ModelContext(store.container); after.autosaveEnabled = false
            #expect(try after.fetchCount(FetchDescriptor<OfflineQueuedScan>()) == 1)
        }
        #expect(await cold.invalidateAndAwaitForAccountTransition())
    }

    @Test func ambiguousPartialHasOnlyAnAbortRecoveryRouteAndFinalCommitReplays() async throws {
        let store = try await SharedMediaCaptureArtifactWriterTests.Store(), owner = try await store.open()
        let session = CaptureInitialDraftSession(identity: .init(ownerID: store.base.ownerID,
            scanID: store.input.scanID, generation: store.input.submissionGeneration), requireCurrent: {}, resolveOwner: { owner })
        let recipe = SharedMediaNativePreparationRecipe(format: .selectedStillImage, isPro: false,
            cropDisplaySize: 100, quarterTurns: 0, scale: 1, offsetX: 0, offsetY: 0,
            sourceSelection: .init(x: 0.2, y: 0.2, width: 0.6, height: 0.6, source: .userSelection))
        let source = try await session.retain(itemID: UUID(), bytes: image(), role: .sourceImage,
            contentType: "image/jpeg", context: .init(origin: .imported, cameraVerticalCenter: nil), review: .photo(recipe))
        let plan = try await session.prepare(items: [.photo(source, recipe)])
        try owner.configureCaptureArtifactWritingForTesting { point in
            if point == .afterPartialCreation { throw SharedMediaStorageFailure.unavailable }
        }
        await #expect(throws: (any Error).self) {
            _ = try await session.accept(context: SharedMediaCaptureSubmissionContextTests.context(plan))
        }
        let pendingRead = ModelContext(store.container); pendingRead.autosaveEnabled = false
        let pending = try #require(try SharedMediaCaptureDraftJournalReceipt.matching(scanID: plan.scanID,
            generation: plan.generation, context: pendingRead))
        #expect(await owner.invalidateAndAwaitForAccountTransition())
        let cold = try await store.open()
        await #expect(throws: (any Error).self) { _ = try await cold.captureDraftJournalPage() }
        await #expect(throws: (any Error).self) { _ = try await cold.readAppCaptureSource(source) }
        let handles = try await cold.capturePreparationAbortRecovery()
        let handle = try #require(handles.first)
        #expect(handles.count == 1 && handle.scanID == plan.scanID && handle.generation == plan.generation)
        let recovered = try await CaptureInitialDraftSession.reopen(pending, requireCurrent: {}, resolveOwner: { cold })
        #expect(recovered.needsPreparationAbort && recovered.sources.isEmpty)
        await #expect(throws: (any Error).self) { try recovered.freeze(plan) }
        var saves = 0
        try cold.configureCaptureDraftJournalForTesting { point in
            if point == .afterSave { saves += 1 }
            if saves == 2 && (point == .afterSave || point == .beforeReadback) { throw SharedMediaStorageFailure.unavailable }
        }
        await #expect(throws: (any Error).self) { try await recovered.abortPreparation() }
        let read = ModelContext(store.container); read.autosaveEnabled = false
        let committed = try #require(try SharedMediaCaptureDraftJournalReceipt.matching(scanID: plan.scanID,
            generation: plan.generation, context: read))
        #expect(committed.value.phase == .editing)
        #expect(committed.value.abortedPreparations?.count == 1)
        try cold.configureCaptureDraftJournalForTesting(nil)
        try await recovered.abortPreparation()
        #expect(!recovered.needsPreparationAbort && recovered.journal == committed)
        #expect(recovered.sources.map(\.input) == [source])
        #expect(try await cold.abortAppCapturePreparation(handle) == committed)
        #expect(try await cold.readAppCaptureSource(source) == image())
        #expect(try read.fetchCount(FetchDescriptor<SharedMediaOrdinarySubmissionRecord>()) == 0)
        #expect(try read.fetchCount(FetchDescriptor<OfflineQueuedScan>()) == 0)
        var forged = committed.value
        let proof = try #require(forged.abortedPreparations?.first)
        let member = try #require(proof.members.first)
        forged.abortedPreparations = [.init(attemptSHA256: proof.attemptSHA256, planSHA256: proof.planSHA256,
            members: [.init(artifactID: member.artifactID, mediaID: member.mediaID, requestSHA256: String(repeating: "f", count: 64))])]
        let mutation = ModelContext(store.container); mutation.autosaveEnabled = false
        let row = try #require(try mutation.fetch(FetchDescriptor<SharedMediaCaptureDraftJournalRecord>()).first)
        row.bodyData = try forged.encoded(); row.bodySHA256 = SharedMediaAcquisitionEncoding.digest(row.bodyData)
        try mutation.save()
        await #expect(throws: (any Error).self) { _ = try await cold.captureDraftJournalPage() }
        #expect(await cold.invalidateAndAwaitForAccountTransition())
    }

    @Test func changedTimestampsDoNotBlockAnAbandonedPreparation() async throws {
        let store = try await SharedMediaCaptureArtifactWriterTests.Store(), owner = try await store.open()
        let session = CaptureInitialDraftSession(identity: .init(ownerID: store.base.ownerID,
            scanID: store.input.scanID, generation: store.input.submissionGeneration), requireCurrent: {}, resolveOwner: { owner })
        let bytes = try image()
        let recipe = SharedMediaNativePreparationRecipe(format: .selectedStillImage, isPro: false,
            cropDisplaySize: 100, quarterTurns: 0, scale: 1, offsetX: 0, offsetY: 0,
            sourceSelection: .init(x: 0.2, y: 0.2, width: 0.6, height: 0.6, source: .userSelection))
        let source = try await session.retain(itemID: UUID(), bytes: bytes, role: .sourceImage,
            contentType: "image/jpeg", context: .init(origin: .imported, cameraVerticalCenter: nil), review: .photo(recipe))
        let plan = try await session.prepare(items: [.photo(source, recipe)])
        try owner.configureCaptureArtifactWritingForTesting { point in
            if point == .afterReadySave { throw SharedMediaStorageFailure.unavailable }
        }
        await #expect(throws: (any Error).self) {
            _ = try await session.accept(context: SharedMediaCaptureSubmissionContextTests.context(plan))
        }
        let read = ModelContext(store.container); read.autosaveEnabled = false
        let saved = try #require(try SharedMediaCaptureDraftJournalReceipt.matching(scanID: plan.scanID,
            generation: plan.generation, context: read))
        #expect(try store.rows().filter { $0.roleRaw == "prepared_image" }.map(\.phaseRaw) == ["ready"])
        #expect(await owner.invalidateAndAwaitForAccountTransition())
        for name in try FileManager.default.contentsOfDirectory(atPath: store.directory.path) {
            try FileManager.default.setAttributes([.modificationDate: Date(timeIntervalSince1970: 1_700_000_000)],
                ofItemAtPath: store.directory.appendingPathComponent(name).path)
        }
        let cold = try await store.open()
        try await cold.resumeAppCaptureRoot()
        let reopened = try await CaptureInitialDraftSession.reopen(saved, requireCurrent: {}, resolveOwner: { cold })
        try await reopened.abortPreparation()
        #expect(reopened.journal?.value.phase == .editing)
        #expect(try store.rows().filter { $0.roleRaw == "prepared_image" }.map(\.phaseRaw) == ["released"])
        #expect(try await reopened.read(source) == bytes)
        #expect(await cold.invalidateAndAwaitForAccountTransition())
    }

    private func image() throws -> Data {
        let format = UIGraphicsImageRendererFormat(); format.scale = 1
        return try #require(UIGraphicsImageRenderer(size: .init(width: 80, height: 80), format: format).image { context in
            UIColor.green.setFill(); context.fill(.init(x: 0, y: 0, width: 80, height: 80))
        }.jpegData(compressionQuality: 0.9))
    }
}

@Suite("Requested Identify recovery", .serialized, .sharedProcessState(.offlineQueueManager))
@MainActor
struct CaptureRequestedIdentificationTests {
    enum Interruption: CaseIterable, Sendable {
        case beforeRender, partialFile, cancelPartial, lostSaveReply, missingOutput, twoRequests
        var artifactFault: SharedMediaCaptureArtifactWriteBoundary? {
            switch self {
            case .beforeRender, .lostSaveReply: return nil
            case .missingOutput: return .beforeReservationSave
            case .partialFile, .cancelPartial, .twoRequests: return .afterPartialCreation
            }
        }
    }

    @Test(arguments: [false, true])
    func failedIdentifyReleasesOnlyItsOwnCreditWhenTheDraftCanBeRead(readUnavailable: Bool) async throws {
        let h = try SharedMediaNativeAppAdmissionTests.Fixture(), owner = try await h.open()
        let entitlements = EntitlementManager.shared
        entitlements.resetForTesting(userID: h.ownerID)
        defer { entitlements.resetForTesting() }
        let snapshot = try JSONDecoder().decode(EntitlementSnapshotDTO.self, from: Data(
            #"{"current_plan":"pro_complimentary","current_tier":"pro","is_paid":false,"scans_remaining":1,"scans_available_to_start":1,"in_flight_count":0,"entitlement_version":2}"#.utf8))
        try #require(entitlements.apply(snapshot, for: h.ownerID))
        var available = true
        let access = CaptureInitialDraftAccess(ownerID: h.ownerID, requireCurrent: {
            guard available else { throw SharedMediaStorageFailure.unavailable }
        }, resolveOwner: { _ in owner })
        let session = try access.fresh(), item = UUID()
        let recipe = SharedMediaNativePreparationRecipe(format: .stillImage, isPro: false,
            cropDisplaySize: 1, quarterTurns: 0, scale: 1, offsetX: 0, offsetY: 0)
        _ = try await session.retain(itemID: item, bytes: PhotoPreparationTestHarness.image(), role: .sourceImage,
            contentType: "image/png", context: .init(origin: .imported, cameraVerticalCenter: nil,
                facts: .init(addedAt: Date(), context: nil)), review: .photo(recipe))
        let before = try #require(session.journal)
        let claim = try #require(entitlements.claimFunding(scanId: session.identity.scanID.uuidString, flashFallbackEligible: false))
        try #require(claim.source == .complimentaryPro && entitlements.locallyAvailableComplimentaryCredits == 0)
        try owner.configureCaptureDraftJournalForTesting { point in
            if point == .beforeSave {
                available = !readUnavailable
                throw SharedMediaStorageFailure.unavailable
            }
        }
        await #expect(throws: (any Error).self) {
            try await session.updateReview(items: before.value.items, identifyIntent: .init(funding: claim, preferredGoal: nil))
        }
        #expect((session.requestedReceipt != nil) == readUnavailable)
        #expect(entitlements.locallyAvailableComplimentaryCredits == (readUnavailable ? 0 : 1))
        available = true
        try owner.configureCaptureDraftJournalForTesting(nil)
        let discard = try await access.sessionForDiscard(session)
        try await discard.discard(itemID: item)
        #expect(discard.journal?.value.phase == .released && session.requestedReceipt == nil)
        #expect(entitlements.locallyAvailableComplimentaryCredits == 1)
        #expect(try ModelContext(h.container).fetchCount(FetchDescriptor<OfflineQueuedScan>()) == 0)
        try #require(await h.shutdown())
    }

    @Test(arguments: Interruption.allCases)
    func originalIdentifyFinishesAfterColdOpen(interruption: Interruption) async throws {
        let h = try SharedMediaNativeAppAdmissionTests.Fixture(), owner = try await h.open()
        func fresh(generation: String) throws -> CaptureInitialDraftSession {
            let id = try #require(UUID(uuidString: generation))
            return .init(identity: .init(ownerID: h.ownerID, scanID: UUID(), generation: id),
                requireCurrent: {}, resolveOwner: { owner })
        }
        // Discover the sibling first so its blocked attempt must retry after the
        // interrupted draft clears its partial. Both sort orders agree on these keys.
        let sibling = try fresh(generation: "aaaaaaaa-0000-4000-8000-000000000001")
        let selected = try fresh(generation: "bbbbbbbb-0000-4000-8000-000000000002")
        let bytes = PhotoPreparationTestHarness.image(), timestamp = Date(timeIntervalSince1970: 1700000000)
        let recipe = SharedMediaNativePreparationRecipe(format: .selectedStillImage, isPro: false,
            cropDisplaySize: 100, quarterTurns: 0, scale: 1, offsetX: 0, offsetY: 0,
            sourceSelection: .init(x: 0.2, y: 0.2, width: 0.6, height: 0.6, source: .userSelection))
        let facts = SharedMediaCaptureSourceFacts(addedAt: timestamp, context: nil)
        for session in [sibling, selected] {
            _ = try await session.retain(itemID: UUID(), bytes: bytes, role: .sourceImage, contentType: "image/png",
                context: .init(origin: .imported, cameraVerticalCenter: nil, facts: facts), review: .photo(recipe))
        }
        let siblingReceipt = try #require(sibling.journal), start = try #require(selected.journal)
        let goal = FieldTripPreferredGoal(userFieldTripId: UUID().uuidString, itemId: UUID().uuidString)
        let intent = SharedMediaCaptureDraftJournal.IdentifyIntent(funding: .init(accountId: h.ownerID,
            scanId: selected.identity.scanID.uuidString, source: .paidPro, createdAt: timestamp), preferredGoal: goal)
        let items = start.value.items + [.description(id: UUID(), text: "Synthetic observation")]
        if interruption == .twoRequests {
            let funding = ScanFundingReservation(accountId: h.ownerID, scanId: sibling.identity.scanID.uuidString,
                source: .paidPro, createdAt: timestamp)
            try await sibling.updateReview(items: siblingReceipt.value.items, identifyIntent: .init(funding: funding, preferredGoal: nil))
        }
        if interruption == .lostSaveReply {
            try owner.configureCaptureDraftJournalForTesting { point in
                if point == .beforeReadback { throw SharedMediaStorageFailure.unavailable }
            }
        }
        try await selected.updateReview(items: items, identifyIntent: intent)
        #expect(selected.requestedReceipt?.value.identifyIntent == intent)
        if interruption == .lostSaveReply { try owner.configureCaptureDraftJournalForTesting { _ in } }
        let requested = try #require(selected.journal)
        if let fault = interruption.artifactFault {
            var interrupted = false
            try owner.configureCaptureArtifactWritingForTesting { point in
                if point == fault { interrupted = true; throw SharedMediaStorageFailure.unavailable }
            }
            await #expect(throws: (any Error).self) { _ = try await CaptureRequestedIdentification.finish(selected, expected: requested) }
            try #require(interrupted)
        }
        try #require(await h.shutdown())
        let cold = AppDIContainer.preview.nativeMediaLifecycle
        try cold.configureNativeMediaForTesting(container: h.container, admission: h.admission)
        let candidates = try SharedMediaCaptureDraftJournalReceipt.requested(container: h.container, ownerID: h.ownerID)
        let expectedCount = interruption == .twoRequests ? 2 : 1
        let expectedGenerations = interruption == .twoRequests
            ? [sibling.identity.generation, selected.identity.generation] : [selected.identity.generation]
        try #require(candidates.map { $0.value.generation } == expectedGenerations)
        let saved = try #require(candidates.first {
            $0.value.scanID == selected.identity.scanID && $0.value.generation == selected.identity.generation
        })
        #expect(try SharedMediaCaptureDraftJournalReceipt.requested(container: h.container, ownerID: UUID()).isEmpty)
        func resolve(_ savedObservation: Bool) async throws -> SharedMediaNativeOriginalOwner {
            let value = try await cold.nativeMediaOwnerForTesting(account: h.account(), support: h.support, install: { _ in }, savedObservation: true)
            guard value.permitsCaptureDraftAccess(forSavedObservation: savedObservation) else { throw SharedMediaStorageFailure.closed }
            return value
        }
        if interruption == .cancelPartial {
            let held = try await resolve(true)
            let cancelled = try await held.cancelRequestedIdentification(saved)
            #expect(cancelled.value.identifyIntent == nil && cancelled.value.phase == .abortingPreparation)
            try #require(await cold.nativeMediaLifetime?.shutdown() == true)
            let next = AppDIContainer.preview.nativeMediaLifecycle
            try next.configureNativeMediaForTesting(container: h.container, admission: h.admission)
            let access = CaptureInitialDraftAccess(ownerID: h.ownerID, requireCurrent: {}) { selection in
                let owner = try await next.nativeMediaOwnerForTesting(account: h.account(), support: h.support, install: { _ in }, savedObservation: true)
                guard owner.permitsCaptureDraftAccess(forSavedObservation: selection) else { throw SharedMediaStorageFailure.closed }
                return owner
            }
            let recovered = try await access.resume(.init(receipt: cancelled))
            #expect(recovered.journal?.value.items == items && recovered.journal?.value.identifyIntent == nil)
            #expect(try SharedMediaCaptureDraftJournalReceipt.requested(container: h.container, ownerID: h.ownerID).isEmpty)
            #expect(try ModelContext(h.container).fetchCount(FetchDescriptor<OfflineQueuedScan>()) == 0)
            try #require(await next.nativeMediaLifetime?.shutdown() == true)
            return
        }
        let queue = h.di.offlineQueueManager, current = { @MainActor (allowed: Bool) throws in
            guard allowed else { throw SharedMediaStorageFailure.closed }
        }
        let previousWake = queue.captureExecutionRecovery, online = queue.isOnline
        defer { queue.captureExecutionRecovery = previousWake; queue.isOnline = online }
        queue.isOnline = false
        var wakes = 0, resumes = 0, allowed = false
        queue.captureExecutionRecovery = { wakes += 1 }
        func drain() async {
            await CaptureRequestedIdentification.drain(container: h.container, ownerID: h.ownerID, queue: queue,
                requireCurrent: { try current(allowed) }) { candidate in
                    resumes += 1
                    try await CaptureRequestedIdentification.resume(candidate, requireCurrent: { try current(allowed) }, resolveOwner: resolve)
                }
        }
        await drain()
        #expect(wakes == 0 && resumes == 0)
        allowed = true
        await drain()
        let expectedAttempts = interruption == .twoRequests ? 3 : 1
        #expect(wakes == expectedAttempts && resumes == expectedAttempts)
        let read = ModelContext(h.container)
        let final = try #require(try SharedMediaCaptureDraftJournalReceipt.matching(scanID: saved.value.scanID,
            generation: saved.value.generation, context: read))
        #expect(final.value.phase == .accepted && final.value.identifyIntent == nil && final.value.recordVersion == 1)
        #expect(final.value.items == items && final.value.sources == start.value.sources)
        #expect(final.value.frozenContext?.preferredGoal == goal && final.value.frozenContext?.timestamp == timestamp)
        #expect(final.value.frozenContext?.initialFieldNotes == "Synthetic observation")
        #expect((final.value.abortedPreparations?.count ?? 0) == (interruption.artifactFault == nil ? 0 : 1))
        let plan = try CaptureInitialEvidencePlan(ownerID: h.ownerID, data: #require(final.value.frozenObservation).bytes)
        #expect(try final.value.frozenContext?.metadata(plan: plan).funding == intent.funding)
        #expect(try read.fetchCount(FetchDescriptor<OfflineQueuedScan>()) == expectedCount)
        await drain()
        #expect(resumes == expectedAttempts)
        #expect(try SharedMediaCaptureDraftJournalReceipt.requested(container: h.container, ownerID: h.ownerID).isEmpty)
        let other = try #require(try SharedMediaCaptureDraftJournalReceipt.matching(scanID: sibling.identity.scanID,
            generation: sibling.identity.generation, context: read))
        if interruption == .twoRequests {
            #expect(other.value.phase == .accepted && other.value.sources == siblingReceipt.value.sources)
        } else { #expect(other == siblingReceipt) }
        try #require(await cold.nativeMediaLifetime?.shutdown() == true)
    }
}
