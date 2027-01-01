import Foundation
import PhotosUI
import SwiftUI

extension CaptureWorkspaceViewModel {
    func beginReviewedPhotoImport() -> CaptureDraftSession.Operation? {
        guard let operation = beginDraftOperation() else { return nil }
        revokeAutomaticSubmission()
        return operation
    }

    func importInitialPhotoItems(_ items: [PhotosPickerItem]) {
        guard initialDraftMutationTask == nil, let account = dependencies.submission.admission.accountID(),
              let operation = beginReviewedPhotoImport() else { return }
        let generation = draftSession.generation
        let isPro = dependencies.scan.canStartProScan()
        let selected = items.prefix(availableStagedCaptureSlots).map { (UUID(), $0) }
        // Media an earlier failure left out of the tray needs the full reload.
        let reloadsReview = hasUnpresentedInitialMedia
        selectedPhotoItems.removeAll()
        initialDraftMutationTask = Task { @MainActor [self] in
            var succeeded = false
            defer {
                initialDraftMutationTask = nil
                completeDraftOperation(operation, succeeded: succeeded)
            }
            do {
                guard !selected.isEmpty else { return }
                let admitted = await SharedMediaOpeningDiagnostics.captureOperation(.initialPhotoImportAdmission) {
                    await admitSelectedImageImport(imageCount: selected.count, operation: operation)
                }
                guard admitted else { return }
                let (session, stills) = try await diContainer.nativeMediaLifecycle.runCaptureDraftWork(ownerID: account) { [self] in
                    let session = try await SharedMediaOpeningDiagnostics.captureOperation(.initialPhotoImportDraftLoad) {
                        try await resolveInitialDraft()
                    }
                    try requireInitialDraft(session, generation: generation)
                    guard session.frozenPlan == nil, session.sources.allSatisfy(\.ready),
                          (session.journal?.value.items.filter { !$0.sourceIDs.isEmpty }.count ?? 0) + selected.count <= stagedCaptureLimit else {
                        throw SharedMediaStorageFailure.capacity
                    }
                    var stills: [(UUID, CaptureInitialPhotoPresentation.PreparedStill)] = []
                    for (itemID, item) in selected {
                        let addedAt = Date()
                        let historical = await historicalContextSnapshot(for: item.itemIdentifier)
                        try requireInitialDraft(session, generation: generation)
                        let transferred = try await SharedMediaOpeningDiagnostics.captureOperation(.initialPhotoImportTransfer) {
                            try await item.loadTransferable(type: PhotoOriginalPickerTransfer.self)
                        }
                        guard let bytes = transferred?.bytes else { throw SharedMediaStorageFailure.unavailable }
                        try requireInitialDraft(session, generation: generation)
                        let contentType = try CaptureInitialSourceAttempt.imageContentType(for: bytes)
                        let recipe = SharedMediaNativePreparationRecipe(format: .stillImage, isPro: isPro, cropDisplaySize: 1,
                            quarterTurns: 0, scale: 1, offsetX: 0, offsetY: 0)
                        let input = CaptureInitialSourceAttempt(itemID: itemID, bytes: bytes, role: .sourceImage,
                            contentType: contentType,
                            context: .init(origin: .imported, cameraVerticalCenter: nil,
                                facts: .init(addedAt: addedAt, context: historical?.makeEnvironmentContext())),
                            review: .photo(recipe))
                        initialDraftPendingSources.append(input)
                        async let preview = SharedMediaOpeningDiagnostics.captureOperation(.initialPhotoImportPresentation) {
                            try await CaptureInitialPhotoPresentation().prepareImport(bytes, recipe: recipe)
                        }
                        _ = try await SharedMediaOpeningDiagnostics.captureOperation(.initialPhotoImportRetention) {
                            try await session.retainSources([input.retention], coalesceNewStill: true)
                        }
                        initialDraftPendingSources.removeAll { $0.itemID == itemID && $0.role == .sourceImage }
                        stills.append((itemID, try await preview))
                    }
                    try await persistInitialDraftNotes(session)
                    return (session, stills)
                }
                if reloadsReview {
                    try await refreshInitialDraftPresentation(session, generation: generation)
                } else {
                    try requireInitialDraft(session, generation: generation)
                    guard let receipt = session.journal else { throw SharedMediaStorageFailure.conflict }
                    stagedCapture.images += try stills.map { itemID, prepared in
                        guard let input = session.sources.first(where: { $0.itemID == itemID })?.input else {
                            throw SharedMediaStorageFailure.conflict
                        }
                        return try CaptureInitialDraftPresentation.newStill(itemID: itemID, input: input,
                            prepared: prepared, receipt: receipt)
                    }
                    stagedCapture.retainedItemOrder = receipt.value.items.map(\.id)
                }
                selectedPhotoItems.removeAll()
                succeeded = true
            } catch {
                guard isDraftAccountCurrent, draftSession.generation == generation else { return }
                offlineToastMessage = initialMediaFailureToast("Photo import couldn’t finish. Any retained originals are kept for recovery.", after: error)
            }
        }
    }
}
