import Foundation

/// Fresh capture allocates an editor identity without opening or inspecting
/// storage. The session resolves the owner when it has evidence to retain.
@MainActor
struct CaptureInitialDraftAccess {
    typealias Receipt = SharedMediaCaptureDraftJournalReceipt.Snapshot
    typealias Identity = CaptureInitialDraftSession.Identity

    struct Entry: Identifiable, Sendable {
        let identity: Identity
        let receipt: Receipt?
        let date: Date?
        var id: UUID { identity.generation }

        init(receipt: Receipt) {
            let value = receipt.value
            identity = .init(ownerID: value.profile.ownerID, scanID: value.scanID, generation: value.generation)
            self.receipt = receipt
            date = value.sources.compactMap { $0.input.context.facts?.addedAt }.max()
        }

        init(identity: Identity, date: Date?) {
            self.identity = identity
            receipt = nil
            self.date = date
        }
    }

    let ownerID: UUID
    let requireCurrent: () throws -> Void
    private let resolveOwner: (_ forSavedObservation: Bool) async throws -> SharedMediaNativeOriginalOwner

    init(ownerID: UUID, requireCurrent: @escaping () throws -> Void,
         resolveOwner: @escaping (_ forSavedObservation: Bool) async throws -> SharedMediaNativeOriginalOwner) {
        self.ownerID = ownerID
        self.requireCurrent = requireCurrent
        self.resolveOwner = resolveOwner
    }

    init(ownerID: UUID, diContainer: AppDIContainer) {
        let container = diContainer.offlineQueueManager.modelContext?.container
        let manager = diContainer.supabaseManager
        let authGeneration = manager.authSessionGeneration
        let requireCurrent = {
            guard let container, diContainer.offlineQueueManager.modelContext?.container === container,
                  manager.authSessionGeneration == authGeneration, manager.currentUser?.id == ownerID,
                  !manager.isAuthTransitionInProgress, !manager.libraryAccountRecoveryRequired,
                  !manager.librarySignOutRecoveryPending else { throw SharedMediaStorageFailure.closed }
        }
        self.init(ownerID: ownerID, requireCurrent: requireCurrent) { forSavedObservation in
            try requireCurrent()
            let owner = try await diContainer.nativeMediaLifecycle.nativeMediaOwnerForCaptureDraft(forSavedObservation: forSavedObservation)
            try requireCurrent()
            return owner
        }
    }

    func fresh() throws -> CaptureInitialDraftSession {
        try makeSession(.init(ownerID: ownerID, scanID: UUID(), generation: UUID()))
    }

    func savedEntries() async throws -> [Entry] {
        try requireCurrent(); try Task.checkCancellation()
        let owner = try await resolveOwner(true)
        let receipts: [Receipt]
        do {
            receipts = try await owner.listSavedAppCaptureDrafts()
        } catch SharedMediaStorageFailure.closed {
            let aborts = try await owner.capturePreparationAbortRecovery()
            guard !aborts.isEmpty else { throw SharedMediaStorageFailure.closed }
            receipts = aborts.map(SharedMediaCaptureAbortRecovery.expected)
        }
        try requireCurrent(); try Task.checkCancellation()
        return receipts.map(Entry.init(receipt:))
    }

    func resume(_ entry: Entry) async throws -> CaptureInitialDraftSession {
        try requireCurrent(); try Task.checkCancellation()
        guard entry.identity.ownerID == ownerID else { throw SharedMediaStorageFailure.closed }
        if let receipt = entry.receipt {
            let session = try await CaptureInitialDraftSession.reopen(receipt, requireCurrent: requireCurrent,
                resolveSavedOwner: { try await resolveOwner(true) }, resolveOwner: { try await resolveOwner(false) })
            if session.needsPreparationAbort {
                // Only a durable abort intent authorizes continuing on selection.
                guard receipt.value.phase == .abortingPreparation else { throw SharedMediaStorageFailure.closed }
                try await session.abortPreparation()
            }
            return session
        }
        // A buffered attempt predates its journal. Refuse a stale list if
        // that identity has since acquired a durable receipt.
        let owner = try await resolveOwner(false)
        guard try await owner.readAppCaptureDraftJournal(scanID: entry.identity.scanID,
            generation: entry.identity.generation) == nil else { throw SharedMediaStorageFailure.stale }
        return try makeSession(entry.identity)
    }

    private func makeSession(_ identity: Identity) throws -> CaptureInitialDraftSession {
        try requireCurrent(); try Task.checkCancellation()
        return .init(identity: identity, requireCurrent: requireCurrent, resolveOwner: { try await resolveOwner(false) })
    }
}
