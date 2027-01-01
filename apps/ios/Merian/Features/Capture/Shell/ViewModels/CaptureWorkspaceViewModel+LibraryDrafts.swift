import Foundation

/// Scans shows unfinished captures beside queued uploads. Capture keeps their
/// ownership: Scans can only list, open, preview or discard an exact entry.
extension CaptureWorkspaceViewModel {
    var canOpenSavedDraft: Bool {
        usesInitialDraftComposition && stagedCapture.isEmpty && descriptionDraft.isEmpty && !hasInitialDraftLiability
            && !areCaptureActionsBlocked && !isCapturing && !isVideoRecording && !isPreparingVideo
            && dependencies.submission.admission.accountID() != nil
            && !dependencies.submission.admission.isLibraryAccessBlocked()
    }

    var libraryDraftActions: CaptureLibraryDraftActions {
        CaptureLibraryDraftActions(
            read: { [weak self] container in
                guard let self, let account = self.dependencies.submission.admission.accountID(),
                      !self.dependencies.submission.admission.isLibraryAccessBlocked() else { return .init() }
                return libraryDrafts.projection(container: container, ownerID: account,
                    openGeneration: initialDraftSession?.identity.generation ?? retiringInitialDraftIdentity?.generation,
                    parked: parkedDraftEntries(ownerID: account))
            },
            open: { [weak self] entry in self?.resumeSavedInitialDraft(entry) ?? false },
            discard: { [weak self] entry in await self?.discardSavedInitialDraft(entry) ?? false },
            preview: { [weak self] id in self?.libraryDrafts.previews[id] },
            loadPreviews: { [weak self] inputs in
                guard let self else { return }
                let lifecycle = diContainer.nativeMediaLifecycle
                await libraryDrafts.loadPreviews(inputs) {
                    try await lifecycle.nativeMediaOwnerForCaptureDraft(forSavedObservation: true)
                }
            }
        )
    }

    /// Complete originals whose first save failed exist only in this process.
    private func parkedDraftEntries(ownerID: UUID) -> [CaptureInitialDraftAccess.Entry] {
        parkedInitialDrafts.compactMap { id, parked in
            guard parked.identity.ownerID == ownerID, !retiringParkedDraftIDs.contains(id) else { return nil }
            let dates = parked.sources.compactMap { $0.context.facts?.addedAt } + parked.videos.values.map { $0.facts.addedAt }
            return .init(identity: parked.identity, date: dates.max())
        }
    }

    /// The native owner independently refuses a request that was accepted after
    /// the list was drawn; a stale tile never grants deletion authority.
    func discardSavedInitialDraft(_ entry: CaptureInitialDraftAccess.Entry) async -> Bool {
        // Closing another capture can still be finishing when Library opens.
        for _ in 0..<30 where isInitialDraftWorkActive { try? await Task.sleep(for: .milliseconds(100)) }
        guard let account = dependencies.submission.admission.accountID(), account == entry.identity.ownerID,
              !dependencies.submission.admission.isLibraryAccessBlocked(), !isInitialDraftWorkActive,
              initialDraftSession?.identity.generation != entry.id,
              !retiringParkedDraftIDs.contains(entry.id) else {
            SharedMediaOpeningDiagnostics.failure(SharedMediaStorageFailure.inUse, at: .retainedDraftDiscard)
            return false
        }
        do {
            if entry.receipt != nil {
                try await diContainer.nativeMediaLifecycle.runCaptureDraftWork(ownerID: account) { [self] in
                    try await CaptureInitialDraftAccess(ownerID: account, diContainer: diContainer).discard(entry)
                }
            }
            if let parked = parkedInitialDrafts[entry.id] {
                retiringParkedDraftIDs.insert(entry.id)
                for lease in parked.videoFiles.values.flatMap({ $0 }) { await lease.discardReportingFailure() }
                parkedInitialDrafts[entry.id] = nil
                retiringParkedDraftIDs.remove(entry.id)
            }
            return true
        } catch {
            SharedMediaOpeningDiagnostics.failure(error, at: .retainedDraftDiscard)
            _ = SharedMediaOpeningDiagnostics.cleanContext(diContainer.offlineQueueManager.modelContext?.hasChanges == true)
            return false
        }
    }
}
