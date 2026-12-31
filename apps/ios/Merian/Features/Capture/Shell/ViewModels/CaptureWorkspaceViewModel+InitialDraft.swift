import Foundation

extension CaptureWorkspaceViewModel {
    /// Uses the same qualified installation as History. Existing legacy and
    /// photo-only test compositions keep their explicit owners until resolved.
    var usesInitialDraftComposition: Bool {
        initialDraftSession != nil || (PreparedHistoryReanalysisComposition.isAppInstallationQualified
            && reanalysisEditor == nil && baseRefinementContext == nil
            && dependencies.photoOriginalPreparation == nil && !usesNativePhotoComposition)
    }

    func requireInitialDraft(_ session: CaptureInitialDraftSession, generation: UUID) throws {
        guard !Task.isCancelled, initialDraftSession === session,
              draftSession.generation == generation, isDraftAccountCurrent,
              dependencies.submission.admission.accountID() == session.identity.ownerID,
              !dependencies.submission.admission.isLibraryAccessBlocked() else {
            throw SharedMediaStorageFailure.closed
        }
    }

    /// The shutter opens a fresh editor. Reopening always takes a user-selected entry.
    func resolveInitialDraft(restoring entry: CaptureInitialDraftAccess.Entry? = nil) async throws -> CaptureInitialDraftSession {
        guard usesInitialDraftComposition, let account = dependencies.submission.admission.accountID(),
              isDraftAccountCurrent, !dependencies.submission.admission.isLibraryAccessBlocked() else {
            throw SharedMediaStorageFailure.closed
        }
        if entry == nil, let initialDraftSession {
            try requireInitialDraft(initialDraftSession, generation: draftSession.generation)
            return initialDraftSession
        }
        guard stagedCapture.physicalItemCount == 0,
              entry == nil || (stagedCapture.isEmpty && descriptionDraft.isEmpty) else { throw SharedMediaStorageFailure.conflict }
        let generation = draftSession.generation
        let authGeneration = diContainer.supabaseManager.authSessionGeneration
        let access = CaptureInitialDraftAccess(ownerID: account, diContainer: diContainer)
        let session: CaptureInitialDraftSession
        if let entry {
            let parked = parkedInitialDrafts[entry.id]
            guard !hasInitialDraftLiability, !retiringParkedDraftIDs.contains(entry.id), entry.receipt != nil || parked != nil,
                  parked.map({ $0.identity == entry.identity }) ?? true else {
                throw SharedMediaStorageFailure.stale
            }
            session = try await access.resume(entry)
        } else {
            session = try access.fresh()
        }
        if initialDraftProducerResources == nil {
            initialDraftProducerResources = try await diContainer.nativeMediaLifecycle.captureDraftProducerResources(ownerID: account)
        }
        guard draftSession.generation == generation, isDraftAccountCurrent,
              diContainer.supabaseManager.authSessionGeneration == authGeneration,
              dependencies.submission.admission.accountID() == account else { throw SharedMediaStorageFailure.closed }
        initialDraftSession = session
        if let entry, let parked = parkedInitialDrafts.removeValue(forKey: entry.id) {
            initialDraftPendingSources = parked.sources
            initialDraftNotesRecovery = parked.notes
            initialDraftVideoAttempts = parked.videos
            initialDraftTemporaryFiles.merge(parked.videoFiles) { _, saved in saved }
            if !parked.videos.isEmpty {
                guard let resources = try initialDraftProducerResources?.currentValue() else { throw SharedMediaStorageFailure.closed }
                for itemID in parked.videos.keys { try registerInitialVideoRecovery(itemID: itemID, resources: resources) }
            }
        }
        if stagedCapture.isEmpty, let journal = session.journal {
            stagedCapture.observationContexts = journal.value.items.compactMap {
                guard case let .description(id, text) = $0 else { return nil }
                return .init(context: ObservationContext(freeText: text), id: id)
            }
            descriptionDraft = .init(freeText: stagedCapture.observationContexts.map { $0.context.freeText }.joined(separator: "\n\n"))
        }
        initialDraftOwnerID = account
        initialDraftAuthGeneration = authGeneration
        return session
    }

    /// The old presentation remains a cleanup liability until its owner joins
    /// every mounted preview and acknowledges exact disposable-file retirement.
    func releaseInitialDraftPresentation() async throws {
        guard let retained = initialDraftPresentation else { return }
        guard await retained.release() else { throw SharedMediaStorageFailure.unavailable }
        initialDraftPresentation = nil
    }

    func releaseInitialProducerResources() async throws {
        guard let retained = initialDraftProducerResources else { return }
        guard await retained.release() else { throw SharedMediaStorageFailure.unavailable }
        initialDraftProducerResources = nil
    }

    func refreshInitialDraftPresentation(_ session: CaptureInitialDraftSession, generation: UUID) async throws {
        try requireInitialDraft(session, generation: generation)
        try await releaseInitialDraftPresentation()
        let retained = try await diContainer.nativeMediaLifecycle.captureDraftPresentation(session: session)
        // Keep the cleanup handle before any subsequent validation can fail.
        initialDraftPresentation = retained
        try requireInitialDraft(session, generation: generation)
        let presentation = try retained.currentValue()
        stagedCapture = presentation.capture
        draftOwnedFiles = [] // Only the retained presentation may retire its files.
        descriptionDraft = .init(freeText: presentation.capture.observationContexts.map { $0.context.freeText }.joined(separator: "\n\n"))
        isReviewActive = stagedCapture.physicalItemCount > 0
        if isReviewActive, offlineToastMessage?.action?.id == .retry { offlineToastMessage = nil }
    }

    /// Persist the visible description with stable identity. Physical membership
    /// and preparation recipes come from the retained journal, never previews.
    func persistInitialDraftNotes(_ session: CaptureInitialDraftSession) async throws {
        guard session.frozenPlan == nil else { return }
        guard let journal = session.journal else { return }
        guard journal.value.phase == .editing else { return }
        try await session.updateReview(items: reviewedItems(journal.value))
    }

    private func reviewedItems(_ journal: SharedMediaCaptureDraftJournal) -> [SharedMediaCaptureDraftJournal.Item] {
        let media = journal.items.filter { if case .description = $0 { return false }; return true }
        let notes = stagedCapture.observationContexts.map { SharedMediaCaptureDraftJournal.Item.description(id: $0.id, text: $0.context.freeText) }
        return media + notes
    }

    func submitInitialDraft(preferredGoal: FieldTripPreferredGoal?) async {
        guard let session = initialDraftSession, canSubmitDraft, isDraftAccountCurrent,
              !dependencies.submission.admission.isLibraryAccessBlocked() else { return }
        let generation = draftSession.generation
        isCheckingScanAdmission = true
        defer { isCheckingScanAdmission = false }
        do {
            do {
                try await requestInitialIdentify(session, generation: generation, preferredGoal: preferredGoal)
            } catch where CaptureRequestedIdentification.mayRetryOnce(after: error) && !UsageManager.shared.showPaywall {
                // The same step the person's own Try again takes: it rereads the
                // durable request first, so an accepted one is never sent twice.
                try await Task.sleep(for: .milliseconds(500))
                try requireInitialDraft(session, generation: generation)
                try await requestInitialIdentify(session, generation: generation, preferredGoal: preferredGoal)
            }
            try await finishAcceptedEditor(session, generation: generation)
        } catch {
            // Wake recovery only now: it claims the same scan and would refuse
            // the repeat above. A possibly saved request needs no further tap.
            if session.requestedReceipt != nil { diContainer.nativeMediaLifecycle.requestPendingIdentify() }
            guard initialDraftSession === session, isDraftAccountCurrent else { return }
            offlineToastMessage = .error("Your observation is retained. Identification couldn’t finish; try again.")
        }
    }

    private func requestInitialIdentify(_ session: CaptureInitialDraftSession, generation: UUID,
                                        preferredGoal: FieldTripPreferredGoal?) async throws {
        try await diContainer.nativeMediaLifecycle.runCaptureDraftWork(ownerID: session.identity.ownerID) { [self] in
            try requireInitialDraft(session, generation: generation)
            if session.frozenPlan == nil {
                try await SharedMediaOpeningDiagnostics.captureOperation(.sourceRecovery) {
                    try await recoverInitialDraftSources(session, generation: generation)
                }
            }
            try requireInitialDraft(session, generation: generation)
            guard let journal = session.journal, let facts = journal.value.primarySourceFacts else {
                throw SharedMediaStorageFailure.conflict
            }
            let goal = CaptureSubmissionPolicy.preferredGoal(preferredGoal,
                hasCameraStill: journal.value.sources.contains { $0.input.role == .sourceImage && $0.input.context.origin == .camera },
                hasGalleryStill: journal.value.sources.contains { $0.input.role == .sourceImage && $0.input.context.origin == .imported },
                hasAudio: journal.value.sources.contains { $0.input.role == .sourceAudio || $0.input.role == .sourceCompanionAudio },
                hasVideo: journal.value.sources.contains { $0.input.role == .sourceVideo })
            let queue = diContainer.offlineQueueManager
            let admission = CaptureInitialSubmissionAccess.live(queue: queue)
            let access = CaptureInitialDraftAccess(ownerID: session.identity.ownerID, diContainer: diContainer)
            var ownsAdmission = false
            defer { if ownsAdmission { admission.end(session.identity.scanID) } }
            var requested = session.requestedReceipt
            if let attempted = requested, journal.value.identifyIntent == nil {
                guard let current = try await access.currentReceipt(session.identity) else { throw SharedMediaStorageFailure.stale }
                if try access.isAccepted(current, for: attempted) { return }
                if current == journal {
                    session.settleUncommittedIdentify(at: current)
                    requested = nil
                }
            }
            if journal.value.phase == .editing && requested == nil && session.frozenPlan == nil {
                let owner = try await diContainer.nativeMediaLifecycle.nativeMediaOwnerForCaptureDraft()
                try await admission.prepare(owner)
                try requireInitialDraft(session, generation: generation)
                let items = reviewedItems(journal.value)
                let funding = try queue.beginRequestedIdentification(journal.value, items: items)
                ownsAdmission = true
                do {
                    try await session.updateReview(items: items, identifyIntent: .init(funding: funding, preferredGoal: goal))
                } catch {
                    // updateReview retains the attempted receipt across an uncertain write.
                    // A failure before that write has no durable funding owner.
                    if session.requestedReceipt == nil { CaptureFundingAdmission.releaseUnsubmittedRequest(funding) }
                    throw error
                }
            } else if let requested {
                let id = session.identity.scanID.uuidString.lowercased()
                guard queue.inFlightInitialCaptureIDs.insert(id).inserted else { throw SharedMediaStorageFailure.closed }
                ownsAdmission = true
                guard let current = try await access.currentReceipt(session.identity) else { throw SharedMediaStorageFailure.stale }
                if try access.isAccepted(current, for: requested) { return }
                // The previous attempt may have crossed a save boundary before its reply was lost.
                guard current.value.identifyIntent == requested.value.identifyIntent, current.value.sources == requested.value.sources,
                      current.value.items == requested.value.items else { throw SharedMediaStorageFailure.stale }
                defer { admission.acceptanceAttemptFinished() }
                try await CaptureRequestedIdentification.resume(current, requireCurrent: { [self] in
                    try requireInitialDraft(session, generation: generation)
                }, resolveOwner: { [self] saved in
                    try await diContainer.nativeMediaLifecycle.nativeMediaOwnerForCaptureDraft(forSavedObservation: saved)
                })
                return
            }
            try await retireInitialInboxCopies(session, generation: generation)
            if let requested = session.journal, requested.value.identifyIntent != nil {
                defer { admission.acceptanceAttemptFinished() }
                _ = try await CaptureRequestedIdentification.finish(session, expected: requested)
            } else {
                _ = try await session.submit(using: admission) { plan, funding in
                    try .init(plan: plan, funding: funding, timestamp: facts.captureDate ?? facts.addedAt,
                        telemetry: facts.telemetry, blurScore: nil, preferredGoal: goal)
                }
            }
        }
    }

    func reconcileRequestedIdentification() async {
        guard let session = initialDraftSession, let expected = session.requestedReceipt,
              !isCheckingScanAdmission, !isInitialDraftWorkActive else { return }
        let generation = draftSession.generation, access = CaptureInitialDraftAccess(ownerID: session.identity.ownerID, diContainer: diContainer)
        do {
            guard let saved = try await access.currentReceipt(session.identity), try access.isAccepted(saved, for: expected) else { return }
            try await finishAcceptedEditor(session, generation: generation)
        } catch { return }
    }

    private func finishAcceptedEditor(_ session: CaptureInitialDraftSession, generation: UUID) async throws {
        try requireInitialDraft(session, generation: generation)
        try await SharedMediaOpeningDiagnostics.captureOperation(.presentationRelease) {
            try await releaseInitialDraftPresentation()
            try requireInitialDraft(session, generation: generation)
            try await releaseInitialProducerResources()
        }
        let stills = await CaptureInitialDraftPresentation.acceptedStills(stagedCapture)
        // Acceptance, not presentation dismissal, authorizes clearing this
        // editor. The completed-History worker owns originals from here.
        try requireInitialDraft(session, generation: generation)
        let scanID = session.identity.scanID.uuidString.lowercased()
        if let journal = session.journal {
            libraryDrafts.remember(stagedCapture, journal: journal.value, ownerID: session.identity.ownerID)
        }
        retireMediaReview()
        stagedCapture.clearAll(); draftOwnedFiles.removeAll()
        clearFieldNotesAfterFinalMediaRemoval()
        descriptionDraft = .init(); imageToCrop = nil; editingCropIndex = nil
        isReviewActive = false; initialDraftSession = nil
        initialDraftNotesRecovery = nil
        draftSession.reset()
        openAcceptedInsight(scanID: scanID, stills: stills)
    }

    /// Opens the scan's own insight sheet. It follows the durable queue row and
    /// becomes the finished result when that is saved; it never dispatches work.
    private func openAcceptedInsight(scanID: String, stills: [Data]) {
        guard diContainer.offlineQueueManager.isOnline else {
            offlineToastMessage = .warning("No network connection. Scan queued for later.")
            return
        }
        let engine = diContainer.inferenceEngine, attempt = UUID()
        guard activeSheet == nil else {
            offlineToastMessage = .information("Your identification request was saved.")
            return
        }
        engine.prepareForNewScan(scanId: scanID, attemptGeneration: attempt, modality: stills.isEmpty ? .nonVisual : .visual)
        engine.activeMedia = ActiveScanMedia(items: stills.map(MediaItem.liveImage))
        guard engine.transitionToQueuedPresentation(scanId: scanID, source: .prepared(attemptGeneration: attempt)) else {
            offlineToastMessage = .information("Your identification request was saved.")
            return
        }
        offlineToastMessage = nil
        presentAcceptedInsight()
    }

    /// Review's cover must release its presentation first. Opening the sheet in
    /// the same update makes SwiftUI drop the cover's `onDismiss`, and the
    /// workspace controls would stay hidden behind a review that never ends.
    func presentAcceptedInsight() {
        guard mediaReviewPresentationID == nil else { opensAcceptedInsightAfterReview = true; return }
        opensAcceptedInsightAfterReview = false
        guard activeSheet == nil else { return }
        activeSheet = .insight
    }
}
