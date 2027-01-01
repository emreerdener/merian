import Foundation
@testable import Merian
import SwiftData
import Testing
import UIKit

@Suite("Initial Capture editing presentation", .serialized)
@MainActor
struct CaptureInitialDraftPresentationTests {
    @Test func pendingPhotoShowsNoErrorToolbarAndFailureRetriesFromToast() async throws {
        let store = try await SharedMediaCaptureArtifactWriterTests.Store(), owner = try await store.open()
        let accountID = store.base.ownerID
        var currentAccount: UUID? = accountID
        let model = workspace(accountID: { currentAccount })
        #expect(model.bindDraftToCurrentAccount())
        let session = CaptureInitialDraftSession(identity: .init(ownerID: accountID,
            scanID: store.input.scanID, generation: store.input.submissionGeneration), requireCurrent: {}, resolveOwner: { owner })
        model.initialDraftSession = session
        #expect(!model.hasUnpresentedInitialMedia)
        let image = UIGraphicsImageRenderer(size: .init(width: 32, height: 32)).image { drawing in
            UIColor.green.setFill(); drawing.fill(.init(x: 0, y: 0, width: 32, height: 32))
        }
        let bytes = try #require(image.jpegData(compressionQuality: 0.8))
        let source = try await session.retain(itemID: UUID(), bytes: bytes, role: .sourceImage,
            contentType: "image/jpeg", context: .init(origin: .imported, cameraVerticalCenter: nil),
            review: .photo(.init(format: .stillImage, isPro: false, cropDisplaySize: 1,
                quarterTurns: 0, scale: 1, offsetX: 0, offsetY: 0)))
        let saved = try #require(session.journal)
        // Original retention precedes preview preparation during a healthy import.
        model.initialDraftMutationTask = Task { }
        #expect(model.hasUnpresentedInitialMedia && model.isInitialDraftWorkActive)
        #expect(!model.shouldPresentActiveScanToolbar && model.offlineToastMessage == nil)
        #expect(CaptureWorkspacePresentationBindings.retainedMediaToastAction(for: model).wrappedValue == nil)
        let presentation = try await session.editingPresentation()
        model.stagedCapture = presentation.capture
        model.initialDraftMutationTask = nil
        #expect(model.shouldPresentActiveScanToolbar && model.stagedCapture.images.count == 1)
        #expect(!model.hasUnpresentedInitialMedia && model.offlineToastMessage == nil)
        #expect(await presentation.discard())

        // A real failure uses the toast owner; it must not invent an empty toolbar.
        model.stagedCapture = StagedCapture()
        model.offlineToastMessage = model.initialMediaFailureToast("Photo import couldn’t finish.")
        let staleAction = try #require(CaptureWorkspacePresentationBindings.retainedMediaToastAction(for: model).wrappedValue)
        model.offlineToastMessage = .information("Different message")
        staleAction()
        #expect(model.initialDraftLifecycleTask == nil)
        model.offlineToastMessage = model.initialMediaFailureToast("Photo import couldn’t finish.")
        let action = try #require(CaptureWorkspacePresentationBindings.retainedMediaToastAction(for: model).wrappedValue)
        action()
        let task = try #require(model.initialDraftLifecycleTask), lifecycleID = model.initialDraftLifecycleID
        model.retryInitialDraftPresentation()
        #expect(model.initialDraftLifecycleID == lifecycleID)
        await task.value
        #expect(model.initialDraftLifecycleTask == nil && model.initialDraftLifecycleID == nil)
        #expect(model.offlineToastMessage?.action?.id == .retry && model.stagedCapture.isEmpty)
        #expect(!model.shouldPresentActiveScanToolbar)
        #expect(session.journal == saved && session.frozenPlan == nil)
        #expect(try await session.read(source) == bytes)
        #expect(!model.isQueueingStagedCapture && model.hasUnpresentedInitialMedia)
        let accountAction = try #require(CaptureWorkspacePresentationBindings.retainedMediaToastAction(for: model).wrappedValue)
        currentAccount = UUID()
        accountAction()
        model.retryInitialDraftPresentation()
        #expect(model.initialDraftLifecycleTask == nil && session.journal == saved)
        #expect(try await session.read(source) == bytes)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
    }

    /// Opening a capture whose delete stopped part-way used to leave it current
    /// but invisible, which refused every other capture and every new photo.
    @Test func captureThatCannotBeShownReturnsToTheLibraryAndCanBeDeleted() async throws {
        let store = try await SharedMediaCaptureArtifactWriterTests.Store(), owner = try await store.open()
        let accountID = store.base.ownerID
        func session() -> CaptureInitialDraftSession {
            .init(identity: .init(ownerID: accountID, scanID: UUID(), generation: UUID()),
                requireCurrent: {}, resolveOwner: { owner })
        }
        let draft = session()
        _ = try await draft.retain(itemID: UUID(), bytes: PhotoPreparationTestHarness.image(), role: .sourceImage,
            contentType: "image/png", context: .init(origin: .imported, cameraVerticalCenter: nil),
            review: .photo(.init(format: .stillImage, isPro: false, cropDisplaySize: 1,
                quarterTurns: 0, scale: 1, offsetX: 0, offsetY: 0)))
        let saved = try #require(draft.journal)
        var sources = saved.value.sources
        for index in sources.indices { sources[index].state = .discarding }
        _ = try await owner.saveAppCaptureDraftJournal(scanID: draft.identity.scanID,
            generation: draft.identity.generation, replacing: saved, sources: sources, items: saved.value.items)
        let access = CaptureInitialDraftAccess(ownerID: accountID, requireCurrent: {}) { _ in owner }
        let entry = try #require(try await access.savedEntries().first)
        let halfDeleted = try await access.resume(entry)
        await #expect(throws: SharedMediaStorageFailure.closed) {
            _ = try await halfDeleted.reviewPresentation(resources: CaptureDraftPresentationResources())
        }

        let model = workspace(accountID: { accountID })
        try await failToOpen(entry, as: halfDeleted, from: session(), in: model)

        #expect(model.offlineToastMessage?.severity == .error && model.offlineToastMessage?.action == nil)
        #expect(!model.isDraftMutationLocked && model.parkedInitialDrafts.isEmpty)
        #expect(model.libraryDraftActions.read(store.container).drafts == [entry])
        // The next photo starts its own capture instead of joining this one.
        model.initialDraftSession = session()
        #expect(model.canOpenSavedDraft && !model.hasInitialDraftLiability)

        let deleting = try await access.resume(entry)
        for itemID in Set(deleting.sources.map(\.itemID)) { try await deleting.discard(itemID: itemID) }
        #expect(model.libraryDraftActions.read(store.container).drafts.isEmpty)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
    }

    @Test func unsavedOriginalThatCannotBeShownKeepsItsBytesInTheLibrary() async throws {
        let accountID = UUID(), model = workspace(accountID: { accountID })
        func session() -> CaptureInitialDraftSession {
            .init(identity: .init(ownerID: accountID, scanID: UUID(), generation: UUID()),
                requireCurrent: {}, resolveOwner: { throw SharedMediaStorageFailure.unavailable })
        }
        let unsaved = session()
        let entry = CaptureInitialDraftAccess.Entry(identity: unsaved.identity, date: nil)
        let original = CaptureInitialSourceAttempt(itemID: UUID(), bytes: PhotoPreparationTestHarness.image(), role: .sourceImage,
            contentType: "image/png", context: .init(origin: .camera, cameraVerticalCenter: 0.5), review: nil)

        try await failToOpen(entry, as: unsaved, from: session(), in: model, pending: [original])

        let parked = try #require(model.parkedInitialDrafts[entry.id])
        #expect(parked.identity == unsaved.identity && parked.sources.map(\.bytes) == [original.bytes])
        #expect(model.initialDraftPendingSources.isEmpty && !model.isDraftMutationLocked)
    }

    /// A photo refused for lack of room left a toast that could not be closed
    /// and a camera that could not be used.
    @Test func swipingAwayARefusedPhotoFreesCaptureAndKeepsTheOriginal() async throws {
        let accountID = UUID(), model = workspace(accountID: { accountID })
        try #require(model.bindDraftToCurrentAccount())
        let session = CaptureInitialDraftSession(identity: .init(ownerID: accountID, scanID: UUID(), generation: UUID()),
            requireCurrent: {}, resolveOwner: { throw SharedMediaStorageFailure.unavailable })
        let original = CaptureInitialSourceAttempt(itemID: UUID(), bytes: PhotoPreparationTestHarness.image(), role: .sourceImage,
            contentType: "image/png", context: .init(origin: .camera, cameraVerticalCenter: 0.5), review: nil)
        model.initialDraftSession = session
        model.initialDraftPendingSources = [original]
        model.descriptionDraft = .init(freeText: "By the pond")

        let transient = model.initialMediaFailureToast("Try again", after: SharedMediaStorageFailure.busy)
        #expect(transient.title == "Try again" && transient.action == .retry)
        let full = model.initialMediaFailureToast("Try again", after: SharedMediaStorageFailure.capacity)
        #expect(full.title == "There’s no room for another unfinished capture." && full.action == .retry)
        #expect(full.body == "Finish or delete one in Library, then tap Retry.")

        // An ordinary toast times out by itself and never closes the capture.
        model.offlineToastMessage = .error("Different message")
        model.dismissInitialMediaFailure()
        #expect(model.offlineToastMessage != nil && model.initialDraftSession === session)

        model.offlineToastMessage = full
        #expect(model.isDraftMutationLocked)
        model.dismissInitialMediaFailure()
        #expect(model.offlineToastMessage == nil)
        await model.initialDraftLifecycleTask?.value
        #expect(model.initialDraftSession == nil && !model.isDraftMutationLocked && !model.hasInitialDraftLiability)
        #expect(model.parkedInitialDrafts[session.identity.generation]?.sources.map(\.bytes) == [original.bytes])
        #expect(model.descriptionDraft.freeText == "By the pond")
    }

    @Test func swipingAwayAFailureKeepsPhotosAlreadyInTheTray() async throws {
        let store = try await SharedMediaCaptureArtifactWriterTests.Store(), owner = try await store.open()
        let accountID = store.base.ownerID, model = workspace(accountID: { accountID })
        try #require(model.bindDraftToCurrentAccount())
        let session = CaptureInitialDraftSession(identity: .init(ownerID: accountID, scanID: UUID(), generation: UUID()),
            requireCurrent: {}, resolveOwner: { owner })
        _ = try await session.retain(itemID: UUID(), bytes: PhotoPreparationTestHarness.image(), role: .sourceImage,
            contentType: "image/png", context: .init(origin: .imported, cameraVerticalCenter: nil),
            review: .photo(.init(format: .stillImage, isPro: false, cropDisplaySize: 1,
                quarterTurns: 0, scale: 1, offsetX: 0, offsetY: 0)))
        let presentation = try await session.editingPresentation()
        model.initialDraftSession = session
        model.stagedCapture = presentation.capture
        model.initialDraftPendingSources = [.init(itemID: UUID(), bytes: PhotoPreparationTestHarness.image(), role: .sourceImage,
            contentType: "image/png", context: .init(origin: .camera, cameraVerticalCenter: 0.5), review: nil)]
        // A capture already in storage has its slot, so this is not a full library.
        model.offlineToastMessage = model.initialMediaFailureToast("Try again", after: SharedMediaStorageFailure.capacity)
        #expect(model.offlineToastMessage?.title == "Try again")

        model.dismissInitialMediaFailure()

        #expect(model.offlineToastMessage == nil && model.initialDraftSession === session)
        #expect(model.stagedCapture.images.count == 1 && model.initialDraftPendingSources.count == 1)
        #expect(model.canSubmitDraft && model.canDiscardInitialDraft)
        #expect(await presentation.discard())
        #expect(await owner.invalidateAndAwaitForAccountTransition())
    }

    /// The preview composition has no signed-in native owner, so the restore
    /// itself fails. `opened` stands in for the session it had already adopted.
    private func failToOpen(_ entry: CaptureInitialDraftAccess.Entry, as opened: CaptureInitialDraftSession,
                            from idle: CaptureInitialDraftSession, in model: CaptureWorkspaceViewModel,
                            pending: [CaptureInitialSourceAttempt] = []) async throws {
        try #require(model.bindDraftToCurrentAccount())
        model.initialDraftSession = idle
        model.activeSheet = .scans
        try #require(model.resumeSavedInitialDraft(entry))
        let restore = try #require(model.initialDraftLifecycleTask)
        model.initialDraftSession = opened
        model.initialDraftPendingSources = pending
        await restore.value
        await model.initialDraftLifecycleTask?.value
        #expect(model.initialDraftSession == nil && !model.hasInitialDraftLiability)
        #expect(model.initialDraftLifecycleTask == nil && !model.isRestoringInitialDraft)
        #expect(model.stagedCapture.isEmpty && model.descriptionDraft.isEmpty)
    }

    private func workspace(accountID: @escaping @MainActor @Sendable () -> UUID?) -> CaptureWorkspaceViewModel {
        let base = CaptureWorkspaceDependencies.live(diContainer: .preview)
        let submission = CaptureSubmissionDependencies(context: base.submission.context,
            admission: .init(isOnline: { false }, canStartLocally: { _ in false },
                preview: { _ in .unavailable }, accountID: accountID),
            deferredContext: base.submission.deferredContext)
        let dependencies = CaptureWorkspaceDependencies(scan: base.scan, submission: submission,
            controls: base.controls, navigation: base.navigation, stagingToolbar: base.stagingToolbar,
            prepareImage: { _ in nil }, prepareHistoricalAudio: { _ in nil },
            externalImageImports: base.externalImageImports, downloadRefinementImage: { _ in nil },
            prewarmConnections: {}, sharedExplorePostId: { _ in nil }, captureGoalAccountId: { $0?.uuidString },
            requestNotificationAuthorization: { _ in }, feedback: base.feedback)
        return CaptureWorkspaceViewModel(diContainer: .preview, dependencies: dependencies, prewarmHeadersOnInit: false)
    }

    @Test func nativeImportedPhotoRequiresManualIdentifyWithAutomaticSubmissionEnabled() throws {
        let accountID = UUID()
        let model = workspace(accountID: { accountID })
        let settings = model.diContainer.appSettings
        let original = settings.autoSubmitScans
        defer { settings.autoSubmitScans = original }
        settings.autoSubmitScans = true
        let operation = try #require(model.beginReviewedPhotoImport())
        #expect(!model.isAutomaticSubmissionArmed)
        model.completeDraftOperation(operation, succeeded: true)
        #expect(!model.isAutomaticStagedSubmissionPending)
    }

    @Test func toolbarRetriesTheMarkedRequestWithoutRestagingFieldNotes() async throws {
        let h = try SharedMediaNativeAppAdmissionTests.Fixture(), owner = try await h.open()
        var currentAccount: UUID? = h.ownerID
        let model = workspace(accountID: { currentAccount })
        try #require(model.bindDraftToCurrentAccount())
        let session = CaptureInitialDraftSession(identity: .init(ownerID: h.ownerID, scanID: UUID(), generation: UUID()),
            requireCurrent: {}, resolveOwner: { owner })
        model.initialDraftSession = session
        _ = try await session.retain(itemID: UUID(), bytes: PhotoPreparationTestHarness.image(), role: .sourceImage,
            contentType: "image/png", context: .init(origin: .imported, cameraVerticalCenter: nil,
                facts: .init(addedAt: Date(), context: nil)), review: .photo(.init(format: .stillImage, isPro: false,
                    cropDisplaySize: 1, quarterTurns: 0, scale: 1, offsetX: 0, offsetY: 0)))
        let start = try #require(session.journal)
        let funding = ScanFundingReservation(accountId: h.ownerID, scanId: session.identity.scanID.uuidString, source: .paidPro)
        try await session.updateReview(items: start.value.items + [.description(id: UUID(), text: "Saved note")],
            identifyIntent: .init(funding: funding, preferredGoal: nil))
        let marked = try #require(session.requestedReceipt)
        var text = ObservationContext(freeText: "Unsubmitted text")
        #expect(model.isDraftMutationLocked && model.canRetryInitialDraft)
        #expect(model.prepareActiveStagedSubmission(descriptionDraft: &text))
        #expect(model.stagedCapture.observationContexts.isEmpty && text.freeText == "Unsubmitted text" && session.journal == marked)
        model.isCheckingScanAdmission = true
        #expect(!model.prepareActiveStagedSubmission(descriptionDraft: &text))
        model.isCheckingScanAdmission = false
        currentAccount = UUID()
        #expect(!model.prepareActiveStagedSubmission(descriptionDraft: &text))
        try #require(await h.shutdown())
    }

    @Test func recordedVideoRetainsOriginalAndCompanionBeforeLivePreview() async throws {
        let fixture = try await VideoAudioFixture(channels: 2, width: 96, frameCount: 150,
            transform: .init(a: -1, b: 0, c: 0, d: 1, tx: 96, ty: 0))
        defer { fixture.remove() }
        // Match the camera's flat temporary-file custody, including /var spelling.
        let url = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString + ".mp4")
        try FileManager.default.copyItem(at: fixture.videoURL, to: url)
        let producer = CaptureScanTemporaryFileLease(fileURL: url)
        let bytes = try await producer.readOriginal(maximumBytes: 12_582_912)
        let companion = try #require(await CaptureScanVideoAudioExtractor.extract(videoURL: url))
        let audio = try await companion.readOriginal(maximumBytes: 2_700_000)
        let store = try await SharedMediaCaptureArtifactWriterTests.Store(), owner = try await store.open()
        let session = CaptureInitialDraftSession(identity: .init(ownerID: store.base.ownerID,
            scanID: store.input.scanID, generation: store.input.submissionGeneration), requireCurrent: {}, resolveOwner: { owner })
        let itemID = UUID()
        // The camera callback includes a little wall-clock overhead past its five-second limit.
        let recipe = SharedMediaCaptureDraftJournal.VideoRecipe(duration: 5.156708, isPro: true,
            composingCenter: 0.5, scale: 1, offsetX: 0, offsetY: 0, displaySize: nil, quarterTurns: 0)
        let sources = try await session.retainSources([
            .init(itemID: itemID, bytes: bytes, role: .sourceVideo, contentType: "video/mp4",
                context: .init(origin: .camera, cameraVerticalCenter: 0.5), review: .video(recipe)),
            .init(itemID: itemID, bytes: audio, role: .sourceCompanionAudio, contentType: "audio/wav",
                context: .init(origin: .videoAudio, cameraVerticalCenter: nil), review: nil)
        ])
        let saved = try #require(session.journal)
        let presentation = try await CaptureScanVideoMediaPreparer.$preparingFixtureVideo.withValue(true) {
            try await session.editingPresentation()
        }
        let video = try #require(presentation.capture.videos.first)
        #expect(video.id == itemID && video.coverImage != nil)
        let audioPath = try #require(video.audioFilePath)
        #expect(try Data(contentsOf: StagedVideo.localURL(for: audioPath)) == audio)
        #expect(session.journal == saved && session.frozenPlan == nil)
        #expect(try await session.read(sources[0]) == bytes)
        #expect(try await session.read(sources[1]) == audio)
        #expect(await presentation.discard())
        try await producer.discard(); try await companion.discard()
        // Removing disposable playback and producer files never removes the retained sources.
        #expect(try await session.read(sources[0]) == bytes)
        #expect(try await session.read(sources[1]) == audio)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
    }

    @Test(arguments: [false, true])
    func coldVideoUsesOnlyItsRetainedCompanion(hasCompanion: Bool) async throws {
        let store = try await SharedMediaCaptureArtifactWriterTests.Store(), owner = try await store.open()
        let session = CaptureInitialDraftSession(identity: .init(ownerID: store.base.ownerID,
            scanID: store.input.scanID, generation: store.input.submissionGeneration), requireCurrent: {}, resolveOwner: { owner })
        let itemID = UUID(), recordingID = UUID()
        let videoBytes = Data(repeating: 7, count: 96)
        let companionBytes = makeInferenceTestPCM16WAVData(sampleRate: 44_100, sampleAt: { _ in 12 })
        let recordingBytes = makeInferenceTestPCM16WAVData(sampleRate: 44_100, sampleAt: { _ in 24 })
        let extractedBytes = makeInferenceTestPCM16WAVData(sampleRate: 44_100, sampleAt: { _ in 36 })
        let recipe = SharedMediaCaptureDraftJournal.VideoRecipe(duration: 1, isPro: true,
            composingCenter: 0.5, scale: 1, offsetX: 0, offsetY: 0, displaySize: nil, quarterTurns: 0)
        _ = try await session.retain(itemID: itemID, bytes: videoBytes, role: .sourceVideo,
            contentType: "video/mp4", context: .init(origin: .imported, cameraVerticalCenter: nil), review: .video(recipe))
        if hasCompanion {
            _ = try await session.retain(itemID: itemID, bytes: companionBytes, role: .sourceCompanionAudio,
                contentType: "audio/wav", context: .init(origin: .videoAudio, cameraVerticalCenter: nil))
        }
        _ = try await session.retain(itemID: recordingID, bytes: recordingBytes, role: .sourceAudio,
            contentType: "audio/wav", context: .init(origin: .microphone, cameraVerticalCenter: nil))
        let saved = try #require(session.journal)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
        let coldOwner = try await store.open(); try await coldOwner.resumeAppCaptureRoot()
        let cold = try await CaptureInitialDraftSession.reopen(saved, requireCurrent: {}, resolveOwner: { coldOwner })
        let extractedPath = try #require(await FileIOActor.shared.stageHistoryAudio(extractedBytes))
        let presentation = try await CaptureInitialDraftPresentation.make(journal: saved.value, prepareVideo: { request in
            .init(sampledFrames: [], audioFilePath: extractedPath,
                playback: .init(fileURL: request.videoURL, isCompressed: false,
                    originalBytes: videoBytes.count, playbackBytes: videoBytes.count, preparationDuration: 0))
        }, read: { input in try await cold.read(input) })
        #expect(presentation.capture.orderedNodes.map(\.itemID) == [itemID, recordingID])
        let restoredVideo = try #require(presentation.capture.videos.first)
        if hasCompanion {
            let path = try #require(restoredVideo.audioFilePath)
            #expect(try Data(contentsOf: StagedVideo.localURL(for: path)) == companionBytes)
        } else { #expect(restoredVideo.audioFilePath == nil) }
        let recording = try #require(presentation.capture.audios.first)
        #expect(try Data(contentsOf: StagedVideo.localURL(for: recording.filePath)) == recordingBytes)
        #expect(!FileManager.default.fileExists(atPath: StagedVideo.localURL(for: extractedPath).path))
        #expect(cold.journal == saved && cold.frozenPlan == nil)
        await presentation.discard()
        for path in presentation.ownedPaths {
            #expect(!FileManager.default.fileExists(atPath: StagedVideo.localURL(for: path).path))
        }
        #expect(await coldOwner.invalidateAndAwaitForAccountTransition())
    }

    @Test func coldEditingPreservesIdentityOrderAndSelectionAndRejectsFrozenProjection() async throws {
        let store = try await SharedMediaCaptureArtifactWriterTests.Store(), owner = try await store.open()
        let session = CaptureInitialDraftSession(identity: .init(ownerID: store.base.ownerID,
            scanID: store.input.scanID, generation: store.input.submissionGeneration), requireCurrent: {}, resolveOwner: { owner })
        let image = UIGraphicsImageRenderer(size: .init(width: 32, height: 32)).image { drawing in
            UIColor.green.setFill(); drawing.fill(.init(x: 0, y: 0, width: 32, height: 32))
        }
        let bytes = try #require(image.jpegData(compressionQuality: 0.8))
        let selection = NormalizedImageFocusRegion(x: 0.2, y: 0.2, width: 0.6, height: 0.6, source: .userSelection)
        let recipe = SharedMediaNativePreparationRecipe(format: .selectedStillImage, isPro: false,
            cropDisplaySize: 100, quarterTurns: 1, scale: 1, offsetX: 0, offsetY: 0, sourceSelection: selection)
        let firstID = UUID(), secondID = UUID(), noteID = UUID()
        let first = try await session.retain(itemID: firstID, bytes: bytes, role: .sourceImage,
            contentType: "image/jpeg", context: .init(origin: .imported, cameraVerticalCenter: nil), review: .photo(recipe))
        let second = try await session.retain(itemID: secondID, bytes: bytes, role: .sourceImage,
            contentType: "image/jpeg", context: .init(origin: .imported, cameraVerticalCenter: nil), review: .photo(recipe))
        try await session.updateReview(items: [.photo(id: secondID, source: second.id, recipe: recipe),
            .description(id: noteID, text: "Synthetic editing note"), .photo(id: firstID, source: first.id, recipe: recipe)])
        let saved = try #require(session.journal)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
        let coldOwner = try await store.open(); try await coldOwner.resumeAppCaptureRoot()
        let cold = try await CaptureInitialDraftSession.reopen(saved, requireCurrent: {}, resolveOwner: { coldOwner })
        let presentation = try await cold.editingPresentation()
        #expect(presentation.capture.orderedNodes.map(\.itemID) == [secondID, noteID, firstID])
        #expect(presentation.capture.images.map(\.original.id) == [secondID, firstID])
        #expect(presentation.capture.images.allSatisfy { $0.original.manualSourceSelection == selection && $0.original.lastCropQuarterTurns == 1 })
        #expect(presentation.capture.images.allSatisfy { $0.original.image.size.width <= 2048 && !$0.displayData.isEmpty })
        #expect(presentation.ownedPaths.isEmpty && cold.journal == saved && cold.frozenPlan == nil)
        let plan = try await cold.prepare(items: [.photo(second, recipe), .description("Synthetic editing note"), .photo(first, recipe)])
        await #expect(throws: (any Error).self) { _ = try await cold.editingPresentation() }
        #expect(cold.frozenPlan == plan)
        // Preparing pixels in memory has not yet frozen a durable request.
        await #expect(throws: (any Error).self) {
            _ = try await cold.reviewPresentation(resources: CaptureDraftPresentationResources())
        }
        try coldOwner.configureCaptureSubmissionWritingForTesting { point in
            if point == .beforeSave { throw SharedMediaStorageFailure.unavailable }
        }
        await #expect(throws: (any Error).self) {
            _ = try await cold.accept(context: SharedMediaCaptureSubmissionContextTests.context(plan))
        }
        // The injected submission fault closes dispatch. Read its durable
        // checkpoint through a fresh context, then reopen the root as an app
        // restart would; a closed writer is not a recovery reader.
        let read = ModelContext(store.container); read.autosaveEnabled = false
        let frozenJournal = try #require(try SharedMediaCaptureDraftJournalReceipt.matching(
            scanID: plan.scanID, generation: plan.generation, context: read))
        #expect(frozenJournal.value.phase == .preparing)
        #expect(await coldOwner.invalidateAndAwaitForAccountTransition())
        let recoveryOwner = try await store.open()
        try await recoveryOwner.resumeAppCaptureRoot()
        let frozen = try await CaptureInitialDraftSession.reopen(frozenJournal, requireCurrent: {}, resolveOwner: { recoveryOwner })
        let readOnly = try await frozen.reviewPresentation(resources: CaptureDraftPresentationResources())
        #expect(readOnly.capture.orderedNodes.map(\.itemID) == [secondID, noteID, firstID])
        #expect(readOnly.capture.images.allSatisfy { !$0.original.allowsReframing })
        #expect(readOnly.capture.images.allSatisfy { $0.original.manualSourceSelection == selection })
        #expect(frozen.journal == frozenJournal && frozen.frozenPlan == plan)
        await readOnly.discard()
        await presentation.discard()
        #expect(await recoveryOwner.invalidateAndAwaitForAccountTransition())
    }
}
