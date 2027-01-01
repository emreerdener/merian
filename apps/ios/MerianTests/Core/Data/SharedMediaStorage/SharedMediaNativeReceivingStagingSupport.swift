import Foundation
import SwiftData
import Testing
@testable import Merian

@MainActor
struct SharedMediaNativeReceivingStagingSupport {
    typealias Store = SharedMediaNativeAppMetadataTests.Store
    private static let recipe = SharedMediaNativePreparationRecipe(format: .stillImage, isPro: false,
        cropDisplaySize: nil, quarterTurns: 0, scale: 1, offsetX: 0, offsetY: 0)

    func pairIDs(_ request: SharedMediaNativeAppReceivingRequest) throws -> [UUID] {
        try SharedMediaNativeFrozenCohort.decode(request.freeze.commit.cohort.bytes).entries.map {
            try SharedMediaNativeDerivativeIntent.decode($0.intent.bytes).pairID
        }
    }
    func inventory(_ h: Store) throws -> SharedMediaInventoryRecord {
        try #require(try h.context().fetch(FetchDescriptor<SharedMediaInventoryRecord>()).first)
    }
    func facts(_ h: Store) throws -> SharedMediaNativeAppMetadataFacts {
        try .capture(h.context(), profile: SharedMediaNativeAppEligibility.profile(inventory(h)))
    }
    private func verify(_ h: Store, prepared: SharedMediaNativeReceivingIntent.Prepared,
                        before: SharedMediaNativeAppMetadataFacts, inventoryRevision: Int64) throws {
        let c = h.context(), inventory = try #require(try c.fetch(FetchDescriptor<SharedMediaInventoryRecord>()).first)
        let witness = try #require(SharedMediaNativeReceivingPhaseGraph.pending(c, inventory: inventory)[h.packageID])
        #expect(witness.row.preparedData == (try prepared.encoded()))
        #expect(inventory.revision == inventoryRevision)
        try before.validateStaging(c, adding: witness.row)
        let budget = try SharedMediaNativeAcquisitionBudget.evaluateScoped(context: c, inventory: inventory, ownerID: h.ownerID, format: .appV2)
        #expect((budget.metadataByPackage[h.packageID] ?? 0) >= Int64(try prepared.encoded().count))
        try noReceivingRows(h)
    }
    func noReceivingRows(_ h: Store) throws {
        let c = h.context()
        #expect(try c.fetchCount(FetchDescriptor<OfflineQueuedScan>()) == 0)
        #expect(try c.fetchCount(FetchDescriptor<OfflineJobRecord>()) == 0)
        #expect(try c.fetchCount(FetchDescriptor<OfflineQueueEvent>()) == 0)
        #expect(try c.fetchCount(FetchDescriptor<SharedMediaConsumerRecord>()) == 0)
    }
    func reopen(_ h: Store, container: ModelContainer? = nil,
                drain: SharedMediaNativeOriginalDrain? = nil) async throws -> SharedMediaNativeOriginalOwner {
        let reopened: ModelContainer
        if let container {
            reopened = container
        } else {
            let schema = Schema(versionedSchema: CurrentSchema.self)
            let url = try #require(h.container.configurations.first).url
            reopened = try ModelContainer(for: schema, configurations: [
                ModelConfiguration(schema: schema, url: url, cloudKitDatabase: .none)
            ])
            #expect(reopened !== h.container)
        }
        let owner = try SharedMediaNativeOriginalOwner.appDispatch(
            account: PhotoOriginalPreparationOwner.syntheticAccount(ownerID: h.ownerID, runtime: h.runtime), drain: drain ?? .init())
        _ = try await owner.openApp(container: reopened, parent: h.parent, inventoryID: h.inventoryID)
        return owner
    }
}
