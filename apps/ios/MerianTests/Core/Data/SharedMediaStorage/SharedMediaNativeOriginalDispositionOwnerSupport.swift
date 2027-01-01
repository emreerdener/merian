import Foundation
import SwiftData
import Testing
@testable import Merian

@MainActor
struct SharedMediaNativeOriginalDispositionOwnerSupport {
    typealias Store = SharedMediaNativeAppMetadataTests.Store
    typealias Values = SharedMediaNativeReceivingReleaseValues
    typealias Rows = SharedMediaNativeAppOriginalRows
    let prior = SharedMediaNativeReleasePairOwnerSupport()

    func fixture(count: Int = 1) async throws -> (Store, SharedMediaNativeOriginalOwner, Values.Progress) {
        let (h, owner, retiring) = try await SharedMediaNativeReleasePairRemovalOwnerSupport().fixture(count: count)
        return (h, owner, try await owner.removeAppReleasePair(retiring))
    }
    func accounting(_ h: Store, _ id: UUID) throws -> SharedMediaNativeOriginalAccounting.Snapshot {
        try SharedMediaNativeOriginalAccounting.audit(assetID: id, inventoryID: h.inventoryID, context: h.context())
    }
    func originalBytes(_ h: Store, _ progress: Values.Progress) throws -> [Data] {
        try progress.plan.targets.map { target in
            let rows = try Rows(h.context(), profile: progress.plan.profile, source: target.original)
            return try Data(contentsOf: h.parent.appendingPathComponent("photo/PhotoPreparation").appendingPathComponent(rows.asset.fileToken))
        }
    }
}
