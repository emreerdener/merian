import Foundation
@testable import Merian
import SwiftData
import Testing

@Suite("Ordinary original hold descriptions", .serialized)
@MainActor
struct SharedMediaOrdinaryHoldTests {
    @Test func boundsPrecedeDecodeAndSidecarsHaveExactMetadataCharge() throws {
        let tooLarge = Data(repeating: 0, count: SharedMediaOrdinaryHoldEncoding.maximumEnvelopeBytes + 1)
        #expect(throws: SharedMediaStorageFailure.capacity) { _ = try SharedMediaOrdinaryHoldRequest.decode(tooLarge, sha256: hash(tooLarge)) }
        let data = Data("{}".utf8), digest = hash(data)
        #expect(try SharedMediaOrdinaryHoldEncoding.metadataBytes([(data, digest), (nil, nil), (nil, nil), (nil, nil)]) == 66)
        #expect(throws: (any Error).self) { _ = try SharedMediaOrdinaryHoldEncoding.metadataBytes([(data, nil), (nil, nil), (nil, nil), (nil, nil)]) }
    }

    private func fixture() throws -> SharedMediaOrdinaryHoldRequest {
        let owner = UUID(), inventory = UUID(), generation = UUID(), package = UUID(), draft = UUID(), asset = UUID(), assetGeneration = UUID(), reference = UUID()
        let acquisition = SharedMediaAcquisitionIntent(operationID: UUID(), inventoryID: inventory, inventoryGeneration: generation,
            ownerID: owner, expectedInventoryRevision: 0, packageID: package, draftGeneration: draft, packageExpectation: .absent,
            assetID: asset, assetGeneration: assetGeneration, referenceID: reference, ordinal: 0, kind: .picker, writerEpoch: UUID(), maximumBytes: 32)
        let completion = try SharedMediaAcquisitionResult(request: acquisition, inventoryRevision: 2, packageRevision: 1,
            membershipRevision: 1, byteCount: 32, sha256: String(repeating: "a", count: 64), contentType: "public.jpeg",
            descriptor: .init(version: 1, file: "1:2:32:4:0:5:0", parent: "1:3", namespace: "1:4"))
        return try .init(id: UUID(), profile: .init(ownerID: owner, inventoryID: inventory, generation: generation,
            storeIdentity: UUID().uuidString, physicalBinding: String(repeating: "b", count: 64), receiptDigest: String(repeating: "c", count: 64)),
            writerEpoch: UUID(), source: .init(ownerID: owner, packageID: package, referenceID: reference, assetID: asset,
                assetGeneration: assetGeneration, draftGeneration: draft, referenceRevision: 0), acquisition: acquisition,
            completion: completion, recipient: recipient(), inventoryRevision: 2, sourcePackageRevision: 1,
            sourceMembershipRevision: 1, liveCount: 1, countRevision: 0)
    }
    private func recipient() -> SharedMediaOrdinaryHoldRequest.Recipient {
        .init(scanID: UUID(), submissionGeneration: UUID(), eventID: UUID(), observationSHA256: String(repeating: "a", count: 64),
            preparationSHA256: String(repeating: "b", count: 64))
    }
    private func acceptance(_ request: SharedMediaOrdinaryHoldRequest) throws -> SharedMediaOrdinaryHoldAcceptance {
        try .init(request: request, inventoryRevision: request.inventoryRevision + 1,
            countRevision: request.countRevision + 1, liveCount: request.liveCount + 1)
    }
    private func row(_ request: SharedMediaOrdinaryHoldRequest) throws -> SharedMediaOrdinaryTransferRecord {
        let data = try request.encoded()
        return .init(id: request.id, inventoryID: request.profile.inventoryID, inventoryGeneration: request.profile.generation,
            ownerID: request.profile.ownerID, sourceAssetID: request.source.assetID, sourceReferenceID: request.source.referenceID,
            recipientScanID: request.recipient.scanID, submissionGeneration: request.recipient.submissionGeneration,
            writerEpoch: request.writerEpoch, requestData: data, requestSHA256: hash(data))
    }
    private func hash(_ data: Data) -> String { SharedMediaAcquisitionEncoding.digest(data) }
    private func mutation(_ data: Data, path: [String], value: Any) throws -> Data {
        var json = try #require(JSONSerialization.jsonObject(with: data) as? [String: Any])
        if path.count == 2 {
            var child = try #require(json[path[0]] as? [String: Any]); child[path[1]] = value; json[path[0]] = child
        } else { json[path[0]] = value }
        return try JSONSerialization.data(withJSONObject: json, options: [.sortedKeys, .fragmentsAllowed])
    }
}
