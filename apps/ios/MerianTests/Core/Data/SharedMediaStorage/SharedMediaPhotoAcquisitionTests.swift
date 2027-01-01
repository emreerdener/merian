import Darwin
import Foundation
import SwiftData
import Testing
@testable import Merian

@Suite("Isolated shared photo acquisition", .serialized)
@MainActor
struct SharedMediaPhotoAcquisitionTests {
    enum Fault: Error, Equatable { case injected }

    @Test func dualLogicalBudgetAndMetadataDoNotDoubleReservePhysicalSpace() throws {
        let package = UUID(), mib = PhotoPreparationPolicy.mib
        var totals = SharedMediaStoragePolicy.Totals()
        try totals.include(.init(packageID: package, pool: .durable, materialized: 0, reserved: 32 * mib))
        try totals.includeLogical(package: package, pool: .acquisition, bytes: 32 * mib)
        try totals.includeLogical(package: package, pool: .durable, bytes: 1 * mib)
        try totals.checkAvailable(288 * mib)
        #expect(throws: SharedMediaStorageFailure.capacity) { try totals.checkAvailable(288 * mib - 1) }
        var packageLimit = SharedMediaStoragePolicy.Totals()
        try packageLimit.include(.init(packageID: package, pool: .durable, materialized: 95 * mib, reserved: 0))
        try packageLimit.includeLogical(package: package, pool: .durable, bytes: mib)
        #expect(throws: SharedMediaStorageFailure.capacity) { try packageLimit.includeLogical(package: package, pool: .durable, bytes: 1) }
        var acquisition = SharedMediaStoragePolicy.Totals()
        try acquisition.includeLogical(package: package, pool: .acquisition, bytes: 96 * mib)
        #expect(throws: SharedMediaStorageFailure.capacity) { try acquisition.includeLogical(package: package, pool: .acquisition, bytes: 1) }
    }

    @Test(arguments: ["replacement", "hardlink", "nonempty", "symlink"])
    func fenceCorruptionInvalidatesStandaloneWithoutProviderReplay(kind: String) async throws {
        let h = try Harness(), owner = try h.standalone(root: h.other), calls = Calls()
        let parent = h.container.configurations.first!.url.deletingLastPathComponent()
        let fence = parent.appendingPathComponent(SharedMediaStoreReadFence.name)
        let retained = parent.appendingPathComponent("retained-fence")
        switch kind {
        case "hardlink": try FileManager.default.linkItem(at: fence, to: retained)
        case "nonempty": try Data([1]).write(to: fence)
        default:
            try FileManager.default.moveItem(at: fence, to: retained)
            if kind == "symlink" { try FileManager.default.createSymbolicLink(at: fence, withDestinationURL: retained) }
            else { try Data().write(to: fence) }
        }
        await #expect(throws: (any Error).self) {
            try await owner.acquire(packageID: UUID(), draftGeneration: UUID(), ordinal: 0, sourceKind: "fixture", load: { await calls.hit(); return Data() })
        }
        #expect(await calls.count == 0)
        #expect(try ModelContext(h.container).fetchCount(FetchDescriptor<PhotoPreparationRecord>()) == 0)
        if kind == "hardlink" { try FileManager.default.removeItem(at: retained) }
        // Restoring the link count cannot rehabilitate a previously invalidated owner.
        await #expect(throws: (any Error).self) { try await owner.recover() }
    }

    @Test func sharedOwnerAlsoRejectsFenceReplacement() throws {
        let h = try Harness()
        let shared = try SharedMediaStorageRepository(container: h.container, authorityRoot: h.root,
            inventoryID: h.inventory, mode: .qualification)
        let fence = h.container.configurations.first!.url.deletingLastPathComponent().appendingPathComponent(SharedMediaStoreReadFence.name)
        try FileManager.default.moveItem(at: fence, to: fence.appendingPathExtension("retained"))
        try Data().write(to: fence)
        #expect(throws: SharedMediaStorageFailure.conflict) { try shared.snapshot() }
    }

    @Test(arguments: [SharedMediaFenceSyncStage.file, .parent])
    func existingUnsynchronizedFenceCannotBypassSynchronization(stage: SharedMediaFenceSyncStage) async throws {
        let h = try Harness(), store = h.container.configurations.first!.url
        let fence = store.deletingLastPathComponent().appendingPathComponent(SharedMediaStoreReadFence.name)
        let fd = Darwin.open(fence.path, O_RDWR | O_CREAT | O_EXCL | O_NOFOLLOW, 0o600)
        #expect(fd >= 0)
        if fd >= 0 { Darwin.close(fd) } // Deliberately no file/parent fsync.
        #expect(throws: PhotoPreparationFailure.unavailable) {
            try SharedMediaStoreReadFence(store: store, synchronization: .init(failing: stage))
        }
        #expect(try ModelContext(h.container).fetchCount(FetchDescriptor<SharedMediaInventoryRecord>()) == 0)
        #expect(try ModelContext(h.container).fetchCount(FetchDescriptor<PhotoPreparationRecord>()) == 0)
        // A normal opener must establish durability itself and can then bind.
        let owner = try h.owner()
        #expect(try await owner.recover().originals.isEmpty)
    }

    @Test func sharedAccountingCountsPhysicalBytesOnceAndLogicalLimitsIndependently() throws {
        let mib = PhotoPreparationPolicy.mib
        var totals = SharedMediaStoragePolicy.Totals()
        try totals.includePhotoPhysical(materialized: 64 * mib, reserved: 32 * mib)
        for _ in 0..<4 { try totals.includePhotoPackage(id: UUID(), bytes: 96 * mib) }
        try totals.checkAvailable(288 * mib)
        #expect(throws: SharedMediaStorageFailure.capacity) { try totals.checkAvailable(288 * mib - 1) }
        #expect(throws: SharedMediaStorageFailure.capacity) { try totals.includePhotoPackage(id: UUID(), bytes: 1) }
        // Captures have their own count limit, so neither kind fills the other's.
        var mixed = SharedMediaStoragePolicy.Totals()
        for _ in 0..<PhotoPreparationPolicy.maximumCaptures { try mixed.includeCapturePackage(id: UUID(), bytes: mib) }
        for _ in 0..<PhotoPreparationPolicy.maximumPackages { try mixed.includePhotoPackage(id: UUID(), bytes: mib) }
        var extra = mixed
        #expect(throws: SharedMediaStorageFailure.capacity) { try extra.includeCapturePackage(id: UUID(), bytes: 1) }
        #expect(throws: SharedMediaStorageFailure.capacity) { try mixed.includePhotoPackage(id: UUID(), bytes: 1) }
        var limit = SharedMediaStoragePolicy.Totals()
        #expect(throws: SharedMediaStorageFailure.capacity) { try limit.includePhotoPackage(id: UUID(), bytes: 96 * mib + 1) }
        var durable = SharedMediaStoragePolicy.Totals()
        #expect(throws: SharedMediaStorageFailure.capacity) { try durable.includePhotoPhysical(materialized: 384 * mib + 1, reserved: 0) }
    }

    @MainActor private struct Harness {
        let base: URL
        let root: URL
        let photo: URL
        let other: URL
        let container: ModelContainer
        let inventory = UUID(), accountID = UUID(), runtime = AuthRuntimeState()
        init() throws {
            base = FileManager.default.temporaryDirectory.resolvingSymlinksInPath().appendingPathComponent("shared-photo-" + UUID().uuidString)
            root = base.appendingPathComponent("authority")
            photo = base.appendingPathComponent("photo")
            other = base.appendingPathComponent("other")
            let db = base.appendingPathComponent("database")
            for directory in [root, photo, other, db] { try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true) }
            let schema = Schema(versionedSchema: CurrentSchema.self)
            container = try ModelContainer(for: schema, configurations: [ModelConfiguration(schema: schema, url: db.appendingPathComponent("ledger.store"), cloudKitDatabase: .none)])
        }
        func owner(inspection: PhotoPreparationDirectoryInspection = .init()) throws -> SharedMediaPhotoAcquisitionOwner {
            try .init(container: container, authorityRoot: root, photoRoot: photo, inventoryID: inventory,
                account: PhotoOriginalPreparationOwner.syntheticAccount(ownerID: accountID, runtime: runtime), inspection: inspection)
        }
        func repository() throws -> SharedMediaStorageRepository {
            try .init(container: container, authorityRoot: root, inventoryID: inventory, mode: .p1Qualification,
                sources: [SharedMediaPhotoLedger.namespace: photo])
        }
        func standalone(root: URL) throws -> PhotoOriginalPreparationOwner {
            try .qualification(container: container, root: root,
                account: PhotoOriginalPreparationOwner.syntheticAccount(ownerID: accountID, runtime: runtime))
        }
    }

    private actor Calls {
        var count = 0
        func hit() { count += 1 }
    }
}
