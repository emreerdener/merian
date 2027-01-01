import Foundation
import SwiftData
import Testing
@testable import Merian

@MainActor
struct SharedMediaNativeAppReceivingSupport {
    typealias Store = SharedMediaNativeAppMetadataTests.Store
    private static let recipe = SharedMediaNativePreparationRecipe(format: .stillImage, isPro: false,
        cropDisplaySize: nil, quarterTurns: 0, scale: 1, offsetX: 0, offsetY: 0)

    func fixture(count: Int = 1, receiving: Bool = false, staged: Bool = false, foreignOriginal: Bool = false,
                 temporaryStore: Bool = false, fenceBootstrap: Bool = false) async throws -> (Store, SharedMediaNativeOriginalOwner, SharedMediaNativeAppReceivingRequest) {
        let (h, owner, pairs) = try await readyPairs(count: count, receiving: receiving, foreignOriginal: foreignOriginal,
            temporaryStore: temporaryStore, fenceBootstrap: fenceBootstrap)
        let request = try await owner.appReceivingRequest(packageID: h.packageID, pairIDs: pairs, operationID: UUID(),
            queueID: UUID(), observationID: UUID(), bindingID: UUID(), generation: UUID(), eventID: UUID(), timestamp: Date(timeIntervalSince1970: 1_700_000_000))
        if staged {
            let prepared = try await owner.stageAppReceiving(packageID: h.packageID, draftGeneration: h.draft, pairIDs: pairs)
            let inventory = try SharedMediaNativeAppMetadataFacts.successor(request.header)
            return (h, owner, .init(try prepared.descriptorForTransaction(header: inventory)))
        }
        return (h, owner, request)
    }

    func readyPairs(count: Int = 1, receiving: Bool = false, foreignOriginal: Bool = false,
                    temporaryStore: Bool = false, fenceBootstrap: Bool = false) async throws -> (Store, SharedMediaNativeOriginalOwner, [UUID]) {
        // Temporary placement need not seed an unrelated historical V1 graph.
        // The process control uses the existing ordinary P2 path only.
        let h = try Store(receiving: receiving || temporaryStore, fenceBootstrap: fenceBootstrap)
        let owner = try await (receiving ? h.openWithReceivingConsumer().0 : h.open())
        if foreignOriginal {
            guard count == 1, !receiving else { throw SharedMediaStorageFailure.conflict }
            // Remove only the synthetic empty seed, before any original exists.
            // The real sharing operation requires a previously absent destination.
            let c = h.context(), packageID = h.packageID
            c.delete(try h.package(in: c))
            c.delete(try SharedMediaNativePairPlanGraph.one(c,
                FetchDescriptor<SharedMediaPendingMembershipRecord>(predicate: #Predicate { $0.id == packageID })))
            try c.save()
        } else {
            let metadata = try await owner.prepareAppMetadata(packageID: h.packageID, draftGeneration: h.draft, contexts: [.init(freeText: "Exact submitted supporting description")])
            _ = try await owner.saveAppMetadata(metadata)
        }
        var pairs: [UUID] = []
        for ordinal in 0..<count {
            let sourcePackage = foreignOriginal ? UUID() : h.packageID
            let request = try await owner.prepareAppOriginal(packageID: sourcePackage, draftGeneration: h.draft, ordinal: Int64(ordinal), kind: .picker)
            let data = PhotoPreparationTestHarness.image(), acquired = try await owner.acquireAppOriginal(request) { data }
            var original = PhotoOriginalReference(ownerID: h.ownerID, packageID: sourcePackage, referenceID: request.referenceID,
                assetID: request.assetID, assetGeneration: request.assetGeneration, draftGeneration: h.draft, referenceRevision: acquired.referenceRevision)
            if foreignOriginal {
                let share = try await owner.prepareAppOriginalShare(original, packageID: h.packageID, draftGeneration: h.draft)
                original = try await owner.shareAppOriginal(share)
                let metadata = try await owner.prepareAppMetadata(packageID: h.packageID, draftGeneration: h.draft,
                    contexts: [.init(freeText: "Exact submitted supporting description")])
                _ = try await owner.saveAppMetadata(metadata)
            }
            let ready = try await owner.prepareAndDeliverAppPhoto(original: original, recipe: Self.recipe)
            pairs.append(try ready.intent().pairID)
        }
        return (h, owner, pairs)
    }
    private func verify(_ h: Store, _ r: SharedMediaNativeAppReceivingRequest) throws {
        let c = h.context(), rows = try #require(try SharedMediaNativeReceivingRows.read(r, in: c, absent: false))
        #expect(try SharedMediaNativeConsumerGraph.validateScoped(rows.consumer, context: c, format: .appV2) == r.cohort)
        let inventory = try #require(try c.fetch(FetchDescriptor<SharedMediaInventoryRecord>()).first)
        let budget = try SharedMediaNativeAcquisitionBudget.evaluateScoped(context: c, inventory: inventory, ownerID: h.ownerID, format: .appV2)
        let packageID = r.package.id
        let member = try SharedMediaNativePairPlanGraph.one(c, FetchDescriptor<SharedMediaPendingMembershipRecord>(predicate: #Predicate { $0.id == packageID }))
        #expect((budget.metadataByPackage[packageID] ?? 0) >= Int64(rows.consumer.cohortData.count))
        #expect(try h.package(packageID).supportingContextData == r.frozenPackage().envelope)
        #expect(member.membersData == r.member.bytes)
    }
    private func unchanged(_ h: Store, _ r: SharedMediaNativeAppReceivingRequest, revision: Int64 = 0) throws {
        #expect(try h.package().supportingContextData == r.package.envelope)
        #expect(try h.package().revision == r.package.revision + revision)
        #expect(try h.context().fetchCount(FetchDescriptor<OfflineQueuedScan>()) == 0)
        #expect(try h.context().fetchCount(FetchDescriptor<OfflineJobRecord>()) == 0)
        #expect(try h.context().fetchCount(FetchDescriptor<OfflineQueueEvent>()) == 0)
        #expect(try h.context().fetchCount(FetchDescriptor<SharedMediaConsumerRecord>()) == 0)
    }
    private func reopen(_ h: Store) async throws -> SharedMediaNativeOriginalOwner {
        try await SharedMediaNativeReceivingStagingSupport().reopen(h)
    }
}

extension SharedMediaNativeAppReceivingSupport {
    /// Historical fixture only. This does not exercise or authorize fresh V1
    /// admission; the production old entry point is now exact-recovery-only.
    func seedLegacyReceived(_ h: Store, _ request: SharedMediaNativeAppReceivingRequest) throws {
        let c = h.context(), package = try h.package(in: c), frozen = try request.frozenPackage()
        package.supportingContextData = frozen.envelope; package.phaseRaw = frozen.phase; package.revision = frozen.revision
        let inventory = try #require(try c.fetch(FetchDescriptor<SharedMediaInventoryRecord>()).first)
        inventory.revision = try request.freeze.commit.inventoryRevision
        _ = try SharedMediaNativeReceivingRows.insert(request, in: c)
        try c.save()
    }
}
