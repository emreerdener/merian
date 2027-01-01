import Foundation
import SwiftData
import Testing
@testable import Merian

@MainActor
struct SharedMediaNativeAppPairRetirementSupport {
    typealias Store = SharedMediaNativeAppMetadataTests.Store
    private static let recipe = SharedMediaNativePreparationRecipe(format: .stillImage, isPro: false,
        cropDisplaySize: nil, quarterTurns: 0, scale: 1, offsetX: 0, offsetY: 0)

    func fixture(_ mode: String, receiving: Bool = false) async throws -> (Store, SharedMediaNativePairFileState) {
        let h = try Store(receiving: receiving)
        let owner: SharedMediaNativeOriginalOwner
        if receiving { owner = try await h.openWithReceivingConsumer().0 } else { owner = try await h.open() }
        let request = try await owner.prepareAppOriginal(packageID: h.packageID, draftGeneration: h.draft, ordinal: 0, kind: .picker)
        let data = PhotoPreparationTestHarness.image(), acquired = try await owner.acquireAppOriginal(request) { data }
        let original = PhotoOriginalReference(ownerID: h.ownerID, packageID: h.packageID, referenceID: request.referenceID,
            assetID: request.assetID, assetGeneration: request.assetGeneration, draftGeneration: h.draft, referenceRevision: acquired.referenceRevision)
        if ["short", "missing"].contains(mode) {
            try await owner.setAppPairFileFault { if $0 == .duringWrite { throw SharedMediaStorageFailure.unavailable } }
        } else if mode != "ready" {
            var identities = 0
            try owner.setPreparationFault {
                if $0 == .beforeFileIdentity { identities += 1; if mode != "mixed" || identities == 2 { throw SharedMediaStorageFailure.unavailable } }
            }
        }
        if mode == "ready" { _ = try await owner.prepareAndDeliverAppPhoto(original: original, recipe: Self.recipe) }
        else { await #expect(throws: (any Error).self) { _ = try await owner.prepareAndDeliverAppPhoto(original: original, recipe: Self.recipe) } }
        let saved = try state(h), file = path(h, try saved.file(saved.intent().ai.id).token)
        let partial = URL(fileURLWithPath: file.path + ".partial")
        if mode == "short" { let handle = try FileHandle(forWritingTo: partial); try handle.truncate(atOffset: 1); try handle.close() }
        if mode == "missing" || mode == "absent" { try FileManager.default.removeItem(at: partial) }
        #expect(await owner.invalidateAndAwaitForAccountTransition())
        return (h, saved)
    }
    private func released(_ h: Store, _ before: SharedMediaNativePairFileState) throws {
        let c = h.context(), intent = try before.intent(), id = intent.pairID, packageID = h.packageID
        #expect(try c.fetchCount(FetchDescriptor<SharedMediaDerivativePairRecord>(predicate: #Predicate { $0.id == id })) == 0)
        let package = try #require(try c.fetch(FetchDescriptor<PhotoPreparationRecord>(predicate: #Predicate { $0.id == packageID })).first)
        #expect(package.phaseRaw == "draftOwned")
        let completedBytes = try before.work.filter { $0.finalIdentity != nil }.reduce(Int64(0)) { try SharedMediaStoragePolicy.add($0, before.selected($1.id).1.byteCount) }
        #expect(package.allocatedByteCount == before.allocatedBytes - completedBytes)
        for input in [intent.ai, intent.display] {
            let asset = input.assetID, work = input.id, lease = input.leaseID
            #expect(try c.fetchCount(FetchDescriptor<SharedMediaAllocationRecord>(predicate: #Predicate { $0.id == asset })) == 0)
            #expect(try c.fetchCount(FetchDescriptor<SharedMediaDerivativeWorkRecord>(predicate: #Predicate { $0.id == work })) == 0)
            #expect(try c.fetchCount(FetchDescriptor<PhotoPreparationLease>(predicate: #Predicate { $0.id == lease })) == 0)
            let url = path(h, try before.file(work).token)
            #expect(!FileManager.default.fileExists(atPath: url.path) && !FileManager.default.fileExists(atPath: url.path + ".partial"))
        }
        let inventoryID = h.inventoryID
        let inventory = try #require(try c.fetch(FetchDescriptor<SharedMediaInventoryRecord>(predicate: #Predicate { $0.id == inventoryID })).first)
        _ = try SharedMediaNativeAcquisitionBudget.evaluateScoped(context: c, inventory: inventory, ownerID: h.ownerID, format: .appV2)
    }
    private func path(_ h: Store, _ token: String) -> URL { h.parent.appendingPathComponent("photo/PhotoPreparation").appendingPathComponent(token) }
    private func consumers(_ h: Store) throws -> [SharedMediaNativeAppMetadataFacts.Consumer] { try h.context().fetch(FetchDescriptor<SharedMediaConsumerRecord>()).map { .init($0) } }
    func state(_ h: Store, pairID: UUID? = nil) throws -> SharedMediaNativePairFileState {
        let c = h.context(), id = h.packageID, inventoryID = h.inventoryID
        let inventory = try #require(try c.fetch(FetchDescriptor<SharedMediaInventoryRecord>(predicate: #Predicate { $0.id == inventoryID })).first)
        let package = try #require(try c.fetch(FetchDescriptor<PhotoPreparationRecord>(predicate: #Predicate { $0.id == id })).first)
        let member = try #require(try c.fetch(FetchDescriptor<SharedMediaPendingMembershipRecord>(predicate: #Predicate { $0.id == id })).first)
        return try SharedMediaNativePairFileGraph.state(context: c, inventory: inventory, package: package, member: member, pairID: pairID)
    }
    func reopen(_ h: Store) async throws -> SharedMediaNativeOriginalOwner {
        let owner = try SharedMediaNativeOriginalOwner.appDispatch(account: PhotoOriginalPreparationOwner.syntheticAccount(ownerID: h.ownerID, runtime: h.runtime), drain: .init())
        _ = try await owner.openApp(container: h.container, parent: h.parent, inventoryID: h.inventoryID); return owner
    }
}
