import Foundation
@testable import Merian
import SwiftData
import Testing

@Suite("Capture artifact durable writer", .serialized)
@MainActor
struct SharedMediaCaptureArtifactWriterTests {
    @MainActor
    struct Store {
        let base: SharedMediaNativeAppBootstrapTests.Store
        let container: ModelContainer, startup: NativeReleaseStartupAdmission
        let input: SharedMediaCaptureArtifactInput
        let bytes: Data
        var directory: URL {
            base.parent.appendingPathComponent(SharedMediaCaptureRootJournal.rootName)
                .appendingPathComponent(SharedMediaCaptureRootJournal.childName)
        }
        init(byteCount: Int = 96) async throws {
            bytes = Data(repeating: 12, count: byteCount)
            let base = try SharedMediaNativeAppBootstrapTests.Store(startupEligible: true)
            self.base = base
            let first = try base.owner()
            _ = try await base.open(first)
            #expect(await first.invalidateAndAwaitForAccountTransition())
            (container, startup) = try base.startup()
            input = .init(id: UUID(), scanID: UUID(), submissionGeneration: UUID(), mediaID: UUID(),
                planSHA256: String(repeating: "b", count: 64), itemIndex: 0, role: .sourceAudio,
                frameIndex: nil, contentType: "audio/wav", byteCount: Int64(byteCount), sha256: SharedMediaAcquisitionEncoding.digest(bytes))
        }
        func open(trace: SharedMediaNativeDebugHooks.InspectionTrace? = nil) async throws -> SharedMediaNativeOriginalOwner {
            let discovery = try SharedMediaNativeBootstrapDiscovery.qualification(container: container,
                startup: startup, parent: base.parent, ownerID: base.ownerID)
            let owner = try base.dispatchOwner()
            if let trace { try owner.configureAppOpeningForTesting(trace: trace) }
            _ = try await owner.openApp(container: container, discovery: discovery)
            return owner
        }
        func rows() throws -> [SharedMediaOrdinaryArtifactRecord] {
            let context = ModelContext(container); context.autosaveEnabled = false
            return try context.fetch(FetchDescriptor<SharedMediaOrdinaryArtifactRecord>())
        }
    }

    @Test func heldWriterRevalidatesWithoutResyncingPublishedControls() async throws {
        let store = try await Store()
        let trace = SharedMediaNativeDebugHooks.InspectionTrace { _ in }
        let owner = try await store.open(trace: trace)
        func controlSyncs() -> Int64 {
            trace.componentSummaries.filter { $0.component == .controlParentSync || $0.component == .controlFileSync }
                .reduce(0) { $0 + $1.calls }
        }
        let afterOpen = controlSyncs()
        #expect(afterOpen > 0)
        var beforeReservation: Int64?, afterWrite: Int64?
        try owner.configureCaptureArtifactWritingForTesting { point in
            if point == .beforeReservationSave { beforeReservation = controlSyncs() }
            if point == .afterReadySave { afterWrite = controlSyncs() }
        }

        let artifact = try await owner.materializeAppCaptureArtifact(store.input, bytes: store.bytes)
        #expect(artifact.phase == .ready)
        #expect(try #require(beforeReservation) > afterOpen)
        #expect(try #require(afterWrite) == beforeReservation)
        #expect(try Data(contentsOf: store.directory.appendingPathComponent(artifact.request.finalName)) == store.bytes)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
    }

    /// Full root checks bracket each audit. Retaining more captures must add
    /// only held-root row checks, or every capture slows the next one.
    @Test func fullRootChecksDoNotGrowWithRetainedCaptures() async throws {
        let store = try await Store()
        let trace = SharedMediaNativeDebugHooks.InspectionTrace { _ in }
        let owner = try await store.open(trace: trace)
        func fullChecks() -> Int64 {
            trace.componentSummaries.first { $0.component == .roots }?.calls ?? 0
        }
        func replay() async throws -> Int64 {
            let before = fullChecks()
            _ = try await owner.materializeAppCaptureArtifact(store.input, bytes: store.bytes)
            return fullChecks() - before
        }
        _ = try await owner.materializeAppCaptureArtifact(store.input, bytes: store.bytes)
        let single = try await replay()
        #expect(single > 0)
        for _ in 0..<3 {
            let other = SharedMediaCaptureArtifactInput(id: UUID(), scanID: UUID(), submissionGeneration: UUID(), mediaID: UUID(),
                planSHA256: store.input.planSHA256, itemIndex: 0, role: .sourceAudio, frameIndex: nil,
                contentType: "audio/wav", byteCount: store.input.byteCount, sha256: store.input.sha256)
            _ = try await owner.materializeAppCaptureArtifact(other, bytes: store.bytes)
        }
        #expect(try store.rows().count == 4)
        #expect(try await replay() == single)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
    }

    @Test func writesExactBytesAndReplaysAfterColdOpenWithoutNewOwnership() async throws {
        let store = try await Store(), owner = try await store.open(), controls = try store.base.controls()
        let first = try await owner.materializeAppCaptureArtifact(store.input, bytes: store.bytes)
        #expect(first.phase == .ready)
        #expect(first.stage?.phase == .complete)
        #expect(try Data(contentsOf: store.directory.appendingPathComponent(first.request.finalName)) == store.bytes)
        #expect(try await owner.materializeAppCaptureArtifact(store.input, bytes: store.bytes) == first)
        #expect(!owner.isReadyForAppDispatch)
        await #expect(throws: (any Error).self) { _ = try await owner.inspectApp() }
        #expect(await owner.invalidateAndAwaitForAccountTransition())
        let cold = try await store.open()
        #expect(try await cold.materializeAppCaptureArtifact(store.input, bytes: store.bytes) == first)
        #expect(try store.rows().count == 1)
        #expect(try store.base.controls() == controls)
        #expect(await cold.invalidateAndAwaitForAccountTransition())
    }

    @Test(arguments: SharedMediaCaptureArtifactWriteBoundary.allCases)
    func interruptionsRetainOwnershipAndOnlyRecordedInodesResume(_ boundary: SharedMediaCaptureArtifactWriteBoundary) async throws {
        let store = try await Store(), owner = try await store.open()
        var reached = false
        try owner.configureCaptureArtifactWritingForTesting { point in
            if point == boundary { reached = true; throw SharedMediaStorageFailure.unavailable }
        }
        await #expect(throws: (any Error).self) { _ = try await owner.materializeAppCaptureArtifact(store.input, bytes: store.bytes) }
        #expect(reached)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
        let cold = try await store.open()
        if boundary == .afterPartialCreation {
            // A crash before recording an inode cannot silently adopt it.
            await #expect(throws: (any Error).self) { _ = try await cold.materializeAppCaptureArtifact(store.input, bytes: store.bytes) }
            #expect(try store.rows().first?.phaseRaw == "reserved")
            let partial = store.directory.appendingPathComponent(store.input.id.uuidString.lowercased() + ".partial")
            #expect(try Data(contentsOf: partial).isEmpty)
        } else {
            let value = try await cold.materializeAppCaptureArtifact(store.input, bytes: store.bytes)
            #expect(value.phase == .ready)
            #expect(try store.rows().count == 1)
            #expect(try Data(contentsOf: store.directory.appendingPathComponent(value.request.finalName)) == store.bytes)
        }
        #expect(!cold.isReadyForAppDispatch)
        #expect(await cold.invalidateAndAwaitForAccountTransition())
    }

    @Test func wrongBytesAndUnequalReplayCannotReplaceSavedEvidence() async throws {
        let store = try await Store(), owner = try await store.open()
        await #expect(throws: (any Error).self) {
            _ = try await owner.materializeAppCaptureArtifact(store.input, bytes: Data(repeating: 13, count: 96))
        }
        #expect(try store.rows().isEmpty)
        let value = try await owner.materializeAppCaptureArtifact(store.input, bytes: store.bytes)
        let changed = SharedMediaCaptureArtifactInput(id: store.input.id, scanID: store.input.scanID,
            submissionGeneration: store.input.submissionGeneration, mediaID: store.input.mediaID,
            planSHA256: String(repeating: "c", count: 64), itemIndex: 0, role: .sourceAudio,
            frameIndex: nil, contentType: "audio/wav", byteCount: 96, sha256: store.input.sha256)
        await #expect(throws: (any Error).self) { _ = try await owner.materializeAppCaptureArtifact(changed, bytes: store.bytes) }
        #expect(try await owner.materializeAppCaptureArtifact(store.input, bytes: store.bytes) == value)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
    }

    @Test func driftBlocksFreshAdmissionAndReadyReplayWithoutCreatingAnArtifact() async throws {
        let store = try await Store(), owner = try await store.open()
        let saved = try await owner.materializeAppCaptureArtifact(store.input, bytes: store.bytes)
        let original = store.directory.appendingPathComponent(saved.request.finalName)
        let changed = Data(repeating: 99, count: store.bytes.count)
        try changed.write(to: original)

        let next = CaptureDraftSourceBindingTests().source(store)
        await #expect(throws: (any Error).self) {
            _ = try await owner.materializeAppCaptureSource(next, bytes: store.bytes)
        }
        await #expect(throws: (any Error).self) {
            _ = try await owner.materializeAppCaptureArtifact(store.input, bytes: store.bytes)
        }
        let rows = try store.rows()
        #expect(rows.count == 1)
        let row = try #require(rows.first)
        #expect(try SharedMediaCaptureArtifactLedger.receipt(row) == saved)
        #expect(try Data(contentsOf: original) == changed)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
    }

    @Test(arguments: [false, true])
    func cancellationAndAccountDrainJoinTheActualWriter(_ accountDrain: Bool) async throws {
        let store = try await Store(byteCount: 131_072), owner = try await store.open(), gate = Gate()
        try owner.configureCaptureArtifactWritingForTesting(pause: { _ in await gate.pause() })
        let write = Task { @MainActor in
            do {
                let result = try await owner.materializeAppCaptureArtifact(store.input, bytes: store.bytes)
                await gate.finish(); return result
            } catch { await gate.finish(); throw error }
        }
        guard await gate.entered() else { _ = try await write.value; Issue.record("Writer did not suspend"); return }
        let held = try #require(try store.rows().first)
        let initial = try SharedMediaCaptureArtifactLedger.receipt(held)
        #expect(initial.phase == .writing)
        let partial = store.directory.appendingPathComponent(initial.request.partialName)
        #expect(try Data(contentsOf: partial).count == 65_536)
        var drained = false
        let drain: Task<Bool, Never>?
        if accountDrain {
            drain = Task { @MainActor in
                let result = await owner.invalidateAndAwaitForAccountTransition(); drained = true; return result
            }
        } else { drain = nil; write.cancel() }
        await Task.yield()
        #expect(!drained)
        await gate.release()
        await #expect(throws: (any Error).self) { _ = try await write.value }
        if let drain { #expect(await drain.value) } else { #expect(await owner.invalidateAndAwaitForAccountTransition()) }
        let saved = try SharedMediaCaptureArtifactLedger.receipt(#require(try store.rows().first))
        #expect(saved.phase == .writing && saved.stage?.partialIdentity == initial.stage?.partialIdentity)
        #expect(try Data(contentsOf: partial).count == 65_536)
        let cold = try await store.open()
        let recovered = try await cold.materializeAppCaptureArtifact(store.input, bytes: store.bytes)
        #expect(recovered.phase == .ready && recovered.stage?.partialIdentity == initial.stage?.partialIdentity)
        #expect(try Data(contentsOf: store.directory.appendingPathComponent(recovered.request.finalName)) == store.bytes)
        #expect(await cold.invalidateAndAwaitForAccountTransition())
    }

    @Test func anotherMediaIDCannotDuplicateTheSamePlanRole() async throws {
        let store = try await Store(), owner = try await store.open()
        let first = try await owner.materializeAppCaptureArtifact(store.input, bytes: store.bytes)
        let duplicate = SharedMediaCaptureArtifactInput(id: UUID(), scanID: store.input.scanID,
            submissionGeneration: store.input.submissionGeneration, mediaID: UUID(), planSHA256: store.input.planSHA256,
            itemIndex: 0, role: .sourceAudio, frameIndex: nil, contentType: "audio/wav", byteCount: 96, sha256: store.input.sha256)
        await #expect(throws: (any Error).self) { _ = try await owner.materializeAppCaptureArtifact(duplicate, bytes: store.bytes) }
        #expect(try store.rows().count == 1)
        #expect(try await owner.materializeAppCaptureArtifact(store.input, bytes: store.bytes) == first)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
    }

    private actor Gate {
        var arrived = false, finished = false, released = false
        var arrival: CheckedContinuation<Bool, Never>?, waiting: CheckedContinuation<Void, Never>?
        func pause() async {
            guard !released else { return }
            arrived = true; arrival?.resume(returning: true); arrival = nil
            await withCheckedContinuation { waiting = $0 }
        }
        func entered() async -> Bool {
            if arrived { return true }; if finished { return false }
            return await withCheckedContinuation { arrival = $0 }
        }
        func finish() { finished = true; arrival?.resume(returning: arrived); arrival = nil }
        func release() { released = true; waiting?.resume(); waiting = nil }
    }
}
