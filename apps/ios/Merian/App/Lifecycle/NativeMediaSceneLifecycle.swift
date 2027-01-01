import Foundation
import Observation

/// Scene suspension owns the drain across foreground races. A timeout never
/// acknowledges borrower exit or grants permission to drop their storage fence.
@MainActor
@Observable
final class NativeMediaSceneLifecycle {
    private(set) var isForeground = true
    private(set) var isReady = true
    private(set) var resumeRevision = UUID()
    @ObservationIgnored private var generation = UUID()
    @ObservationIgnored private var drain: Task<Bool, Never>?
    @ObservationIgnored private var resuming: Task<Bool, Never>?

    /// Called synchronously by the active scene event, before queuing any await.
    func markForeground() { isForeground = true }

    func enterBackground(beginDrain: () -> Task<Bool, Never>) {
        guard isForeground else { return }
        isForeground = false; isReady = false
        generation = UUID(); resuming = nil
        // beginDrain seals synchronously, before another feature can borrow.
        drain = beginDrain()
    }

    func enterForeground(
        retryDrain: @escaping @MainActor () -> Task<Bool, Never> = { Task { false } },
        renew: @escaping @MainActor (@escaping @MainActor () -> Bool) async -> Bool
    ) async -> Bool {
        guard isForeground else { return false }
        if isReady { return true }
        if let resuming { return await resuming.value }
        let expected = generation, pending = drain
        let current = { [self] in isForeground && generation == expected && !Task.isCancelled }
        let task = Task { @MainActor [self] in
            defer { if generation == expected { resuming = nil } }
            if await pending?.value == false {
                guard current() else { return false }
                // Foreground is one explicit retry of failed cleanup. Never
                // spin, bypass borrowers or retain a coordinator closure.
                let retry = retryDrain()
                drain = retry
                guard await retry.value else { return false }
            }
            guard current(), await renew(current), current() else { return false }
            drain = nil; isReady = true; resumeRevision = UUID()
            return true
        }
        resuming = task
        return await task.value
    }

    /// Replaces a runtime sealed while the app stayed in the foreground. A
    /// suspended scene is left alone; returning to the foreground renews it.
    func renewInPlace(_ renew: @MainActor (@escaping @MainActor () -> Bool) async -> Bool) async -> Bool {
        let expected = generation
        let current = { [self] in isForeground && isReady && generation == expected }
        guard current(), await renew(current), current() else { return false }
        resumeRevision = UUID()
        return true
    }
}

extension NativeMediaLifetimeCoordinator {
    /// Explicit feature admission only. Initial Auth transitions occur before
    /// any lifetime/hook is installed; refusal here does not consume startup.
    func nativeMediaOwnerForFeature() async throws -> SharedMediaNativeOriginalOwner {
        let owner = try await admittedNativeMediaOwner()
        guard owner.isReadyForAppDispatch else { throw SharedMediaStorageFailure.closed }
        return owner
    }

    func nativeMediaOwnerForCaptureResume() async throws -> SharedMediaNativeOriginalOwner {
        let owner = try await admittedNativeMediaOwner()
        guard owner.isReadyForCaptureDispatch else { throw SharedMediaStorageFailure.closed }
        return owner
    }

    func nativeMediaOwnerForCaptureDraft(forSavedObservation: Bool = false) async throws -> SharedMediaNativeOriginalOwner {
        let owner = try await admittedNativeMediaOwner()
        guard owner.permitsCaptureDraftAccess(forSavedObservation: forSavedObservation) else { throw SharedMediaStorageFailure.closed }
        return owner
    }

    func resumeNativeMediaScene(for manager: SupabaseManager) async -> Bool {
        let owner = manager.currentUser?.id, generation = manager.authSessionGeneration
        let ready = await sceneLifecycle.enterForeground(retryDrain: { [self] in beginSceneShutdown() }) { [self] current in
            await renewNativeMediaLifetime(for: manager) {
                current() && manager.currentUser?.id == owner && manager.authSessionGeneration == generation
            }
        }
        if ready { requestPendingIdentify() }
        return ready
    }

    /// An account change seals native storage before it is checked. When it is
    /// refused or fails, the same session stays signed in and no Auth event
    /// follows, so nothing else would reopen storage until the next foreground.
    func reopenAfterUnchangedSession(for manager: SupabaseManager, isCurrent: @escaping @MainActor () -> Bool) async {
        guard nativeMediaLifetime?.isClosed == true || preparedReanalysisHostOwner.isClosed else { return }
        let reopened = await sceneLifecycle.renewInPlace { [self] current in
            await renewNativeMediaLifetime(for: manager) { current() && isCurrent() }
        }
        guard reopened else { return }
        requestPendingIdentify(); requestCaptureExecution()
    }
}
