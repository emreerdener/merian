import Foundation
import SwiftData
import Testing
@testable import Merian

@Suite("Native acquisition receipt codec")
@MainActor
struct SharedMediaAcquisitionReceiptTests {
    @Test func persistedDigestFormattingMatchesKnownSHA256Values() {
        let fixtures = [
            (Data(), "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"),
            (Data("abc".utf8), "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad")
        ]
        for (bytes, expected) in fixtures {
            #expect(SharedMediaAcquisitionEncoding.digest(bytes) == expected)
            #expect(SharedMediaNativeBootstrapCodec.digest(bytes) == expected)
        }
    }

    @Test func oversizeBuffersFailBeforeDecode() throws {
        #expect(throws: SharedMediaStorageFailure.capacity) {
            try SharedMediaAcquisitionIntent.decode(Data(repeating: 0, count: Int(PhotoPreparationPolicy.metadata) + 1))
        }
        #expect(throws: SharedMediaStorageFailure.capacity) {
            try SharedMediaAcquisitionResult.decode(Data(repeating: 0, count: SharedMediaAcquisitionResult.reservedEncodingBytes + 1), request: intent())
        }
    }

    private func intent(maximumBytes: Int64 = 1) -> SharedMediaAcquisitionIntent {
        .init(operationID: UUID(), inventoryID: UUID(uuidString: "AAAAAAAA-AAAA-4AAA-AAAA-AAAAAAAAAAAA")!,
            inventoryGeneration: UUID(), ownerID: UUID(), expectedInventoryRevision: 0,
            packageID: UUID(), draftGeneration: UUID(), packageExpectation: .absent,
            assetID: UUID(), assetGeneration: UUID(), referenceID: UUID(), ordinal: 0,
            kind: .picker, writerEpoch: UUID(), maximumBytes: maximumBytes)
    }

    private func completion(_ request: SharedMediaAcquisitionIntent, contentType: String = "public.jpeg") throws -> SharedMediaAcquisitionResult {
        try .init(request: request, inventoryRevision: 2, packageRevision: 1, membershipRevision: 1,
            byteCount: 1, sha256: String(repeating: "a", count: 64), contentType: contentType,
            descriptor: .init(version: 1, file: "1:2:1:0:0:0:0", parent: "1:3", namespace: "1:4"))
    }

    private func receipt(_ request: SharedMediaAcquisitionIntent) throws -> SharedMediaAcquisitionReceiptRecord {
        try .init(operationID: request.operationID, inventoryID: request.inventoryID,
            inventoryGeneration: request.inventoryGeneration, ownerID: request.ownerID,
            requestFingerprint: request.fingerprint(), packageID: request.packageID,
            assetID: request.assetID, requestData: request.encoded())
    }

    private func terminal(_ request: SharedMediaAcquisitionIntent) throws -> SharedMediaAcquisitionReceipt.TerminalIdentity {
        try .init(operationID: request.operationID, inventoryID: request.inventoryID,
            inventoryGeneration: request.inventoryGeneration, ownerID: request.ownerID,
            requestFingerprint: request.fingerprint())
    }

    private func makeContainer(_ url: URL) throws -> ModelContainer {
        let schema = Schema(versionedSchema: CurrentSchema.self)
        return try ModelContainer(for: schema, configurations: [ModelConfiguration(schema: schema,
            url: url, cloudKitDatabase: .none)])
    }

    private func dictionary(_ data: Data) throws -> [String: Any] {
        try #require(JSONSerialization.jsonObject(with: data) as? [String: Any])
    }

    private func canonical(_ object: [String: Any]) throws -> Data {
        try JSONSerialization.data(withJSONObject: object, options: [.sortedKeys])
    }
}
