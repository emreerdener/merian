import Foundation

/// Fresh capture allocates an editor identity without opening or inspecting
/// storage. The session resolves the owner when it has evidence to retain.
@MainActor
struct CaptureInitialDraftAccess {
    typealias Receipt = SharedMediaCaptureDraftJournalReceipt.Snapshot
    typealias Identity = CaptureInitialDraftSession.Identity

    struct Entry: Identifiable, Equatable, Sendable {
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

    func currentReceipt(_ id: Identity) async throws -> Receipt? {
        try requireCurrent()
        guard ownerID == id.ownerID else { throw SharedMediaStorageFailure.closed }
        let owner = try await resolveOwner(true)
        let current: Receipt?
        do {
            current = try await owner.readAppCaptureDraftJournal(scanID: id.scanID, generation: id.generation)
        } catch SharedMediaStorageFailure.closed {
            current = try await owner.capturePreparationAbortRecovery().map(SharedMediaCaptureAbortRecovery.expected)
                .first { $0.value.generation == id.generation }
        }
        try requireCurrent()
        return current
    }

    /// Both the frozen context and reviewed sources must describe the original tap.
    func isAccepted(_ current: Receipt, for expected: Receipt) throws -> Bool {
        let value = current.value, before = expected.value
        guard value.phase == .accepted, value.profile == before.profile, value.rootBindingSHA256 == before.rootBindingSHA256,
              value.scanID == before.scanID, value.generation == before.generation, value.items == before.items,
              value.sources == before.sources, let intent = before.identifyIntent,
              let frozen = value.frozenObservation else { return false }
        let plan = try CaptureInitialEvidencePlan(ownerID: ownerID, data: frozen.bytes)
        return try intent.context(for: plan, journal: before) == value.frozenContext
    }

    nonisolated static let discardRetries: [Duration] = [.milliseconds(500), .seconds(2)]

    /// The person's own delete. Storage can be held for a moment by a scan that
    /// has just finished or an edit that is not saved yet, so a refusal is tried
    /// again. Each retry continues from the saved receipt, because an earlier
    /// attempt may have recorded its intent before it stopped.
    func discard(_ entry: Entry, retries: [Duration] = discardRetries) async throws {
        var target = entry
        for delay in retries {
            do {
                return try await discardOnce(target)
            } catch {
                guard !(error is CancellationError), !Task.isCancelled else { throw error }
                SharedMediaOpeningDiagnostics.failure(error, at: .retainedDraftDiscard)
                try await Task.sleep(for: delay)
                try requireCurrent()
                switch try? await remaining(of: entry) {
                case .nothing?: return
                case .entry(let next)?: target = next
                case .refused?: throw error
                case nil: break
                }
            }
        }
        try await discardOnce(target)
    }

    private func discardOnce(_ entry: Entry) async throws {
        let session = try await sessionForDiscard(resume(entry))
        if session.frozenPlan != nil || session.needsPreparationAbort { try await session.abortPreparation() }
        for itemID in Set(session.sources.map(\.itemID)) { try await session.discard(itemID: itemID) }
    }

    private enum Remaining {
        case nothing, entry(Entry), refused
    }

    /// Only the capture the person chose may be deleted. One that has since been
    /// accepted, requested again or given other originals is refused.
    private func remaining(of entry: Entry) async throws -> Remaining {
        guard let chosen = entry.receipt?.value, let current = try await currentReceipt(entry.identity) else { return .refused }
        if current.value.phase == .released { return .nothing }
        guard current.value.phase != .accepted, current.value.sources.map(\.input) == chosen.sources.map(\.input),
              current.value.identifyIntent == nil || current.value.identifyIntent == chosen.identifyIntent else { return .refused }
        return .entry(.init(receipt: current))
    }

    func sessionForDiscard(_ session: CaptureInitialDraftSession) async throws -> CaptureInitialDraftSession {
        try requireCurrent()
        guard let expected = session.requestedReceipt, let previous = expected.value.identifyIntent else { return session }
        let owner = try await resolveOwner(true)
        let current = try await currentReceipt(session.identity)
        try requireCurrent()
        if let current, current.value.identifyIntent == nil && current == session.journal {
            session.settleUncommittedIdentify(at: current)
            return session
        }
        guard let current, current.value.scanID == session.identity.scanID, current.value.generation == session.identity.generation,
              current.value.sources == expected.value.sources, current.value.items == expected.value.items else {
            throw SharedMediaStorageFailure.stale
        }
        let cancelled: Receipt
        if current.value.identifyIntent == previous {
            cancelled = try await owner.cancelRequestedIdentification(current)
        } else {
            guard current.value.identifyIntent == nil, current.value.revision > expected.value.revision,
                  [.editing, .abortingPreparation].contains(current.value.phase) else { throw SharedMediaStorageFailure.stale }
            cancelled = current
        }
        try requireCurrent()
        CaptureFundingAdmission.releaseUnsubmittedRequest(previous.funding)
        return try await CaptureInitialDraftSession.reopen(cancelled, requireCurrent: requireCurrent,
            resolveSavedOwner: { try await resolveOwner(true) }, resolveOwner: { try await resolveOwner(false) })
    }

    private func makeSession(_ identity: Identity) throws -> CaptureInitialDraftSession {
        try requireCurrent(); try Task.checkCancellation()
        return .init(identity: identity, requireCurrent: requireCurrent, resolveOwner: { try await resolveOwner(false) })
    }
}
