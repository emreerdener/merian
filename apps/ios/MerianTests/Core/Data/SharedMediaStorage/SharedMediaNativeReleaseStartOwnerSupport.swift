import Foundation
import SwiftData
import Testing
@testable import Merian

@MainActor
struct SharedMediaNativeReleaseStartOwnerSupport {
    typealias Store = SharedMediaNativeAppMetadataTests.Store
    typealias Intent = SharedMediaNativeReceivingIntent
    typealias Row = SharedMediaNativeReceivingIntentGraph.Row
    typealias Request = SharedMediaNativeReleaseStartRequest
    typealias Values = SharedMediaNativeReceivingReleaseValues

    private func receipt(_ request: SharedMediaAcquisitionIntent, _ result: SharedMediaAcquisitionResult) throws -> SharedMediaAcquisitionReceiptRecord {
        let bytes = try request.encoded()
        let row = SharedMediaAcquisitionReceiptRecord(operationID: request.operationID, inventoryID: request.inventoryID,
            inventoryGeneration: request.inventoryGeneration, ownerID: request.ownerID,
            requestFingerprint: SharedMediaAcquisitionEncoding.digest(bytes), packageID: request.packageID,
            assetID: request.assetID, requestData: bytes)
        row.phaseRaw = "completed"; row.revision = 1; row.resultData = try result.encoded(request: request)
        return row
    }

    func fixture(foreign: Bool = false) async throws -> (Store, SharedMediaNativeOriginalOwner, Intent.Prepared, SharedMediaNativeReleaseStageAdmission) {
        let (h, owner, receiving) = try await SharedMediaNativeAppReceivingSupport().fixture(foreignOriginal: foreign, temporaryStore: true, fenceBootstrap: true)
        let p = try await owner.stageAppReceiving(packageID: h.packageID, draftGeneration: h.draft,
            pairIDs: SharedMediaNativeReceivingStagingSupport().pairIDs(receiving))
        _ = try await owner.receiveAppPrepared(p)
        return (h, owner, p, try await owner.appReleaseStageRequest(p, releaseID: UUID()))
    }
    func staged(_ h: Store, _ context: ModelContext? = nil) throws -> SharedMediaNativeReceivedReleaseSnapshot.StagedSnapshot {
        let c = context ?? h.context()
        return try SharedMediaNativeReceivedReleaseSnapshot.readStaged(.read(.init(record(h, c)), inventory: inventory(h, c), context: c), context: c)
    }
    func record(_ h: Store, _ c: ModelContext) throws -> SharedMediaReceivingIntentRecord {
        try #require(try SharedMediaNativeReceivingPhaseGraph.row(h.packageID, in: c))
    }
    func row(_ h: Store) throws -> Row { .init(try record(h, h.context())) }
    func inventory(_ h: Store, _ c: ModelContext) throws -> SharedMediaInventoryRecord {
        let id = h.inventoryID
        return try SharedMediaNativePairPlanGraph.one(c, FetchDescriptor<SharedMediaInventoryRecord>(predicate: #Predicate { $0.id == id }))
    }
}
