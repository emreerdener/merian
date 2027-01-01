import Foundation
import SwiftData
import Testing
@testable import Merian

@MainActor
struct SharedMediaNativePreparationSupport {
    private static let recipe = SharedMediaNativePreparationRecipe(format: .stillImage, isPro: false,
        cropDisplaySize: nil, quarterTurns: 0, scale: 1, offsetX: 0, offsetY: 0)

    enum Fault: Error { case injected }
    struct State: Equatable {
        let inventory: Int64, package: Int64, memberRevision: Int64
        let members: Data, envelope: Data, phase: String
    }
    @MainActor
    final class Harness {
        let base: URL, container: ModelContainer
        let inventoryID: UUID, ownerID: UUID, packageID: UUID, draft: UUID
        let runtime = AuthRuntimeState(), bytes = PhotoPreparationTestHarness.image()
        init() throws {
            inventoryID = UUID(); ownerID = UUID(); packageID = UUID(); draft = UUID()
            base = FileManager.default.temporaryDirectory.resolvingSymlinksInPath().appendingPathComponent("native-preparation-" + UUID().uuidString)
            print("NATIVE_PREPARATION_FIXTURE " + base.path)
            for name in ["authority", "photo", "inbox", "database"] {
                try FileManager.default.createDirectory(at: base.appendingPathComponent(name), withIntermediateDirectories: true)
            }
            let schema = Schema(versionedSchema: CurrentSchema.self)
            container = try ModelContainer(for: schema, configurations: [ModelConfiguration(schema: schema, url: base.appendingPathComponent("database/ledger.store"), cloudKitDatabase: .none)])
        }
        /// Test-only reuse of the qualified V1 producer to seed exact persisted
        /// receiving facts. Does not install or convert a runtime profile.
        init(base: URL, container: ModelContainer, inventoryID: UUID, ownerID: UUID, packageID: UUID, draft: UUID) throws {
            self.base = base; self.container = container; self.inventoryID = inventoryID
            self.ownerID = ownerID; self.packageID = packageID; self.draft = draft
            for name in ["authority", "photo", "inbox"] {
                try FileManager.default.createDirectory(at: base.appendingPathComponent(name), withIntermediateDirectories: true)
            }
        }
        func open() async throws -> SharedMediaNativeOriginalOwner {
            let owner = try SharedMediaNativeOriginalOwner.qualification(account: PhotoOriginalPreparationOwner.syntheticAccount(ownerID: ownerID, runtime: runtime), drain: .init())
            _ = try await owner.open(container: container, authorityRoot: base.appendingPathComponent("authority"),
                photoRoot: base.appendingPathComponent("photo"), inboxRoot: base.appendingPathComponent("inbox"), inventoryID: inventoryID)
            return owner
        }
        func acquire(_ owner: SharedMediaNativeOriginalOwner, ordinal: Int64 = 0) async throws -> PhotoOriginalReference {
            let request = try await owner.prepareOriginal(packageID: packageID, draftGeneration: draft, ordinal: ordinal, kind: .picker), data = bytes
            let result = try await owner.acquireOriginal(request) { data }
            return .init(ownerID: ownerID, packageID: packageID, referenceID: request.referenceID, assetID: request.assetID,
                assetGeneration: request.assetGeneration, draftGeneration: draft, referenceRevision: result.referenceRevision)
        }
        func file(_ ref: PhotoOriginalReference) -> URL {
            base.appendingPathComponent("photo/PhotoPreparation/" + [ownerID, packageID, ref.assetID].map { $0.uuidString.lowercased() }.joined(separator: "/"))
        }
        func state() throws -> State {
            let context = ModelContext(container), id = packageID
            let inventory = try #require(context.fetch(FetchDescriptor<SharedMediaInventoryRecord>()).first)
            let package = try #require(context.fetch(FetchDescriptor<PhotoPreparationRecord>(predicate: #Predicate { $0.id == id })).first)
            let member = try #require(context.fetch(FetchDescriptor<SharedMediaPendingMembershipRecord>(predicate: #Predicate { $0.id == id })).first)
            return .init(inventory: inventory.revision, package: package.revision, memberRevision: member.revision,
                members: member.membersData, envelope: package.supportingContextData, phase: package.phaseRaw)
        }
    }
}
