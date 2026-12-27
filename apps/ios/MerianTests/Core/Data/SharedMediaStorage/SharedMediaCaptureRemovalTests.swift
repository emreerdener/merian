import Foundation
@testable import Merian
import SwiftData
import Testing

@MainActor
@Suite("Accepted Capture removal", .serialized, .sharedProcessState(.offlineQueueManager))
struct SharedMediaCaptureRemovalTests {
    typealias Store = SharedMediaCaptureArtifactWriterTests.Store
    let fixture = SharedMediaCaptureResultWriterTests()

    private func names(_ store: Store) throws -> [String] {
        try FileManager.default.contentsOfDirectory(atPath: store.directory.path)
    }

    private func expectRemoved(_ store: Store, plan: CaptureInitialEvidencePlan) throws {
        let context = ModelContext(store.container); context.autosaveEnabled = false
        #expect(try context.fetchCount(FetchDescriptor<OfflineQueuedScan>()) == 0)
        #expect(try context.fetchCount(FetchDescriptor<SharedMediaOrdinarySubmissionRecord>()) == 0)
        #expect(try context.fetchCount(FetchDescriptor<SharedMediaOrdinaryArtifactRecord>()) == 0)
        #expect(try context.fetchCount(FetchDescriptor<SharedMediaCaptureDraftJournalRecord>()) == 0)
        let id = OfflineQueueManager.scanIngestionJobId(scanId: plan.scanID.uuidString.lowercased())
        let job = try #require(try context.fetchOfflineJob(id: id))
        #expect(job.status == .cancelled)
        #expect(OfflineScanJobMetadataContract.funding(in: job.metadataJSON)?.scanId == plan.scanID.uuidString.lowercased())
        #expect(SharedMediaLegacyQueueAccess.permitsFresh(store.container, scanID: plan.scanID.uuidString.lowercased()))
    }

    @Test(arguments: SharedMediaCaptureReservationBoundary.allCases)
    func interruptedRemovalEitherKeepsTheScanOrFinishesOnNextOpen(_ point: SharedMediaCaptureReservationBoundary) async throws {
        let store = try await Store(), owner = try await store.open()
        let plan = try await fixture.prepare(store, owner: owner)
        #expect(try names(store).count == 2)
        try owner.configureCaptureSubmissionWritingForTesting { if $0 == point { throw SharedMediaStorageFailure.unavailable } }
        await #expect(throws: (any Error).self) { try await owner.removeAppCapture(scanID: plan.scanID) }
        #expect(try names(store).count == 2)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
        let cold = try await store.open(); try await cold.resumeAppCaptureRoot()
        if point == .beforeSave {
            #expect(try await cold.captureExecutionRecoveryPage().candidates.map(\.scanID) == [plan.scanID])
            try await cold.removeAppCapture(scanID: plan.scanID)
        }
        #expect(try names(store).isEmpty)
        try expectRemoved(store, plan: plan)
        // The next scan must be accepted normally after the last one is removed.
        let next = try await fixture.prepare(store, owner: cold, scanID: UUID(), generation: UUID())
        #expect(try await cold.captureExecutionRecoveryPage().candidates.map(\.scanID) == [next.scanID])
        #expect(await cold.invalidateAndAwaitForAccountTransition())
    }

    @Test func removingAStuckScanLeavesAnotherUntouched() async throws {
        let store = try await Store(), owner = try await store.open()
        let stuck = try await fixture.prepare(store, owner: owner)
        let kept = try await fixture.prepare(store, owner: owner, scanID: UUID(), generation: UUID())
        let page = try await owner.captureExecutionRecoveryPage()
        let candidate = try #require(page.candidates.first { $0.scanID == stuck.scanID })
        let claim = try await owner.beginAppCaptureExecution(candidate, now: Date())
        _ = try await owner.reserveAppCaptureDispatch(claim)
        try await owner.removeAppCapture(scanID: stuck.scanID)
        #expect(try names(store).count == 2)
        #expect(try await owner.captureExecutionRecoveryPage().candidates.map(\.scanID) == [kept.scanID])
        await #expect(throws: (any Error).self) { try await owner.removeAppCapture(scanID: stuck.scanID) }
        #expect(await owner.invalidateAndAwaitForAccountTransition())
    }

    @Test func finishedScanKeepsItsOwnMediaAndRefusesRemoval() async throws {
        let store = try await Store(), owner = try await store.open()
        let plan = try await fixture.prepare(store, owner: owner)
        try await fixture.stage(plan, owner: owner)
        let account = InferenceCompletionAccountScope(ownerID: plan.ownerID, isCurrent: { true }, release: {})
        defer { account.finish() }
        _ = try await owner.completeAppCaptureSubmission(scanID: plan.scanID, submissionGeneration: plan.generation,
            attemptGeneration: plan.generation, resultData: fixture.response(plan), account: account)
        let context = ModelContext(store.container); context.autosaveEnabled = false
        let record = try #require(try context.fetch(FetchDescriptor<LocalScanRecord>()).first)
        let media = record.capturedMediaSnapshot
        let urls = media.audioReferences.compactMap(\.resolvedURL)
        defer { urls.forEach { try? FileManager.default.removeItem(at: $0) } }
        #expect(urls.count == 2 && media.items.count == 3)
        #expect(try urls.allSatisfy { try Data(contentsOf: $0) == store.bytes })
        await #expect(throws: (any Error).self) { try await owner.removeAppCapture(scanID: plan.scanID) }
        await #expect(throws: (any Error).self) { try await owner.retryAppCapture(scanID: plan.scanID) }
        #expect(try context.fetchCount(FetchDescriptor<LocalScanRecord>()) == 1)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
    }
}
