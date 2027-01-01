import Foundation

extension CaptureWorkspaceViewModel {
    var hasInitialDraftLiability: Bool {
        initialDraftSession?.journal != nil || initialDraftSession?.sources.isEmpty == false
            || !initialDraftPendingSources.isEmpty || !initialDraftTemporaryFiles.isEmpty || !initialDraftVideoAttempts.isEmpty
    }

    var isInitialDraftWorkActive: Bool {
        initialDraftMutationTask != nil || initialDraftLifecycleTask != nil || initialDraftSession?.isBusy == true
    }

    var hasUnpresentedInitialMedia: Bool {
        guard initialDraftSession?.frozenPlan == nil else { return false }
        let visible = Set(stagedCapture.images.map { $0.original.id } + stagedCapture.audios.map(\.id) + stagedCapture.videos.map(\.id))
        let expected = Set((initialDraftSession?.sources.map(\.itemID) ?? []) + initialDraftPendingSources.map(\.itemID)
            + Array(initialDraftTemporaryFiles.keys) + Array(initialDraftVideoAttempts.keys))
        return !expected.isSubset(of: visible)
    }

    /// Emit only from a failed operation, never from retained-source presence.
    func initialMediaFailureToast(_ message: String, after error: (any Error)? = nil) -> ToastPayload {
        guard hasUnpresentedInitialMedia && hasDraftInputsForRecovery else { return .error(message) }
        // Retry cannot help a new capture until another one leaves storage.
        let isFull = (error as? SharedMediaStorageFailure) == .capacity && initialDraftSession?.journal == nil
        return .error(isFull
            ? "There’s no room for another unfinished capture.\nFinish or delete one in Library, then tap Retry."
            : message, action: .retry)
    }

    /// Swiping the recovery toast away never discards media. With nothing in
    /// the tray, the capture waits in the scan library and Capture is usable
    /// again; otherwise the tray keeps it open with its own controls.
    func dismissInitialMediaFailure() {
        guard offlineToastMessage?.action?.id == .retry, !isInitialDraftWorkActive else { return }
        offlineToastMessage = nil
        guard stagedCapture.isEmpty, hasInitialDraftLiability else { return }
        let description = descriptionDraft
        invalidateInitialDraftForAccountChange()
        descriptionDraft = description
    }

    /// Recover the existing original and its preview; this action never submits.
    func retryInitialDraftPresentation() {
        guard hasUnpresentedInitialMedia, canRecoverInitialDraft, let session = initialDraftSession else { return }
        if offlineToastMessage?.action?.id == .retry { offlineToastMessage = nil }
        let generation = draftSession.generation, lifecycleID = UUID()
        initialDraftLifecycleID = lifecycleID
        initialDraftLifecycleTask = Task { @MainActor [self] in
            defer {
                if initialDraftLifecycleID == lifecycleID {
                    initialDraftLifecycleTask = nil; initialDraftLifecycleID = nil
                }
            }
            do {
                try await diContainer.nativeMediaLifecycle.runCaptureDraftWork(ownerID: session.identity.ownerID) { [self] in
                    try requireInitialDraft(session, generation: generation)
                    try await recoverInitialDraftSources(session, generation: generation)
                    try requireInitialDraft(session, generation: generation)
                }
                try await refreshInitialDraftPresentation(session, generation: generation)
            } catch {
                SharedMediaOpeningDiagnostics.failure(error, at: .retainedDraftRetry)
                guard isDraftAccountCurrent, draftSession.generation == generation else { return }
                offlineToastMessage = initialMediaFailureToast("Your media is kept. It couldn’t be prepared yet; try again.", after: error)
            }
        }
    }

    var canRetryInitialDraft: Bool {
        (initialDraftSession?.frozenPlan != nil || initialDraftSession?.requestedReceipt != nil) && !isInitialDraftWorkActive
            && !isCheckingScanAdmission && !isQueueingStagedCapture && isDraftAccountCurrent
            && !draftSession.hasUnresolvedWork && photoReviewCommit == nil && videoReviewCommitID == nil
            && !dependencies.submission.admission.isLibraryAccessBlocked()
    }

    var canDiscardInitialDraft: Bool {
        initialDraftSession != nil && !isInitialDraftWorkActive && isDraftAccountCurrent
            && !isCheckingScanAdmission && !isQueueingStagedCapture
            && photoReviewCommit == nil && videoReviewCommitID == nil
            && !dependencies.submission.admission.isLibraryAccessBlocked()
    }

    /// A failed preview or uncertain original write still has one whole-draft
    /// recovery action. Missing cold sources without retained retry bytes stay
    /// held; they cannot be silently omitted from the observation.
    var canRecoverInitialDraft: Bool {
        guard canDiscardInitialDraft, !draftSession.hasUnresolvedWork,
              !isCapturing, !isVideoRecording, !isPreparingVideo,
              imageToCrop == nil, discardConfirmationGeneration == nil else { return false }
        return hasDraftInputsForRecovery
    }

    private var hasDraftInputsForRecovery: Bool {
        guard let session = initialDraftSession, session.frozenPlan == nil, !session.needsPreparationAbort else { return false }
        let retryItems = Set(initialDraftPendingSources.map(\.itemID)).union(initialDraftVideoAttempts.keys)
        guard session.sources.allSatisfy({ $0.ready || retryItems.contains($0.itemID) }) else { return false }
        return !retryItems.isEmpty || hasUnpresentedInitialMedia
    }

    func recoverInitialDraftSources(_ session: CaptureInitialDraftSession, generation: UUID) async throws {
        for itemID in Array(initialDraftVideoAttempts.keys) {
            try await retainInitialVideoAttempt(itemID: itemID, session: session, generation: generation)
        }
        if !initialDraftPendingSources.isEmpty {
            _ = try await session.retainSources(initialDraftPendingSources.map(\.retention))
            try requireInitialDraft(session, generation: generation)
            initialDraftPendingSources.removeAll()
        }
        guard session.sources.allSatisfy(\.ready) else { throw SharedMediaStorageFailure.closed }
        for itemID in Array(initialDraftTemporaryFiles.keys) { try await retireInitialTemporaryFiles(itemID: itemID) }
    }

    /// Reopening saved media starts only after the user selects an exact draft
    /// in Scans. Returns false when Capture already holds other work.
    func resumeSavedInitialDraft(_ entry: CaptureInitialDraftAccess.Entry) -> Bool {
        guard activeSheet == .scans, canOpenSavedDraft,
              !draftSession.hasUnresolvedWork,
              let account = dependencies.submission.admission.accountID(),
              account == entry.identity.ownerID,
              !dependencies.submission.admission.isLibraryAccessBlocked(),
              !diContainer.supabaseManager.isAuthTransitionInProgress,
              bindDraftToCurrentAccount() else { return false }
        dismissActivePresentation()
        let generation = draftSession.generation
        let lifecycleID = UUID()
        initialDraftLifecycleID = lifecycleID
        isRestoringInitialDraft = true
        initialDraftLifecycleTask = Task { @MainActor [self] in
            defer {
                if initialDraftLifecycleID == lifecycleID {
                    isRestoringInitialDraft = false
                    initialDraftLifecycleTask = nil; initialDraftLifecycleID = nil
                    // An inbox delivery may have deferred while cold restore
                    // owned the draft. Retry after that ownership is released.
                    if isDraftAccountCurrent, draftSession.generation == generation {
                        importPendingExternalImageIfPossible()
                    }
                }
            }
            do {
                let session = try await diContainer.nativeMediaLifecycle.runCaptureDraftWork(ownerID: account) { [self] in
                    let session = try await resolveInitialDraft(restoring: entry)
                    try requireInitialDraft(session, generation: generation)
                    // Shutdown may have rescued a complete producer into the
                    // retry buffer before its first journal write. Reacquire
                    // current authority and retain it before restoring the UI.
                    if session.frozenPlan == nil,
                       !initialDraftPendingSources.isEmpty || !initialDraftVideoAttempts.isEmpty {
                        try await recoverInitialDraftSources(session, generation: generation)
                    }
                    if let notes = initialDraftNotesRecovery {
                        guard notes.identity == session.identity, let journal = session.journal else { throw SharedMediaStorageFailure.conflict }
                        if journal.value.phase == .editing {
                            let media = journal.value.items.filter { if case .description = $0 { return false }; return true }
                            try await session.updateReview(items: media + notes.contexts.map {
                                .description(id: $0.id, text: $0.context.freeText)
                            })
                        } else {
                            // Preparation may have durably frozen during the
                            // retiring task's final save. Its saved request is
                            // authoritative; a memory snapshot cannot edit it.
                            guard session.frozenPlan != nil else { throw SharedMediaStorageFailure.conflict }
                        }
                        try requireInitialDraft(session, generation: generation)
                    }
                    return session
                }
                try requireInitialDraft(session, generation: generation)
                guard session.journal != nil || !session.sources.isEmpty || !initialDraftPendingSources.isEmpty
                    || !initialDraftVideoAttempts.isEmpty else {
                    try await releaseInitialProducerResources()
                    initialDraftSession = nil
                    return
                }
                if session.journal != nil {
                    try await SharedMediaOpeningDiagnostics.observeAsync(.retainedDraftReview) {
                        try await refreshInitialDraftPresentation(session, generation: generation)
                    }
                }
                if let notes = initialDraftNotesRecovery, notes.identity == session.identity {
                    fieldNotesPromptProgress = notes.progress
                    fieldNotesPromptGeneration = generation
                    initialDraftNotesRecovery = nil
                }
                revokeAutomaticSubmission()
                SharedMediaOpeningDiagnostics.captureCheckpointPassed(.retainedDraftRestore)
            } catch {
                guard !Task.isCancelled else { return }
                SharedMediaOpeningDiagnostics.failure(error, at: .retainedDraftRestore)
                guard isDraftAccountCurrent, draftSession.generation == generation else { return }
                returnUnopenedDraftToLibrary()
                offlineToastMessage = .error("Your retained observation couldn’t be restored yet. Its media is kept.")
            }
        }
        return true
    }

    /// Left open, a saved capture that cannot be shown would hide its own tile
    /// and refuse new media with nothing on screen to discard.
    private func returnUnopenedDraftToLibrary() {
        guard initialDraftSession != nil else { return }
        invalidateInitialDraftForAccountChange()
        // Cleanup joins the failed restore, so only a separate task may wait
        // for it before retrying an inbox delivery the restore held back.
        let cleanup = initialDraftLifecycleTask
        Task { @MainActor [weak self] in
            await cleanup?.value
            self?.importPendingExternalImageIfPossible()
        }
    }

    /// The old runtime is terminal after suspension. Preserve same-account
    /// recovery bytes and notes, then restore using the renewed owner.
    func handleNativeMediaSceneResume() {
        if reanalysisEditor != nil || reanalysisLoadTask != nil {
            invalidateHistoryWorkspace()
        }
        if initialDraftSession != nil || initialDraftPresentation != nil || initialDraftProducerResources != nil || hasInitialDraftLiability {
            invalidateInitialDraftForAccountChange()
        }
    }

    /// Account/auth changes retire private presentation only. Durable journals
    /// remain under their account owner; same-account refresh also keeps exact
    /// in-memory retry bytes whose earlier write was uncertain.
    func invalidateInitialDraftForAccountChange() {
        let previousLifecycle = initialDraftLifecycleTask
        previousLifecycle?.cancel()
        isRestoringInitialDraft = false
        let previousIdentity = initialDraftSession?.identity ?? retiringInitialDraftIdentity
        retiringInitialDraftIdentity = previousIdentity
        let previousAccount = previousIdentity?.ownerID ?? initialDraftOwnerID
        let sameAccount = previousAccount != nil && previousAccount == dependencies.submission.admission.accountID()
        if !sameAccount {
            initialDraftNotesRecovery = nil
        } else if let session = initialDraftSession, session.frozenPlan == nil,
                  stagedCapture.physicalItemCount > 0 {
            initialDraftNotesRecovery = .init(identity: session.identity,
                contexts: stagedCapture.observationContexts,
                progress: fieldNotesPromptGeneration == draftSession.generation ? fieldNotesPromptProgress : nil)
        }
        let mutation = initialDraftMutationTask
        mutation?.cancel()
        cancelAllVisualCaptureWork()
        retireMediaReview()
        invalidateFieldNotes(clearProgress: true)
        initialDraftSession = nil
        clearInitialDraftVisibleState()
        let lifecycleID = UUID()
        initialDraftLifecycleID = lifecycleID
        initialDraftLifecycleTask = Task { @MainActor [self] in
            defer { if initialDraftLifecycleID == lifecycleID { initialDraftLifecycleTask = nil; initialDraftLifecycleID = nil } }
            await previousLifecycle?.value
            await mutation?.value
            guard initialDraftLifecycleID == lifecycleID else { return }
            do {
                try await releaseInitialDraftPresentation()
                try await releaseInitialProducerResources()
                let canKeep = previousAccount != nil && previousAccount == dependencies.submission.admission.accountID()
                if canKeep, !initialDraftPendingSources.isEmpty || !initialDraftVideoAttempts.isEmpty || initialDraftNotesRecovery != nil {
                    guard let previousIdentity else { throw SharedMediaStorageFailure.closed }
                    parkInitialDraftRecovery(for: previousIdentity)
                }
                for itemID in Array(initialDraftTemporaryFiles.keys) { try await retireInitialTemporaryFiles(itemID: itemID) }
                initialDraftPendingSources.removeAll()
                initialDraftVideoAttempts.removeAll()
                initialDraftNotesRecovery = nil
                retiringInitialDraftIdentity = nil
                initialDraftAuthGeneration = nil
                if !canKeep { initialDraftOwnerID = nil }
                initialDraftLifecycleTask = nil; initialDraftLifecycleID = nil
            } catch {
                offlineToastMessage = .error("Local media cleanup is still pending. Your retained originals are kept.")
            }
        }
    }

    func parkInitialDraftRecovery(for identity: CaptureInitialDraftSession.Identity) {
        var videoFiles: [UUID: [CaptureScanTemporaryFileLease]] = [:]
        for itemID in initialDraftVideoAttempts.keys {
            videoFiles[itemID] = initialDraftTemporaryFiles.removeValue(forKey: itemID)
        }
        parkedInitialDrafts[identity.generation] = .init(identity: identity,
            sources: initialDraftPendingSources, notes: initialDraftNotesRecovery,
            videos: initialDraftVideoAttempts, videoFiles: videoFiles)
        initialDraftPendingSources.removeAll()
        initialDraftVideoAttempts.removeAll()
        initialDraftNotesRecovery = nil
    }

    func retireForeignParkedDrafts(currentAccount: UUID?) {
        for (id, parked) in parkedInitialDrafts where parked.identity.ownerID != currentAccount {
            guard retiringParkedDraftIDs.insert(id).inserted else { continue }
            let leases = parked.videoFiles.values.flatMap { $0 }
            Task { @MainActor [self] in
                // The file owner keeps failed cleanup registered for retry.
                for lease in leases { await lease.discardReportingFailure() }
                parkedInitialDrafts[id] = nil
                retiringParkedDraftIDs.remove(id)
            }
        }
    }

    func removeInitialDraftItem(_ itemID: UUID) {
        guard let session = initialDraftSession, !isInitialDraftWorkActive,
              session.frozenPlan == nil, !session.needsPreparationAbort else { return }
        let generation = draftSession.generation
        revokeAutomaticSubmission()
        initialDraftMutationTask = Task { @MainActor [self] in
            defer { initialDraftMutationTask = nil; reconcileMediaReviewSelection() }
            do {
                try await releaseInitialDraftPresentation()
                try await diContainer.nativeMediaLifecycle.runCaptureDraftWork(ownerID: session.identity.ownerID) { [self] in
                    try requireInitialDraft(session, generation: generation)
                    try await session.discard(itemID: itemID)
                    try initialDraftProducerResources?.currentValue().acknowledge(itemID: itemID)
                    initialDraftPendingSources.removeAll { $0.itemID == itemID }
                    initialDraftVideoAttempts[itemID] = nil
                    try await retireInitialTemporaryFiles(itemID: itemID)
                }
                if session.sources.isEmpty {
                    try await releaseInitialProducerResources()
                    initialDraftNotesRecovery = nil
                    initialDraftSession = nil
                    clearInitialDraftVisibleState()
                } else {
                    try await refreshInitialDraftPresentation(session, generation: generation)
                }
            } catch {
                guard initialDraftSession === session, isDraftAccountCurrent else { return }
                offlineToastMessage = .error("Removal couldn’t finish. Your observation is retained; try again.")
            }
        }
    }

    func discardInitialDraft() {
        guard let session = initialDraftSession, !isInitialDraftWorkActive else { return }
        let generation = draftSession.generation
        revokeAutomaticSubmission()
        initialDraftMutationTask = Task { @MainActor [self] in
            defer { initialDraftMutationTask = nil }
            do {
                try await releaseInitialDraftPresentation()
                try await diContainer.nativeMediaLifecycle.runCaptureDraftWork(ownerID: session.identity.ownerID) { [self] in
                    try requireInitialDraft(session, generation: generation)
                    let access = CaptureInitialDraftAccess(ownerID: session.identity.ownerID, diContainer: diContainer)
                    let discarding = try await access.sessionForDiscard(session)
                    // The native owner independently refuses abort after an
                    // accepted parent; UI state never grants deletion authority.
                    if discarding.frozenPlan != nil || discarding.needsPreparationAbort { try await discarding.abortPreparation() }
                    for itemID in Set(discarding.sources.map(\.itemID)) { try await discarding.discard(itemID: itemID) }
                    try initialDraftProducerResources?.currentValue().discardRetryInputs()
                    for itemID in Array(initialDraftTemporaryFiles.keys) { try await retireInitialTemporaryFiles(itemID: itemID) }
                    initialDraftPendingSources.removeAll()
                    initialDraftVideoAttempts.removeAll()
                }
                try requireInitialDraft(session, generation: generation)
                try await releaseInitialProducerResources()
                initialDraftNotesRecovery = nil
                initialDraftSession = nil
                clearInitialDraftVisibleState()
            } catch {
                guard initialDraftSession === session, isDraftAccountCurrent else { return }
                offlineToastMessage = .error("Discard couldn’t finish. Your retained observation is kept; try again.")
            }
        }
    }

    func persistInitialDraftNotesWhenIdle() {
        guard let session = initialDraftSession, !isInitialDraftWorkActive,
              session.frozenPlan == nil, !session.needsPreparationAbort else { return }
        let generation = draftSession.generation
        initialDraftMutationTask = Task { @MainActor [self] in
            defer { initialDraftMutationTask = nil }
            do {
                try await diContainer.nativeMediaLifecycle.runCaptureDraftWork(ownerID: session.identity.ownerID) { [self] in
                    try requireInitialDraft(session, generation: generation)
                    try await persistInitialDraftNotes(session)
                }
            } catch {
                guard initialDraftSession === session, isDraftAccountCurrent else { return }
                offlineToastMessage = .error("Your notes are kept here, but couldn’t be saved yet. Try again before leaving.")
            }
        }
    }

    private func clearInitialDraftVisibleState() {
        retireMediaReview()
        cancelActiveCropTask()
        photoReviewCommit = nil; videoReviewCommitID = nil
        stagedCapture.clearAll(); draftOwnedFiles.removeAll()
        clearFieldNotesAfterFinalMediaRemoval()
        descriptionDraft = .init(); imageToCrop = nil; editingCropIndex = nil
        selectedPhotoItems.removeAll(); isReviewActive = false
        audioDraftOperation = nil; discardConfirmationGeneration = nil
        draftSession.reset()
    }
}
