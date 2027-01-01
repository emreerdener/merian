import CoreLocation
import Foundation

extension CaptureWorkspaceViewModel {
    func captureInitialCameraPhoto(emitHaptic: Bool) {
        guard let account = dependencies.submission.admission.accountID(),
              initialDraftMutationTask == nil, !hasUnpresentedInitialMedia,
              let operation = beginDraftOperation() else { return }
        let generation = scanOperationState.beginStillCapture(), itemID = UUID()
        let draftGeneration = draftSession.generation
        let center = Double(composingZoneVerticalCenter)
        let isPro = dependencies.scan.canStartProScan()
        let recipe = SharedMediaNativePreparationRecipe(format: .cameraStill, isPro: isPro,
            cropDisplaySize: nil, quarterTurns: 0, scale: 1, offsetX: 0, offsetY: 0, cameraVerticalCenter: center)
        let started = ProcessInfo.processInfo.systemUptime
        isCapturing = true
        let task = Task { @MainActor [self] in
            var succeeded = false
            var stage = SharedMediaOpeningDiagnostics.Stage.photoDraftWork
            defer {
                initialDraftMutationTask = nil
                finishStillCaptureUI(for: generation)
                completeDraftOperation(operation, succeeded: succeeded, opensMediaReview: false)
                SharedMediaOpeningDiagnostics.initialStillFinished(started: started, staged: succeeded,
                    nextShotAvailable: succeeded && hasAvailableStagedCaptureSlot && !areCaptureActionsBlocked)
            }
            do {
                let (session, saved, prepared, bytes, location) = try await diContainer.nativeMediaLifecycle.runCaptureDraftWork(ownerID: account) { [self] in
                    stage = .photoDraftLoad
                    let session = try await SharedMediaOpeningDiagnostics.captureOperation(.initialPhotoDraftLoad) {
                        try await resolveInitialDraft()
                    }
                    stage = .photoDraftCurrent
                    try requireInitialDraft(session, generation: draftGeneration)
                    stage = .photoDraftFrozen
                    guard session.frozenPlan == nil else { throw SharedMediaStorageFailure.closed }
                    stage = .photoDraftSourcesPending
                    guard session.sources.allSatisfy(\.ready) else { throw SharedMediaStorageFailure.closed }
                    stage = .photoDraftFull
                    guard (session.journal?.value.items.filter { !$0.sourceIDs.isEmpty }.count ?? 0) < stagedCaptureLimit else {
                        throw SharedMediaStorageFailure.closed
                    }
                    stage = .photoShutter
                    try requireCurrentStillCapture(generation)
                    if emitHaptic { dependencies.scan.feedback.photoCapture() }
                    triggerFlash()
                    let capturedAt = Date()
                    let distance = diContainer.cameraManager.subjectDistanceInMeters
                    let zoom = Double(diContainer.cameraManager.zoomFactor)
                    // The authorized viewfinder snapshot belongs to this shutter.
                    // Waiting for a fresh GPS fix can alone exceed the shot budget.
                    let location = dependencies.scan.context.lastKnownLocation()
                    let bytes = try await SharedMediaOpeningDiagnostics.captureOperation(.initialPhotoShutter) {
                        try await dependencies.scan.camera.captureImage()
                    }
                    let context = EnvironmentContext(location: location, captureDate: capturedAt)
                    let facts = SharedMediaCaptureSourceFacts(addedAt: capturedAt, context: context,
                        distance: distance, zoom: zoom)
                    let contentType = try CaptureInitialSourceAttempt.imageContentType(for: bytes)
                    let input = CaptureInitialSourceAttempt(itemID: itemID, bytes: bytes, role: .sourceImage,
                        contentType: contentType, context: .init(origin: .camera, cameraVerticalCenter: center, facts: facts),
                        review: .photo(recipe))
                    initialDraftPendingSources.append(input)
                    async let preview = SharedMediaOpeningDiagnostics.captureOperation(.initialPhotoPreview) {
                        try await CaptureInitialPhotoPresentation().prepareStill(bytes, recipe: recipe)
                    }
                    stage = .photoOriginalRetention
                    try requireCurrentStillCapture(generation)
                    try requireInitialDraft(session, generation: draftGeneration)
                    let saved = try await SharedMediaOpeningDiagnostics.captureOperation(.initialPhotoRetention) {
                        try await session.retainSources([input.retention], coalesceNewStill: true)
                    }
                    guard let saved = saved.first else { throw SharedMediaStorageFailure.conflict }
                    initialDraftPendingSources.removeAll { $0.itemID == itemID && $0.role == .sourceImage }
                    try requireCurrentStillCapture(generation)
                    stage = .photoDraftNotes
                    try await SharedMediaOpeningDiagnostics.captureOperation(.initialPhotoNotes) {
                        try await persistInitialDraftNotes(session)
                    }
                    stage = .photoTray
                    return try await (session, saved, preview, bytes, location)
                }
                stage = .photoTray
                try requireCurrentStillCapture(generation)
                try requireInitialDraft(session, generation: draftGeneration)
                guard let receipt = session.journal else { throw SharedMediaStorageFailure.conflict }
                let staged = try CaptureInitialDraftPresentation.newStill(itemID: itemID, input: saved,
                    prepared: prepared, receipt: receipt)
                stagedCapture.images.append(staged)
                stagedCapture.retainedItemOrder = receipt.value.items.map(\.id)
                succeeded = true
                SharedMediaOpeningDiagnostics.captureCheckpointPassed(.initialPhotoStage)
                // Camera Roll export borrows an already-retained original.
                // Photos permission, processing and writes cannot hold the shutter.
                Task { @MainActor [weak self] in
                    guard let self, (try? requireInitialDraft(session, generation: draftGeneration)) != nil else { return }
                    await SharedMediaOpeningDiagnostics.captureOperation(.initialPhotoCameraRoll) {
                        await self.dependencies.scan.library.saveImage(bytes, location)
                    }
                }
            } catch {
                SharedMediaOpeningDiagnostics.failure(error, at: stage)
                SharedMediaOpeningDiagnostics.failure(error, at: .initialPhotoStage)
                guard isDraftAccountCurrent, draftSession.generation == draftGeneration else { return }
                let message = (error as? PhotoPreparationFailure) == .busy || (error as? SharedMediaStorageFailure) == .busy
                    ? "Capture is busy. Try again in a moment."
                    : "The photo couldn’t finish staging. Any retained original is kept for recovery."
                offlineToastMessage = initialMediaFailureToast(message, after: error)
            }
        }
        initialDraftMutationTask = task
        scanOperationState.installStillCaptureTask(task, for: generation)
    }
}
