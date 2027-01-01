import Foundation
import SwiftData
import Testing
import os
@testable import Merian

@MainActor
struct SharedMediaNativePhotoAllocationSupport {
    typealias Store = SharedMediaNativeAppMetadataTests.Store
    typealias Intent = SharedMediaNativeReceivingIntent
    typealias Allocation = SharedMediaNativePhotoAllocation
    typealias Row = SharedMediaNativeReceivingIntentGraph.Row
    private var receipt: Allocation.Receipt {
        .init(assignmentDigest: String(repeating: "a", count: 64), createdAtMilliseconds: 1, expiresAtMilliseconds: 1_800_001)
    }
    private func authorization(_ prepared: SharedMediaNativeReceivingIntent.Prepared) throws -> IdentificationDispatchAuthorization {
        let admission = try #require(prepared.photoAdmission)
        return .init(recipient: admission.expectedProcessorPermission, validate: {})
    }

    func fixture(cohortFormat: SharedMediaNativeFrozenCohort.Format = .cohort) async throws -> (Store, SharedMediaNativeOriginalOwner, Intent.Prepared) {
        let (h, owner, pairs) = try await SharedMediaNativeAppReceivingSupport().readyPairs(temporaryStore: true, fenceBootstrap: true)
        let p = try await owner.stageAppReceiving(packageID: h.packageID, draftGeneration: h.draft,
            pairIDs: pairs, cohortFormat: cohortFormat,
            photoAdmission: .init(authorization: .init(recipient: .gemini, validate: {})))
        _ = try await owner.receiveAppPrepared(p)
        return (h, owner, p)
    }
    private func row(_ h: Store) throws -> Row {
        let id = h.packageID
        return .init(try SharedMediaNativePairPlanGraph.one(h.context(),
            FetchDescriptor<SharedMediaReceivingIntentRecord>(predicate: #Predicate { $0.id == id })))
    }
    private func allocation(_ h: Store) throws -> Allocation {
        let saved = try row(h)
        return try .decode(#require(saved.allocationData), sha256: #require(saved.allocationSHA256))
    }
    private func revision(_ h: Store) throws -> Int64 {
        try SharedMediaNativeReceivingStagingSupport().inventory(h).revision
    }

    private func budget(_ h: Store) throws -> SharedMediaNativeAcquisitionBudget.Snapshot {
        let context = h.context(), id = h.inventoryID
        let inventory = try SharedMediaNativePairPlanGraph.one(context,
            FetchDescriptor<SharedMediaInventoryRecord>(predicate: #Predicate { $0.id == id }))
        return try SharedMediaNativeAcquisitionBudget.evaluateScoped(context: context, inventory: inventory,
            ownerID: h.ownerID, format: .appV2)
    }

    @MainActor private final class Gate {
        private var entered = false
        private var waiting: CheckedContinuation<Void, Never>?, arrival: CheckedContinuation<Void, Never>?
        func pause() async {
            entered = true; arrival?.resume(); arrival = nil
            await withCheckedContinuation { waiting = $0 }
        }
        func arrived() async { if !entered { await withCheckedContinuation { arrival = $0 } } }
        func release() { waiting?.resume(); waiting = nil }
    }
}
