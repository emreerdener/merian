import Foundation
import SwiftData
import Testing
@testable import Merian

@MainActor
struct SharedMediaNativeReceivingTerminalOwnerSupport {
    typealias Store = SharedMediaNativeAppMetadataTests.Store
    typealias Values = SharedMediaNativeReceivingReleaseValues
    let reader = SharedMediaNativeReleasePairOwnerSupport()

    func fixture(count: Int = 1, shared: Bool = false) async throws -> (Store, SharedMediaNativeOriginalOwner, Values.Progress) {
        let h: Store, owner: SharedMediaNativeOriginalOwner
        var progress: Values.Progress
        if shared {
            let fixture = try await SharedMediaNativeOriginalDispositionSharingSupport().fixture(foreign: true, count: count)
            h = fixture.0; owner = fixture.1
            progress = try await owner.disposeAppReleaseOriginal(fixture.2)
        } else {
            let fixture = try await SharedMediaNativeOriginalRemovalOwnerSupport().fixture(count: count)
            h = fixture.0; owner = fixture.1
            progress = try await owner.removeAppReleaseOriginal(fixture.2)
        }
        if count == 2 {
            try await owner.continueAppRelease(progress)
            progress = try await owner.retireAppReleasePair(progress)
            progress = try await owner.removeAppReleasePair(progress)
            progress = try await owner.disposeAppReleaseOriginal(progress)
            if progress.targets[1].stage == .originalRetiring { progress = try await owner.removeAppReleaseOriginal(progress) }
        }
        return (h, owner, progress)
    }
    func inventory(_ h: Store, _ context: ModelContext) throws -> SharedMediaInventoryRecord {
        let id = h.inventoryID
        return try SharedMediaNativePairPlanGraph.one(context, FetchDescriptor<SharedMediaInventoryRecord>(predicate: #Predicate { $0.id == id }))
    }
    func terminal(_ h: Store) throws -> SharedMediaNativeReceivingTerminal.Snapshot {
        let c = h.context(), id = h.packageID
        let row = try #require(try SharedMediaNativeReceivingPhaseGraph.row(id, in: c))
        return try SharedMediaNativeReceivingTerminal.read(row, context: c, inventory: inventory(h, c))
    }
}
