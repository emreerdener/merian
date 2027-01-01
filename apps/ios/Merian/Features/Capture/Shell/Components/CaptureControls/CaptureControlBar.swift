import SwiftData
import SwiftUI

/// A horizontal control bar pinned to the bottom of the Capture workspace.
/// It orchestrates the primary capture action and the mode-specific secondary
/// controls while retaining view-owned task and lifecycle timing.
struct CaptureControlBar: View {
    @Environment(\.captureChromeLayout) private var chromeLayout
    @Bindable var viewModel: CaptureWorkspaceViewModel
    let captureMode: CaptureMode
    @Binding var observationContext: ObservationContext
    let isSuppressed: Bool
    /// An opaque review layer fades over the bar; keep it drawn underneath.
    var isCoveredByReview = false
    let coordinator: CaptureActionCoordinator

    @Environment(CameraManager.self) private var cameraManager
    @Environment(PhotoLibraryManager.self) private var photoLibraryManager
    @Environment(SpeechManager.self) private var speechManager
    @Environment(AudioCaptureManager.self) private var audioCaptureManager
    @Environment(AppSettings.self) private var appSettings
    @Environment(\.modelContext) private var modelContext
    @Environment(\.scenePhase) private var scenePhase

    @State private var audioRecordingStartTask: Task<Void, Never>?
    @State private var audioDiscardConfirmationPath: String?

    private var isRefining: Bool {
        viewModel.isReanalyzing
    }

    private var presentation: CaptureControlBarPresentation {
        let capacityLimit = viewModel.stagedCaptureLimit
        return CaptureControlBarPresentation(
            captureMode: captureMode,
            totalStagedItems: viewModel.stagedCapture.physicalItemCount,
            availableStagedSlots: viewModel.availableStagedCaptureSlots,
            capacityLimit: capacityLimit,
            hasStagedVisualMedia: viewModel.stagedCapture.hasVisualMedia,
            hasStagedAudio: !viewModel.stagedCapture.audios.isEmpty,
            hasStagedDescription:
                !viewModel.stagedCapture.observationContexts.isEmpty,
            isRefining: isRefining,
            autoSubmitScans: appSettings.autoSubmitScans,
            isVideoRecording: viewModel.isVideoRecording,
            isAudioRecording: audioCaptureManager.isRecording,
            hasPendingAudio: audioCaptureManager.pendingPlaybackPath != nil,
            isCheckingScanAdmission: viewModel.isCheckingScanAdmission,
            isStagingRefinement: viewModel.isStagingRefinement,
            isDescriptionEmpty: observationContext.isEmpty,
            canStageRefinementDescription: viewModel.stagedCapture.canStageRefinementDescription,
            isCapturing: viewModel.isCapturing,
            isPreparingVideo: viewModel.isPreparingVideo,
            isDraftReadyForSubmission: viewModel.isDraftReadyForSubmission
        )
    }

    private func primaryActionPresentation(
        for presentation: CaptureControlBarPresentation
    ) -> CapturePrimaryActionPresentation {
        CapturePrimaryActionPresentation(
            captureMode: captureMode,
            willStageOnly: presentation.willStageOnly,
            isInputActive: presentation.isInputActive,
            isVisualCaptureAllowed:
                viewModel.isCaptureControlVisualCaptureAllowed,
            isVideoRecording: viewModel.isVideoRecording,
            videoRecordingProgress: viewModel.videoRecordingProgress,
            audioState: CaptureButtonAudioState(
                isRecording: audioCaptureManager.isRecording,
                isPaused: audioCaptureManager.isPaused,
                hasPendingRecording:
                    audioCaptureManager.pendingPlaybackPath != nil
            ),
            audioRecordingProgress: audioCaptureManager.recordingProgress,
            isCapturing: viewModel.isCapturing
        )
    }

    var body: some View {
        let presentation = presentation

        VStack {
            Spacer()

            #if DEBUG && targetEnvironment(simulator)
            if captureMode == .visual {
                CaptureDebugReplayMenu(
                    viewModel: viewModel,
                    isAvailable: !isSuppressed && observationContext.isEmpty
                        && !coordinator.isDictationRequested
                )
            }
            #endif

            HStack(alignment: .center) {
                leadingControls(presentation)
                Spacer()
                primaryAction(presentation)
                Spacer()
                trailingControls(presentation)
            }
            .padding(.bottom, chromeLayout.bottomInset)
        }
        .onChange(of: captureMode) { _, newMode in
            if newMode != .audio {
                audioDiscardConfirmationPath = nil
                cancelPendingAudioTransition()
            }
        }
        .onChange(of: audioCaptureManager.pendingPlaybackPath) { _, _ in
            audioDiscardConfirmationPath = nil
        }
        .onChange(of: isSuppressed) { _, suppressed in
            if suppressed {
                audioDiscardConfirmationPath = nil
            }
        }
        .onChange(of: scenePhase) { _, newPhase in
            if newPhase != .active {
                audioDiscardConfirmationPath = nil
                cancelPendingAudioTransition()
            }
        }
        .onDisappear {
            audioDiscardConfirmationPath = nil
            cancelPendingAudioTransition()
        }
        .transition(.move(edge: .bottom).combined(with: .opacity))
        .animation(
            .spring(response: 0.35, dampingFraction: 0.8),
            value: viewModel.stagedCapture.images.count
        )
        .animation(
            .spring(response: 0.35, dampingFraction: 0.8),
            value: viewModel.stagedCapture.videos.count
        )
        .opacity(isSuppressed && !isCoveredByReview ? 0 : 1)
        .allowsHitTesting(!isSuppressed)
        .accessibilityHidden(isSuppressed)
    }

    private func leadingControls(
        _ presentation: CaptureControlBarPresentation
    ) -> some View {
        ZStack(alignment: .leading) {
            if presentation.showsPhotoLibrary {
                PhotoLibraryButton(
                    selectedPhotoItems: $viewModel.selectedPhotoItems,
                    latestThumbnail: photoLibraryManager.latestThumbnail,
                    maxSelectionCount: viewModel.photoPickerSelectionLimit,
                    isAvailable: presentation.isPhotoLibraryAvailable,
                    onRequestPickerPresentation: {
                        await viewModel.requestPhotoPickerEntryAdmission(
                            maximumSelectionCount: viewModel.photoPickerSelectionLimit
                        )
                    },
                    onPresentationChange: { viewModel.isPhotoLibraryPresented = $0 }
                )
                .opacity(
                    presentation.showsPhotoLibrary
                        ? (presentation.isAtCapacity ? 0.5 : 1)
                        : 0
                )
                .allowsHitTesting(presentation.isPhotoLibraryAvailable)
                .accessibilityHidden(!presentation.showsPhotoLibrary)
            }

            if presentation.showsVideoCancel {
                CaptureVideoCancelButton(onTap: cancelVideoCapture)
                    .opacity(presentation.showsVideoCancel ? 1 : 0)
                    .allowsHitTesting(presentation.showsVideoCancel)
                    .accessibilityHidden(!presentation.showsVideoCancel)
            }

            if presentation.showsPromptList {
                CapturePromptListButton(onTap: showPromptList)
                    .opacity(presentation.showsPromptList ? 1 : 0)
                    .allowsHitTesting(presentation.showsPromptList)
                    .accessibilityHidden(!presentation.showsPromptList)
            }

            if presentation.showsAudioDelete {
                CaptureAudioDeleteButton(
                    isRecording: audioCaptureManager.isRecording,
                    onTap: deleteAudioRecording
                )
                .confirmationDialog(
                    "Discard this recording?",
                    isPresented: Binding(
                        get: { audioDiscardConfirmationPath != nil },
                        set: { if !$0 { audioDiscardConfirmationPath = nil } }
                    ),
                    titleVisibility: .visible,
                    presenting: audioDiscardConfirmationPath
                ) { recordingPath in
                    Button("Discard Recording", role: .destructive) {
                        guard captureMode == .audio,
                              !isSuppressed,
                              scenePhase == .active,
                              !audioCaptureManager.isRecording,
                              audioCaptureManager.pendingPlaybackPath == recordingPath
                        else { return }
                        if let operation = viewModel.audioDraftOperation {
                            viewModel.completeDraftOperation(operation, succeeded: false)
                            viewModel.audioDraftOperation = nil
                        }
                        audioCaptureManager.discardPending()
                    }
                    Button("Cancel", role: .cancel) {}
                } message: { _ in
                    Text("This recording will be permanently deleted.")
                }
                .opacity(presentation.showsAudioDelete ? 1 : 0)
                .allowsHitTesting(presentation.showsAudioDelete)
                .accessibilityHidden(!presentation.showsAudioDelete)
            }
        }
        .frame(width: 82, height: 50)
        .animation(.easeInOut(duration: 0.2), value: captureMode)
        .animation(
            .easeInOut(duration: 0.2),
            value: viewModel.isVideoRecording
        )
        .animation(
            .easeInOut(duration: 0.2),
            value: audioCaptureManager.isRecording
        )
        .animation(
            .easeInOut(duration: 0.2),
            value: audioCaptureManager.pendingPlaybackPath == nil
        )
    }

    private func primaryAction(
        _ presentation: CaptureControlBarPresentation
    ) -> some View {
        CapturePrimaryActionButton(
            presentation: primaryActionPresentation(for: presentation),
            isInteractionEnabled:
                !isSuppressed && !presentation.isPrimaryActionDisabled,
            onAction: handlePrimaryAction,
            onVisualLongPress: handleVisualLongPress,
            onHapticFeedback: viewModel.performCaptureControlHapticFeedback
        )
        .animation(.easeInOut(duration: 0.2), value: captureMode)
        .opacity(captureMode == .describe && viewModel.shouldPresentActiveScanToolbar ? 0 : (presentation.isPrimaryActionDisabled ? 0.5 : 1))
        .allowsHitTesting(!(captureMode == .describe && viewModel.shouldPresentActiveScanToolbar))
        .accessibilityHidden(captureMode == .describe && viewModel.shouldPresentActiveScanToolbar)
        .disabled(presentation.isPrimaryActionDisabled)
    }

    private func trailingControls(
        _ presentation: CaptureControlBarPresentation
    ) -> some View {
        ZStack {
            if presentation.showsFlash {
                CaptureFlashButton(
                    isFlashEnabled: cameraManager.isFlashEnabled,
                    onToggleFlash: toggleFlash
                )
                .opacity(
                    presentation.showsFlash
                        ? (presentation.isAtCapacity ? 0.5 : 1)
                        : 0
                )
                .allowsHitTesting(presentation.isFlashAvailable)
                .accessibilityHidden(!presentation.showsFlash)
            }

            if presentation.showsDictation {
                CaptureDescribeDictationButton(
                    isRecording: coordinator.isDictationRequested,
                    audioLevel: speechManager.audioLevel,
                    onTap: toggleDictation
                )
                .opacity(presentation.showsDictation ? 1 : 0)
                .allowsHitTesting(presentation.showsDictation)
                .accessibilityHidden(!presentation.showsDictation)
            }

            // Mount only the active audio action. An invisible playback button
            // must not share Finish recording's hit/accessibility target.
            if presentation.showsAudioDone {
                CaptureAudioDoneButton(onTap: finishAudioRecording)
            } else if presentation.showsAudioReview {
                CaptureAudioReviewPlayButton(
                    isPlaying: audioCaptureManager.isPlaying,
                    onTap: toggleAudioReviewPlayback
                )
            }
        }
        .frame(width: 82, height: 50)
        .animation(.easeInOut(duration: 0.2), value: captureMode)
        .animation(
            .easeInOut(duration: 0.2),
            value: audioCaptureManager.isRecording
        )
        .animation(
            .easeInOut(duration: 0.2),
            value: audioCaptureManager.pendingPlaybackPath == nil
        )
    }

    private func handlePrimaryAction() {
        switch captureMode {
        case .visual:
            handleVisualAction()
        case .audio:
            handleAudioAction()
        case .describe:
            handleDescribeAction()
        }
    }

    private func handleVisualAction() {
        if viewModel.isVideoRecording {
            viewModel.performCaptureControlHapticFeedback(
                .mediumPulse(.videoStop)
            )
            viewModel.stopVideoCapture()
        } else {
            viewModel.executeCapture(emitHaptic: false)
        }
    }

    private func handleVisualLongPress() {
        if viewModel.isCaptureControlProVideoAvailable {
            viewModel.startVideoCapture()
        } else {
            viewModel.presentCaptureControlPaywall()
        }
    }

    private func handleAudioAction() {
        if audioCaptureManager.pendingPlaybackPath != nil {
            retryPendingAudio()
        } else if audioCaptureManager.isRecording {
            if audioCaptureManager.isPaused {
                audioCaptureManager.resumeRecording()
            } else {
                audioCaptureManager.pauseRecording()
            }
        } else {
            startAudioRecording()
        }
    }

    private func retryPendingAudio() {
        guard audioRecordingStartTask == nil else { return }
        audioRecordingStartTask = Task {
            defer { audioRecordingStartTask = nil }
            guard viewModel.hasAvailableStagedCaptureSlot else { return }
            guard let operation = viewModel.audioDraftOperation,
                  viewModel.draftSession.contains(operation),
                  operation.id == audioCaptureManager.recordingID else { return }
            viewModel.revokeAutomaticSubmission()
            audioCaptureManager.retryStaging()
        }
    }

    private func startAudioRecording() {
        guard audioRecordingStartTask == nil,
              let operation = viewModel.beginDraftOperation() else { return }
        viewModel.audioDraftOperation = operation
        audioRecordingStartTask = Task {
            var started = false
            defer {
                audioRecordingStartTask = nil
                if !started {
                    viewModel.completeDraftOperation(operation, succeeded: false)
                    viewModel.audioDraftOperation = nil
                }
            }
            do {
                guard viewModel.hasAvailableStagedCaptureSlot else { return }
                guard scenePhase == .active, viewModel.draftSession.contains(operation) else { return }
                try await audioCaptureManager
                    .requestMicrophonePermissionForRecording()
                try Task.checkCancellation()

                await cameraManager.stopSessionAndWait()
                try Task.checkCancellation()
                guard scenePhase == .active, viewModel.draftSession.contains(operation) else { return }
                if viewModel.usesInitialDraftComposition {
                    try await viewModel.startInitialRecording(audioCaptureManager, operation: operation,
                        boostPreview: appSettings.boostRecordingPreviewsEnabled)
                } else {
                    try await audioCaptureManager.startRecording(
                        recordingID: operation.id,
                        boostRecordingPreview: appSettings.boostRecordingPreviewsEnabled
                    )
                }
                started = true
            } catch is CancellationError {
                // Expected when the user leaves audio mode during startup.
            } catch {
                await MainActor.run {
                    viewModel.offlineToastMessage = .error(
                        error.localizedDescription
                    )
                }
            }
        }
    }

    private func handleDescribeAction() {
        viewModel.dismissCaptureControlKeyboard()
        Task { @MainActor in
            let didSubmit = await viewModel.submitDescribe(
                observationContext: observationContext,
                modelContext: modelContext
            )
            if didSubmit {
                coordinator.isDictationRequested = false
            }
        }
    }

    private func cancelVideoCapture() {
        viewModel.performCaptureControlHapticFeedback(
            .mediumPulse(.videoCancel)
        )
        viewModel.cancelVideoCapture()
    }

    private func showPromptList() {
        viewModel.performCaptureControlHapticFeedback(
            .mediumPulse(.describeTableOfContents)
        )
        coordinator.tocRequestID = UUID()
    }

    private func deleteAudioRecording() {
        viewModel.performCaptureControlHapticFeedback(
            .mediumPulse(.audioCancel)
        )
        if audioCaptureManager.isRecording {
            if let operation = viewModel.audioDraftOperation {
                viewModel.completeDraftOperation(operation, succeeded: false)
                viewModel.audioDraftOperation = nil
            }
            audioCaptureManager.cancelRecording()
        } else {
            audioDiscardConfirmationPath = audioCaptureManager.pendingPlaybackPath
        }
    }

    private func toggleFlash() {
        viewModel.triggerMediumFeedback()
        cameraManager.toggleFlash()
    }

    private func toggleDictation() {
        viewModel.performCaptureControlHapticFeedback(
            .mediumPulse(.describeDictation)
        )
        coordinator.isDictationRequested.toggle()
    }

    private func finishAudioRecording() {
        viewModel.performCaptureControlHapticFeedback(.focusSnap(.audioDone))
        audioCaptureManager.stopRecordingEarly()
    }

    private func toggleAudioReviewPlayback() {
        if audioCaptureManager.isPlaying {
            viewModel.performCaptureControlHapticFeedback(
                .lightImpact(.audioReviewPause, intensity: 0.55)
            )
            audioCaptureManager.stopPlayback()
        } else {
            viewModel.performCaptureControlHapticFeedback(
                .mediumPulse(.audioReviewPlay)
            )
            audioCaptureManager.playPendingRecording()
        }
    }

    private func cancelPendingAudioTransition() {
        audioRecordingStartTask?.cancel()
        audioCaptureManager.cancelPendingRecordingTransition()
        audioCaptureManager.stopPlayback()
    }
}
