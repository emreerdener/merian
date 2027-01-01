import Foundation
import SwiftData
import Testing
@testable import Merian

@MainActor
struct SharedMediaNativeReleasePairOwnerSupport {
    typealias Store = SharedMediaNativeAppMetadataTests.Store
    typealias Values = SharedMediaNativeReceivingReleaseValues
    let start = SharedMediaNativeReleaseStartOwnerSupport()

    func fixture(shared: Bool = false) async throws -> (Store, SharedMediaNativeOriginalOwner, Values.Progress) {
        let (h, owner, _, admission) = try await start.fixture(foreign: shared)
        _ = try await owner.stageAppRelease(admission)
        return (h, owner, try await owner.startAppRelease(admission.request))
    }
    func snapshot(_ h: Store) throws -> SharedMediaNativeReleaseMetadataSnapshot.Snapshot {
        try SharedMediaNativeReleaseMetadataSnapshot.read(packageID: h.packageID, inventoryID: h.inventoryID, context: h.context())
    }
    private func path(_ h: Store, _ token: String) -> URL { h.parent.appendingPathComponent("photo/PhotoPreparation").appendingPathComponent(token) }
}
