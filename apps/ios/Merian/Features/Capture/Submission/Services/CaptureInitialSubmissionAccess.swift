import Foundation
import SwiftData

/// Funding admission is separate from queue acceptance. Only the native
/// whole-observation writer inserts the queue, jobs and acceptance receipt.
@MainActor
struct CaptureInitialSubmissionAccess {
    typealias ContextFactory = (CaptureInitialEvidencePlan, ScanFundingReservation) throws -> SharedMediaCaptureSubmissionContext
    let begin: (CaptureInitialEvidencePlan, SharedMediaCaptureSubmissionContext?, ContextFactory) throws -> SharedMediaCaptureSubmissionContext
    let end: (UUID) -> Void
    let acceptanceAttemptFinished: () -> Void
    var prepare: (SharedMediaNativeOriginalOwner) async throws -> Void = { _ in }

    static func live(queue: OfflineQueueManager) -> Self {
        .init(begin: { plan, retained, makeContext in
            try queue.beginNativeCaptureAdmission(plan: plan, retained: retained, makeContext: makeContext)
        }, end: { scanID in
            queue.endNativeCaptureAdmission(scanID: scanID)
        }, acceptanceAttemptFinished: {
            // A lost acknowledgement may still have committed. This is only
            // a wake hint, including on cancellation/account change; the
            // worker requalifies the current account and durable accepted job.
            guard let wake = queue.captureExecutionRecovery else {
                SharedMediaOpeningDiagnostics.captureEvent(.acceptance, .callbackUnavailable); return
            }
            SharedMediaOpeningDiagnostics.captureEvent(.acceptance, .wakeRequested)
            wake()
        }, prepare: { owner in
            queue.restoreFundingReservationsForCurrentAccount()
            try await owner.restoreCaptureAdmissionFunding(forDraft: true)
        })
    }
}

@MainActor
enum CaptureRequestedIdentification {
    struct MissingDerivative: Error {}
    typealias Receipt = SharedMediaCaptureDraftJournalReceipt.Snapshot

    /// `.closed` also covers a root another capture is using. Storage limits,
    /// damaged media, network refusal and cancellation go straight to the person.
    static func mayRetryOnce(after error: any Error) -> Bool {
        !Task.isCancelled && (SharedMediaStorageFailure.isContention(error) || (error as? SharedMediaStorageFailure) == .closed)
    }

    static func resume(_ saved: Receipt, requireCurrent: @escaping () throws -> Void,
                       resolveOwner: @escaping (Bool) async throws -> SharedMediaNativeOriginalOwner) async throws {
        let session = try await CaptureInitialDraftSession.reopen(saved, requireCurrent: requireCurrent,
            resolveSavedOwner: { try await resolveOwner(true) }, resolveOwner: { try await resolveOwner(false) })
        _ = try await finish(session, expected: saved)
    }

    static func drain(lifecycle: NativeMediaLifetimeCoordinator, manager: SupabaseManager, queue: OfflineQueueManager,
                      allowed: @escaping @MainActor () -> Bool) async {
        guard let container = queue.modelContext?.container, let ownerID = manager.currentUser?.id else { return }
        let generation = manager.authSessionGeneration
        let current = {
            guard !Task.isCancelled, allowed(), lifecycle.sceneLifecycle.isReady, manager.currentUser?.id == ownerID,
                  manager.authSessionGeneration == generation, queue.modelContext?.container === container,
                  !manager.isAuthTransitionInProgress, !manager.libraryAccountRecoveryRequired, !manager.librarySignOutRecoveryPending,
                  !AccountDeletionLocalCleanupStore.isPending(), queue.captureLibraryAdmission(ownerID) else {
                throw SharedMediaStorageFailure.closed
            }
        }
        await drain(container: container, ownerID: ownerID, queue: queue, requireCurrent: current) { saved in
            try await lifecycle.runCaptureDraftWork(ownerID: ownerID, requestedIdentification: true) {
                try await SharedMediaCaptureDraftAdmission.$restoringRequest.withValue(true) {
                    try await resume(saved, requireCurrent: current) { savedObservation in
                        try current()
                        return try await lifecycle.nativeMediaOwnerForCaptureDraft(forSavedObservation: savedObservation)
                    }
                }
            }
        }
    }

    static func drain(container: ModelContainer, ownerID: UUID, queue: OfflineQueueManager,
                      requireCurrent: () throws -> Void, resumeRequest: (Receipt) async throws -> Void) async {
        guard (try? requireCurrent()) != nil,
              let candidates = try? SharedMediaCaptureDraftJournalReceipt.requested(container: container, ownerID: ownerID) else { return }
        var pending = candidates
        while !pending.isEmpty {
            var deferred: [Receipt] = []
            for saved in pending {
                guard (try? requireCurrent()) != nil else { return }
                let id = saved.value.scanID.uuidString.lowercased()
                guard queue.inFlightInitialCaptureIDs.insert(id).inserted else { continue }
                defer {
                    queue.inFlightInitialCaptureIDs.remove(id)
                    queue.didAttemptRequestedIdentification()
                    if (try? requireCurrent()) != nil { queue.captureExecutionRecovery?() }
                }
                do {
                    try await resumeRequest(saved)
                } catch {
                    deferred.append(saved)
                    SharedMediaOpeningDiagnostics.failure(error, at: .retainedDraftOpen)
                }
            }
            // A sibling may have removed the sole ambiguous partial. Only retry
            // this original, bounded set after at least one request left it.
            guard deferred.count < pending.count else { return }
            pending = deferred
        }
    }

    static func finish(_ session: CaptureInitialDraftSession, expected: Receipt) async throws -> SharedMediaCaptureSubmissionAcceptance {
        guard let intent = expected.value.identifyIntent, session.identity.ownerID == expected.value.profile.ownerID,
              session.identity.scanID == expected.value.scanID, session.identity.generation == expected.value.generation else {
            throw SharedMediaStorageFailure.stale
        }
        if session.needsPreparationAbort {
            try await session.abortPreparation()
        } else if let plan = session.frozenPlan {
            do {
                return try await session.accept(context: intent.context(for: plan, journal: expected.value))
            } catch is MissingDerivative {
                // Only an unreserved attempt can retire incomplete derived files.
                // Current originals, review choices, funding and scan ID stay bound.
                guard expected.value.phase == .preparing else { throw SharedMediaStorageFailure.conflict }
                try await session.abortPreparation()
            }
        }
        guard let editing = session.journal, editing.value.phase == .editing,
              editing.value.identifyIntent == intent, editing.value.sources == expected.value.sources,
              editing.value.items == expected.value.items else { throw SharedMediaStorageFailure.stale }
        let plan = try await session.prepareReview()
        return try await session.accept(context: intent.context(for: plan, journal: editing.value))
    }
}
