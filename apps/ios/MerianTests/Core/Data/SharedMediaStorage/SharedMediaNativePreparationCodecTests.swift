import Foundation
@testable import Merian
import Testing

@Suite("Native preparation codecs")
struct SharedMediaNativePreparationCodecTests {
    @Test func sourceSelectionHasAnExplicitRecipeVersionAndPreservesLegacyBytes() throws {
        let selection = NormalizedImageFocusRegion(x: 0.2, y: 0.3, width: 0.4, height: 0.2, source: .userSelection)
        func recipe(_ format: SharedMediaNativePreparationRecipe.Format,
                    _ focus: NormalizedImageFocusRegion?) -> SharedMediaNativePreparationRecipe {
            .init(format: format, isPro: false, cropDisplaySize: 320, quarterTurns: 1,
                  scale: 1.5, offsetX: 4, offsetY: -3, sourceSelection: focus)
        }
        let legacy = recipe(.stillImage, nil)
        let legacyBytes = try JSONEncoder().encode(legacy)
        let object = try #require(JSONSerialization.jsonObject(with: legacyBytes) as? [String: Any])
        #expect(object["sourceSelection"] == nil)
        #expect(try JSONDecoder().decode(SharedMediaNativePreparationRecipe.self, from: legacyBytes) == legacy)
        let selected = recipe(.selectedStillImage, selection)
        try selected.validate()
        #expect(try JSONDecoder().decode(SharedMediaNativePreparationRecipe.self,
            from: JSONEncoder().encode(selected)) == selected)
        #expect(throws: (any Error).self) { try recipe(.stillImage, selection).validate() }
        #expect(throws: (any Error).self) { try recipe(.selectedStillImage, nil).validate() }
        #expect(throws: (any Error).self) {
            try recipe(.selectedStillImage, .init(x: 0.2, y: 0.3, width: 0.4, height: 0.2)).validate()
        }
    }

    private func replacing(_ value: SharedMediaNativePreparationAttempt, sequence: Int64, previous: Data) -> SharedMediaNativePreparationAttempt {
        .init(format: value.format, sequence: sequence, operationID: value.operationID, writerEpoch: value.writerEpoch,
            inventoryID: value.inventoryID, inventoryGeneration: value.inventoryGeneration, inventoryRevision: value.inventoryRevision,
            packageRevision: value.packageRevision, membershipRevision: value.membershipRevision, membershipBytes: value.membershipBytes,
            previousEnvelope: previous, original: value.original, recipe: value.recipe)
    }

    private var descriptor: SharedMediaPhotoRetirementIdentity { .init(version: 1, file: "fixture-file", parent: "fixture-parent", namespace: "fixture-namespace") }
    private func envelope() throws -> SharedMediaNativeDraftEnvelope.V2 {
        .init(version: 2, contexts: [], presentation: [], sequence: 1,
              attempt: .init(bytes: try attempt().encoded()), intents: [], frozen: nil)
    }
    private func attempt(slot: Int64 = 0) throws -> SharedMediaNativePreparationAttempt {
        let owner = UUID(), package = UUID(), asset = UUID()
        let reference = PhotoOriginalReference(ownerID: owner, packageID: package, referenceID: UUID(), assetID: asset,
            assetGeneration: UUID(), draftGeneration: UUID(), referenceRevision: 0)
        return .init(format: .attempt, sequence: 1, operationID: UUID(), writerEpoch: UUID(), inventoryID: UUID(), inventoryGeneration: UUID(),
            inventoryRevision: 1, packageRevision: 1, membershipRevision: 0, membershipBytes: try SharedMediaMembership(groups: []).encoded(),
            previousEnvelope: try PhotoPreparationPolicy.encodeDraft(contexts: []),
            original: .init(reference: reference, ordinal: slot, token: [owner, package, asset].map { $0.uuidString.lowercased() }.joined(separator: "/"),
                byteCount: 1, sha256: String(repeating: "1", count: 64), contentType: "public.jpeg", descriptor: descriptor),
            recipe: .init(format: .stillImage, isPro: false, cropDisplaySize: nil, quarterTurns: 0, scale: 1, offsetX: 0, offsetY: 0))
    }
    private func intent(_ request: SharedMediaNativePreparationAttempt, focus: NormalizedImageFocusRegion? = nil) throws -> SharedMediaNativeDerivativeIntent {
        func output(_ role: String) -> SharedMediaDerivativeInput {
            .init(id: UUID(), role: role, assetID: UUID(), assetGeneration: UUID(), referenceID: UUID(), leaseID: UUID(),
                byteCount: 1, sha256: String(repeating: "2", count: 64), contentType: "public.jpeg")
        }
        return .init(format: .intent, preparation: try .init(attempt: request), pairID: UUID(), nonce: UUID(), previousPairID: nil,
                     ai: output("aiInput"), display: output("display"), focus: focus)
    }
}
