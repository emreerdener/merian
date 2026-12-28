import Foundation
import Security

/// Erases this app's own storage at the next launch, before a store, session or
/// file owner opens. A recovery that cannot finish in the running app ends here,
/// so no account state can lock a person out permanently.
enum DeviceReset {
    enum Scope: Equatable {
        /// Library, session, preferences and unfinished account changes.
        case everything
        /// The guest copy left behind by an unfinished transfer. The signed-in
        /// session and the transfer proof stay, and `owner` owns the new library.
        case library(owner: UUID)
        /// The server accepted account deletion, but local cleanup cannot finish.
        case acceptedDeletion

        fileprivate var storedValue: String {
            switch self {
            case .everything: "everything"
            case .library(let owner): "library:\(owner.uuidString.lowercased())"
            case .acceptedDeletion: "accepted-deletion"
            }
        }

        fileprivate init?(storedValue: String) {
            switch storedValue {
            case "everything": self = .everything
            case "accepted-deletion": self = .acceptedDeletion
            default:
                let prefix = "library:"
                guard storedValue.hasPrefix(prefix),
                      let owner = UUID(uuidString: String(storedValue.dropFirst(prefix.count))) else { return nil }
                self = .library(owner: owner)
            }
        }
    }

    struct Directory {
        let url: URL
        var keeping: Set<String> = []
        /// The system may hold cache files open. They never block a reset.
        var isDisposable = false
    }

    struct Dependencies {
        let defaults: UserDefaults
        let defaultsDomain: String
        let directories: [Directory]
        let eraseIdentity: (_ keys: [String]) throws -> Void
        let saveLibraryOwner: (UUID) throws -> Void
    }

    /// Device identity, the purchase installation capability and an unsent
    /// analytics withdrawal survive, as they do when the app is reinstalled.
    static let identityKeys = [
        KeychainKeys.libraryAccountOwner,
        KeychainKeys.librarySignOutJournal,
        KeychainKeys.hasAuthenticatedOAuth,
        KeychainKeys.legacyGhostModeUserID,
        KeychainKeys.pendingGhostProfileMerge,
        KeychainKeys.pendingSignOutPurchaseHandoff,
        KeychainKeys.pendingPurchasePrincipalAuthRotation
    ]

    static func request(_ scope: Scope, defaults: UserDefaults = .standard) {
        defaults.set(scope.storedValue, forKey: UserDefaultsKeys.requestedDeviceReset)
    }

    /// Requests a reset only while the durable marker proves server acceptance.
    static func requestAfterAcceptedDeletion(defaults: UserDefaults = .standard) -> Bool {
        guard deletionIsAccepted(defaults: defaults) else { return false }
        request(.acceptedDeletion, defaults: defaults)
        return true
    }

    /// Call before anything reads app storage. The request is cleared last, so
    /// an interrupted or failed reset runs again at the next launch.
    @discardableResult
    static func performIfRequested(_ dependencies: Dependencies) -> Bool {
        let defaults = dependencies.defaults
        guard let stored = defaults.string(forKey: UserDefaultsKeys.requestedDeviceReset) else { return false }
        guard let scope = Scope(storedValue: stored),
              scope != .acceptedDeletion || deletionIsAccepted(defaults: defaults) else {
            defaults.removeObject(forKey: UserDefaultsKeys.requestedDeviceReset)
            return false
        }
        do {
            for directory in dependencies.directories { try erase(directory) }
            switch scope {
            case .library(let owner):
                guard AccountScopedPreferences.purgeAndVerify(userDefaults: defaults) else { return false }
                try dependencies.saveLibraryOwner(owner)
                defaults.removeObject(forKey: UserDefaultsKeys.requestedDeviceReset)
            case .everything, .acceptedDeletion:
                // Nothing is left to clean up, so the deletion proof goes too.
                // Without acceptance it stays, and recovery asks the server.
                try dependencies.eraseIdentity(scope == .acceptedDeletion
                    ? identityKeys + [KeychainKeys.accountDeletionRecoveryCapability] : identityKeys)
                let needsAppleNotice = ManualAppleRevocationNoticeStore.isPending(userDefaults: defaults)
                defaults.removePersistentDomain(forName: dependencies.defaultsDomain)
                if needsAppleNotice {
                    defaults.set(true, forKey: UserDefaultsKeys.pendingManualAppleRevocationNotice)
                }
            }
            return true
        } catch {
            MerianLog.data.error("Device reset did not finish and will run again: \(MerianLog.errorKind(error), privacy: .public)")
            return false
        }
    }

    private static func deletionIsAccepted(defaults: UserDefaults) -> Bool {
        switch AccountDeletionLocalCleanupStore.state(userDefaults: defaults) {
        case .cleanupPending, .capabilityCleanupPending, .capabilityRetirementPending: true
        default: false
        }
    }

    private static func erase(_ directory: Directory) throws {
        let files = FileManager.default
        guard files.fileExists(atPath: directory.url.path) else { return }
        do {
            for name in try files.contentsOfDirectory(atPath: directory.url.path)
            where !directory.keeping.contains(name) && !name.hasPrefix(".com.apple.") {
                do {
                    try files.removeItem(at: directory.url.appendingPathComponent(name))
                } catch where directory.isDisposable { continue }
            }
        } catch where directory.isDisposable { return }
    }
}

extension DeviceReset {
    static func performIfRequestedAtLaunch() {
        guard !TestExecutionCoordinator.isRunningTests, !MerianEnvironment.isHistoryQualificationBuild else { return }
        performIfRequested(.live)
    }
}

private extension DeviceReset.Dependencies {
    static var live: Self {
        var directories: [DeviceReset.Directory] = [
            .init(url: .documentsDirectory),
            .init(url: .applicationSupportDirectory),
            .init(url: .cachesDirectory, isDisposable: true),
            .init(url: .temporaryDirectory, isDisposable: true)
        ]
        if let group = FileManager.default.containerURL(
            forSecurityApplicationGroupIdentifier: "group.app.merian.shared"
        ) {
            let library = group.appendingPathComponent("Library", isDirectory: true)
            directories += [
                .init(url: group, keeping: ["Library"]),
                .init(url: library, keeping: ["Application Support", "Caches", "Preferences"]),
                .init(url: library.appendingPathComponent("Application Support", isDirectory: true)),
                .init(url: library.appendingPathComponent("Caches", isDirectory: true), isDisposable: true)
            ]
        }
        return Self(
            defaults: .standard,
            defaultsDomain: Bundle.main.bundleIdentifier ?? "app.merian.Merian",
            directories: directories,
            eraseIdentity: { keys in
                for key in keys { try KeychainManager.shared.removeObjectVerified(forKey: key) }
                // The Auth SDK keeps every item under its own default service.
                let status = SecItemDelete([
                    kSecClass as String: kSecClassGenericPassword,
                    kSecAttrService as String: "supabase.gotrue.swift"
                ] as CFDictionary)
                guard status == errSecSuccess || status == errSecItemNotFound else {
                    throw KeychainManager.AccessError.unexpectedStatus(status)
                }
            },
            saveLibraryOwner: LibraryAccountOwnerStore.save
        )
    }
}
