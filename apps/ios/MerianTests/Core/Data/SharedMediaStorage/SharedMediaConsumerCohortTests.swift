import CryptoKit
import Foundation
@testable import Merian
import SwiftData
import Testing

@Suite(.serialized)
@MainActor
struct SharedMediaConsumerCohortTests {
    @Test func orphanMembershipMetadataBlocksLegacyCleanup() throws {
        let schema = Schema(versionedSchema: CurrentSchema.self)
        let container = try ModelContainer(for: schema, configurations: [ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)])
        let context = ModelContext(container)
        let row = SharedMediaMembershipBootstrapRecord(inventoryID: UUID(), inventoryGeneration: UUID())
        context.insert(row); try context.save()
        #expect(try SharedMediaStorageRepository.hasLiabilities(in: context))
        #expect(throws: SharedMediaStorageFailure.inUse) { try SharedMediaPurgeState.requireEmptyGraph(context) }
        #expect(throws: PhotoPreparationFailure.unsupportedComposition) { _ = try PhotoPreparationRepository(container: container) }
    }

    private static func decode(_ object: [String: Any]) throws -> SharedMediaConsumerCohort {
        let data = try JSONSerialization.data(withJSONObject: object, options: [.sortedKeys, .fragmentsAllowed])
        // Canonicalize using the production encoder so this tests semantic validation.
        let value = try JSONDecoder().decode(SharedMediaConsumerCohort.self, from: data)
        return try SharedMediaConsumerCohort.decode(value.encoded())
    }

    @MainActor
    private struct Fixture {
        let cohort: SharedMediaConsumerCohort
        let supporting: Data
        init() throws {
            supporting = try PhotoPreparationPolicy.encodeDraft(contexts: [])
            let pairID = UUID()
            cohort = .init(version: 1, inventoryID: UUID(), inventoryGeneration: UUID(), ownerID: UUID(),
                packageID: UUID(), draftGeneration: UUID(), packageRevision: 3,
                contextSHA256: SHA256.hash(data: supporting).map { String(format: "%02x", $0) }.joined(),
                entries: ["original", "aiInput", "display"].map { role in
                    .init(role: role, ordinal: 0, referenceID: UUID(), referenceRevision: 0, assetID: UUID(),
                        assetGeneration: UUID(), pairID: pairID, workID: role == "original" ? nil : UUID(),
                        byteCount: 17, sha256: String(repeating: "a", count: 64), contentType: "image/jpeg",
                        physicalIdentity: "synthetic-identity-" + role)
                })
        }

        func insert(_ context: ModelContext) throws {
            context.insert(SharedMediaInventoryRecord(id: cohort.inventoryID, rootIdentity: "synthetic-root", storeIdentity: "synthetic-store",
                generation: cohort.inventoryGeneration, revision: 0, modeRaw: "p1InboxQualification", phaseRaw: "readyP1", cursor: ""))
            context.insert(SharedMediaMembershipBootstrapRecord(inventoryID: cohort.inventoryID, inventoryGeneration: cohort.inventoryGeneration))
            let package = PhotoPreparationRecord(id: cohort.packageID, ownerID: cohort.ownerID, contractVersion: PhotoPreparationPolicy.contract,
                draftID: cohort.packageID, draftGeneration: cohort.draftGeneration, revision: cohort.packageRevision, phaseRaw: "preparedHeld",
                supportingContextData: supporting, allocatedByteCount: 51, retirementRequested: false)
            package.accountingTierRaw = "retained"; context.insert(package)
            let consumer = SharedMediaConsumerRecord(id: UUID(), kindRaw: "localScan", consumerID: "synthetic-scan", originQueueID: "synthetic-scan",
                observationID: "synthetic-scan", inventoryID: cohort.inventoryID, inventoryGeneration: cohort.inventoryGeneration,
                ownerID: cohort.ownerID, packageID: cohort.packageID, draftGeneration: cohort.draftGeneration,
                frozenPackageRevision: cohort.packageRevision, contractVersion: PhotoPreparationPolicy.contract, digestVersion: 1,
                cohortSHA256: try cohort.digest(context: supporting), executionKindRaw: "ordinaryV1", inferenceGeneration: UUID())
            consumer.cohortData = try cohort.encoded(); context.insert(consumer)
            let original = cohort.entries[0], ai = cohort.entries[1], display = cohort.entries[2]
            let pair = SharedMediaDerivativePairRecord(id: original.pairID, nonce: UUID(), inventoryID: cohort.inventoryID,
                inventoryGeneration: cohort.inventoryGeneration, expectedInventoryRevision: 0, ownerID: cohort.ownerID,
                packageID: cohort.packageID, draftGeneration: cohort.draftGeneration, originalReferenceID: original.referenceID,
                originalReferenceRevision: original.referenceRevision, originalAssetID: original.assetID,
                originalAssetGeneration: original.assetGeneration, ordinal: 0, expectedPackageRevision: 0,
                aiWorkID: try #require(ai.workID), displayWorkID: try #require(display.workID))
            pair.phaseRaw = "ready"; pair.publishedRevision = 2; context.insert(pair)
            for entry in cohort.entries {
                let token = cohort.ownerID.uuidString.lowercased() + "/" + cohort.packageID.uuidString.lowercased() + "/" + entry.assetID.uuidString.lowercased()
                let epoch = UUID(), leaseID = UUID()
                context.insert(PhotoPreparationAsset(id: entry.assetID, ownerID: cohort.ownerID, generation: entry.assetGeneration,
                    fileToken: token, contentType: entry.contentType, byteCount: entry.byteCount, sha256: entry.sha256,
                    acquisitionKindRaw: "synthetic", cleanupStateRaw: "ready"))
                context.insert(PhotoPreparationReference(id: entry.referenceID, packageID: cohort.packageID, assetID: entry.assetID,
                    ownerID: cohort.ownerID, roleRaw: entry.role, ordinal: entry.ordinal, revision: 0, isLive: true))
                context.insert(SharedMediaReferenceRecord(id: entry.referenceID, allocationID: entry.assetID, accountID: cohort.ownerID,
                    ownerID: entry.referenceID.uuidString.lowercased(), roleRaw: SharedMediaPhotoLedger.namespace, stateRaw: "live", revision: 0))
                context.insert(SharedMediaAllocationRecord(id: entry.assetID, inventoryID: cohort.inventoryID, accountID: cohort.ownerID,
                    packageID: cohort.packageID, namespaceRaw: SharedMediaPhotoLedger.namespace, fileToken: token, poolRaw: "durable",
                    stateRaw: entry.role == "original" ? "p1Materialized" : "p1DerivativeMaterialized",
                    materializedBytes: entry.byteCount, reservedBytes: 0, physicalIdentity: entry.physicalIdentity))
                context.insert(SharedMediaAssetReferenceCountRecord(assetID: entry.assetID, assetGeneration: entry.assetGeneration,
                    inventoryID: cohort.inventoryID, inventoryGeneration: cohort.inventoryGeneration, ownerID: cohort.ownerID, liveCount: 1))
                context.insert(SharedMediaLeaseRecord(id: leaseID, allocationID: entry.assetID, processEpoch: epoch,
                    purposeRaw: entry.role == "original" ? "p1AcquireV1" : "p1DerivativeV1", stateRaw: "closed"))
                if let workID = entry.workID {
                    let work = SharedMediaDerivativeWorkRecord(id: workID, pairID: entry.pairID, roleRaw: entry.role,
                        assetID: entry.assetID, assetGeneration: entry.assetGeneration, referenceID: entry.referenceID,
                        leaseID: leaseID, writerEpoch: epoch, byteCount: entry.byteCount, sha256: entry.sha256, contentType: entry.contentType)
                    work.phaseRaw = "completed"; work.writerStateRaw = "closed"; work.finalIdentity = entry.physicalIdentity
                    context.insert(work)
                }
            }
        }
    }
}
