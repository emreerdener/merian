import Foundation
import SwiftData
import Testing
import os
@testable import Merian

@MainActor
struct SharedMediaNativeReleasePairRemovalOwnerSupport {
    typealias Store = SharedMediaNativeAppMetadataTests.Store
    typealias Values = SharedMediaNativeReceivingReleaseValues
    let retirement = SharedMediaNativeReleasePairOwnerSupport()

    func fixture(shared: Bool = false, count: Int = 1,
                 pairFault: (@Sendable (SharedMediaInboxHandoffBoundary) throws -> Void)? = nil) async throws
        -> (Store, SharedMediaNativeOriginalOwner, Values.Progress) {
        let mixed = shared && count == 2
        let (h, owner, initial) = try await SharedMediaNativeAppReceivingSupport().fixture(count: mixed ? 1 : count,
            foreignOriginal: shared, temporaryStore: true, fenceBootstrap: true)
        let receiving: SharedMediaNativeAppReceivingRequest
        if mixed {
            // Existing sharing creates an absent destination. Add an owned
            // second original through the normal draft path before any freeze.
            let request = try await owner.prepareAppOriginal(packageID: h.packageID, draftGeneration: h.draft, ordinal: 1, kind: .picker)
            let bytes = PhotoPreparationTestHarness.image()
            let acquired = try await owner.acquireAppOriginal(request) { bytes }
            let original = PhotoOriginalReference(ownerID: h.ownerID, packageID: h.packageID, referenceID: request.referenceID,
                assetID: request.assetID, assetGeneration: request.assetGeneration, draftGeneration: h.draft,
                referenceRevision: acquired.referenceRevision)
            let ready = try await owner.prepareAndDeliverAppPhoto(original: original,
                recipe: .init(format: .stillImage, isPro: false, cropDisplaySize: nil, quarterTurns: 0, scale: 1, offsetX: 0, offsetY: 0))
            let ids = try SharedMediaNativeReceivingStagingSupport().pairIDs(initial) + [ready.intent().pairID]
            receiving = try await owner.appReceivingRequest(packageID: h.packageID, pairIDs: ids, operationID: UUID(),
                queueID: UUID(), observationID: UUID(), bindingID: UUID(), generation: UUID(), eventID: UUID(),
                timestamp: Date(timeIntervalSince1970: 1_700_000_000))
        } else { receiving = initial }
        // This DEBUG seam belongs to ordinary preparation: configure it before
        // the held release closes that path. The same I/O actor retains it.
        if let pairFault { try await owner.setAppPairFileFault(pairFault) }
        let prepared = try await owner.stageAppReceiving(packageID: h.packageID, draftGeneration: h.draft,
            pairIDs: SharedMediaNativeReceivingStagingSupport().pairIDs(receiving))
        _ = try await owner.receiveAppPrepared(prepared)
        let admission = try await owner.appReleaseStageRequest(prepared, releaseID: UUID())
        _ = try await owner.stageAppRelease(admission)
        let progress = try await owner.startAppRelease(admission.request)
        return (h, owner, try await owner.retireAppReleasePair(progress))
    }
    private func path(_ h: Store, _ token: String) -> URL { h.parent.appendingPathComponent("photo/PhotoPreparation").appendingPathComponent(token) }
    private func originalBytes(_ h: Store, _ progress: Values.Progress) throws -> [Data] {
        try progress.plan.targets.map { target in
            let id = target.original.assetID
            let asset = try #require(try h.context().fetch(FetchDescriptor<PhotoPreparationAsset>(predicate: #Predicate { $0.id == id })).first)
            return try Data(contentsOf: path(h, asset.fileToken))
        }
    }
}
