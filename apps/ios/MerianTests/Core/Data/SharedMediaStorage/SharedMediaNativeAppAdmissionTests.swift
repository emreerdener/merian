import Foundation
@testable import Merian
import SwiftData
import Testing

@Suite("Deferred native app admission", .serialized, .timeLimit(.minutes(2)))
@MainActor
struct SharedMediaNativeAppAdmissionTests {
    @Test func backgroundSealsAndJoinsOpening() async throws {
        let h = try Fixture(), gate = Gate()
        let opening = Task { try await h.open { try $0.configureAppOpeningForTesting(pause: { await gate.pause() }) } }
        await gate.arrived()
        let native = h.di.nativeMediaLifecycle
        native.sceneLifecycle.enterBackground { native.beginSceneShutdown() }
        #expect(!native.sceneLifecycle.isReady)
        await #expect(throws: (any Error).self) { _ = try await h.open() }
        gate.release()
        await #expect(throws: (any Error).self) { _ = try await opening.value }
        try #require(await h.shutdown())
        _ = try h.admission.acquireFence(container: h.container)
        #expect(h.begins == h.finishes)
    }

    @Test(.timeLimit(.minutes(1)), arguments: [false, true])
    func failedOpeningReturnsBeforeJoiningItsCaptureBorrower(asynchronousFailure: Bool) async throws {
        let h = try Fixture(), capture = CaptureInitialDraftWorkHost()
        var borrowerClosed = false
        // This fixture registers the real Capture host in the prepared-input
        // slot; its close callback exercises the same active-work join.
        let borrow = try h.di.nativeMediaLifecycle.preparedInputBorrowForTesting(
            container: h.container, account: h.account(), consumer: capture,
            install: { _ in h.installs += 1 }, close: {
                let result = await capture.close()
                borrowerClosed = true
                return result
            })
        await #expect(throws: (any Error).self) {
            try await capture.run(requireCurrent: { _ = try borrow.fence(container: h.container) }, operation: {
                _ = try await h.open { owner in
                    if asynchronousFailure {
                        try owner.configureAppOpeningForTesting(fault: {
                            if $0 == .afterSave { throw SharedMediaStorageFailure.unavailable }
                        })
                    } else {
                        throw SharedMediaStorageFailure.unavailable
                    }
                }
            })
        }
        let lifetime = try #require(h.di.nativeMediaLifecycle.nativeMediaLifetime)
        #expect(lifetime.isClosed)
        try #require(await lifetime.shutdown())
        #expect(borrowerClosed && capture.isQuiescent && lifetime.shutdownFinished)
        #expect(h.di.nativeMediaLifecycle.nativeMediaOwner == nil && h.begins == h.finishes)
        _ = try h.admission.acquireFence(container: h.container)
        // A committed bootstrap profile survives cleanup; no saved row is erased.
        let rows = try ModelContext(h.container).fetch(FetchDescriptor<SharedMediaInventoryRecord>())
        #expect(rows.count == (asynchronousFailure ? 1 : 0))
    }

    @Test func interruptedPreparationKeepsItsRecoveryOwnerWithoutQueueing() async throws {
        let h = try Fixture(), owner = try await h.open()
        let session = CaptureInitialDraftSession(identity: .init(ownerID: h.ownerID, scanID: UUID(), generation: UUID()),
            requireCurrent: {}, resolveOwner: { owner })
        let bytes = PhotoPreparationTestHarness.image()
        let recipe = SharedMediaNativePreparationRecipe(format: .selectedStillImage, isPro: false,
            cropDisplaySize: 100, quarterTurns: 0, scale: 1, offsetX: 0, offsetY: 0,
            sourceSelection: .init(x: 0.2, y: 0.2, width: 0.6, height: 0.6, source: .userSelection))
        let source = try await session.retain(itemID: UUID(), bytes: bytes, role: .sourceImage,
            contentType: "image/png", context: .init(origin: .imported, cameraVerticalCenter: nil), review: .photo(recipe))
        let plan = try await session.prepare(items: [.photo(source, recipe), .description("Synthetic field note")])
        var interrupted = false
        try owner.configureCaptureArtifactWritingForTesting { point in
            if point == .afterPartialCreation {
                interrupted = true
                throw SharedMediaStorageFailure.unavailable
            }
        }
        await #expect(throws: (any Error).self) {
            _ = try await session.accept(context: SharedMediaCaptureSubmissionContextTests.context(plan))
        }
        try #require(interrupted)
        let context = ModelContext(h.container)
        let saved = try #require(try SharedMediaCaptureDraftJournalReceipt.matching(scanID: plan.scanID,
            generation: plan.generation, context: context))
        #expect(saved.value.phase == .preparing)
        #expect(try context.fetchCount(FetchDescriptor<OfflineQueuedScan>()) == 0)
        // This owner was ready before the interruption. That earlier readiness
        // must not admit a fresh draft beside the held partial file.
        try await owner.qualifyCaptureRootForAdmission()
        #expect(owner.permitsCaptureDraftAccess(forSavedObservation: true))
        #expect(!owner.permitsCaptureDraftAccess(forSavedObservation: false))
        try #require(await h.shutdown())

        let next = AppDIContainer.preview.nativeMediaLifecycle
        try next.configureNativeMediaForTesting(container: h.container, admission: h.admission)
        await #expect(throws: SharedMediaStorageFailure.closed) {
            _ = try await next.nativeMediaOwnerForTesting(account: h.account(), support: h.support, install: { _ in })
        }
        let lifetime = try #require(next.nativeMediaLifetime)
        try #require(!lifetime.isClosed)
        let held = try #require(next.nativeMediaOwner)
        #expect(held.requiresCaptureRecovery && !held.isReadyForCaptureDraft)
        func access(_ native: NativeMediaLifetimeCoordinator) -> CaptureInitialDraftAccess {
            CaptureInitialDraftAccess(ownerID: h.ownerID, requireCurrent: {}) { savedObservation in
                let value = try await native.nativeMediaOwnerForTesting(account: h.account(), support: h.support,
                    install: { _ in }, savedObservation: true)
                guard value.permitsCaptureDraftAccess(forSavedObservation: savedObservation) else { throw SharedMediaStorageFailure.closed }
                return value
            }
        }
        let savedAccess = access(next)
        let entries = try await savedAccess.savedEntries()
        let entry = try #require(entries.first)
        #expect(entries.count == 1 && entry.receipt == saved)
        await #expect(throws: SharedMediaStorageFailure.closed) { _ = try await savedAccess.resume(entry) }
        #expect(try SharedMediaCaptureDraftJournalReceipt.matching(scanID: plan.scanID,
            generation: plan.generation, context: ModelContext(h.container)) == saved)
        #expect(try ModelContext(h.container).fetchCount(FetchDescriptor<OfflineQueuedScan>()) == 0)
        // A separate explicit abort began before the app closed again.
        // Opening the exact saved entry can finish that already-recorded action.
        let explicit = try await CaptureInitialDraftSession.reopen(saved, requireCurrent: {}, resolveOwner: { held })
        try held.configureCaptureDraftJournalForTesting { point in
            if point == .afterSave || point == .beforeReadback { throw SharedMediaStorageFailure.unavailable }
        }
        await #expect(throws: (any Error).self) { try await explicit.abortPreparation() }
        let interruptedAbort = try #require(try SharedMediaCaptureDraftJournalReceipt.matching(scanID: plan.scanID,
            generation: plan.generation, context: ModelContext(h.container)))
        #expect(interruptedAbort.value.phase == .abortingPreparation)
        try #require(await lifetime.shutdown())

        let cold = AppDIContainer.preview.nativeMediaLifecycle
        try cold.configureNativeMediaForTesting(container: h.container, admission: h.admission)
        let finalAccess = access(cold)
        await #expect(throws: (any Error).self) { _ = try await finalAccess.resume(entry) }
        let finalEntries = try await finalAccess.savedEntries()
        let selected = try #require(finalEntries.first)
        let editing = try await finalAccess.resume(selected)
        let final = try #require(editing.journal)
        #expect(final.value.phase == .editing && final.value.abortedPreparations?.count == 1)
        #expect(final.value.items == saved.value.items && final.value.sources == saved.value.sources)
        #expect(try await editing.read(source) == bytes)
        #expect(try ModelContext(h.container).fetchCount(FetchDescriptor<OfflineQueuedScan>()) == 0)
        try #require(await cold.nativeMediaLifetime?.shutdown() == true)
    }

    @Test(.timeLimit(.minutes(1))) func bootstrapAndSignedOutRefusalStayInertUntilStableAdmission() async throws {
        let h = try Fixture()
        #expect(h.di.nativeMediaLifecycle.nativeMediaLifetime == nil && h.di.nativeMediaLifecycle.nativeMediaOwner == nil)
        h.ready = false
        await #expect(throws: (any Error).self) { _ = try await h.open() }
        #expect(h.installs == 0 && !FileManager.default.fileExists(atPath: h.parent.path))
        h.ready = true
        let owner = try await h.open()
        #expect(owner === h.di.nativeMediaLifecycle.nativeMediaOwner && owner.isReadyForAppDispatch)
        #expect(h.installs == 1)
        await #expect(throws: SharedMediaStorageFailure.closed) { _ = try await owner.appInitializationSnapshot() }
        #expect(throws: (any Error).self) { _ = try h.admission.acquireFence(container: h.container) }
        try #require(await h.shutdown())
        #expect(h.di.nativeMediaLifecycle.nativeMediaOwner == nil && h.di.nativeMediaLifecycle.nativeMediaLifetime != nil)
        _ = try h.admission.acquireFence(container: h.container)
        await #expect(throws: (any Error).self) { _ = try await h.open() }
        #expect(h.installs == 1 && h.begins == h.finishes)
    }

    @Test(.timeLimit(.minutes(1))) func failedHookInstallFinishesLeaseAndLeavesStartupRetryable() async throws {
        let h = try Fixture()
        h.installFails = true
        await #expect(throws: (any Error).self) { _ = try await h.open() }
        #expect(h.di.nativeMediaLifecycle.nativeMediaLifetime == nil && h.begins == h.finishes)
        #expect(!FileManager.default.fileExists(atPath: h.parent.path))
        h.installFails = false
        _ = try await h.open()
        try #require(await h.shutdown())
        #expect(h.begins == h.finishes)
    }

    @Test(.timeLimit(.minutes(1))) func concurrentAdmissionAndCancelledWaiterKeepOneOwner() async throws {
        let h = try Fixture(), gate = Gate()
        let first = Task { try await h.open { try $0.configureAppOpeningForTesting(pause: { await gate.pause() }) } }
        await gate.arrived()
        let retained = try #require(h.di.nativeMediaLifecycle.nativeMediaOwner)
        #expect(!retained.isReadyForAppDispatch && h.installs == 1)
        first.cancel()
        let second = Task { try await h.open() }
        gate.release()
        await #expect(throws: CancellationError.self) { _ = try await first.value }
        let result = try await second.value
        #expect(result === retained && h.installs == 1 && result.isReadyForAppDispatch)
        try #require(await h.shutdown())
        #expect(h.begins == h.finishes)
    }

    @Test(.timeLimit(.minutes(1)), arguments: [false, true])
    func shutdownOrStaleAccountDuringPromotionNeverPublishesReady(stale: Bool) async throws {
        let h = try Fixture(), gate = Gate()
        let opening = Task { try await h.open { try $0.configureAppOpeningForTesting(pause: { await gate.pause() }) } }
        await gate.arrived()
        let retained = try #require(h.di.nativeMediaLifecycle.nativeMediaOwner)
        #expect(!retained.isReadyForAppDispatch)
        if stale { h.current = false }
        let shutdown: Task<Bool, Never>? = stale ? nil : Task { await h.shutdown() }
        await Task.yield()
        #expect(h.di.nativeMediaLifecycle.nativeMediaOwner === retained)
        #expect(throws: (any Error).self) { _ = try h.admission.acquireFence(container: h.container) }
        gate.release()
        await #expect(throws: (any Error).self) { _ = try await opening.value }
        if let shutdown { try #require(await shutdown.value) }
        if stale { try #require(await h.shutdown()) }
        #expect(h.di.nativeMediaLifecycle.nativeMediaOwner == nil && !retained.isReadyForAppDispatch)
        #expect(h.begins == h.finishes)
        _ = try h.admission.acquireFence(container: h.container)
    }

    @Test(.timeLimit(.minutes(1))) func anotherRuntimeCannotCoalesceSameAccountIdentity() async throws {
        let h = try Fixture(), gate = Gate(), other = AuthRuntimeState()
        let opening = Task { try await h.open { try $0.configureAppOpeningForTesting(pause: { await gate.pause() }) } }
        await gate.arrived()
        let account = PhotoOriginalPreparationOwner.syntheticAccount(ownerID: h.ownerID, runtime: other)
        await #expect(throws: (any Error).self) {
            _ = try await h.di.nativeMediaLifecycle.nativeMediaOwnerForTesting(account: account, support: h.support, install: { _ in Issue.record("Duplicate install") })
        }
        await other.awaitAccountWorkDrain()
        gate.release()
        _ = try await opening.value
        try #require(await h.shutdown())
    }

    @Test(.timeLimit(.minutes(1))) func failedBootstrapNeverPublishesAndRetainsOriginalProfileForLaterProcess() async throws {
        let h = try Fixture()
        await #expect(throws: (any Error).self) {
            _ = try await h.open { try $0.configureAppOpeningForTesting(fault: { if $0 == .afterSave { throw SharedMediaStorageFailure.unavailable } }) }
        }
        try #require(await h.shutdown())
        #expect(h.di.nativeMediaLifecycle.nativeMediaOwner == nil && h.di.nativeMediaLifecycle.nativeMediaLifetime != nil)
        let rows = try ModelContext(h.container).fetch(FetchDescriptor<SharedMediaInventoryRecord>())
        #expect(rows.count == 1)
        let next = AppDIContainer.preview
        try next.nativeMediaLifecycle.configureNativeMediaForTesting(container: h.container, admission: h.admission)
        let owner = try await next.nativeMediaLifecycle.nativeMediaOwnerForTesting(account: h.account(), support: h.support, install: { _ in })
        #expect(owner.isReadyForAppDispatch)
        #expect(try ModelContext(h.container).fetch(FetchDescriptor<SharedMediaInventoryRecord>()).map(\.id) == rows.map(\.id))
        try #require(await next.nativeMediaLifecycle.nativeMediaLifetime?.shutdown() == true)
        #expect(h.begins == h.finishes)
    }

    @Test(arguments: [false, true])
    func explicitFeatureAdmissionRecoversExistingCaptureRoot(interrupted: Bool) async throws {
        let h = try Fixture(), owner = try await h.open()
        if interrupted {
            try owner.configureCaptureRootRecoveryForTesting { if $0 == .afterRootReceipt { throw SharedMediaStorageFailure.unavailable } }
            await #expect(throws: (any Error).self) { _ = try await owner.recoverAppCaptureRoot() }
        } else { _ = try await owner.recoverAppCaptureRoot() }
        try #require(await h.shutdown())
        let next = AppDIContainer.preview
        try next.nativeMediaLifecycle.configureNativeMediaForTesting(container: h.container, admission: h.admission)
        let reopened = try await next.nativeMediaLifecycle.nativeMediaOwnerForTesting(account: h.account(), support: h.support, install: { _ in })
        #expect(reopened === next.nativeMediaLifecycle.nativeMediaOwner && reopened.isReadyForAppDispatch)
        _ = try await reopened.inspectApp()
        try #require(await next.nativeMediaLifecycle.nativeMediaLifetime?.shutdown() == true)
        #expect(h.begins == h.finishes)
    }

    @Test func acceptedCaptureColdOpenPublishesOnlyCaptureRoleAndReusesLifetime() async throws {
        let h = try Fixture(), owner = try await h.open()
        let bytes = Data(repeating: 12, count: 96)
        let plan = try CaptureInitialEvidencePlan(ownerID: h.ownerID, scanID: UUID(), generation: UUID(),
            items: [.audio(.init(source: .init(mediaID: UUID(), contentType: "audio/wav", byteCount: bytes.count,
                sha256: SharedMediaAcquisitionEncoding.digest(bytes)), preparedMediaID: UUID()))])
        let parent = try await owner.reserveAppCaptureSubmission(plan, context: SharedMediaCaptureSubmissionContextTests.context(plan))
        for member in parent.submission.members {
            _ = try await owner.materializeAppCaptureArtifact(parent.submission.artifact(mediaID: member.mediaID), bytes: bytes)
        }
        _ = try await owner.acceptAppCaptureSubmission(scanID: plan.scanID, generation: plan.generation)
        try #require(await h.shutdown())
        let next = AppDIContainer.preview
        try next.nativeMediaLifecycle.configureNativeMediaForTesting(container: h.container, admission: h.admission)
        var installs = 0
        await #expect(throws: (any Error).self) {
            _ = try await next.nativeMediaLifecycle.nativeMediaOwnerForTesting(account: h.account(), support: h.support, install: { _ in installs += 1 })
        }
        let reopened = try await next.nativeMediaLifecycle.nativeMediaOwnerForTesting(account: h.account(), support: h.support,
            install: { _ in installs += 1 }, captureResume: true)
        #expect(reopened === next.nativeMediaLifecycle.nativeMediaOwner && reopened.isReadyForCaptureDispatch && !reopened.isReadyForAppDispatch)
        #expect(installs == 1)
        await #expect(throws: (any Error).self) { try await reopened.inspectApp() }
        try #require(await next.nativeMediaLifecycle.nativeMediaLifetime?.shutdown() == true)
        #expect(h.begins == h.finishes)
    }

    @Test func dirtyMainContextRefusalDoesNotAlterSavedProfileAndCleanColdOpenSucceeds() async throws {
        let h = try Fixture()
        _ = try await h.open()
        try #require(await h.shutdown())
        let before = try ModelContext(h.container).fetch(FetchDescriptor<SharedMediaInventoryRecord>()).map(\.rootIdentity)
        let next = AppDIContainer.preview
        try next.nativeMediaLifecycle.configureNativeMediaForTesting(container: h.container, admission: h.admission)
        let main = h.container.mainContext
        main.autosaveEnabled = false
        // Introduce unrelated unsaved work after discovery, before the opening
        // task runs. No durable media row or root is damaged.
        await #expect(throws: SharedMediaStorageFailure.conflict) {
            _ = try await next.nativeMediaLifecycle.nativeMediaOwnerForTesting(account: h.account(), support: h.support,
                install: { _ in }, configure: { _ in
                    main.insert(OfflineJobRecord(id: "synthetic-unrelated-job", kind: .scanIngestion))
                })
        }
        #expect(main.hasChanges)
        #expect(try ModelContext(h.container).fetchCount(FetchDescriptor<OfflineJobRecord>()) == 0)
        #expect(try ModelContext(h.container).fetch(FetchDescriptor<SharedMediaInventoryRecord>()).map(\.rootIdentity) == before)
        main.rollback() // Only the synthetic fixture's deliberately unsaved write.
        try #require(await next.nativeMediaLifecycle.nativeMediaLifetime?.shutdown() == true)
        let clean = AppDIContainer.preview
        try clean.nativeMediaLifecycle.configureNativeMediaForTesting(container: h.container, admission: h.admission)
        let reopened = try await clean.nativeMediaLifecycle.nativeMediaOwnerForTesting(account: h.account(), support: h.support, install: { _ in })
        #expect(reopened.isReadyForAppDispatch)
        try #require(await clean.nativeMediaLifecycle.nativeMediaLifetime?.shutdown() == true)
        #expect(try ModelContext(h.container).fetch(FetchDescriptor<SharedMediaInventoryRecord>()).map(\.rootIdentity) == before)
    }

    @Test(.timeLimit(.minutes(1))) func failedSettlementRetainsOwnerAndFenceUntilExplicitSuccessfulShutdown() async throws {
        let h = try Fixture(), owner = try await h.open()
        let request = try await owner.prepareAppOriginal(packageID: UUID(), draftGeneration: UUID(), ordinal: 0, kind: .picker)
        try owner.setAcquisitionFault { if $0 == .beforeCompletionSave || $0 == .beforeHeldSave { throw SharedMediaStorageFailure.unavailable } }
        let bytes = PhotoPreparationTestHarness.image()
        await #expect(throws: (any Error).self) { _ = try await owner.acquireAppOriginal(request) { bytes } }
        #expect(!(await h.shutdown()))
        #expect(h.di.nativeMediaLifecycle.nativeMediaOwner === owner && !owner.isReadyForAppDispatch)
        #expect(throws: (any Error).self) { _ = try h.admission.acquireFence(container: h.container) }
        await #expect(throws: (any Error).self) { _ = try await h.open() }
        var boundaries: [String] = []
        try owner.setAcquisitionFault { if boundaries.count < 32 { boundaries.append(String(describing: $0)) } }
        let previousTraceCount = owner.settlementTraceForTesting.count
        let retried = await h.shutdown()
        let failure = owner.shutdownFailureForTesting
        let label = (failure as? SharedMediaStorageFailure).map { String(describing: $0) }
            ?? (failure as? PhotoPreparationFailure).map { String(describing: $0) } ?? "unclassified"
        try #require(retried, "Settlement retry: \(label); boundaries: \(boundaries); phases: \(Array(owner.settlementTraceForTesting.dropFirst(previousTraceCount)))")
        #expect(h.di.nativeMediaLifecycle.nativeMediaOwner == nil && h.begins == h.finishes)
        _ = try h.admission.acquireFence(container: h.container)
    }

    @Test(.timeLimit(.minutes(2))) func promotedOwnerReceivesExactMediaAndTextThenReopensWithoutInitialization() async throws {
        let started = ContinuousClock.now
        func phase(_ value: String) { print("NATIVE_ADMISSION_PHASE \(value) \(started.duration(to: .now))") }
        phase("opening")
        let h = try Fixture(), owner = try await h.open()
        phase("opened")
        let package = UUID(), draft = UUID(), bytes = PhotoPreparationTestHarness.image()
        let request = try await owner.prepareAppOriginal(packageID: package, draftGeneration: draft, ordinal: 0, kind: .picker)
        let acquired = try await owner.acquireAppOriginal(request) { bytes }
        phase("original-acquired")
        let original = PhotoOriginalReference(ownerID: h.ownerID, packageID: package, referenceID: request.referenceID,
            assetID: request.assetID, assetGeneration: request.assetGeneration, draftGeneration: draft, referenceRevision: acquired.referenceRevision)
        let pair = try await owner.prepareAndDeliverAppPhoto(original: original, recipe: .init(format: .stillImage,
            isPro: false, cropDisplaySize: nil, quarterTurns: 0, scale: 1, offsetX: 0, offsetY: 0))
        phase("pair-prepared")
        let text = "  Immutable supporting text\nwith spacing.  "
        let metadata = try await owner.prepareAppMetadata(packageID: package, draftGeneration: draft, contexts: [.init(freeText: text)])
        _ = try await owner.saveAppMetadata(metadata)
        phase("metadata-saved")
        let prepared = try await owner.stageAppReceiving(packageID: package, draftGeneration: draft, pairIDs: [pair.intent().pairID])
        phase("receiving-staged")
        let received = try await owner.receiveAppPrepared(prepared)
        phase("received")
        let slot = try #require(try await owner.discoverAppReceivingSlot(packageID: package))
        let frozen = try SharedMediaNativeFrozenCohort.decode(prepared.cohort.bytes)
        let supporting: SharedMediaNativeFrozenSupporting = try SharedMediaAcquisitionEncoding.decode(frozen.supportingBytes, maximum: Int(PhotoPreparationPolicy.metadata))
        #expect(supporting.contexts.map(\.freeText) == [text])
        #expect(try ModelContext(h.container).fetch(FetchDescriptor<OfflineQueuedScan>()).map(\.queueNeedsAttention) == [true])
        phase("slot-verified")
        try #require(await h.shutdown())
        phase("shutdown")
        let next = AppDIContainer.preview
        try next.nativeMediaLifecycle.configureNativeMediaForTesting(container: h.container, admission: h.admission)
        let trace = SharedMediaNativeDebugHooks.InspectionTrace { value in
            print("NATIVE_ADMISSION_AUDIT \(value.phase.rawValue) completed=\(value.completed) elapsed=\(value.elapsed) checkpoints=\(value.checkpointCount) checkpointTime=\(value.checkpointTime) saturated=\(value.saturated)")
        }
        let reopened = try await next.nativeMediaLifecycle.nativeMediaOwnerForTesting(account: h.account(), support: h.support, install: { _ in },
            configure: { try $0.configureAppOpeningForTesting(trace: trace) })
        trace.finish()
        phase("reopened")
        #expect(try await reopened.discoverAppReceivingSlot(packageID: package) == slot)
        phase("reopened-slot-verified")
        #expect(try await reopened.receiveAppPrepared(prepared) == received)
        phase("replayed")
        try #require(await next.nativeMediaLifecycle.nativeMediaLifetime?.shutdown() == true)
        #expect(h.begins == h.finishes)
    }

    @Test(.timeLimit(.minutes(1)), arguments: [false, true])
    func nativeAndDurableVideoInputShareOriginalFenceInEitherOrder(nativeFirst: Bool) async throws {
        let historyFixture = ObservationReanalysisSourceTests()
        let h = try Fixture(ownerID: historyFixture.fixture.owner)
        let history = try historyFixture.seed(version: 3, in: h.container)
        let context = ModelContext(h.container)
        let parent = try #require(try context.fetch(FetchDescriptor<LocalScanRecord>()).first)
        parent.capturedMediaJSON = CapturedMediaSnapshot(items: [.video(.init(video: .documents("chosen.mp4")))]).jsonString
        try context.save()
        let source = try ObservationReanalysisSource.captureForVideo(observationID: history.observationID, ownerID: h.ownerID, container: h.container)
        let choice = try #require(try ObservationReanalysisLocalVideoInput.choices(source: source, container: h.container).first)
        let documents = h.support.appendingPathComponent("InputDocuments"), temporary = h.support.appendingPathComponent("InputTemporary")
        for directory in [documents, temporary] { try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: false) }
        let bytes = Data(repeating: 7, count: 150_001)
        try bytes.write(to: documents.appendingPathComponent("chosen.mp4"))
        let consumer = NSObject()
        var input: ObservationReanalysisLocalVideoInput?
        if nativeFirst { _ = try await h.open() }
        let borrow = try h.di.nativeMediaLifecycle.preparedInputBorrowForTesting(container: h.container, account: h.account(), consumer: consumer,
            install: { _ in h.installs += 1 }, close: {
                guard let input else { return true }
                _ = await input.discardCopiedInput()
                return input.isRuntimeQuiescent
            })
        let account = h.account()
        let cloud = ObservationHistoryCloudClient(begin: { owner in
            guard owner == h.ownerID else { throw PhotoPreparationFailure.accountChanged }
            return try account.begin()
        }, isCurrent: account.isCurrent, finish: account.finish, fetch: { _ in throw MerianError.invalidResponse })
        _ = try await ObservationReanalysisLocalVideoInput.freeze(choice, descriptions: [" exact text "], container: h.container,
            files: FileIOActor(documents: documents, temporaryDirectory: temporary), account: cloud,
            startup: h.admission, borrowing: borrow, store: ObservationReanalysisFileStore(documents: documents),
            ownership: .init(), owning: { input = $0 }, isCurrent: { true })
        if !nativeFirst { _ = try await h.open() }
        #expect(h.installs == 1 && h.di.nativeMediaLifecycle.nativeMediaOwner?.isReadyForAppDispatch == true)
        let retained = try #require(input)
        let receipt = try #require(try ObservationReanalysisInputPersistence.read(child: retained.analysisID, container: h.container))
        #expect(try Data(contentsOf: documents.appendingPathComponent("ReanalysisInputs/\(receipt.slot)/input.mp4")) == bytes)
        #expect(throws: (any Error).self) { _ = try h.admission.acquireFence(container: h.container) }
        try #require(await h.shutdown())
        #expect(retained.isRuntimeQuiescent && h.begins == h.finishes)
        #expect(throws: (any Error).self) { _ = try borrow.fence(container: h.container, cleanup: true) }
        _ = try h.admission.acquireFence(container: h.container)
    }

    @Test(.timeLimit(.minutes(1))) func borrowerOnlyLifetimeRejectsForeignAccountWithoutClosingOriginal() async throws {
        let h = try Fixture(), consumer = NSObject()
        var closed = false
        let borrow = try h.di.nativeMediaLifecycle.preparedInputBorrowForTesting(container: h.container, account: h.account(), consumer: consumer,
            install: { _ in h.installs += 1 }, close: { closed = true; return true })
        let foreign = PhotoOriginalPreparationOwner.syntheticAccount(ownerID: h.ownerID, runtime: AuthRuntimeState())
        await #expect(throws: PhotoPreparationFailure.accountChanged) {
            _ = try await h.di.nativeMediaLifecycle.nativeMediaOwnerForTesting(account: foreign, support: h.support, install: { _ in Issue.record("Reinstalled") })
        }
        #expect(!closed && h.di.nativeMediaLifecycle.nativeMediaOwner == nil)
        _ = try borrow.fence(container: h.container)
        #expect(throws: (any Error).self) {
            _ = try h.di.nativeMediaLifecycle.preparedInputBorrowForTesting(container: h.container, account: foreign, consumer: consumer,
                install: { _ in Issue.record("Reinstalled") }, close: { Issue.record("Replaced callback"); return true })
        }
        try #require(await h.shutdown())
        #expect(closed && h.installs == 1 && h.begins == h.finishes)
        await #expect(throws: (any Error).self) { _ = try await h.open() }
    }

    @MainActor final class Fixture {
        let di = AppDIContainer.preview
        let support: URL, container: ModelContainer, admission: NativeReleaseStartupAdmission, ownerID: UUID
        let runtime = AuthRuntimeState()
        var ready = true, current = true, installFails = false
        var begins = 0, finishes = 0, installs = 0
        var parent: URL { support.appendingPathComponent(SharedMediaNativeBootstrapCodec.parentName) }
        init(ownerID: UUID? = nil) throws {
            let store = try SharedMediaNativeAppBootstrapTests.Store(startupEligible: true)
            support = store.parent.deletingLastPathComponent(); self.ownerID = ownerID ?? store.ownerID
            let startup = try store.startup(); container = startup.0; admission = startup.1
            try di.nativeMediaLifecycle.configureNativeMediaForTesting(container: container, admission: admission)
        }
        func account() -> PhotoOriginalPreparationOwner.AccountAccess {
            let session = AuthTransitionSession(userID: ownerID, isAnonymous: false)
            return .init(ownerID: ownerID, begin: {
                guard self.ready else { throw PhotoPreparationFailure.accountChanged }
                self.begins += 1; return self.runtime.beginAccountWork(session: session)
            }, isCurrent: { self.current && self.runtime.accountWorkLeaseIsCurrent($0, publishedSession: session, sdkSession: session) },
            finish: { #expect(self.runtime.finishAccountWork($0)); self.finishes += 1 })
        }
        func open(configure: (SharedMediaNativeOriginalOwner) throws -> Void = { _ in }) async throws -> SharedMediaNativeOriginalOwner {
            try await di.nativeMediaLifecycle.nativeMediaOwnerForTesting(account: account(), support: support, install: { _ in
                if self.installFails { throw SharedMediaStorageFailure.closed }
                self.installs += 1
            }, configure: configure)
        }
        func shutdown() async -> Bool { await di.nativeMediaLifecycle.nativeMediaLifetime?.shutdown() ?? true }
    }

    @MainActor private final class Gate {
        private var entered = false, released = false
        private var waiter: CheckedContinuation<Void, Never>?, arrival: CheckedContinuation<Void, Never>?
        func pause() async {
            guard !released else { return }
            entered = true; arrival?.resume(); arrival = nil
            await withCheckedContinuation { waiter = $0 }
        }
        func arrived() async { if !entered { await withCheckedContinuation { arrival = $0 } } }
        func release() { released = true; waiter?.resume(); waiter = nil }
    }
}
