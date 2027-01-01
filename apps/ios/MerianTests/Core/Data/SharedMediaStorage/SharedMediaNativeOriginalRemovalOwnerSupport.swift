import Foundation
import os
import SwiftData
import Testing
@testable import Merian

@MainActor
struct SharedMediaNativeOriginalRemovalOwnerSupport {
    typealias Store = SharedMediaNativeAppMetadataTests.Store
    typealias Values = SharedMediaNativeReceivingReleaseValues
    typealias Rows = SharedMediaNativeAppOriginalRows
    let prior = SharedMediaNativeOriginalDispositionOwnerSupport()

    func fixture(count: Int = 1, fault: (@Sendable (SharedMediaPhotoReleaseBoundary) throws -> Void)? = nil)
        async throws -> (Store, SharedMediaNativeOriginalOwner, Values.Progress) {
        let (h, owner, request) = try await SharedMediaNativeAppReceivingSupport().fixture(count: count,
            temporaryStore: true, fenceBootstrap: true)
        if let fault { try await owner.setAppOriginalReleaseFault(fault) }
        let prepared = try await owner.stageAppReceiving(packageID: h.packageID, draftGeneration: h.draft,
            pairIDs: SharedMediaNativeReceivingStagingSupport().pairIDs(request))
        _ = try await owner.receiveAppPrepared(prepared)
        let admission = try await owner.appReleaseStageRequest(prepared, releaseID: UUID())
        _ = try await owner.stageAppRelease(admission)
        let started = try await owner.startAppRelease(admission.request)
        let retired = try await owner.retireAppReleasePair(started)
        let gone = try await owner.removeAppReleasePair(retired)
        return (h, owner, try await owner.disposeAppReleaseOriginal(gone))
    }
    func path(_ h: Store, _ token: String) -> URL { h.parent.appendingPathComponent("photo/PhotoPreparation").appendingPathComponent(token) }
}
