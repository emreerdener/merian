import Foundation

/// Device-only recovery intent, committed before the first destructive step.
/// No session credentials or library contents are copied into this journal.
struct LibrarySignOutJournal: Codable, Equatable {
    enum Phase: String, Codable {
        case committed
        case sourceCleared
        case libraryCleared
        case destinationCreated
    }

    let version: Int
    let cleanupOperationID: UUID?
    let sourceUserID: UUID
    var phase: Phase
    var destinationUserID: UUID?

    init(sourceUserID: UUID) {
        version = 2
        cleanupOperationID = UUID()
        self.sourceUserID = sourceUserID
        phase = .committed
    }
    fileprivate init(upgrading legacy: Self) {
        version = 2; cleanupOperationID = UUID()
        sourceUserID = legacy.sourceUserID; phase = legacy.phase
        destinationUserID = legacy.destinationUserID
    }
}

@MainActor
struct LibrarySignOutJournalStore {
    struct Dependencies {
        var read: () throws -> Data?
        var write: (Data) -> Bool
        var remove: () throws -> Void
        /// Counts this app's own changes to the saved step. Nil means that every
        /// scope check reads storage again.
        var changes: (() -> Int)?
    }

    let dependencies: Dependencies
    private static var liveChanges = 0

    static var live: Self {
        let key = KeychainKeys.librarySignOutJournal
        let keychain = KeychainManager.shared
        return Self(dependencies: Dependencies(
            read: { try keychain.dataOrThrow(forKey: key) },
            write: { liveChanges += 1; return keychain.set($0, forKey: key, accessibility: .whenUnlockedThisDeviceOnly) },
            remove: { liveChanges += 1; try keychain.removeObjectVerified(forKey: key) },
            changes: { liveChanges }
        ))
    }

    func load() throws -> LibrarySignOutJournal? {
        guard let data = try dependencies.read() else { return nil }
        guard data.count <= 4096 else { throw KeychainManager.AccessError.verificationFailed }
        let journal = try JSONDecoder().decode(LibrarySignOutJournal.self, from: data)
        guard (journal.version == 1 && journal.cleanupOperationID == nil) ||
                (journal.version == 2 && journal.cleanupOperationID != nil),
              journal.destinationUserID != journal.sourceUserID,
              (journal.phase == .destinationCreated) == (journal.destinationUserID != nil) else {
            throw KeychainManager.AccessError.verificationFailed
        }
        return journal
    }

    /// Explicit verified upgrade; decoding and failed retries never mint an ID.
    func upgradeForCleanup(_ expected: LibrarySignOutJournal) throws -> LibrarySignOutJournal {
        guard try load() == expected else { throw KeychainManager.AccessError.verificationFailed }
        if expected.version == 2 { return expected }
        let upgraded = LibrarySignOutJournal(upgrading: expected)
        try save(upgraded)
        guard try load() == upgraded else { throw KeychainManager.AccessError.verificationFailed }
        return upgraded
    }

    func save(_ journal: LibrarySignOutJournal) throws {
        let data = try JSONEncoder().encode(journal)
        guard dependencies.write(data), try dependencies.read() == data else {
            throw KeychainManager.AccessError.verificationFailed
        }
        _ = try load()
    }

    func clear() throws {
        try dependencies.remove()
        guard try dependencies.read() == nil else {
            throw KeychainManager.AccessError.verificationFailed
        }
    }

    /// Exact committed step, with caller-owned session/container/transition fences.
    /// Runtime drain permission is distinct from permission to erase the library.
    @MainActor struct RecoveryScope {
        let journal: LibrarySignOutJournal
        fileprivate let store: LibrarySignOutJournalStore
        fileprivate let validateContext: @MainActor () -> Bool
        fileprivate let confirmed = ConfirmedStep()

        /// Erasure asks this once per file. Only this store writes the saved
        /// step while the app runs, so a confirmed step is read again only
        /// after a change. The context is always checked.
        var isCurrent: Bool {
            guard validateContext() else { return false }
            let changes = store.dependencies.changes?()
            if let changes, confirmed.changes == changes { return true }
            confirmed.changes = nil
            do { guard try store.load() == journal else { return false } } catch { return false }
            confirmed.changes = changes
            return true
        }
        var allowsLibraryPurge: Bool { journal.phase == .sourceCleared && isCurrent }
    }

    func recoveryScope(expected journal: LibrarySignOutJournal,
                       validateContext: @escaping @MainActor () -> Bool) -> RecoveryScope? {
        guard journal.phase == .committed || journal.phase == .sourceCleared else { return nil }
        let scope = RecoveryScope(journal: journal, store: self, validateContext: validateContext)
        return scope.isCurrent ? scope : nil
    }

    var isPending: Bool {
        do { return try load() != nil } catch { return true }
    }

    @MainActor fileprivate final class ConfirmedStep { var changes: Int? }
}

/// Ownership of the unpartitioned local library survives session expiration.
/// This is an isolation marker, never an authentication credential.
@MainActor
enum LibraryAccountOwnerStore {
    nonisolated static func load() throws -> UUID? {
        guard let data = try KeychainManager.shared.dataOrThrow(forKey: KeychainKeys.libraryAccountOwner) else { return nil }
        return try JSONDecoder().decode(UUID.self, from: data)
    }

    nonisolated static func save(_ owner: UUID) throws {
        let data = try JSONEncoder().encode(owner)
        guard KeychainManager.shared.set(data, forKey: KeychainKeys.libraryAccountOwner, accessibility: .whenUnlockedThisDeviceOnly),
              try load() == owner else { throw KeychainManager.AccessError.verificationFailed }
    }

    static func clear() throws {
        try KeychainManager.shared.removeObjectVerified(forKey: KeychainKeys.libraryAccountOwner)
    }
}

enum LibraryAccountOwnershipPolicy {
    static func requiresRecovery(owner: UUID, session: UUID?, libraryIsEmpty: Bool) -> Bool {
        owner != session && !libraryIsEmpty
    }

    /// Startup checks ownership before Auth restores its session. That is not
    /// evidence that another account took over.
    static func retiresEmptyLibraryMarker(owner: UUID, session: UUID?) -> Bool {
        session != nil && session != owner
    }

    /// Older installations may have a merge proof but no library marker yet.
    /// Such a proof identifies the source; it never authorizes destination
    /// ownership before the server acknowledges the transfer.
    static func canAdoptUnmarkedLibrary(session: UUID?, pendingSourceIDs: [String]) -> Bool {
        guard !pendingSourceIDs.isEmpty else { return true }
        guard let session else { return false }
        return pendingSourceIDs.allSatisfy { UUID(uuidString: $0) == session }
    }
}
