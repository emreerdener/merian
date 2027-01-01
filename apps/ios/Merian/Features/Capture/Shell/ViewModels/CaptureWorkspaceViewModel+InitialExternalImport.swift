import Foundation

extension CaptureWorkspaceViewModel {
    func importInitialExternalImage(_ item: PendingExternalImageImport) async -> ExternalImageImportAttemptResult {
        guard !isDraftMutationLocked, let account = dependencies.submission.admission.accountID(),
              await requestImageImportEntryAdmission(prospectiveImageCount: 1),
              let operation = beginReviewedPhotoImport() else { return .temporarilyBlocked }
        let generation = draftSession.generation
        let imports = dependencies.externalImageImports
        var outcome = ExternalImageImportAttemptResult.temporarilyBlocked
        let work = Task { @MainActor [self] in
            var succeeded = false
            defer { initialDraftMutationTask = nil; completeDraftOperation(operation, succeeded: succeeded) }
            do {
                let session: CaptureInitialDraftSession? = try await diContainer.nativeMediaLifecycle.runCaptureDraftWork(ownerID: account) { [self] in
                    let session = try await resolveInitialDraft()
                    try requireInitialDraft(session, generation: generation)
                    guard session.frozenPlan == nil, session.sources.allSatisfy(\.ready) else { throw SharedMediaStorageFailure.closed }
                    if !session.sources.contains(where: { $0.itemID == item.id }) {
                        guard (session.journal?.value.items.filter { !$0.sourceIDs.isEmpty }.count ?? 0) < stagedCaptureLimit else {
                            throw SharedMediaStorageFailure.capacity
                        }
                        guard let image = try await CaptureInitialSourceAttempt.readInboxImage(item, inbox: imports,
                            requireCurrent: { try self.requireInitialDraft(session, generation: generation) }) else {
                            outcome = .terminalFailure
                            return nil
                        }
                        let metadata = try await DetachedWork.value(priority: .userInitiated, category: .imagePreparation) {
                            ImportedImageMetadataExtractor.extract(from: image.url)
                        }
                        let historical = await historicalContextSnapshot(for: metadata)
                        try requireInitialDraft(session, generation: generation)
                        let input = CaptureInitialSourceAttempt(itemID: item.id, bytes: image.bytes, role: .sourceImage,
                            contentType: image.contentType, context: .init(origin: .imported, cameraVerticalCenter: nil,
                                facts: .init(addedAt: item.receivedAt, context: historical?.makeEnvironmentContext())),
                            review: .photo(.init(format: .stillImage, isPro: dependencies.scan.canStartProScan(),
                                cropDisplaySize: 1, quarterTurns: 0, scale: 1, offsetX: 0, offsetY: 0)))
                        initialDraftPendingSources.append(input)
                        _ = try await session.retainSources([input.retention], coalesceNewStill: true)
                        initialDraftPendingSources.removeAll { $0.itemID == item.id }
                    }
                    try await persistInitialDraftNotes(session)
                    try await retireInitialInboxCopies(session, generation: generation)
                    return session
                }
                guard let session else {
                    guard !Task.isCancelled, isDraftAccountCurrent, draftSession.generation == generation else { return }
                    reportExternalImageImportFailure(item, outcome: "failed_preparation")
                    return
                }
                try await refreshInitialDraftPresentation(session, generation: generation)
                succeeded = true
                outcome = .staged
                operationState.clearExternalImportPresentationHistory(for: item.id)
            } catch {
                guard !Task.isCancelled, isDraftAccountCurrent, draftSession.generation == generation else { return }
                if outcome == .terminalFailure {
                    reportExternalImageImportFailure(item, outcome: "failed_preparation")
                    return
                }
                offlineToastMessage = initialMediaFailureToast("The shared photo is kept. Import couldn’t finish; try again.", after: error)
            }
        }
        initialDraftMutationTask = work
        await withTaskCancellationHandler { await work.value } onCancel: { work.cancel() }
        guard !Task.isCancelled, isDraftAccountCurrent, draftSession.generation == generation else { return .temporarilyBlocked }
        return outcome
    }

    /// The inbox keeps ownership until the matching journal source is ready.
    /// Stable item identity also recognizes a cold retry after lost UI delivery.
    func retireInitialInboxCopies(_ session: CaptureInitialDraftSession, generation: UUID) async throws {
        let imports = dependencies.externalImageImports
        for item in await imports.pendingImports() {
            guard let source = session.sources.first(where: { $0.itemID == item.id && $0.ready && $0.input.role == .sourceImage }) else { continue }
            try requireInitialDraft(session, generation: generation)
            try await imports.retireVerified(item, byteCount: source.input.byteCount, sha256: source.input.sha256)
            try requireInitialDraft(session, generation: generation)
        }
    }
}

extension CaptureInitialSourceAttempt {
    struct InboxImage {
        let bytes: Data
        let contentType: String
        let url: URL
    }

    /// Retire only the exact unreadable inbox copy, before admitting any source to the journal.
    static func readInboxImage(_ item: PendingExternalImageImport, inbox: ExternalImageImportStore,
                               requireCurrent: @MainActor () throws -> Void) async throws -> InboxImage? {
        guard let url = await inbox.fileURL(for: item) else { throw SharedMediaStorageFailure.unavailable }
        let bytes: Data
        do {
            bytes = try await CaptureInitialSourceReader().read(url, maximumBytes: PhotoPreparationPolicy.original)
        } catch PhotoPreparationFailure.sizeLimit {
            try requireCurrent()
            do {
                try await inbox.retireInvalidImageSize(item)
            } catch is ExternalImageImportStore.CopyAlreadyRemoved {
                try requireCurrent()
            }
            return nil
        }
        // Only the in-memory format, byte and pixel checks classify this evidence as unusable.
        do {
            return try InboxImage(bytes: bytes, contentType: imageContentType(for: bytes), url: url)
        } catch PhotoPreparationFailure.invalidMedia, PhotoPreparationFailure.sizeLimit,
                SharedMediaStorageFailure.invalid, SharedMediaStorageFailure.conflict {
            let digest = try await CaptureInitialSourceHasher().digest(bytes)
            try requireCurrent()
            do {
                try await inbox.retireVerified(item, byteCount: Int64(bytes.count), sha256: digest)
            } catch is ExternalImageImportStore.CopyAlreadyRemoved {
                try requireCurrent()
            }
            return nil
        }
    }
}
