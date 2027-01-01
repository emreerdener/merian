import Foundation
@testable import Merian
import SwiftData
import Testing

@MainActor
@Suite("Accepted Capture execution recovery", .serialized, .sharedProcessState(.offlineQueueManager))
struct SharedMediaCaptureExecutionRecoveryTests {
    typealias Store = SharedMediaCaptureArtifactWriterTests.Store
    let fixture = SharedMediaCaptureResultWriterTests()

    @Test(arguments: SharedMediaCaptureReservationBoundary.allCases)
    func uncertainClaimSaveRecoversWithoutChangingInferenceIdentity(_ boundary: SharedMediaCaptureReservationBoundary) async throws {
        let store = try await Store(), owner = try await store.open()
        let plan = try await fixture.prepare(store, owner: owner)
        let beforePage = try await owner.captureExecutionRecoveryPage()
        let pending = try #require(beforePage.candidates.first)
        #expect(pending.status == .pending && pending.attemptCount == 0)
        try owner.configureCaptureSubmissionWritingForTesting { if $0 == boundary { throw SharedMediaStorageFailure.unavailable } }
        await #expect(throws: (any Error).self) { try await owner.beginAppCaptureExecution(pending, now: Date()) }
        #expect(await owner.invalidateAndAwaitForAccountTransition())
        let cold = try await store.open(); try await cold.resumeAppCaptureRoot()
        let page = try await cold.captureExecutionRecoveryPage()
        let recovered = try #require(page.candidates.first)
        #expect(recovered.scanID == plan.scanID && recovered.generation == plan.generation)
        #expect(recovered.attemptCount == (boundary == .afterSave ? 1 : 0))
        let claim = try await cold.beginAppCaptureExecution(recovered, now: Date())
        #expect(claim.status == .running && claim.generation == plan.generation)
        let due = Date().addingTimeInterval(30)
        let waiting = try await cold.postponeAppCaptureExecution(claim, until: due)
        #expect(waiting.status == .waiting && waiting.due == due)
        await #expect(throws: (any Error).self) { try await cold.postponeAppCaptureExecution(claim, until: due) }
        let context = ModelContext(store.container); context.autosaveEnabled = false
        let job = try #require(try context.fetchOfflineJob(id: OfflineQueueManager.scanIngestionJobId(scanId: plan.scanID.uuidString.lowercased())))
        #expect(InferenceGenerationMetadataContract.matches(plan.generation, in: job.metadataJSON))
        #expect(try context.fetchCount(FetchDescriptor<OfflineQueuedScan>()) == 1)
        #expect(await cold.invalidateAndAwaitForAccountTransition())
    }

    @Test func exhaustedAttemptPausesAndQueueStateMustMatch() async throws {
        let store = try await Store(), owner = try await store.open()
        _ = try await fixture.prepare(store, owner: owner)
        let context = ModelContext(store.container); context.autosaveEnabled = false
        let job = try #require(try context.fetch(FetchDescriptor<OfflineJobRecord>()).first)
        let row = try #require(try context.fetch(FetchDescriptor<OfflineQueuedScan>()).first)
        job.attemptCount = OfflineQueueRetryPolicy.maximumAutomaticRetryAttempts
        row.queueAttemptCount = job.attemptCount
        try context.save()
        let page = try await owner.captureExecutionRecoveryPage(), pending = try #require(page.candidates.first)
        await #expect(throws: (any Error).self) { try await owner.beginAppCaptureExecution(pending, now: Date()) }
        let paused = try await owner.postponeAppCaptureExecution(pending, until: Date())
        #expect(paused.status == .needsAttention && paused.due == nil)
        let rest = try await owner.captureExecutionRecoveryPage()
        let resumeAt = job.updatedAt.addingTimeInterval(OfflineQueueRetryPolicy.pausedScanRetryInterval)
        #expect(rest.candidates.isEmpty && rest.paused == [.init(scanID: pending.scanID, resumeAt: resumeAt)])
        let resumed = try await owner.resumePausedAppCapture(scanID: pending.scanID, now: resumeAt)
        #expect(resumed.status == .pending && resumed.attemptCount == 0 && resumed.generation == pending.generation)
        let fresh = try await owner.captureExecutionRecoveryPage()
        #expect(fresh.candidates == [resumed] && fresh.paused.isEmpty)
        // An old scan that still cannot finish waits for the person instead.
        let later = ModelContext(store.container); later.autosaveEnabled = false
        let oldJob = try #require(try later.fetch(FetchDescriptor<OfflineJobRecord>()).first)
        let oldRow = try #require(try later.fetch(FetchDescriptor<OfflineQueuedScan>()).first)
        oldJob.status = .needsAttention; oldJob.lastErrorCode = SharedMediaCaptureExecutionRecovery.retryLimitCode
        oldRow.queueNeedsAttention = true; oldRow.queueLastErrorCode = oldJob.lastErrorCode
        oldJob.updatedAt = oldJob.createdAt.addingTimeInterval(OfflineQueueRetryPolicy.pausedScanRetryLifetime)
        oldRow.queueUpdatedAt = oldJob.updatedAt
        try later.save()
        let old = try await owner.captureExecutionRecoveryPage()
        #expect(old.candidates.isEmpty && old.paused.isEmpty)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
    }

    @Test func lostDispatchAcknowledgementIsRecoveryOnlyAfterColdOpen() async throws {
        let store = try await Store(), owner = try await store.open()
        let plan = try await fixture.prepare(store, owner: owner)
        let page = try await owner.captureExecutionRecoveryPage()
        let pending = try #require(page.candidates.first)
        let claim = try await owner.beginAppCaptureExecution(pending, now: Date())
        try owner.configureCaptureSubmissionWritingForTesting { if $0 == .afterSave { throw SharedMediaStorageFailure.unavailable } }
        await #expect(throws: (any Error).self) { try await owner.reserveAppCaptureDispatch(claim) }
        #expect(await owner.invalidateAndAwaitForAccountTransition())
        let cold = try await store.open(); try await cold.resumeAppCaptureRoot()
        let recoveredPage = try await cold.captureExecutionRecoveryPage()
        let recovered = try #require(recoveredPage.candidates.first)
        let intent = try #require(recovered.dispatch)
        #expect(intent.scanID == plan.scanID && intent.generation == plan.generation)
        let nextClaim = try await cold.beginAppCaptureExecution(recovered, now: Date())
        #expect(nextClaim.dispatch == intent)
        await #expect(throws: (any Error).self) { try await cold.reserveAppCaptureDispatch(nextClaim) }
        #expect(await cold.invalidateAndAwaitForAccountTransition())
    }

    @Test func repeatedEmptyRecoveryReopensTheSameDispatch() async throws {
        let store = try await Store(), owner = try await store.open()
        let plan = try await fixture.prepare(store, owner: owner)
        let pending = try #require(try await owner.captureExecutionRecoveryPage().candidates.first)
        var claim = try await owner.beginAppCaptureExecution(pending, now: Date())
        claim = try await owner.reserveAppCaptureDispatch(claim)
        let first = try #require(claim.dispatch)
        for _ in 0..<SharedMediaCaptureExecutionIntent.recoveryAttemptsBeforeResend {
            #expect(claim.dispatch == first)
            let waiting = try await owner.postponeAppCaptureExecution(claim, until: Date(timeIntervalSince1970: 1))
            claim = try await owner.beginAppCaptureExecution(waiting, now: Date())
        }
        #expect(claim.dispatch == first)
        let waiting = try await owner.postponeAppCaptureExecution(claim, until: Date(timeIntervalSince1970: 1))
        claim = try await owner.beginAppCaptureExecution(waiting, now: Date())
        #expect(claim.dispatch == nil && claim.scanID == plan.scanID && claim.generation == plan.generation)
        let again = try await owner.reserveAppCaptureDispatch(claim)
        #expect(again.dispatch?.generation == first.generation && again.dispatch?.id != first.id)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
    }

    @Test func personRetryRestartsAPausedScanUnderItsOwnIdentity() async throws {
        let store = try await Store(), owner = try await store.open()
        let plan = try await fixture.prepare(store, owner: owner)
        let pending = try #require(try await owner.captureExecutionRecoveryPage().candidates.first)
        let claim = try await owner.beginAppCaptureExecution(pending, now: Date())
        await #expect(throws: (any Error).self) { try await owner.retryAppCapture(scanID: plan.scanID) }
        try await owner.resumeAppCaptureRoot()
        let sent = try await owner.reserveAppCaptureDispatch(claim)
        _ = try await owner.postponeAppCaptureExecution(sent, until: Date())
        let context = ModelContext(store.container); context.autosaveEnabled = false
        let job = try #require(try context.fetch(FetchDescriptor<OfflineJobRecord>()).first)
        let row = try #require(try context.fetch(FetchDescriptor<OfflineQueuedScan>()).first)
        job.status = .needsAttention; job.nextRunAt = nil
        job.attemptCount = OfflineQueueRetryPolicy.maximumAutomaticRetryAttempts
        row.queueNeedsAttention = true; row.queueNextRetryAt = nil; row.queueAttemptCount = job.attemptCount
        try context.save()
        #expect(try await owner.captureExecutionRecoveryPage().candidates.isEmpty)
        let retried = try await owner.retryAppCapture(scanID: plan.scanID)
        #expect(retried.status == .pending && retried.attemptCount == 0 && retried.dispatch == nil && retried.due == nil)
        #expect(retried.scanID == plan.scanID && retried.generation == plan.generation)
        #expect(try await owner.captureExecutionRecoveryPage().candidates == [retried])
        #expect(await owner.invalidateAndAwaitForAccountTransition())
    }

    @Test func committedResultIsExcludedAndPartialResultCannotRedispatch() async throws {
        let store = try await Store(), owner = try await store.open()
        let plan = try await fixture.prepare(store, owner: owner)
        try await fixture.stage(plan, owner: owner)
        let account = InferenceCompletionAccountScope(ownerID: plan.ownerID, isCurrent: { true }, release: {})
        defer { account.finish() }
        _ = try await owner.completeAppCaptureSubmission(scanID: plan.scanID, submissionGeneration: plan.generation,
            attemptGeneration: plan.generation, resultData: fixture.response(plan), account: account)
        #expect(try await owner.captureExecutionRecoveryPage().candidates.isEmpty)
        let context = ModelContext(store.container); context.autosaveEnabled = false
        let job = try #require(try context.fetchOfflineJob(id: OfflineQueueManager.scanIngestionJobId(scanId: plan.scanID.uuidString.lowercased())))
        job.status = .pending
        job.metadataJSON = try SharedMediaCaptureSubmissionContextTests.context(plan).jobMetadataJSON
        try context.save()
        await #expect(throws: (any Error).self) { try await owner.captureExecutionRecoveryPage() }
        #expect(await owner.invalidateAndAwaitForAccountTransition())
    }

    /// An earlier build let cloud sync save a scan its capture had not finished.
    @Test func captureCloudSyncAlreadySavedCannotStopTheOthers() async throws {
        let store = try await Store(), owner = try await store.open()
        let locked = try await fixture.prepare(store, owner: owner)
        let other = try await fixture.prepare(store, owner: owner, scanID: UUID(), generation: UUID())
        #expect(try await Set(owner.captureExecutionRecoveryPage().candidates.map(\.scanID)) == [locked.scanID, other.scanID])
        let context = ModelContext(store.container); context.autosaveEnabled = false
        context.insert(LocalScanRecord(id: locked.scanID.uuidString.lowercased(), speciesId: "fixture",
            scientificName: "Fixture", commonName: "Fixture"))
        try context.save()
        let page = try await owner.captureExecutionRecoveryPage()
        #expect(page.candidates.map(\.scanID) == [other.scanID] && page.paused.isEmpty)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
    }
}
