import Foundation
import SwiftData
import Testing
@testable import Merian

@Suite("Asset-owned original identity liability", .serialized)
@MainActor
struct SharedMediaNativeOriginalLiabilityTests {
    typealias Fixture = SharedMediaNativeReleaseLiveFixture
    typealias Reader = SharedMediaNativeOriginalLiability

    @Test func identityChargeRespectsExactDurableAndAvailabilityBoundaries() throws {
        // Integer-only boundary evidence, not a purported near-cap native store.
        let current: Int64 = 200, headroom: Int64 = 312
        var exact = SharedMediaStoragePolicy.Totals()
        try exact.includePhotoPhysical(materialized: PhotoPreparationPolicy.durable - 512, reserved: 0)
        try exact.includePhotoPhysical(materialized: current, reserved: headroom)
        try exact.checkAvailable(SharedMediaStoragePolicy.reserve + headroom)
        #expect(throws: SharedMediaStorageFailure.capacity) {
            try exact.checkAvailable(SharedMediaStoragePolicy.reserve + headroom - 1)
        }
        var over = SharedMediaStoragePolicy.Totals()
        try over.includePhotoPhysical(materialized: PhotoPreparationPolicy.durable - 511, reserved: 0)
        #expect(throws: SharedMediaStorageFailure.capacity) {
            try over.includePhotoPhysical(materialized: current, reserved: headroom)
        }
    }

    private func read(_ f: Fixture) throws -> Reader.Snapshot {
        let c = f.store.context(), result = try Reader.read(context: c, inventoryID: f.store.inventoryID)
        #expect(!c.hasChanges)
        for entry in result.entries.values {
            let id = entry.assetID
            let allocation = try Fixture.one(c, FetchDescriptor<SharedMediaAllocationRecord>(predicate: #Predicate { $0.id == id }))
            #expect(entry.currentBytes == Int64(try #require(allocation.physicalIdentity).utf8.count))
            #expect(entry.currentBytes > 0 && entry.reservedBytes >= 0)
            #expect(entry.currentBytes + entry.reservedBytes == 512)
        }
        return result
    }
}
