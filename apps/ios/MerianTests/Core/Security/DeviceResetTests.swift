import Foundation
@testable import Merian
import Testing

@Suite("Device reset")
struct DeviceResetTests {
    @Test func nothingIsErasedWithoutARequest() throws {
        let harness = try Harness()
        defer { harness.remove() }
        #expect(!harness.perform())
        #expect(harness.exists("Documents/scan.jpg"))
        #expect(harness.identity.erasedKeys.isEmpty)
    }

    @Test func everythingClearsStorageIdentityAndPreferences() throws {
        let harness = try Harness()
        defer { harness.remove() }
        harness.defaults.set(true, forKey: UserDefaultsKeys.hasCompletedOnboarding)
        DeviceReset.request(.everything, defaults: harness.defaults)

        #expect(harness.perform())
        #expect(!harness.exists("Documents/scan.jpg"))
        #expect(!harness.exists("Group/.hidden-import"))
        #expect(!harness.exists("Group/Library/Application Support/default.store"))
        #expect(harness.exists("Group/Library/Application Support"))
        #expect(harness.exists("Group/.com.apple.metadata.plist"))
        #expect(harness.identity.erasedKeys == DeviceReset.identityKeys)
        #expect(!harness.identity.erasedKeys.contains(KeychainKeys.accountDeletionRecoveryCapability))
        #expect(!harness.identity.erasedKeys.contains(KeychainKeys.purchasePrincipalInstallationCapability))
        #expect(!harness.defaults.bool(forKey: UserDefaultsKeys.hasCompletedOnboarding))
        #expect(!harness.isRequested)
    }

    @Test func libraryResetKeepsTheSessionAndAssignsTheNewOwner() throws {
        let harness = try Harness()
        defer { harness.remove() }
        let owner = UUID()
        harness.defaults.set(true, forKey: UserDefaultsKeys.hasCompletedOnboarding)
        DeviceReset.request(.library(owner: owner), defaults: harness.defaults)

        #expect(harness.perform())
        #expect(!harness.exists("Group/Library/Application Support/default.store"))
        #expect(harness.identity.erasedKeys.isEmpty)
        #expect(harness.identity.owner == owner)
        #expect(harness.defaults.bool(forKey: UserDefaultsKeys.hasCompletedOnboarding))
        #expect(!harness.isRequested)
    }

    @Test func failureKeepsTheRequestForTheNextLaunch() throws {
        let harness = try Harness()
        defer { harness.remove() }
        DeviceReset.request(.everything, defaults: harness.defaults)
        harness.identity.fails = true
        #expect(!harness.perform())
        #expect(harness.isRequested)

        harness.identity.fails = false
        #expect(harness.perform())
        #expect(!harness.isRequested)
    }

    @Test func deletionResetRequiresServerAcceptance() throws {
        let harness = try Harness()
        defer { harness.remove() }
        harness.setDeletion(.capabilityIntakePending)
        #expect(!DeviceReset.requestAfterAcceptedDeletion(defaults: harness.defaults))
        #expect(!harness.isRequested)

        harness.setDeletion(.capabilityCleanupPending)
        #expect(DeviceReset.requestAfterAcceptedDeletion(defaults: harness.defaults))
        #expect(harness.perform())
        #expect(harness.identity.erasedKeys.contains(KeychainKeys.accountDeletionRecoveryCapability))
        #expect(AccountDeletionLocalCleanupStore.state(userDefaults: harness.defaults) == nil)
    }

    @Test func finishedDeletionDropsAnOldRequest() throws {
        let harness = try Harness()
        defer { harness.remove() }
        harness.setDeletion(.capabilityCleanupPending)
        #expect(DeviceReset.requestAfterAcceptedDeletion(defaults: harness.defaults))
        harness.setDeletion(nil)
        #expect(!harness.perform())
        #expect(harness.exists("Documents/scan.jpg"))
        #expect(!harness.isRequested)
    }

    /// Startup reads ownership before Auth restores the session. Losing the new
    /// owner there would bring the transfer screen back after every reopen.
    @Test func newOwnerSurvivesStartupBeforeAuthRestoresTheSession() {
        let owner = UUID()
        #expect(!LibraryAccountOwnershipPolicy.retiresEmptyLibraryMarker(owner: owner, session: nil))
        #expect(!LibraryAccountOwnershipPolicy.retiresEmptyLibraryMarker(owner: owner, session: owner))
        #expect(LibraryAccountOwnershipPolicy.retiresEmptyLibraryMarker(owner: owner, session: UUID()))
    }

    @Test func purchaseInstallationRestartsOnlyWithAnUnfinishedRotation() {
        let keys = DeviceReset.identityKeys
        #expect(DeviceReset.keysToErase(keys, hasPendingPurchaseRotation: false) == keys)
        let all = DeviceReset.keysToErase(keys, hasPendingPurchaseRotation: true)
        #expect(all == DeviceReset.purchaseInstallationKeys + keys)
        #expect(all.last == KeychainKeys.pendingPurchasePrincipalAuthRotation)
    }

    private final class Identity {
        var erasedKeys: [String] = []
        var owner: UUID?
        var fails = false
    }

    private struct Harness {
        let root = FileManager.default.temporaryDirectory
            .appendingPathComponent("device-reset-\(UUID().uuidString)", isDirectory: true)
        let suite = "device-reset-tests-\(UUID().uuidString)"
        let defaults: UserDefaults
        let identity = Identity()

        init() throws {
            defaults = try #require(UserDefaults(suiteName: suite))
            for path in ["Documents/scan.jpg", "Group/.hidden-import", "Group/.com.apple.metadata.plist",
                         "Group/Library/Application Support/default.store"] {
                let file = root.appendingPathComponent(path)
                try FileManager.default.createDirectory(at: file.deletingLastPathComponent(), withIntermediateDirectories: true)
                try Data([1]).write(to: file)
            }
        }

        var isRequested: Bool { defaults.string(forKey: UserDefaultsKeys.requestedDeviceReset) != nil }

        func exists(_ path: String) -> Bool {
            FileManager.default.fileExists(atPath: root.appendingPathComponent(path).path)
        }

        func setDeletion(_ state: AccountDeletionLocalRecoveryState?) {
            defaults.set(state?.rawValue, forKey: UserDefaultsKeys.pendingLocalAccountDeletionCleanup)
        }

        func perform() -> Bool {
            let library = root.appendingPathComponent("Group/Library")
            return DeviceReset.performIfRequested(.init(
                defaults: defaults, defaultsDomain: suite,
                directories: [
                    .init(url: root.appendingPathComponent("Documents")),
                    .init(url: root.appendingPathComponent("Missing")),
                    .init(url: root.appendingPathComponent("Group"), keeping: ["Library"]),
                    .init(url: library, keeping: ["Application Support"]),
                    .init(url: library.appendingPathComponent("Application Support"))
                ],
                eraseIdentity: { [identity] keys in
                    if identity.fails { throw CocoaError(.fileWriteUnknown) }
                    identity.erasedKeys += keys
                },
                saveLibraryOwner: { [identity] in identity.owner = $0 }
            ))
        }

        func remove() {
            defaults.removePersistentDomain(forName: suite)
            try? FileManager.default.removeItem(at: root)
        }
    }
}
