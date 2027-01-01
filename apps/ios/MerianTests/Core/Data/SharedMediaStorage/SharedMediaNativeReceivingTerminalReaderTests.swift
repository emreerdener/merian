import Foundation
import SwiftData
import Testing
@testable import Merian

@Suite("Inactive receiving terminal reader and accounting", .serialized)
@MainActor
struct SharedMediaNativeReceivingTerminalReaderTests {
    typealias Values = SharedMediaNativeReceivingReleaseValues
    let ownerTests = SharedMediaNativeReceivingTerminalOwnerSupport()

    @Test func terminalBytesUseExistingDurableCapAndCheckedRunway() throws {
        var totals = SharedMediaStoragePolicy.Totals()
        try totals.includePhotoPhysical(materialized: PhotoPreparationPolicy.durable - 1, reserved: 0)
        try totals.includePhotoPhysical(materialized: 1, reserved: 0)
        #expect(throws: (any Error).self) { try totals.includePhotoPhysical(materialized: 1, reserved: 0) }
        var summary = SharedMediaNativeTerminalScan.Summary()
        for _ in 0..<5 { try summary.include(1) }
        #expect(summary.bytes == 5 && summary.consumptionAdvances == 5)
        try SharedMediaNativeReceivingCleanGraph.requireAggregateRunway(inventoryRevision: Int64.max - 5,
            witnesses: [], historical: summary)
        #expect(throws: (any Error).self) {
            try SharedMediaNativeReceivingCleanGraph.requireAggregateRunway(inventoryRevision: Int64.max - 4,
                witnesses: [], historical: summary)
        }
        summary.bytes = Int64.max
        #expect(throws: (any Error).self) { try summary.include(1) }
        summary = .init(bytes: 0, consumptionAdvances: Int64.max)
        #expect(throws: (any Error).self) { try summary.include(1) }
    }

    func restore(_ row: SharedMediaReceivingIntentRecord, _ value: Values.Released) throws {
        let p = value.plan
        row.schemaVersion = 2; row.inventoryID = p.profile.inventoryID; row.inventoryGeneration = p.profile.generation
        row.ownerID = p.profile.ownerID; row.draftGeneration = p.package.generation; row.operationID = p.operationID
        row.phaseRaw = "released"; row.revision = try SharedMediaNativeReceivingTerminal.revision(value)
        row.preparedData = nil; row.preparedSHA256 = p.preparedSHA256; row.resultData = try value.encoded()
        row.resultSHA256 = SharedMediaAcquisitionEncoding.digest(row.resultData!)
        row.releaseStartData = nil; row.releaseStartSHA256 = nil
        row.allocationData = nil; row.allocationSHA256 = nil
    }
}
