import Foundation
@testable import Merian
import Testing

@MainActor
@Suite("App update compatibility recovery")
struct AppUpdateCoordinatorTests {
    @Test func unavailableUpdatePathSuppressesFreshRestoredAndRetryPrompts() throws {
        let suite = "app-update-tests-\(UUID())"
        let defaults = try #require(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }
        let account = UUID()
        let original = AppUpdateCoordinator(
            defaults: defaults, buildIdentity: "1:10", allowsUpdatePrompt: false
        ) { account }
        for scope in ClientUpdateRequirementStore.Scope.allCases {
            original.record(scope)
            #expect(original.requiresUpdate(scope, accountID: account))
            #expect(!original.showsPrompt)
        }
        let relaunched = AppUpdateCoordinator(
            defaults: defaults, buildIdentity: "1:10", allowsUpdatePrompt: false
        ) { account }
        relaunched.refresh()
        #expect(!relaunched.showsPrompt)
        for code in ["client_update_required", "server_result_local_recovery_update_required"] {
            #expect(relaunched.blocksRetry(errorCode: code))
            #expect(!relaunched.showsPrompt)
        }
        #expect(!relaunched.shouldRetryHistoryAfterUpdate)
    }

    @Test func defaultPromptAvailabilityMatchesBuildAndPlatform() throws {
        let suite = "app-update-tests-\(UUID())"
        let defaults = try #require(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }
        let account = UUID()
        let subject = AppUpdateCoordinator(defaults: defaults, buildIdentity: "1:10") { account }
        subject.record(.history)
        #if DEBUG || targetEnvironment(simulator)
        #expect(!subject.showsPrompt)
        #else
        #expect(subject.showsPrompt)
        #endif
        #expect(subject.requiresUpdate(.history, accountID: account))
    }

    @Test func dismissalAndRelaunchPreservePauseUntilInstalledBuildChanges() throws {
        let suite = "app-update-tests-\(UUID())"
        let defaults = try #require(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }
        let account = UUID()
        let original = AppUpdateCoordinator(defaults: defaults, buildIdentity: "1:10", allowsUpdatePrompt: true) { account }
        original.record(.history)
        original.record(.identification)
        #expect(original.showsPrompt)
        original.dismiss()
        original.refresh()
        #expect(!original.showsPrompt)
        #expect(original.requiresUpdate(.history, accountID: account))

        let relaunched = AppUpdateCoordinator(defaults: defaults, buildIdentity: "1:10", allowsUpdatePrompt: true) { account }
        relaunched.refresh()
        #expect(!relaunched.showsPrompt)
        relaunched.record(.history)
        relaunched.record(.identification)
        #expect(!relaunched.showsPrompt)
        #expect(relaunched.requiresUpdate(.history, accountID: account))
        #expect(relaunched.requiresUpdate(.identification, accountID: account))
        #expect(!relaunched.shouldRetryHistoryAfterUpdate)
        for code in ["client_update_required", "server_result_local_recovery_update_required"] {
            #expect(relaunched.blocksRetry(errorCode: code))
            #expect(relaunched.showsPrompt)
            relaunched.dismiss()
        }

        let updated = AppUpdateCoordinator(defaults: defaults, buildIdentity: "1:11", allowsUpdatePrompt: true) { account }
        updated.refresh()
        #expect(!updated.showsPrompt)
        #expect(!updated.requiresUpdate(.history, accountID: account))
        #expect(updated.shouldRetryHistoryAfterUpdate)
        #expect(!updated.blocksRetry(errorCode: "client_update_required"))
        #expect(!updated.blocksRetry(errorCode: "server_result_local_recovery_update_required"))
        updated.historySucceeded(accountID: account)
        #expect(!updated.shouldRetryHistoryAfterUpdate)
        updated.record(.history)
        #expect(updated.showsPrompt)
        #expect(updated.requiresUpdate(.history, accountID: account))
    }

    @Test func accountSwitchAndLateProducerCannotPauseAnotherAccount() throws {
        let suite = "app-update-tests-\(UUID())"
        let defaults = try #require(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }
        let first = UUID(), second = UUID()
        var current: UUID? = first
        let subject = AppUpdateCoordinator(defaults: defaults, buildIdentity: "1:10", allowsUpdatePrompt: true) { current }
        subject.record(.history, accountID: first)
        current = second
        subject.refresh()
        subject.record(.history, accountID: first)
        #expect(!subject.showsPrompt)
        #expect(!subject.requiresUpdate(.history, accountID: second))
        #expect(!subject.blocksRetry(errorCode: "automatic_retry_limit_reached"))
        current = nil
        subject.refresh()
        #expect(!subject.showsPrompt)
        current = first
        subject.refresh()
        #expect(subject.showsPrompt)
        subject.dismiss()
        current = second
        subject.record(.history)
        #expect(subject.showsPrompt)
        current = first
        subject.refresh()
        #expect(!subject.showsPrompt)
    }

    @Test func historyAndIdentificationPausesRemainIndependentAndCleanupPurgesThem() throws {
        let suite = "app-update-tests-\(UUID())"
        let defaults = try #require(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }
        let account = UUID()
        let subject = AppUpdateCoordinator(defaults: defaults, buildIdentity: "1:10", allowsUpdatePrompt: true) { account }
        subject.record(.identification)
        #expect(!subject.requiresUpdate(.history, accountID: account))
        #expect(!subject.blocksRetry(errorCode: "server_result_local_recovery_update_required"))
        subject.record(.history)
        subject.historySucceeded(accountID: account)
        #expect(subject.requiresUpdate(.history, accountID: account))
        let updated = AppUpdateCoordinator(defaults: defaults, buildIdentity: "1:11", allowsUpdatePrompt: true) { account }
        updated.historySucceeded(accountID: account)
        #expect(subject.requiresUpdate(.identification, accountID: account))
        #expect(!subject.requiresUpdate(.history, accountID: account))
        subject.dismiss()
        #expect(AccountScopedPreferences.purgeAndVerify(userDefaults: defaults))
        subject.refresh()
        #expect(!subject.showsPrompt)
        subject.record(.identification)
        #expect(subject.showsPrompt)
    }

    @Test func updateDestinationFollowsInstallationReceipt() {
        let sandbox = URL(fileURLWithPath: "/StoreKit/sandboxReceipt")
        let production = URL(fileURLWithPath: "/StoreKit/receipt")
        #expect(AppUpdatePresentation.updateURL(receiptURL: sandbox) == AppUpdatePresentation.testFlightURL)
        #expect(AppUpdatePresentation.updateURL(receiptURL: production) == AppUpdatePresentation.appStoreURL)
        #expect(AppUpdatePresentation.updateURL(receiptURL: nil) == AppUpdatePresentation.appStoreURL)
        #expect(AppUpdatePresentation.testFlightURL.absoluteString == "itms-beta://beta.itunes.apple.com/v1/app/6760208440")
    }

    @Test func unavailableTestFlightOpensHelpWithoutSwitchingToPublicRelease() async {
        var opened: [URL] = []
        await AppUpdatePresentation.openUpdate(receiptURL: URL(fileURLWithPath: "/StoreKit/sandboxReceipt")) {
            opened.append($0)
            return false
        }
        #expect(opened == [AppUpdatePresentation.testFlightURL, AppUpdatePresentation.testFlightHelpURL])
    }

    @Test func successfulUpdateNavigationDoesNotOpenFallback() async {
        for receipt in ["sandboxReceipt", "receipt"] {
            var opened: [URL] = []
            let receiptURL = URL(fileURLWithPath: "/StoreKit/\(receipt)")
            await AppUpdatePresentation.openUpdate(receiptURL: receiptURL) {
                opened.append($0)
                return true
            }
            #expect(opened == [AppUpdatePresentation.updateURL(receiptURL: receiptURL)])
        }
    }

    @Test func rootPromptDefersForRecoveryAndOnboardingWithoutDiscardingRequest() {
        #expect(AppRootAlertPolicy.next(
            hasUsableStore: true, isAccountDeletionPending: true,
            needsAppleRevocation: true, isWorkspaceReady: true, needsAppUpdate: true
        ) == nil)
        #expect(AppRootAlertPolicy.next(
            hasUsableStore: false, isAccountDeletionPending: false,
            needsAppleRevocation: false, isWorkspaceReady: true, needsAppUpdate: true
        ) == nil)
        #expect(AppRootAlertPolicy.next(
            hasUsableStore: true, isAccountDeletionPending: false,
            needsAppleRevocation: true, isWorkspaceReady: true, needsAppUpdate: true
        ) == .manualAppleRevocation)
        #expect(AppRootAlertPolicy.next(
            hasUsableStore: true, isAccountDeletionPending: false,
            needsAppleRevocation: false, isWorkspaceReady: false, needsAppUpdate: true
        ) == nil)
        #expect(AppRootAlertPolicy.next(
            hasUsableStore: true, isAccountDeletionPending: false,
            needsAppleRevocation: false, isWorkspaceReady: true, needsAppUpdate: true
        ) == .appUpdate)
        #expect(AppUpdatePresentation.appStoreURL.scheme == "https")
        #expect(AppUpdatePresentation.appStoreURL.host == "apps.apple.com")
        #expect(AppUpdatePresentation.appStoreURL.path == "/app/id6760208440")
    }
}
