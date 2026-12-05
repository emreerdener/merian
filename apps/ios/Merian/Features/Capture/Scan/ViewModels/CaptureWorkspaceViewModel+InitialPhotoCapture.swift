import CoreLocation
import Foundation

extension CaptureWorkspaceViewModel {
    func captureInitialCameraPhoto(emitHaptic: Bool) {
        guard let account = dependencies.submission.admission.accountID(),
              initialDraftMutationTask == nil, let operation = beginDraftOperation() else { return }
        let generation = scanOperationState.beginStillCapture(), itemID = UUID()
        let draftGeneration = draftSession.generation
        let center = Double(composingZoneVerticalCenter)
        let isPro = dependencies.scan.canStartProScan()
        let recipe = SharedMediaNativePreparationRecipe(format: .cameraStill, isPro: isPro,
            cropDisplaySize: nil, quarterTurns: 0, scale: 1, offsetX: 0, offsetY: 0, cameraVerticalCenter: center)
        isCapturing = true
        let task = Task { @MainActor [self] in
            var succeeded = false
            var stage = SharedMediaOpeningDiagnostics.Stage.photoDraftWork
            defer {
                initialDraftMutationTask = nil
                finishStillCaptureUI(for: generation)
                completeDraftOperation(operation, succeeded: succeeded)
            }
            do {
                let (session, savedStill) = try await diContainer.nativeMediaLifecycle.runCaptureDraftWork(ownerID: account) { [self] in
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
                    async let requestedLocation = SharedMediaOpeningDiagnostics.captureOperation(.initialPhotoLocation) {
                        await dependencies.scan.context.requestCurrentLocation()
                    }
                    let bytes = try await SharedMediaOpeningDiagnostics.captureOperation(.initialPhotoShutter) {
                        try await dependencies.scan.camera.captureImage()
                    }
                    let location = await requestedLocation ?? dependencies.scan.context.lastKnownLocation()
                    let context = EnvironmentContext(location: location, captureDate: capturedAt)
                    let facts = SharedMediaCaptureSourceFacts(addedAt: capturedAt, context: context,
                        distance: distance, zoom: zoom)
                    let contentType = try CaptureInitialSourceAttempt.imageContentType(for: bytes)
                    let input = CaptureInitialSourceAttempt(itemID: itemID, bytes: bytes, role: .sourceImage,
                        contentType: contentType, context: .init(origin: .camera, cameraVerticalCenter: center, facts: facts),
                        review: .photo(recipe))
                    initialDraftPendingSources.append(input)
                    // Prepare disposable pixels while the storage owner commits the original.
                    async let preview = CaptureInitialPhotoPresentation().prepareStill(bytes, recipe: recipe)
                    stage = .photoOriginalRetention
                    try requireCurrentStillCapture(generation)
                    try requireInitialDraft(session, generation: draftGeneration)
                    let saved = try await SharedMediaOpeningDiagnostics.captureOperation(.initialPhotoRetention) {
                        try await session.retainSources([input.retention], coalesceNewStill: true)
                    }
                    guard let saved = saved.first else { throw SharedMediaStorageFailure.conflict }
                    initialDraftPendingSources.removeAll { $0.itemID == itemID && $0.role == .sourceImage }
                    try requireCurrentStillCapture(generation)
                    // Library saving borrows the same captured bytes; it grants
                    // neither original custody nor submission acknowledgement.
                    await SharedMediaOpeningDiagnostics.captureOperation(.initialPhotoCameraRoll) {
                        await dependencies.scan.library.saveImage(bytes, location)
                    }
                    stage = .photoDraftNotes
                    try await SharedMediaOpeningDiagnostics.captureOperation(.initialPhotoNotes) {
                        try await persistInitialDraftNotes(session)
                    }
                    stage = .photoReview
                    return try await (session, CaptureInitialDraftPresentation.SavedStill(input: saved, prepared: preview))
                }
                stage = .photoReview
                try requireCurrentStillCapture(generation)
                try await SharedMediaOpeningDiagnostics.captureOperation(.initialPhotoReview) {
                    try await refreshInitialDraftPresentation(session, generation: draftGeneration, savedStill: savedStill)
                }
                succeeded = true
                SharedMediaOpeningDiagnostics.captureCheckpointPassed(.initialPhotoStage)
            } catch {
                SharedMediaOpeningDiagnostics.failure(error, at: stage)
                SharedMediaOpeningDiagnostics.failure(error, at: .initialPhotoStage)
                guard isDraftAccountCurrent, draftSession.generation == draftGeneration else { return }
                let message = (error as? PhotoPreparationFailure) == .busy
                    ? "Capture is busy. Try again in a moment."
                    : "The photo couldn’t finish staging. Any retained original is kept for recovery."
                offlineToastMessage = initialMediaFailureToast(message)
            }
        }
        initialDraftMutationTask = task
        scanOperationState.installStillCaptureTask(task, for: generation)
    }
}
