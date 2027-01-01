import Foundation
import SwiftData
import Testing
import UIKit
@testable import Merian

@MainActor
struct CaptureNativePhotoSubmissionSupport {
    func viewModel(session: CaptureNativePhotoSubmissionSession, account: @escaping @MainActor @Sendable () -> UUID?) -> CaptureWorkspaceViewModel {
        let base = CaptureWorkspaceDependencies.live(diContainer: .preview)
        let submission = CaptureSubmissionDependencies(context: base.submission.context,
            admission: .init(isOnline: { Issue.record("Native submit entered legacy admission"); return false },
                canStartLocally: { _ in Issue.record("Native submit entered legacy funding"); return false },
                preview: { _ in Issue.record("Native submit requested legacy preview"); return .unavailable }, accountID: account),
            deferredContext: base.submission.deferredContext, nativePhotoSubmission: session)
        let dependencies = CaptureWorkspaceDependencies(scan: base.scan, submission: submission, controls: base.controls,
            navigation: base.navigation, stagingToolbar: base.stagingToolbar, prepareImage: { _ in nil },
            prepareHistoricalAudio: { _ in nil }, externalImageImports: base.externalImageImports,
            downloadRefinementImage: { _ in nil }, prewarmConnections: {}, sharedExplorePostId: { _ in nil },
            captureGoalAccountId: { $0?.uuidString }, requestNotificationAuthorization: { _ in }, feedback: base.feedback)
        return .init(diContainer: .preview, dependencies: dependencies, prewarmHeadersOnInit: false)
    }

    struct Fixture {
        let store: SharedMediaNativeAppMetadataTests.Store
        let owner: SharedMediaNativeOriginalOwner
        let selection: CaptureNativePhotoSubmissionSelection
        let capture: StagedCapture
        // Exact synthetic input supplied to acquisition; never an original-export API.
        let sourceInputs: [Data]
    }

    func fixture(count: Int = 1, detectedFocus: Bool = false, priorFocus: NormalizedImageFocusRegion? = nil, includePresentation: Bool = true) async throws -> Fixture {
        let h = try SharedMediaNativeAppMetadataTests.Store(), owner = try await h.open()
        let bytes = PhotoPreparationTestHarness.image(), image = try #require(UIImage(data: bytes))
        let added = Date(timeIntervalSince1970: 1_700_000_000)
        var capture = StagedCapture(), pairs: [SharedMediaNativePairFileState] = []
        capture.nativePhotoDraft = .init(ownerID: h.ownerID, packageID: h.packageID, draftGeneration: h.draft)
        capture.observationContexts = [.init(context: .init(freeText: "  Exact text\nwith spacing.  "), addedAt: added)]
        for ordinal in 0..<count {
            let request = try await owner.prepareAppOriginal(packageID: h.packageID, draftGeneration: h.draft, ordinal: Int64(ordinal), kind: .picker)
            let acquired = try await owner.acquireAppOriginal(request) { bytes }
            let reference = PhotoOriginalReference(ownerID: h.ownerID, packageID: h.packageID, referenceID: request.referenceID,
                assetID: request.assetID, assetGeneration: request.assetGeneration, draftGeneration: h.draft, referenceRevision: acquired.referenceRevision)
            capture.images.append(.init(compressedData: bytes, displayData: bytes, uiImage: image,
                original: IdentifiableImage(image: image, isFromGallery: true), focusRegion: priorFocus, addedAt: added.addingTimeInterval(Double(ordinal)), photoOriginalReference: reference))
            let initial = try CaptureNativePhotoSubmissionSnapshot(capture)
            let supporting: SharedMediaNativeFrozenSupporting = try SharedMediaAcquisitionEncoding.decode(initial.supportingBytes, maximum: Int(PhotoPreparationPolicy.metadata))
            let edit = try await owner.prepareAppMetadata(packageID: h.packageID, draftGeneration: h.draft,
                contexts: supporting.contexts, presentation: includePresentation ? supporting.presentation : [])
            _ = try await owner.saveAppMetadata(edit)
            try owner.setPreparationFault(nil, focusFactory: .qualification(.qualification(worker: {
                detectedFocus ? .candidates([.init(boundingBox: .init(x: 0.2, y: 0.1, width: 0.4, height: 0.3), confidence: 0.9)]) : .noCandidates
            }, drainRegistered: {})))
            let ready = try await owner.prepareAndDeliverAppPhoto(original: reference,
                recipe: .init(format: .stillImage, isPro: false, cropDisplaySize: nil, quarterTurns: 0, scale: 1, offsetX: 0, offsetY: 0))
            pairs.append(ready)
        }
        let metadata = try await owner.currentAppMetadata(packageID: h.packageID, draftGeneration: h.draft)
        let projection = try await owner.readPreparedAppPhotos(expectedMetadata: metadata, pairIDs: pairs.map { try $0.intent().pairID })
        for (index, photo) in projection.photos.enumerated() {
            capture.images[index] = capture.images[index].replacing(compressedData: photo.ai, displayData: photo.display).replacingFocusRegion(try photo.pair.intent().focus)
        }
        let selection = try CaptureNativePhotoSubmissionSelection(metadata: metadata, pairs: pairs)
        if includePresentation { try selection.validate(.init(capture, selection: selection)) }
        return .init(store: h, owner: owner, selection: selection, capture: capture, sourceInputs: Array(repeating: bytes, count: count))
    }
}
