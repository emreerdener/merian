import Foundation

/// The person's own actions on a Capture, and the library refresh its worker
/// owes the screen. The native owner alone changes the saved scan.
extension NativeMediaLifetimeCoordinator {
    func configureCaptureActions() {
        offlineQueueManager.captureRetry = { [weak self] scanID in
            guard let self else { return false }
            Task { await self.retryCapture(scanID) }
            return true
        }
        offlineQueueManager.captureRemoval = { [weak self] in await self?.removeCapture($0) ?? false }
        offlineQueueManager.finishedCaptureRemoval = { [weak self] in await self?.removeCapture($0, finished: true) ?? false }
    }

    /// The finished record is durable: refresh the Library and let an open
    /// insight sheet become the result now.
    func didCompleteCapture() {
        AppDIContainer.shared.appEventPublisher.send(.scanLibraryChanged)
        requestCaptureHistory()
    }

    private func retryCapture(_ scanID: UUID) async {
        do {
            try await admittedNativeMediaOwner().retryAppCapture(scanID: scanID)
        } catch {
            MerianLog.data.error("Capture retry was not saved: \(error, privacy: .private)")
        }
        AppDIContainer.shared.appEventPublisher.send(.scanLibraryChanged)
        requestCaptureExecution()
    }

    private func removeCapture(_ scanID: UUID, finished: Bool = false) async -> Bool {
        let key = scanID.uuidString.lowercased()
        var childIDs: [String] = []
        do {
            if finished { childIDs = try await removeFinishedCapture(scanID) } else {
                try await admittedNativeMediaOwner().removeAppCapture(scanID: scanID)
            }
        } catch {
            // The removal may be saved even when its later cleanup was not. The
            // queue row decides; remaining files are unlinked by the next audit.
            MerianLog.data.error("Capture removal did not finish: \(error, privacy: .private)")
            guard offlineQueueManager.nativeCaptureID(scanId: key) == nil else { return false }
        }
        if finished, let container = offlineQueueManager.modelContext?.container {
            ExploreShareStateStore.setSharedPostId(nil, for: key)
            offlineQueueManager.historyEnrollmentOwner.cancel(scanID, in: container)
            await offlineQueueManager.finishReanalysisErasure(childIDs, in: container)
        }
        offlineQueueManager.updateUnsyncedItemCount()
        AppDIContainer.shared.appEventPublisher.send(.scanLibraryChanged)
        return true
    }

    /// A scan that finished moments ago may still be settling its allowance,
    /// which the next drain delivers. Ask for that drain and wait briefly.
    private func removeFinishedCapture(_ scanID: UUID) async throws -> [String] {
        for delay in [1, 3, 6] {
            do {
                return try await admittedNativeMediaOwner().removeAppCapture(scanID: scanID, finished: true)
            } catch SharedMediaStorageFailure.busy {
                requestCaptureExecution()
                try await Task.sleep(for: .seconds(delay))
            }
        }
        return try await admittedNativeMediaOwner().removeAppCapture(scanID: scanID, finished: true)
    }
}
