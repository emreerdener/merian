import SwiftUI
import UIKit

/// Live library effects stay outside Settings presentation. The snapshot closure
/// reads observable restoration state so progress continues to invalidate views.
@MainActor
// Matches the presentation owner and its dependency file.
// swiftlint:disable:next type_name
struct LibraryTransitionPresentationDependencies {
    struct Restoration {
        let accountID: UUID?
        let status: LibraryRestorationState.Status
    }

    var restoration: () -> Restoration
    var openScan: (String) -> Void
    var openLibrary: () -> Void
    var retryScan: (String) -> Void
    var retrySynchronization: () async -> Void
    /// Opens the new account's profile and waits until it is ready to be seen.
    var finishSignIn: (UUID) async -> Void = { _ in }

    static var live: Self {
        Self(restoration: {
            let state = ScanRepository.shared.libraryRestoration
            return Restoration(accountID: state.accountID, status: state.status)
        }, openScan: { id in
            AppDIContainer.shared.appRouteCoordinator.request(.scan(scanId: id), source: .internalUserAction)
        }, openLibrary: {
            AppDIContainer.shared.appRouteCoordinator.request(.scansLibrary, source: .internalUserAction)
        }, retryScan: { id in
            _ = OfflineQueueManager.shared.retryQueuedScanNow(scanId: id)
        }, retrySynchronization: {
            await OfflineJobScheduler.shared.drainRunnableJobs(using: .shared)
            if let context = OfflineQueueManager.shared.modelContext {
                await SpeciesPreferredNameRepository.syncCloudPreferences(modelContext: context, force: true)
                await ScanRepository.shared.syncHistoricalScansDown(modelContext: context)
            }
        }, finishSignIn: { await Self.openProfile(for: $0, app: .shared) })
    }

    /// A large library keeps loading after the cover leaves.
    private static func openProfile(for accountID: UUID, app: AppDIContainer) async {
        let deadline = ContinuousClock.now + .seconds(8)
        await wait(until: deadline) {
            !app.supabaseManager.libraryTransferBlocksLibrary && !app.consentManager.isRestoringRequiredConsent
        }
        // An unfinished transfer keeps the cover. An account without current
        // consent sees that page first.
        guard !app.supabaseManager.libraryTransferBlocksLibrary,
              app.consentManager.hasCurrentRequiredConsent else { return }
        let routes = app.appRouteCoordinator
        let request = routes.request(.profile, source: .internalUserAction)
        await wait(until: deadline) {
            guard routes.inFlightRequest?.id == request, case .applied = routes.inFlightOutcome else { return false }
            return true
        }
        // The sheet slides in behind the cover.
        try? await Task.sleep(for: .milliseconds(600))
        await wait(until: deadline) {
            let library = app.scanRepository.libraryRestoration
            return app.profileViewModel.isAccountLoaded && library.accountID == accountID
                && (library.status == .complete || library.status == .needsAttention)
        }
    }

    static func wait(until deadline: ContinuousClock.Instant, isReady: () -> Bool) async {
        while !isReady(), ContinuousClock.now < deadline, !Task.isCancelled {
            try? await Task.sleep(for: .milliseconds(100))
        }
    }
}

/// Shows the account cover in its own window. Sheets open and close beneath it
/// while the account changes, so only one screen is ever visible.
@MainActor
final class AccountCoverWindow {
    /// Never the key window, which is where Apple and Google present sign-in.
    private final class Window: UIWindow {
        override var canBecomeKey: Bool { false }
    }

    private var window: UIWindow?

    func show(_ cover: AccountCoverView) {
        if let host = window?.rootViewController as? UIHostingController<AccountCoverView> {
            host.rootView = cover
            return
        }
        let scenes = UIApplication.shared.connectedScenes.compactMap { $0 as? UIWindowScene }
        guard let scene = scenes.first(where: { $0.activationState == .foregroundActive }) ?? scenes.first else { return }
        let window = Window(windowScene: scene)
        window.windowLevel = .normal + 1
        window.overrideUserInterfaceStyle = scene.windows.first?.overrideUserInterfaceStyle ?? .unspecified
        window.rootViewController = UIHostingController(rootView: cover)
        window.accessibilityViewIsModal = true
        window.alpha = 0
        window.isHidden = false
        self.window = window
        UIView.animate(withDuration: 0.2) { window.alpha = 1 }
        UIAccessibility.post(notification: .screenChanged, argument: nil)
    }

    func hide() {
        guard let window else { return }
        self.window = nil
        UIView.animate(withDuration: 0.25, animations: { window.alpha = 0 }, completion: { _ in
            window.isHidden = true
            UIAccessibility.post(notification: .screenChanged, argument: nil)
        })
    }
}
