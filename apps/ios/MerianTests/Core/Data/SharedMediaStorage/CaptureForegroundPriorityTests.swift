import Foundation
@testable import Merian
import os
import SwiftData
import Testing

@MainActor
@Suite("Foreground media during accepted Capture requests", .serialized, .sharedProcessState(.offlineQueueManager))
struct CaptureForegroundPriorityTests {
    typealias Store = SharedMediaCaptureArtifactWriterTests.Store
    typealias Session = CaptureInitialDraftSession

    /// Hold the actual URL protocol callback until foreground custody is proven.
    /// The timeout only releases a failed test so cancellation can join.
    private final class HeldReply: Sendable {
        private let entered = AsyncStream<Void>.makeStream()
        private let release = DispatchSemaphore(value: 0)
        private let maximumHold: Int
        private enum GateError: Error { case foregroundWorkDidNotReleaseReply }

        init(maximumHold: Int = 90) { self.maximumHold = maximumHold }
        private let attempts = OSAllocatedUnfairLock(initialState: 0)

        var calls: Int { attempts.withLock { $0 } }
        func waitForRequest() async -> Bool { await entered.stream.first(where: { _ in true }) != nil }
        func finished() { entered.continuation.finish() }
        func reply() { release.signal() }
        func beforeReply() throws {
            let first = attempts.withLock { $0 += 1; return $0 == 1 }
            if first {
                entered.continuation.yield(())
                entered.continuation.finish()
                guard release.wait(timeout: .now() + .seconds(maximumHold)) == .success else {
                    throw GateError.foregroundWorkDidNotReleaseReply
                }
            }
        }
    }

    private func newSession(_ owner: SharedMediaNativeOriginalOwner, account: UUID) -> Session {
        .init(identity: .init(ownerID: account, scanID: UUID(), generation: UUID()), requireCurrent: {}, resolveOwner: {
            if owner.requiresCaptureRecovery { try await owner.qualifyCaptureRootForAdmission(waitForDraftSlot: true) }
            guard owner.permitsCaptureDraftAccess(forSavedObservation: false) else { throw SharedMediaStorageFailure.closed }
            return owner
        })
    }

    private func verifyReopen(_ receipt: SharedMediaCaptureDraftJournalReceipt.Snapshot, bytes: [Data],
                              store: Store, owner: SharedMediaNativeOriginalOwner) async throws {
        try #require(await owner.invalidateAndAwaitForAccountTransition())
        let cold = try await store.open()
        let reopened = try await Session.reopen(receipt, requireCurrent: {}, resolveOwner: { cold })
        #expect(reopened.sources.count == bytes.count)
        for (source, original) in zip(reopened.sources, bytes) {
            #expect(try await reopened.read(source.input) == original)
        }
        #expect(await cold.invalidateAndAwaitForAccountTransition())
    }

    @Test(arguments: [false, true])
    func movieAndRecordingBecomeReadyWhileEarlierUploadWaits(unexplainedRevision: Bool) async throws {
        let media = try await VideoAudioFixture(channels: 2)
        defer { media.remove() }
        // Start the simulator's codecs before the held reply's clock is running.
        let warmUp = try await CaptureScanVideoMediaPreparer.$preparingFixtureVideo.withValue(true) {
            try await CaptureScanVideoMediaPreparer.prepare(.init(videoURL: media.videoURL,
                duration: 1, composingCenter: 0.5, isProActive: true))
        }
        try? FileManager.default.removeItem(at: warmUp.playback.fileURL)
        if let path = warmUp.audioFilePath { try? FileManager.default.removeItem(at: URL.documentsDirectory.appendingPathComponent(path)) }
        let video = try Data(contentsOf: media.videoURL)
        let audio = try #require(await CaptureScanVideoAudioExtractor.extract(videoURL: media.videoURL))
        let companion = try await audio.readOriginal(maximumBytes: 2_700_000)
        try await audio.discard()
        let recording = makeInferenceTestPCM16WAVData(sampleRate: 44_100, sampleAt: { _ in 47 })
        let store = try await Store(), owner = try await store.open()
        let fixture = SharedMediaCaptureResultWriterTests()
        let earlier = try await fixture.prepare(store, owner: owner)
        let gate = HeldReply()
        let upload = Task {
            defer { gate.finished() }
            try await fixture.stage(earlier, owner: owner, beforeReply: gate.beforeReply)
        }
        do {
            guard await gate.waitForRequest() else { try await upload.value; Issue.record("Earlier upload did not start"); return }
            let fresh = newSession(owner, account: earlier.ownerID)
            let item = UUID()
            _ = try await fresh.retain(itemID: UUID(), bytes: recording, role: .sourceAudio, contentType: "audio/wav",
                context: .init(origin: .microphone, cameraVerticalCenter: nil))
            if unexplainedRevision {
                let context = ModelContext(store.container); context.autosaveEnabled = false
                let inventory = try #require(try context.fetch(FetchDescriptor<SharedMediaInventoryRecord>()).first)
                inventory.revision += 1
                try context.save()
            }
            _ = try await fresh.retainSources([
                .init(itemID: item, bytes: video, role: .sourceVideo, contentType: "video/mp4",
                    context: .init(origin: .camera, cameraVerticalCenter: 0.5), review: .video(.init(duration: 1, isPro: true,
                        composingCenter: 0.5, scale: 1, offsetX: 0, offsetY: 0, displaySize: nil, quarterTurns: 0))),
                .init(itemID: item, bytes: companion, role: .sourceCompanionAudio, contentType: "audio/wav",
                    context: .init(origin: .videoAudio, cameraVerticalCenter: nil), review: nil)
            ])
            let saved = try #require(fresh.journal)
            #expect(saved.value.phase == .editing && saved.value.sources.count == 3 && saved.value.sources.allSatisfy { $0.state == .ready })
            let preview = try await CaptureScanVideoMediaPreparer.$preparingFixtureVideo.withValue(true) {
                try await fresh.editingPresentation()
            }
            #expect(preview.capture.videos.first?.coverImage != nil && preview.capture.audios.count == 1)
            #expect(await preview.discard())
            gate.reply()
            if unexplainedRevision {
                await #expect(throws: (any Error).self) { try await upload.value }
                #expect(gate.calls == 1)
            } else {
                try await upload.value
                #expect(gate.calls == 2)
            }
            let accepted = try #require(try SharedMediaCaptureSubmissionReceipt.matching(scanID: earlier.scanID,
                generation: earlier.generation, in: ModelContext(store.container)))
            #expect(accepted.artifacts.filter { $0.remoteStage != nil }.count == (unexplainedRevision ? 0 : 2))
            try await verifyReopen(saved, bytes: [recording, video, companion], store: store, owner: owner)
        } catch {
            gate.reply(); _ = await upload.result; throw error
        }
    }

    @Test func siblingRemovalAndRequestedIdentifyFinishWhileUploadWaits() async throws {
        let store = try await Store(), owner = try await store.open()
        let entitlements = EntitlementManager.shared
        entitlements.resetForTesting(userID: store.base.ownerID)
        defer { entitlements.resetForTesting() }
        let fixture = SharedMediaCaptureResultWriterTests()
        let earlier = try await fixture.prepare(store, owner: owner)
        let fresh = newSession(owner, account: earlier.ownerID)
        let kept = UUID(), removed = UUID(), bytes = PhotoPreparationTestHarness.image()
        let now = Date(timeIntervalSince1970: 1_700_000_000)
        _ = try await fresh.retainSources([kept, removed].map { id in
            .init(itemID: id, bytes: bytes, role: .sourceImage, contentType: "image/png",
                context: .init(origin: .imported, cameraVerticalCenter: nil, facts: .init(addedAt: now, context: nil)),
                review: .photo(.init(format: .selectedStillImage, isPro: false, cropDisplaySize: 100,
                    quarterTurns: 0, scale: 1, offsetX: 0, offsetY: 0,
                    sourceSelection: .init(x: 0.2, y: 0.2, width: 0.6, height: 0.6, source: .userSelection))))
        })
        let seeded = try #require(fresh.journal)
        try #require(seeded.value.items.map(\.id) == [kept, removed])
        try #require(seeded.value.sources.count == 2 && seeded.value.sources.allSatisfy { $0.state == .ready })

        func acknowledgedMembers() throws -> Int {
            let receipt = try #require(try SharedMediaCaptureSubmissionReceipt.matching(scanID: earlier.scanID,
                generation: earlier.generation, in: ModelContext(store.container)))
            return receipt.artifacts.filter { $0.remoteStage != nil }.count
        }

        // Keep fixture setup outside the mock's deadline. The first reply must
        // stay blocked through both discard and durable Identify acceptance.
        // A slow simulator held this reply for 126 s. Keep the gate finite
        // and make it expire before the mock transport's own cleanup bound.
        let gate = CaptureStageTransport.$holdingFixtureReply.withValue(true) {
            HeldReply(maximumHold: CaptureStageTransport.requestSeconds == 300 ? 240 : 90)
        }
        try await owner.whileRetainingCapture(scanID: earlier.scanID) {
            await #expect(throws: SharedMediaStorageFailure.busy) { try await fixture.stage(earlier, owner: owner) }
        }
        let upload = Task {
            defer { gate.finished() }
            try await CaptureStageTransport.$holdingFixtureReply.withValue(true) {
                #if targetEnvironment(simulator)
                #expect(CaptureStageTransport.requestSeconds == 300)
                #endif
                try await fixture.stage(earlier, owner: owner, beforeReply: gate.beforeReply)
            }
        }
        #expect(CaptureStageTransport.requestSeconds == 130)
        var step = "wait for earlier upload"
        do {
            guard await gate.waitForRequest() else { try await upload.value; Issue.record("Earlier upload did not start"); return }
            let holdStart = ContinuousClock.now
            await #expect(throws: SharedMediaStorageFailure.stale) {
                try await owner.whileRetainingCapture(scanID: earlier.scanID) { Issue.record("Accepted scan entered foreground retention") }
            }
            step = "remove sibling item"
            try await fresh.discard(itemID: removed)
            let saved = try #require(fresh.journal)
            #expect(saved.value.items.map(\.id) == [kept])
            step = "restore funding for current account"
            try await owner.restoreCaptureAdmissionFunding(forDraft: true)
            step = "record original Identify"
            try await fresh.updateReview(items: saved.value.items, identifyIntent: .init(funding: .init(accountId: earlier.ownerID,
                scanId: fresh.identity.scanID.uuidString, source: .paidPro, createdAt: now), preferredGoal: nil))
            let marked = try #require(fresh.journal)
            step = "accept requested sibling"
            try await SharedMediaCaptureDraftAdmission.$restoringRequest.withValue(true) {
                try await CaptureRequestedIdentification.resume(marked, requireCurrent: {}, resolveOwner: { _ in
                    if owner.requiresCaptureRecovery { try await owner.qualifyCaptureRootForAdmission(waitForDraftSlot: true) }
                    return owner
                })
            }
            step = "read back sibling acceptance"
            let result = try #require(try SharedMediaCaptureSubmissionReceipt.matching(scanID: fresh.identity.scanID,
                generation: fresh.identity.generation, in: ModelContext(store.container)))
            guard case .accepted = result.state else { Issue.record("Requested sibling did not reach its queue"); gate.reply(); try await upload.value; return }
            #expect(try acknowledgedMembers() == 0)
            print("Foreground edits and Identify held the first response for \(holdStart.duration(to: .now))")
            gate.reply()
            step = "finish earlier upload"
            try await upload.value
            #expect(gate.calls == 2)
            #expect(try acknowledgedMembers() == 2)
            #expect(try ModelContext(store.container).fetchCount(FetchDescriptor<OfflineQueuedScan>()) == 2)
            #expect(await owner.invalidateAndAwaitForAccountTransition())
        } catch {
            gate.reply(); _ = await upload.result
            Issue.record(error, "Sibling workflow failed at \(step)")
        }
    }

    @Test(arguments: [false, true])
    func photoBecomesReviewableWhileEarlierPrimaryWaits(invalidateBeforeSettlement: Bool) async throws {
        let store = try await Store(), owner = try await store.open()
        let fixture = SharedMediaCaptureResultWriterTests()
        let earlier = try await fixture.prepare(store, owner: owner)
        try await fixture.stage(earlier, owner: owner)
        let pending = try #require(try await owner.captureExecutionRecoveryPage().candidates.first)
        let claim = try await owner.beginAppCaptureExecution(pending, now: Date())
        let network = NetworkEndpointFixture(), gate = HeldReply()
        defer { network.close() }
        network.client.overridingAuthUserID = earlier.ownerID
        network.client.overridingInferenceConsentCheck = {}
        let result = try fixture.response(earlier)
        network.transport.register(path: "/identify-multimodal") { request in
            try gate.beforeReply()
            let url = try #require(request.url)
            return (try #require(HTTPURLResponse(url: url, statusCode: 200, httpVersion: nil,
                headerFields: ["Content-Type": "application/json"])), result)
        }
        let account = InferenceCompletionAccountScope(ownerID: earlier.ownerID, isCurrent: { true }, release: {})
        defer { account.finish() }
        let received = AsyncStream<Void>.makeStream()
        try owner.configureCaptureExecutionForTesting {
            received.continuation.yield(())
            received.continuation.finish()
        }
        let inference = Task {
            defer { gate.finished(); received.continuation.finish() }
            return try await owner.executeAppCapture(claim, network: network.client, account: account, canUseNetwork: { true })
        }
        do {
            guard await gate.waitForRequest() else { _ = try await inference.value; Issue.record("Earlier identification did not start"); return }
            let fresh = newSession(owner, account: earlier.ownerID)
            let bytes = PhotoPreparationTestHarness.image(), item = UUID()
            let recipe = SharedMediaNativePreparationRecipe(format: .cameraStill, isPro: true, cropDisplaySize: nil,
                quarterTurns: 0, scale: 1, offsetX: 0, offsetY: 0, cameraVerticalCenter: 0.5)
            async let prepared = CaptureInitialPhotoPresentation().prepareStill(bytes, recipe: recipe)
            let sources = try await fresh.retainSources([.init(itemID: item, bytes: bytes, role: .sourceImage,
                contentType: "image/png", context: .init(origin: .camera, cameraVerticalCenter: 0.5), review: .photo(recipe))], coalesceNewStill: true)
            let saved = try #require(fresh.journal), source = try #require(sources.first)
            let tile = try await CaptureInitialDraftPresentation.cameraStill(itemID: item, input: source, prepared: prepared, receipt: saved)
            #expect(tile.original.id == item && tile.uiImage.size.width > 0)
            if invalidateBeforeSettlement {
                try await owner.whileRetainingCapture(scanID: fresh.identity.scanID) {
                    gate.reply()
                    try #require(await received.stream.first(where: { _ in true }) != nil)
                    #expect(await owner.invalidateAndAwaitForAccountTransition())
                }
                await #expect(throws: (any Error).self) { try await inference.value }
            } else {
                gate.reply()
                #expect(try await inference.value == .inserted)
            }
            #expect(gate.calls == 1)
            #expect(try ModelContext(store.container).fetchCount(FetchDescriptor<LocalScanRecord>()) == (invalidateBeforeSettlement ? 0 : 1))
            try await verifyReopen(saved, bytes: [bytes], store: store, owner: owner)
        } catch {
            gate.reply(); _ = await inference.result; throw error
        }
    }

    @Test func retentionLetsAnExistingRestoreReleaseTheSameScanPermit() async throws {
        let admission = SharedMediaCaptureDraftAdmission(), network = SharedMediaCaptureNetworkWork()
        let scanID = UUID()
        try await admission.whileRetainingCapture(scanID: scanID, network: network) {
            var eligible: [UUID] = []
            for held in [UUID(), scanID] {
                let entered = AsyncStream<Void>.makeStream()
                let writer = SharedMediaCaptureStageRevision.LocalWriter(scanID: held, network: network)
                let waiting = Task {
                    try await SharedMediaCaptureStageRevision.$localWriter.withValue(writer) {
                        try await admission.waitUntilAvailable(background: true, isBusy: { eligible.append(held); return true },
                            isCurrent: { entered.continuation.yield(()); return true })
                    }
                }
                _ = await entered.stream.first(where: { _ in true })
                waiting.cancel()
                await #expect(throws: CancellationError.self) { try await waiting.value }
            }
            #expect(eligible == [scanID])
        }
        let checked = AsyncStream<Void>.makeStream(), rechecked = AsyncStream<Void>.makeStream()
        var insideRetention = false, eligibleDuringRetention = false
        let writer = SharedMediaCaptureStageRevision.LocalWriter(scanID: scanID, network: network)
        let earlier = Task {
            try await SharedMediaCaptureStageRevision.$localWriter.withValue(writer) {
                try await admission.waitUntilAvailable(background: true, isBusy: {
                    if insideRetention { eligibleDuringRetention = true }
                    return true
                }, isCurrent: {
                    if insideRetention { rechecked.continuation.yield(()) } else { checked.continuation.yield(()) }
                    return true
                })
            }
        }
        _ = await checked.stream.first(where: { _ in true })
        insideRetention = true
        try await admission.whileRetainingCapture(scanID: scanID, network: network) {
            let watchdog = Task {
                try await Task.sleep(for: .seconds(10))
                rechecked.continuation.finish()
            }
            defer { watchdog.cancel() }
            #expect(await rechecked.stream.first(where: { _ in true }) != nil)
            #expect(eligibleDuringRetention)
            earlier.cancel()
            await #expect(throws: CancellationError.self) { try await earlier.value }
        }

    }

    @Test func identifyFundingWaitsForAnAdmittedLocalBorrow() async throws {
        let store = try await Store(), owner = try await store.open()
        let entitlements = EntitlementManager.shared
        entitlements.resetForTesting(userID: store.base.ownerID)
        defer { entitlements.resetForTesting() }
        _ = try await SharedMediaCaptureResultWriterTests().prepare(store, owner: owner)
        let entered = AsyncStream<Void>.makeStream(), release = AsyncStream<Void>.makeStream()
        let borrower = Task {
            defer { entered.continuation.finish() }
            try await owner.captureRootWorkflow(requalify: true, background: true) { _ in
                entered.continuation.yield(())
                _ = await release.stream.first(where: { _ in true })
            }
        }
        guard await entered.stream.first(where: { _ in true }) != nil else { try await borrower.value; Issue.record("Missing local borrow"); return }
        let started = AsyncStream<Void>.makeStream()
        let funding = Task {
            started.continuation.yield(())
            started.continuation.finish()
            try await owner.restoreCaptureAdmissionFunding(forDraft: true)
        }
        _ = await started.stream.first(where: { _ in true })
        release.continuation.yield(())
        release.continuation.finish()
        try await borrower.value
        try await funding.value
        #expect(await owner.invalidateAndAwaitForAccountTransition())
    }

    /// The next queued upload borrows the root before the person's qualified
    /// request resumes. That request must join the queue instead of failing.
    @Test func qualifiedForegroundRequestSurvivesTheNextBackgroundBorrow() async throws {
        let store = try await Store(), owner = try await store.open()
        _ = try await SharedMediaCaptureResultWriterTests().prepare(store, owner: owner)
        let held = AsyncStream<Void>.makeStream(), releaseHold = AsyncStream<Void>.makeStream()
        let holder = Task {
            defer { held.continuation.finish() }
            try await owner.captureRootWorkflow(waitForDraftSlot: true) { _ in
                held.continuation.yield(())
                _ = await releaseHold.stream.first(where: { _ in true })
            }
        }
        guard await held.stream.first(where: { _ in true }) != nil else { try await holder.value; Issue.record("Missing local borrow"); return }
        let borrowed = AsyncStream<Void>.makeStream(), releaseBorrow = AsyncStream<Void>.makeStream()
        let background = Task {
            defer { borrowed.continuation.finish() }
            try await owner.captureRootWorkflow(requalify: true, background: true) { _ in
                borrowed.continuation.yield(())
                _ = await releaseBorrow.stream.first(where: { _ in true })
            }
        }
        // Only a regression reaches this limit; it turns a hang into a failure.
        let watchdog = Task {
            try await Task.sleep(for: .seconds(90))
            Issue.record("The foreground request waited behind background work")
            releaseBorrow.continuation.yield(()); releaseBorrow.continuation.finish()
        }
        defer { watchdog.cancel(); releaseBorrow.continuation.finish() }
        let queued = AsyncStream<Void>.makeStream()
        let foreground = Task {
            queued.continuation.yield(()); queued.continuation.finish()
            try await owner.qualifyCaptureRootForAdmission(waitForDraftSlot: true)
        }
        _ = await queued.stream.first(where: { _ in true })
        releaseHold.continuation.yield(()); releaseHold.continuation.finish()
        try await holder.value
        try await foreground.value
        #expect(await borrowed.stream.first(where: { _ in true }) != nil)
        #expect(owner.requiresCaptureRecovery && !owner.isReadyForCaptureDraft)
        #expect(owner.permitsCaptureDraftAccess(forSavedObservation: false))
        let fresh = newSession(owner, account: store.base.ownerID)
        let retaining = Task {
            _ = try await fresh.retain(itemID: UUID(), bytes: PhotoPreparationTestHarness.image(), role: .sourceImage,
                contentType: "image/png", context: .init(origin: .imported, cameraVerticalCenter: nil),
                review: .photo(.init(format: .selectedStillImage, isPro: false, cropDisplaySize: 100,
                    quarterTurns: 0, scale: 1, offsetX: 0, offsetY: 0,
                    sourceSelection: .init(x: 0.2, y: 0.2, width: 0.6, height: 0.6, source: .userSelection))))
        }
        releaseBorrow.continuation.yield(()); releaseBorrow.continuation.finish()
        try await background.value
        try await retaining.value
        #expect(fresh.journal?.value.sources.allSatisfy { $0.state == .ready } == true)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
        #expect(!owner.permitsCaptureDraftAccess(forSavedObservation: false))
    }

    @Test func admissionWaitsForAnUnsavedEditorChange() async throws {
        let store = try await Store(), owner = try await store.open()
        _ = try await SharedMediaCaptureResultWriterTests().prepare(store, owner: owner)
        try await owner.captureRootWorkflow { _ in }
        try #require(owner.requiresCaptureRecovery)
        var checks = 0
        try await owner.qualifyCaptureRootForAdmission(waitForDraftSlot: true) { checks += 1; return checks < 3 }
        #expect(checks >= 3 && owner.isReadyForCaptureDraft)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
    }

    @Test func onlyBriefContentionIsRetried() {
        for error: any Error in [SharedMediaStorageFailure.busy, SharedMediaStorageFailure.stale, PhotoPreparationFailure.busy] {
            #expect(SharedMediaStorageFailure.isContention(error) && CaptureRequestedIdentification.mayRetryOnce(after: error))
        }
        #expect(!SharedMediaStorageFailure.isContention(SharedMediaStorageFailure.closed))
        #expect(CaptureRequestedIdentification.mayRetryOnce(after: SharedMediaStorageFailure.closed))
        for error: any Error in [SharedMediaStorageFailure.capacity, SharedMediaStorageFailure.conflict, SharedMediaStorageFailure.invalid,
                                 SharedMediaStorageFailure.unavailable, PhotoPreparationFailure.storageLimit, CancellationError()] {
            #expect(!CaptureRequestedIdentification.mayRetryOnce(after: error))
        }
    }

    private func replaceQueueAttempt(_ container: ModelContainer) throws {
        let write = ModelContext(container); write.autosaveEnabled = false
        let job = try #require(try write.fetch(FetchDescriptor<OfflineJobRecord>()).first)
        let row = try #require(try write.fetch(FetchDescriptor<OfflineQueuedScan>()).first)
        job.attemptCount += 1
        row.queueAttemptCount = job.attemptCount
        try write.save()
    }

    enum Replacement: CaseIterable { case beforeRequest, beforeReceipt, afterReceipt }

    @Test(arguments: Replacement.allCases)
    func replacedUploadClaimCannotBindOrStartAnotherMember(point: Replacement) async throws {
        let store = try await Store(), owner = try await store.open()
        let fixture = SharedMediaCaptureResultWriterTests()
        let earlier = try await fixture.prepare(store, owner: owner)
        let pending = try #require(try await owner.captureExecutionRecoveryPage().candidates.first)
        let claim = try await owner.beginAppCaptureExecution(pending, now: Date())
        var changed = false
        if point == .beforeRequest {
            try replaceQueueAttempt(store.container)
            changed = true
        }
        try owner.configureCaptureSubmissionWritingForTesting { boundary in
            if !changed && boundary == (point == .afterReceipt ? .afterSave : .beforeSave) {
                try replaceQueueAttempt(store.container)
                changed = true
            }
        }
        let calls = OSAllocatedUnfairLock(initialState: 0)
        await #expect(throws: (any Error).self) {
            try await fixture.stage(earlier, owner: owner, claim: claim, beforeReply: { calls.withLock { $0 += 1 } })
        }
        #expect(changed)
        #expect(calls.withLock { $0 } == (point == .beforeRequest ? 0 : 1))
        #expect(try store.rows().filter { $0.acceptanceData != nil }.count == (point == .afterReceipt ? 1 : 0))
        #expect(await owner.invalidateAndAwaitForAccountTransition())
    }

    @Test func replacedPrimaryClaimAfterReservationCannotSend() async throws {
        let store = try await Store(), owner = try await store.open()
        let fixture = SharedMediaCaptureResultWriterTests()
        let plan = try await fixture.prepare(store, owner: owner)
        try await fixture.stage(plan, owner: owner)
        let pending = try #require(try await owner.captureExecutionRecoveryPage().candidates.first)
        let claim = try await owner.beginAppCaptureExecution(pending, now: Date())
        let network = NetworkEndpointFixture()
        defer { network.close() }
        network.client.overridingAuthUserID = plan.ownerID
        let changed = OSAllocatedUnfairLock(initialState: false)
        network.client.overridingInferenceConsentCheck = {}
        let canUseNetwork: @MainActor @Sendable () -> Bool = {
            do {
                let read = ModelContext(store.container)
                let job = try #require(try read.fetch(FetchDescriptor<OfflineJobRecord>()).first)
                let metadata = OfflineScanJobMetadataContract.object(from: job.metadataJSON)
                if metadata[SharedMediaCaptureExecutionIntent.key] != nil && !changed.withLock({ $0 }) {
                    try replaceQueueAttempt(store.container)
                    changed.withLock { $0 = true }
                }
                return true
            } catch {
                Issue.record(error)
                return false
            }
        }
        let calls = OSAllocatedUnfairLock(initialState: 0)
        network.transport.register(path: "/identify-multimodal") { _ in
            calls.withLock { $0 += 1 }
            throw URLError(.badServerResponse)
        }
        let account = InferenceCompletionAccountScope(ownerID: plan.ownerID, isCurrent: { true }, release: {})
        defer { account.finish() }
        await #expect(throws: (any Error).self) {
            _ = try await owner.executeAppCapture(claim, network: network.client, account: account, canUseNetwork: canUseNetwork)
        }
        #expect(changed.withLock { $0 })
        #expect(calls.withLock { $0 } == 0)
        #expect(try ModelContext(store.container).fetchCount(FetchDescriptor<LocalScanRecord>()) == 0)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
    }

    @Test func directOwnerInvalidationJoinsUploadBeforeClosing() async throws {
        let store = try await Store(), owner = try await store.open()
        let fixture = SharedMediaCaptureResultWriterTests()
        let earlier = try await fixture.prepare(store, owner: owner)
        let gate = HeldReply()
        let task = Task {
            defer { gate.finished() }
            try await fixture.stage(earlier, owner: owner, beforeReply: gate.beforeReply)
        }
        guard await gate.waitForRequest() else { try await task.value; Issue.record("Earlier upload did not start"); return }
        var joined = false
        let drain = Task { joined = await owner.invalidateAndAwaitForAccountTransition() }
        while !owner.heldOriginalAdmissionClosedForTesting { await Task.yield() }
        #expect(!joined)
        gate.reply()
        await drain.value
        #expect(joined)
        await #expect(throws: (any Error).self) { try await task.value }
        let saved = try #require(try SharedMediaCaptureSubmissionReceipt.matching(scanID: earlier.scanID,
            generation: earlier.generation, in: ModelContext(store.container)))
        #expect(saved.artifacts.allSatisfy { $0.remoteStage == nil })
    }
}
