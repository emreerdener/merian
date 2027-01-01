import GoogleSignIn
import SwiftData
import SwiftUI
import UIKit

private struct ConsentRestorationView: View {
    @Environment(ConsentManager.self) private var consentManager
    @State private var showsProgress = false

    var body: some View {
        ZStack {
            // Match LaunchScreen.storyboard so quick account restoration does
            // not introduce another transient surface during cold launch.
            Color.black.ignoresSafeArea()

            if consentManager.canRetryRequiredConsentRestoration {
                VStack(spacing: 16) {
                    Image(systemName: "arrow.clockwise.circle")
                        .font(.system(size: 28, weight: .regular))
                        .foregroundStyle(.white.opacity(0.72))
                        .accessibilityHidden(true)

                    Text("Naturebook couldn’t verify your saved choices.")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .multilineTextAlignment(.center)

                    Text("Try again to finish restoring them.")
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.72))
                        .multilineTextAlignment(.center)

                    Button("Try Again") {
                        consentManager.retryRequiredConsentRestoration()
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.white)
                    .foregroundStyle(.black)
                }
                .padding(24)
                .frame(maxWidth: 420)
            } else if showsProgress {
                ProgressView()
                    .tint(.white.opacity(0.7))
                    .accessibilityLabel("Restoring your choices")
            }
        }
        .task {
            do {
                try await Task.sleep(for: .milliseconds(350))
                showsProgress = true
            } catch {
                // The restoration view disappeared before feedback was needed.
            }
        }
    }
}

private struct AccountDeletionRecoveryView: View {
    var body: some View {
        ZStack {
            Color(.systemBackground).ignoresSafeArea()
            VStack(spacing: 16) {
                ProgressView()
                    .controlSize(.large)
                Text("Finishing Account Deletion")
                    .font(.headline)
                Text(
                    "Naturebook is confirming your request and securely clearing this device. Keep the app open and connected."
                )
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .frame(maxWidth: 320)
            }
            .padding(24)
        }
        .accessibilityElement(children: .combine)
    }
}

// MARK: - Main Execution Point
@main
struct MerianApp: App {
    // MARK: - Lifecycle Hooks
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    @Environment(\.scenePhase) private var scenePhase
    @State private var didRunInitialActivePhase = false
    @State private var isShowingManualAppleRevocationNotice =
        ManualAppleRevocationNoticeStore.isPending()
    @State private var isAccountDeletionRecoveryPending: Bool
    @State private var signOutToast: ToastPayload?
    @State private var hasPendingWhatsNew: Bool
    
    // MARK: - App Dependencies
    let diContainer: AppDIContainer
    let lifecycleManager: AppLifecycleManager
    let preparedHistoryReanalysis: PreparedHistoryReanalysisComposition?
    
    // MARK: - SwiftData Container
    let container: ModelContainer?
    // Preserve first-construction provenance for the inactive native composition.
    // Retaining it opens no media owner and grants no operation by itself.
    let nativeReleaseStartupAdmission: NativeReleaseStartupAdmission?
    let startupStoreState: StartupStoreState
    let startupRecoveryNotice: StartupRecoveryNotice?
    let shouldOpenExploreOnFreshLaunch: Bool
    
    // MARK: - Lifecycle Bootstrapping
    @MainActor
    init() {
        MerianEnvironment.requireHistoryQualificationConfiguration()
        // Must stay ahead of every reader of the session, library or preferences.
        DeviceReset.performIfRequestedAtLaunch()
        // Test-mode Keychain reads use synthetic storage and cannot establish
        // whether a production recovery proof is absent.
        if !TestExecutionCoordinator.isRunningTests {
            _ = AccountDeletionRecoveryCapabilityStore
                .restoreBarrierBeforeAuthBootstrap()
        }
        _isAccountDeletionRecoveryPending = State(
            initialValue: AccountDeletionLocalCleanupStore.isPending()
        )
        let dependencies = AppDIContainer.shared
        UITestSeedCoordinator.prepareCaptureGoalStoreIfNeeded(
            container: dependencies
        )
        diContainer = dependencies
        preparedHistoryReanalysis = .appInstallation {
            .prepared(in: dependencies)
        }
        lifecycleManager = AppLifecycleManager(container: dependencies)
        UITestSeedCoordinator.prepareRequiredConsentIfNeeded(
            consentManager: dependencies.consentManager
        )
        let appSettings = dependencies.appSettings
        shouldOpenExploreOnFreshLaunch = AppLaunchPresentationPolicy.shouldOpenExplore(
            hasCompletedOnboarding: appSettings.hasCompletedOnboarding
                && dependencies.consentManager.hasCurrentRequiredConsent,
            opensExploreOnLaunch: appSettings.opensExploreOnLaunch
        )

        let bootstrapOutcome = ModelContainerBootstrapper.bootstrap()
        container = bootstrapOutcome.container
        nativeReleaseStartupAdmission = bootstrapOutcome.nativeReleaseAdmission
        // Failure leaves native composition unavailable; ordinary installation is gated off.
        do {
            try dependencies.nativeMediaLifecycle.configureNativeMediaLifetime(container: bootstrapOutcome.container,
                admission: bootstrapOutcome.nativeReleaseAdmission)
        } catch { SharedMediaOpeningDiagnostics.failure(error, at: .startupConfiguration) }
        startupStoreState = bootstrapOutcome.startupStoreState
        startupRecoveryNotice = StartupRecoveryNoticePolicy.combined(
            storeNotice: bootstrapOutcome.startupNotice
        )
        _hasPendingWhatsNew = State(initialValue: WhatsNewLaunchStore().prepareLaunch(
            hasCompletedOnboarding: appSettings.hasCompletedOnboarding,
            isRunningTests: TestExecutionCoordinator.isRunningTests,
            hasStartupInterruption: bootstrapOutcome.container == nil
                || bootstrapOutcome.startupStoreState != .normal
                || startupRecoveryNotice != nil
                || AccountDeletionLocalCleanupStore.isPending()
                || ManualAppleRevocationNoticeStore.isPending()
        ) || UITestSeedCoordinator.isWhatsNewLaunchSeedEnabled)
        if let container {
            // Fixture reset precedes context injection and every app-owned writer.
            UITestSeedCoordinator.prepareIfNeeded(container: container)
            let mainContext = container.mainContext
            dependencies.scanRepository.configure(with: mainContext)
            dependencies.supabaseManager.refreshLibraryAccountIsolation()
            SpeciesPreferredNameRepository.discardLegacyUnscopedPreferences(
                modelContext: mainContext
            )

            dependencies.privateScanMapStore.configure(
                modelContainer: container,
                eventStream: dependencies.appEventPublisher
            )
        }

        // Keep app-hosted test sessions hermetic: no analytics startup, no disk-backed
        // production store, and no background sync noise racing the test containers.
        if !TestExecutionCoordinator.isRunningTests {
            // Prepare the app analytics facade without starting PostHog. Startup
            // recovery telemetry is intentionally dropped unless a previously
            // granted account permission has already activated the sink.
            AppTelemetry.initialize()
            if let telemetryEvent = bootstrapOutcome.telemetryEvent {
                AppTelemetry.trackStartupStoreRecovery(
                    outcome: telemetryEvent.outcome,
                    reason: telemetryEvent.reason,
                    properties: telemetryEvent.properties
                )
            }
        }
    }

    private var rootAlertRequest: AppRootAlert? {
        AppRootAlertPolicy.next(
            hasUsableStore: container != nil,
            isAccountDeletionPending: isAccountDeletionRecoveryPending,
            needsAppleRevocation: isShowingManualAppleRevocationNotice,
            isWorkspaceReady: diContainer.appSettings.hasCompletedOnboarding
                && diContainer.consentManager.hasCurrentRequiredConsent,
            needsAppUpdate: diContainer.appUpdateCoordinator.showsPrompt
        )
    }

    // MARK: - Scene Hierarchy
    var body: some Scene {
        WindowGroup {
            let appSettings = diContainer.appSettings
            let consentManager = diContainer.consentManager
            Group {
                if DeviceResetPresentation.shared.isPending {
                    DeviceResetPendingView()
                } else if let container {
                    Group {
                        switch AppRootPresentationPolicy.presentation(
                            hasCompletedOnboarding: appSettings.hasCompletedOnboarding,
                            hasCurrentRequiredConsent: consentManager.hasCurrentRequiredConsent,
                            isRestoringRequiredConsent: consentManager.isRestoringRequiredConsent
                        ) {
                        case .workspace:
                            CaptureWorkspaceView(
                                appSettings: appSettings,
                                opensExploreOnFreshLaunch: shouldOpenExploreOnFreshLaunch,
                                showsWhatsNewOnFreshLaunch: hasPendingWhatsNew
                                    && !isAccountDeletionRecoveryPending
                                    && !isShowingManualAppleRevocationNotice,
                                diContainer: diContainer,
                                reanalysisAccess: preparedHistoryReanalysis?.capture
                            )
                            .task(id: diContainer.supabaseManager.authSessionGeneration) {
                                diContainer.nativeMediaLifecycle.requestPendingIdentify()
                            }
                            .environment(\.insightHistoryReanalysisAccesses, preparedHistoryReanalysis?.insightAccesses)
                            .environment(\.acknowledgeWhatsNew) {
                                guard appSettings.hasCompletedOnboarding,
                                      consentManager.hasCurrentRequiredConsent,
                                      !isAccountDeletionRecoveryPending,
                                      !isShowingManualAppleRevocationNotice else {
                                    return
                                }
                                if !TestExecutionCoordinator.isRunningTests {
                                    WhatsNewLaunchStore().acknowledge()
                                }
                                hasPendingWhatsNew = false
                            }
                        case .restoringConsent:
                            ConsentRestorationView()
                        case .onboarding:
                            OnboardingView(
                                dependencies: .live(
                                    appSettings: appSettings,
                                    consentManager: consentManager,
                                    offlineQueueManager:
                                        diContainer.offlineQueueManager,
                                    hardwareOrchestrator:
                                        diContainer.hardwareOrchestrator
                                )
                            )
                        }
                    }
                    #if DEBUG
                    .modifier(SavedAudioChooserUITestPresentation())
                    .modifier(AudioReanalysisSheetUITestPresentation())
                    .modifier(QueuedObservationUITestPresentation())
                    .modifier(NativeRecoveryUITestPresentation())
                    .modifier(ReanalysisRecoveryUITestPresentation())
                    .modifier(InitialMediaHistoryUITestPresentation())
                    .modifier(PhotoSelectionUITestPresentation())
                    #endif
                    // Inside the library database: its review sheet reads that store.
                    .modifier(LibraryTransitionPresentation(supabase: diContainer.supabaseManager))
                    .modelContainer(container)
                    .injectAppDependencies(container: diContainer)
                    .environment(\.startupStoreState, startupStoreState)
                    .environment(\.startupRecoveryNotice, startupRecoveryNotice)
                } else {
                    StartupRecoveryNoticeView(
                        notice: startupRecoveryNotice ?? StartupRecoveryNotice(
                            title: "Startup Blocked",
                            message: "Naturebook could not initialize its local library."
                        )
                    )
                    .padding(16)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                    .background(Color(.systemBackground))
                }
            }
            .overlay {
                if isAccountDeletionRecoveryPending, !DeviceResetPresentation.shared.isPending {
                    AccountDeletionRecoveryView()
                        .transition(.opacity)
                        .zIndex(1)
                }
            }
            .environment(\.showSignOutConfirmation) {
                signOutToast = .success("Signed out successfully")
            }
            .merianSystemFeedback(
                toast: $signOutToast,
                toastAlignment: .top,
                showsAchievementToasts: false
            )
            .onAppear {
                applyTheme(appSettings.themeMode)
                diContainer.appUpdateCoordinator.refresh()
                isShowingManualAppleRevocationNotice =
                    ManualAppleRevocationNoticeStore.isPending()
                guard !TestExecutionCoordinator.isRunningTests,
                      !didRunInitialActivePhase else {
                    return
                }
                didRunInitialActivePhase = true
                Task { @MainActor in
                    guard !AccountDeletionLocalCleanupStore.isPending()
                    else { return }
                    lifecycleManager.handleActivePhase()
                }
            }
            .onChange(of: diContainer.supabaseManager.currentUser?.id, initial: true) { _, viewerID in
                diContainer.exploreContentVisibility.activate(viewerID: viewerID)
            }
            .onChange(of: consentManager.currentSessionUserId, initial: true) { _, userID in
                guard userID != nil else { return }
                // Test-mode cloud sync is disabled, so seed the adopted owner
                // after initially unowned fixture consent loses applicability.
                UITestSeedCoordinator.prepareRequiredConsentIfNeeded(
                    consentManager: consentManager
                )
            }
            .onChange(of: appSettings.themeMode) { _, newTheme in
                applyTheme(newTheme)
            }
            .onReceive(diContainer.appEventPublisher.publisher) { event in
                guard case .manualAppleRevocationNoticeRequired = event else { return }
                isShowingManualAppleRevocationNotice = true
            }
            .onReceive(diContainer.appEventPublisher.publisher) { event in
                guard case .accountDeletionRecoveryStateChanged = event else {
                    return
                }
                isAccountDeletionRecoveryPending =
                    AccountDeletionLocalCleanupStore.isPending()
            }
            .task(id: isAccountDeletionRecoveryPending) {
                guard isAccountDeletionRecoveryPending,
                      !TestExecutionCoordinator.isRunningTests else {
                    return
                }
                let retryDelays: [Duration] = [
                    .seconds(2), .seconds(5), .seconds(15), .seconds(30)
                ]
                var retryIndex = 0
                var acceptedFailures = 0
                while AccountDeletionLocalCleanupStore.isPending() {
                    if await resumeAcceptedAccountDeletionCleanupIfNeeded() {
                        lifecycleManager.handleActivePhase()
                        return
                    }
                    do {
                        try await Task.sleep(
                            for: retryDelays[
                                min(retryIndex, retryDelays.count - 1)
                            ]
                        )
                    } catch {
                        return
                    }
                    retryIndex += 1
                    // Server deletion is done. Repeated local failures cannot
                    // hold the device; the next launch erases it instead.
                    if DeviceReset.isDeletionAccepted() { acceptedFailures += 1 }
                    if acceptedFailures == retryDelays.count {
                        DeviceResetPresentation.shared.requestAfterAcceptedDeletion()
                        return
                    }
                }
            }
            .onChange(of: diContainer.supabaseManager.currentUser?.id) { _, _ in
                diContainer.appUpdateCoordinator.refresh()
            }
            .modifier(AppRootAlertHost(
                request: rootAlertRequest,
                openAppleInstructions: {
                    isShowingManualAppleRevocationNotice = false
                    if let url = URL(string: "https://support.apple.com/102571") {
                        UIApplication.shared.open(url)
                    }
                },
                resolveAppleRevocation: {
                    ManualAppleRevocationNoticeStore.resolve()
                    isShowingManualAppleRevocationNotice = false
                },
                updateApp: {
                    diContainer.appUpdateCoordinator.dismiss()
                    Task {
                        await AppUpdatePresentation.openUpdate {
                            await UIApplication.shared.open($0)
                        }
                    }
                },
                dismissUpdate: { diContainer.appUpdateCoordinator.dismiss() }
            ))
            .onOpenURL { url in
                switch MerianOpenURLRoute.classify(
                    url,
                    googleHandled: GIDSignIn.sharedInstance.handle(url)
                ) {
                case .handledByGoogle:
                    return
                case .merianDeepLink:
                    _ = handleMerianDeepLink(url)
                case .externalImageImport:
                    handleExternalImageImportURL(url)
                case .supabaseAuthentication:
                    Task {
                        await diContainer.supabaseManager
                            .handleAuthenticationCallbackURL(url)
                    }
                }
            }
            .onContinueUserActivity(NSUserActivityTypeBrowsingWeb) { activity in
                guard let url = activity.webpageURL else { return }
                _ = handleMerianDeepLink(url)
            }
        }
        // MARK: - Scene Phases
        .onChange(of: scenePhase) { oldPhase, newPhase in
            diContainer.inferenceEngine.handleApplicationActiveStateChange(
                isActive: newPhase == .active
            )
            guard !TestExecutionCoordinator.isRunningTests else { return }

            switch newPhase {
            case .background:
                // Even accepted account deletion must seal/join native media
                // before suspension. This does not grant cleanup authority.
                lifecycleManager.handleBackgroundPhase()
            case .inactive:
                guard !AccountDeletionLocalCleanupStore.isPending() else {
                    return
                }
                // Only dismiss modals and pause hardware when transitioning out of the foreground.
                // Prevents wiping deep-link state (like open push notifications) when returning from the background.
                if oldPhase == .active {
                    lifecycleManager.handleInactivePhase()
                }
            case .active:
                Task { @MainActor in
                    guard await resumeAcceptedAccountDeletionCleanupIfNeeded()
                    else { return }
                    guard scenePhase == .active else { return }
                    lifecycleManager.handleActivePhase()
                    if ManualAppleRevocationNoticeStore.isPending() {
                        isShowingManualAppleRevocationNotice = true
                    }
                }
            @unknown default:
                break
            }
        }
    }

    @MainActor
    private func resumeAcceptedAccountDeletionCleanupIfNeeded() async -> Bool {
        guard AccountDeletionLocalCleanupStore.isPending() else {
            isAccountDeletionRecoveryPending = false
            return true
        }
        isAccountDeletionRecoveryPending = true
        guard let modelContext = container?.mainContext else { return false }
        let completed = await diContainer.supabaseManager
            .resumePendingAccountDeletionLocalCleanup { scope in
                await diContainer.nativeMediaLifecycle.libraryCleanup.purgeLibraryForAccountDeletion(
                    modelContext: modelContext,
                    scope: scope,
                    resetDerivedState:
                        diContainer.privateScanMapStore.resetSensitiveState
                )
            }
        isAccountDeletionRecoveryPending =
            AccountDeletionLocalCleanupStore.isPending()
        return completed
    }

    private func applyTheme(_ themeMode: ThemeMode) {
        // Bypass SwiftUI .preferredColorScheme(nil) modal inheritance bugs by pushing to UIWindow.
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
            for window in windowScene.windows {
                window.overrideUserInterfaceStyle = themeMode.userInterfaceStyle
            }
        }
    }

    private func handleExternalImageImportURL(_ url: URL) {
        Task { @MainActor in
            do {
                _ = try await diContainer.externalImageImportStore.stageIncomingImage(at: url)
                AppTelemetry.trackExternalImageImport(outcome: "received")
                diContainer.appRouteCoordinator.request(
                    .processExternalImageImports,
                    source: .durableExternalImport
                )
            } catch {
                MerianLog.data.error(
                    "External image import could not be copied into the pending inbox: \(error, privacy: .private)"
                )
                let outcome = (error as? ExternalImageImportError) == .unsupportedURL
                    ? "failed_unsupported_type"
                    : "failed_inbox"
                AppTelemetry.trackExternalImageImport(outcome: outcome)
                await diContainer.externalImageImportStore.recordTerminalFailure()
                HapticManager.shared.triggerErrorThump()
                diContainer.appRouteCoordinator.request(
                    .externalImageImportFailed,
                    source: .durableExternalImport
                )
            }
        }
    }

    private func handleMerianDeepLink(_ url: URL) -> Bool {
        guard let route = MerianDeepLinkRoute(url: url) else {
            return false
        }

        switch route {
        case .explorePost(let postId):
            diContainer.appRouteCoordinator.request(
                .explorePost(
                    postId: postId,
                    targetCommentId: nil,
                    targetReplyParentCommentId: nil
                ),
                source: .deepLink
            )
        case .speciesDictionary(let speciesId):
            diContainer.appRouteCoordinator.request(
                .speciesDictionary(speciesId: speciesId),
                source: .deepLink
            )
        case .scan(let scanId):
            diContainer.appRouteCoordinator.request(
                .scan(scanId: scanId),
                source: .deepLink
            )
        case .scansLibrary:
            diContainer.appRouteCoordinator.request(.scansLibrary, source: .deepLink)
        }
        return true
    }
}
