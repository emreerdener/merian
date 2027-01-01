import Combine
import SwiftData
import SwiftUI

struct CaptureWorkspaceOrchestrationModifier: ViewModifier {
    @Environment(CameraManager.self) private var cameraManager
    @Environment(PhotoLibraryManager.self) private var photoLibraryManager
    @Environment(InferenceEngine.self) private var inferenceEngine
    @Environment(AudioCaptureManager.self) private var audioCaptureManager
    @Environment(RevenueCatManager.self) private var revenueCatManager
    @Environment(UsageManager.self) private var usageManager
    @Environment(AppSettings.self) private var appSettings
    @Environment(ProfileViewModel.self) private var profileViewModel
    @Environment(SupabaseManager.self) private var supabaseManager
    @Environment(ActiveCaptureGoalStore.self) private var activeCaptureGoalStore
    @Environment(AppRouteCoordinator.self) private var appRouteCoordinator
    @Environment(\.modelContext) private var modelContext
    @Environment(\.scenePhase) private var scenePhase

    @Query(
        filter: #Predicate<LocalScanRecord> { $0.isBiological == true },
        sort: \LocalScanRecord.timestamp,
        order: .reverse
    ) private var messageShareCacheRecords: [LocalScanRecord]

    @State private var hasStartedEnvironmentContext = false
    // Remain occupied through the animation, until the matching onDismiss callback.
    @State private var rootPresentationAwaitingDismissal = false

    let viewModel: CaptureWorkspaceViewModel
    let coordinator: CaptureActionCoordinator
    @Binding var isViewfinderVisible: Bool
    @Binding var captureMode: CaptureMode
    @Binding var observationContext: ObservationContext
    let describePromptViewModel: DescribePromptViewModel
    @Binding var isDescribeQuestionsSheetPresented: Bool
    @Binding var isKeyboardVisible: Bool
    @Binding var captureGoalIndicatorExpansionState:
        CaptureGoalIndicatorExpansionState
    @Binding var stagedDescriptionEditIndex: Int?
    @Binding var stagedAudioReviewIndex: Int?
    @Binding var stagedVideoReviewIndex: Int?
    @Binding var showFeedbackSurvey: Bool
    @Binding var hasEvaluatedFeedbackSurveyPrompt: Bool
    @Binding var feedbackSurveyPromptPending: Bool
    @Binding var feedbackSurveyPresentedProactively: Bool
    @Binding var feedbackSurveyForegroundCompletionScanId: String?
    let preferredFieldTripGoal: FieldTripPreferredGoal?

    func body(content: Content) -> some View {
        eventContent(content)
            .onChange(of: isCameraUncovered, initial: true) { _, visible in
                isViewfinderVisible = visible
                // A deferred route can finish after the sheet's onDismiss.
                // Restore only once every presentation and route fence clears.
                if visible { cameraManager.startSession() }
            }
            .onChange(of: viewModel.activePresentation, initial: true) { _, presentation in
                if presentation != nil { rootPresentationAwaitingDismissal = true }
            }
            .onChange(of: isFeaturePresentationAwaitingCallback, initial: true) { _, occupied in
                if occupied { viewModel.isFeaturePresentationAwaitingDismissal = true }
            }
            .onChange(of: viewModel.mediaReviewPresentationID) { old, new in
                // The inline review layer has no onDismiss; its fade-out completion
                // releases this ID.
                if old != nil, new == nil { handleFeaturePresentationDismissed() }
            }
            .onChange(of: viewModel.fieldNotesSession?.id) { old, new in
                if old != nil, new == nil, viewModel.mediaReviewPresentationID == nil {
                    handleFeaturePresentationDismissed()
                }
            }
    }

    private var isCameraUncovered: Bool {
        scenePhase == .active && captureMode == .visual
            && viewModel.activePresentation == nil
            && !viewModel.isRootPresentationDismissing
            && !rootPresentationAwaitingDismissal
            && !viewModel.isPhotoLibraryPresented
            && !isFeaturePresentationOccupied
            && !viewModel.isFeaturePresentationAwaitingDismissal
            && appRouteCoordinator.inFlightRequest == nil
            && appRouteCoordinator.nextRequestID == nil
    }

    private var messageShareCacheSignature: String {
        viewModel.messageShareCacheSignature(
            records: messageShareCacheRecords,
            defaultGeoprivacy: profileViewModel.defaultGeoprivacy
        )
    }

    private var currentAccountId: String? {
        viewModel.captureGoalAccountId(
            for: supabaseManager.currentUser?.id
        )
    }

    private var isFeaturePresentationOccupied: Bool {
        isFeaturePresentationAwaitingCallback || viewModel.isFieldNotesOccupied
    }

    // Inline notes owns its lifetime through animation and persistence. Sheets and
    // inline review need the separate latch released when their dismissal finishes.
    private var isFeaturePresentationAwaitingCallback: Bool {
        stagedDescriptionEditIndex != nil
            || isDescribeQuestionsSheetPresented
            || stagedAudioReviewIndex != nil
            || stagedVideoReviewIndex != nil
            || showFeedbackSurvey
            || viewModel.imageToCrop != nil
            || viewModel.mediaReviewPresentationID != nil
    }

    private func lifecycleContent(_ content: Content) -> some View {
        content
            .modifier(CaptureWorkspacePresentationModifier(
                viewModel: viewModel,
                messageShareCacheRecords: messageShareCacheRecords,
                defaultGeoprivacy: profileViewModel.defaultGeoprivacy,
                canStartProScan: revenueCatManager.canStartProScan,
                messageShareCacheSignature: messageShareCacheSignature,
                feedbackPromptSignature: feedbackPromptSignature,
                observationContext: $observationContext,
                describePromptViewModel: describePromptViewModel,
                isDescribeQuestionsSheetPresented:
                    $isDescribeQuestionsSheetPresented,
                stagedDescriptionEditIndex: $stagedDescriptionEditIndex,
                stagedAudioReviewIndex: $stagedAudioReviewIndex,
                stagedVideoReviewIndex: $stagedVideoReviewIndex,
                showFeedbackSurvey: $showFeedbackSurvey,
                onArmFeedbackSurveyPrompt: armFeedbackSurveyPromptIfEligible,
                onFeedbackSurveyDismissal: handleFeedbackSurveyDismissal,
                onFeaturePresentationDismissed:
                    handleFeaturePresentationDismissed,
                onRootPresentationDismissed: handleRootPresentationDismissed
            ))
        .onAppear {
            isViewfinderVisible = isCameraUncovered
            #if DEBUG
            UITestSeedCoordinator.prepareStagedAudioReviewIfNeeded(
                viewModel: viewModel
            )
            #endif
            viewModel.updateNotificationSuppression()
            if isCameraUncovered {
                cameraManager.startSession()
            }
            photoLibraryManager.startObservingAndFetch()
            startEnvironmentContextIfPossible()
            viewModel.importPendingExternalImageIfPossible()
            activeCaptureGoalStore.activate(accountId: currentAccountId)
            if FeatureFlags.isEnabled(.fieldTrips) {
                Task {
                    await activeCaptureGoalStore.refreshIfStale(
                        accountId: currentAccountId
                    )
                }
            }
        }
        .onDisappear {
            viewModel.dismissNativeRecovery()
            isViewfinderVisible = false
            viewModel.handleVisualCaptureInterruption()
            cameraManager.stopSession()
            audioCaptureManager.reset()
            viewModel.stopLiveEnvironmentContextTracking()
            hasStartedEnvironmentContext = false
        }
        .onReceive(
            CaptureWorkspaceKeyboardService.willShowNotifications
                .receive(on: DispatchQueue.main)
        ) { notification in
            guard captureMode == .describe else {
                restoreBottomChrome(animated: false)
                return
            }
            guard isSoftwareKeyboardVisible(from: notification) else {
                restoreBottomChrome(animated: false)
                return
            }
            withAnimation(.easeOut(duration: 0.25)) { isKeyboardVisible = true }
        }
        .onReceive(
            CaptureWorkspaceKeyboardService.willHideNotifications
                .receive(on: DispatchQueue.main)
        ) { _ in
            withAnimation(.easeOut(duration: 0.25)) { isKeyboardVisible = false }
        }
        .onChange(of: viewModel.selectedPhotoItems) { _, newItems in
            viewModel.handlePhotoPickerSelection(newItems: newItems, modelContext: modelContext)
        }
        .onChange(of: viewModel.isAutomaticStagedSubmissionPending) { _, pending in
            guard pending, let attempt = viewModel.draftSession.automaticAttempt else { return }
            Task { @MainActor in
                guard viewModel.draftSession.automaticAttempt == attempt else { return }
                guard viewModel.shouldAutoSubmitStagedCapture else {
                    viewModel.finishAutomaticStagedSubmissionAttempt()
                    return
                }
                await viewModel.submitStagedCapture(modelContext: modelContext, preferredGoal: preferredFieldTripGoal)
            }
        }
        .onChange(of: appSettings.autoSubmitRevision) { _, revision in
            if viewModel.automaticPreferenceRevision != revision { viewModel.revokeAutomaticSubmission() }
        }
        .onChange(of: viewModel.imageToCrop != nil) { _, isCropPresented in
            handleCropPresentationChange(isCropPresented: isCropPresented)
        }
    }

    private func stateContent(_ content: Content) -> some View {
        lifecycleContent(content)
        .onChange(of: viewModel.diContainer.offlineQueueManager.requestedIdentificationRevision) { _, _ in
            Task { await viewModel.reconcileRequestedIdentification() }
        }
        .onChange(of: viewModel.diContainer.nativeMediaLifecycle.sceneLifecycle.resumeRevision) { _, _ in
            viewModel.handleNativeMediaSceneResume()
        }
        .onChange(of: scenePhase) { _, newPhase in
            viewModel.handleScenePhaseChange(
                newPhase,
                captureMode: captureMode,
                cameraManager: cameraManager,
                audioCaptureManager: audioCaptureManager,
                isPresentationOccupied: isFeaturePresentationOccupied || viewModel.isFeaturePresentationAwaitingDismissal
                    || rootPresentationAwaitingDismissal || viewModel.isRootPresentationDismissing
            )
            if newPhase == .active {
                viewModel.importPendingExternalImageIfPossible()
                if FeatureFlags.isEnabled(.fieldTrips) {
                    Task {
                        await activeCaptureGoalStore.refreshIfStale(
                            accountId: currentAccountId
                        )
                    }
                }
            }
        }
        .onChange(of: captureMode) { _, newMode in
            captureGoalIndicatorExpansionState =
                captureGoalIndicatorExpansionState.preservingOnly(in: newMode)
            if newMode != .describe {
                dismissCaptureKeyboardAndRestoreChrome()
            }
            viewModel.handleCaptureModeChange(
                newMode,
                scenePhase: scenePhase,
                cameraManager: cameraManager,
                audioCaptureManager: audioCaptureManager,
                isPresentationOccupied: isFeaturePresentationOccupied || viewModel.isFeaturePresentationAwaitingDismissal
                    || rootPresentationAwaitingDismissal || viewModel.isRootPresentationDismissing
            )
            if newMode == .visual, FeatureFlags.isEnabled(.fieldTrips) {
                Task {
                    await activeCaptureGoalStore.refreshIfStale(
                        accountId: currentAccountId
                    )
                }
            }
        }

        .onChange(of: supabaseManager.currentUser?.id) { oldUserId, newUserId in
            viewModel.handleDraftAccountChange()
            guard viewModel.captureGoalAccountId(
                for: oldUserId
            ) != viewModel.captureGoalAccountId(
                for: newUserId
            ) else {
                return
            }
            captureGoalIndicatorExpansionState = .collapsed
            activeCaptureGoalStore.activate(accountId: currentAccountId)
            guard FeatureFlags.isEnabled(.fieldTrips) else { return }
            Task {
                await activeCaptureGoalStore.refreshIfStale(
                    accountId: currentAccountId
                )
            }
        }
        .onChange(of: supabaseManager.authSessionGeneration) { _, _ in
            viewModel.handleDraftAccountChange()
        }
        .onChange(of: supabaseManager.isAuthTransitionInProgress) { _, active in
            if !active {
                Task { @MainActor in
                    guard scenePhase == .active else { return }
                    _ = await viewModel.diContainer.nativeMediaLifecycle.resumeNativeMediaScene(for: supabaseManager)
                }
            }
        }
        .onChange(of: supabaseManager.libraryAccountRecoveryRequired) { _, blocked in
            if !blocked {
                Task { @MainActor in
                    guard scenePhase == .active else { return }
                    _ = await viewModel.diContainer.nativeMediaLifecycle.resumeNativeMediaScene(for: supabaseManager)
                }
            }
        }
        .onChange(of: supabaseManager.librarySignOutRecoveryPending) { _, blocked in
            if !blocked {
                Task { @MainActor in
                    guard scenePhase == .active else { return }
                    _ = await viewModel.diContainer.nativeMediaLifecycle.resumeNativeMediaScene(for: supabaseManager)
                }
            }
        }
        .onChange(of: appSettings.showsCaptureGoalProgress) { _, isVisible in
            captureGoalIndicatorExpansionState =
                captureGoalIndicatorExpansionState.preservingOnly(
                    whenVisible: isVisible
                )
        }

        .onChange(of: viewModel.activeSheet) { _, newSheet in
            viewModel.updateNotificationSuppression()

            if newSheet != nil {
                viewModel.handleVisualCaptureInterruption()
                cameraManager.stopSession()
            } else if isCameraUncovered {
                // Strictly guard the un-pause with `scenePhase == .active`, ensuring the
                // startSession() hardware call can never fire indiscriminately during
                // backgrounding transitions when the UI naturally dismisses sheets.
                cameraManager.startSession()
            }

        }
        .onChange(of: inferenceEngine.isProcessing) { _, isStillProcessing in
            viewModel.handleInferenceProcessingChange(isStillProcessing: isStillProcessing)
        }
        .onChange(of: usageManager.showPaywall, initial: true) { _, isRequested in
            viewModel.handlePaywallPresentationRequest(isRequested: isRequested)
        }
        .onChange(of: isFeaturePresentationOccupied) { _, isOccupied in
            if isOccupied {
                viewModel.handleVisualCaptureInterruption()
                cameraManager.stopSession()
            }
        }
    }

    private func eventContent(_ content: Content) -> some View {
        stateContent(content)
        .task(id: appRouteCoordinator.nextRequestID) {
            viewModel.consumeNextAppRoute(
                isFeaturePresentationOccupied: isFeaturePresentationOccupied
            )
        }
        .onChange(of: appRouteCoordinator.accountGeneration) { _, _ in
            viewModel.handleRouteAccountGenerationChanged()
        }
        .onReceive(viewModel.appEvents) { event in
            switch event {
            case .fieldTripProgressInvalidated, .captureGoalContextInvalidated:
                guard FeatureFlags.isEnabled(.fieldTrips) else { break }
                Task {
                    await activeCaptureGoalStore.refresh(
                        accountId: currentAccountId,
                        force: true
                    )
                }
            case .foregroundBiologicalScanCompleted(let scanId):
                if !hasEvaluatedFeedbackSurveyPrompt {
                    feedbackSurveyForegroundCompletionScanId = scanId
                }
            case .exploreShareStateChanged,
                 .exploreShareStateReconciled:
                Task {
                    await MessageScanShareCacheWriter.refresh(
                        records: messageShareCacheRecords,
                        defaultGeoprivacy: profileViewModel.defaultGeoprivacy
                    )
                }
            default: break
            }
        }
        .onChange(of: viewModel.requestedCaptureMode) { _, requested in
            guard let requested else { return }
            coordinator.isDictationRequested = false
            viewModel.requestedCaptureMode = nil
            if let initial = viewModel.refinementInitialDescriptionDraft {
                observationContext = ObservationContext(freeText: initial)
            }
            viewModel.refinementInitialDescriptionDraft = nil
            if requested == .describe {
                viewModel.requestFieldNotesWhenReady()
            } else if !viewModel.isFieldNotesOccupied {
                captureMode = requested
            }
        }
        .onChange(of: audioCaptureManager.isRecording) { _, isRecording in
            viewModel.reconcileEndedAudioOperation(
                isRecording: isRecording,
                hasPendingReview: audioCaptureManager.pendingPlaybackPath != nil,
                hasSubmittedAudio: audioCaptureManager.audioFilePath != nil
            )
            guard isRecording, !viewModel.stagedCapture.hasVisualMedia else { return }
            viewModel.prepareNonVisualCaptureContext()
        }
        .onChange(of: audioCaptureManager.audioFilePath) { _, fileName in
            guard let fileName else { return }

            viewModel.stageFinishedAudio(from: audioCaptureManager, expectedPath: fileName)
        }

        .onPhysicalCameraShutter(
            isEnabled: isCameraUncovered && !viewModel.areCaptureActionsBlocked &&
                       !viewModel.isStagingRefinement
        ) {
            viewModel.executeCapture()
        }
    }

    private func handleFeedbackSurveyDismissal() {
        guard feedbackSurveyPresentedProactively else { return }
        feedbackSurveyPresentedProactively = false
        if appSettings.feedbackSurveySubmittedCampaignId != FeedbackSurveyCampaign.currentId {
            appSettings.feedbackSurveyDismissedCampaignId = FeedbackSurveyCampaign.currentId
        }
    }

    private func handleFeaturePresentationDismissed() {
        viewModel.isFeaturePresentationAwaitingDismissal = isFeaturePresentationOccupied
        viewModel.handleFeaturePresentationDismissed()
        presentPendingFeedbackSurveyIfReady()
        restoreCameraAfterPresentationIfPossible()
    }

    private func startEnvironmentContextIfPossible() {
        guard !hasStartedEnvironmentContext,
              viewModel.activeSheet != .whatsNew else { return }
        hasStartedEnvironmentContext = true
        viewModel.validateEnvironmentContextPermissions()
        viewModel.startLiveEnvironmentContextTracking()
    }

    private func handleRootPresentationDismissed() {
        rootPresentationAwaitingDismissal = viewModel.activePresentation != nil
        startEnvironmentContextIfPossible()
        presentPendingFeedbackSurveyIfReady()
        restoreCameraAfterPresentationIfPossible()
    }

    private func restoreCameraAfterPresentationIfPossible() {
        guard isCameraUncovered else { return }
        cameraManager.startSession()
    }

    private func handleCropPresentationChange(isCropPresented: Bool) {
        if isCropPresented {
            cameraManager.stopSession()
        }
    }

    private func isSoftwareKeyboardVisible(from notification: Notification) -> Bool {
        CaptureWorkspaceKeyboardService.isSoftwareKeyboardVisible(
            from: notification
        )
    }

    private func dismissCaptureKeyboardAndRestoreChrome() {
        CaptureWorkspaceKeyboardService.dismissKeyboard()
        restoreBottomChrome(animated: true)
    }

    private func restoreBottomChrome(animated: Bool) {
        CaptureWorkspacePresentationBindings.restoreBottomChrome(
            isKeyboardVisible: $isKeyboardVisible,
            animated: animated
        )
    }

    private var feedbackPromptSignature: String {
        [
            String(messageShareCacheRecords.count),
            String(appSettings.hasCompletedOnboarding),
            appSettings.feedbackSurveyDismissedCampaignId,
            appSettings.feedbackSurveySubmittedCampaignId,
            feedbackSurveyForegroundCompletionScanId ?? "",
            String(feedbackSurveyForegroundCompletionIsReflectedInHistory)
        ].joined(separator: "|")
    }

    private var feedbackSurveyForegroundCompletionIsReflectedInHistory: Bool {
        guard let scanId = feedbackSurveyForegroundCompletionScanId else {
            return false
        }
        return messageShareCacheRecords.contains {
            $0.id.caseInsensitiveCompare(scanId) == .orderedSame
        }
    }

    private func armFeedbackSurveyPromptIfEligible() {
        guard !hasEvaluatedFeedbackSurveyPrompt else { return }
        guard feedbackSurveyForegroundCompletionIsReflectedInHistory else {
            return
        }
        let shouldPrompt = FeedbackSurveyPromptPolicy.shouldPrompt(
            completedScanCount: messageShareCacheRecords.count,
            hasCompletedOnboarding: appSettings.hasCompletedOnboarding,
            hasForegroundBiologicalScanCompletion: true,
            dismissedCampaignId: appSettings.feedbackSurveyDismissedCampaignId,
            submittedCampaignId: appSettings.feedbackSurveySubmittedCampaignId
        )

        guard shouldPrompt else {
            feedbackSurveyForegroundCompletionScanId = nil
            return
        }

        hasEvaluatedFeedbackSurveyPrompt = true
        feedbackSurveyPromptPending = true
        presentPendingFeedbackSurveyIfReady()
        feedbackSurveyForegroundCompletionScanId = nil
    }

    private func presentPendingFeedbackSurveyIfReady() {
        guard feedbackSurveyPromptPending else { return }
        guard viewModel.activeSheet == nil else { return }
        guard !showFeedbackSurvey else { return }
        guard !isFeaturePresentationOccupied else { return }
        guard appRouteCoordinator.inFlightRequest == nil,
              appRouteCoordinator.nextRequestID == nil else { return }

        feedbackSurveyPromptPending = false
        feedbackSurveyPresentedProactively = true
        showFeedbackSurvey = true
    }
}
