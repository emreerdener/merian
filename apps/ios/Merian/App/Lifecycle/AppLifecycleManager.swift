import Foundation
import SwiftData

/// Handles app lifecycle transitions (active, inactive, background),
/// dispatching to the relevant core services.
/// Decouples lifecycle logic from the primary dependency injection container.
@MainActor
final class AppLifecycleManager {

    private let container: AppDIContainer
    private let synchronizeConsent: @MainActor () async -> Void
    private let retryPurchaseIdentityReadiness: @MainActor () async -> Void
    private let authorizedForegroundWork: (@MainActor () -> Void)?
    private let resumeNativeMedia: @MainActor () async -> Bool
    private let requestErasureRecovery: @MainActor () -> Void

    init(
        container: AppDIContainer,
        retryPurchaseIdentityReadiness: (@MainActor () async -> Void)? = nil,
        synchronizeConsent: (@MainActor () async -> Void)? = nil,
        authorizedForegroundWork: (@MainActor () -> Void)? = nil,
        resumeNativeMedia: (@MainActor () async -> Bool)? = nil,
        requestErasureRecovery: (@MainActor () -> Void)? = nil
    ) {
        self.container = container
        let supabaseManager = container.supabaseManager
        self.retryPurchaseIdentityReadiness = retryPurchaseIdentityReadiness ?? { [weak supabaseManager] in
            _ = await supabaseManager?
                .retryPurchaseIdentityReadinessIfNeeded()
        }
        self.synchronizeConsent = synchronizeConsent ?? {
            try? await container.consentManager.synchronizeWithCurrentSession()
        }
        self.authorizedForegroundWork = authorizedForegroundWork
        self.resumeNativeMedia = resumeNativeMedia ?? {
            await container.nativeMediaLifecycle.resumeNativeMediaScene(for: container.supabaseManager)
        }
        self.requestErasureRecovery = requestErasureRecovery ?? {
            container.offlineQueueManager.requestReanalysisErasureRecovery()
        }
    }

    /// Handles application transition to active foreground.
    func handleActivePhase() {
        container.nativeMediaLifecycle.sceneLifecycle.markForeground()
        // Receipt-bound erasure remains independent of Auth/consent readiness.
        requestErasureRecovery()
        Task { @MainActor [self] in
            guard await resumeNativeMedia() else { return }
            // A first wake may have encountered the retiring runtime. The
            // coalesced erasure owner retries after successful renewal.
            requestErasureRecovery()
            container.offlineQueueManager.requestReanalysisExecutionRecovery()
            container.offlineQueueManager.requestReanalysisAdmissionRecovery(.foreground)
        }
        container.appUpdateCoordinator.refresh()
        guard container.appSettings.hasCompletedOnboarding else { return }

        // Consent synchronization must also run while the required gate is
        // closed. That lets an offline withdrawal retry and lets returning beta
        // users discover account evidence without repeating onboarding.
        let consentOwner = container.supabaseManager.currentUser?.id
        Task {
            await synchronizeConsent()
            guard let consentOwner, container.supabaseManager.currentUser?.id == consentOwner,
                  container.appSettings.hasCompletedOnboarding,
                  container.consentManager.hasCurrentRequiredConsent else { return }
            container.offlineQueueManager.requestReanalysisAdmissionRecovery(.consentGranted(consentOwner))
        }

        // Auth listeners normally resolve billing identity. A transient server,
        // Keychain, or provider failure may not emit a later Auth event, so
        // foreground activation retries the same durable identity. This repair
        // must also run while the current consent gate is closed.
        Task {
            await retryPurchaseIdentityReadiness()
        }

        // Do not initialize hardware or drain provider work until the current
        // adult, Terms, and third-party AI evidence is complete.
        guard container.consentManager.hasCurrentRequiredConsent else { return }

        if let authorizedForegroundWork {
            authorizedForegroundWork()
        } else {
            performAuthorizedForegroundWork()
        }
    }

    private func performAuthorizedForegroundWork() {
        container.usageManager.evaluateDailyRefresh()
        container.pushNotificationManager.setupDelegate()
        container.pushNotificationManager.syncPermissionState()
        container.pushNotificationManager.registerForRemoteNotificationsIfAuthorized()

        // Evaluate session timeout: if the app has been in the background for more than 5 minutes,
        // snap the UI back to a clean camera state.
        let lastBackgrounded = UserDefaults.standard.double(forKey: UserDefaultsKeys.lastBackgroundedDate)
        if lastBackgrounded > 0 {
            let elapsed = Date().timeIntervalSince1970 - lastBackgrounded
            if elapsed > 300 { // 5 minutes
                container.scanMilestoneCoordinator.advanceSession(now: Date())
                container.appEventPublisher.send(.appDidResumeAfterTimeout)
            }
            UserDefaults.standard.set(0.0, forKey: UserDefaultsKeys.lastBackgroundedDate)
        }

        // Force cross-process settings reconciliation. UserDefaults updates made by
        // background delegates while suspended are not always observed by SwiftUI on resume.
        container.appSettings.refreshFromDefaults()
        container.hardwareOrchestrator.evaluateConstraints()

        Task {
            _ = await AppIconBadgeCoordinator.refreshExploreUnreadNotificationCount()
            await container.pushNotificationManager.syncRemotePushRegistrationIfPossible(reason: "app_active")
            container.offlineQueueManager.purgeSoftDeletedRecords()

            let now = Date()

            if let context = container.offlineQueueManager.modelContext {
                await container.scanRepository.purgeExpiredNonBiologicalScans(
                    modelContainer: context.container,
                    referenceDate: now
                )

                // Restore account history on re-install or multi-device login.
                // Throttled to once per 15 minutes to avoid redundant network syncs on every foreground.
                let lastSyncDate = UserDefaults.standard.object(forKey: UserDefaultsKeys.lastHistoricalSyncDate) as? Date ?? Date.distantPast
                if now.timeIntervalSince(lastSyncDate) >= 900
                    || container.appUpdateCoordinator.shouldRetryHistoryAfterUpdate {
                    // Auth completion and foreground activation share one
                    // session-keyed task, including its timestamp and preferences.
                    await container.supabaseManager.syncHistoricalSessionForForeground()
                } else {
                    await SpeciesPreferredNameRepository.syncCloudPreferences(modelContext: context)
                }
            }

            // Drain work and recreate the next process-local wake from durable
            // retry dates. NWPathMonitor only fires on connectivity changes,
            // while delayed Swift tasks do not survive process termination.
            await OfflineJobScheduler.shared.drainRunnableJobs(
                using: container.offlineQueueManager
            )
        }
    }

    /// Handles application transition to inactive (e.g. app switcher, system overlays).
    func handleInactivePhase() {
        guard container.appSettings.hasCompletedOnboarding else { return }

        // Stop the camera session immediately — the viewfinder should freeze during any
        // interruption (app switcher, system alerts, limited photo library prompt, etc.).
        container.cameraManager.stopSession()

        // Sheet dismissal is intentionally deferred to handleBackgroundPhase.
        // System overlays — including the iOS limited photo library access prompt — transition
        // the scene to .inactive without ever reaching .background, and must not close sheets.
    }

    /// Handles application transition to background.
    func handleBackgroundPhase() {
        let native = container.nativeMediaLifecycle
        native.sceneLifecycle.enterBackground {
            let closing = native.beginSceneShutdown()
            guard native.nativeMediaLifetime != nil else { return closing }
            return BackgroundTaskWrapper.execute(name: "Native media suspension", expirationHandler: {
                // Cancellation is a request, never proof that borrowers exited.
                // Keep the sealed drain owned even if the OS withdraws time.
                Task { @MainActor in _ = native.beginSceneShutdown() }
            }, operation: { _ in await closing.value })
        }
        // Record the exact time the app entered the background to evaluate session timeouts upon wake.
        UserDefaults.standard.set(Date().timeIntervalSince1970, forKey: UserDefaultsKeys.lastBackgroundedDate)
    }
}
