import Foundation
import SwiftData
import Testing
@testable import Merian

@Suite("P1 disk and lifecycle", .serialized)
@MainActor
struct PhotoPreparationPersistenceTests {
    @Test func diskV58MigrationRetainsQueueHistoryAndStartsEmptyOwnership() throws {
        let root = FileManager.default.temporaryDirectory.appendingPathComponent("nco1-migration-" + UUID().uuidString)
        try FileManager.default.createDirectory(at: root, withIntermediateDirectories: true)
        // Retain the synthetic migration store; do not unlink live SQLite files.
        let url = root.appendingPathComponent("ledger.store")
        let owner = UUID(uuidString: "00000000-0000-4000-8000-00000000c002")!
        let observation = UUID(), analysis = UUID(), child = UUID()
        let bytes = Data("{ \"synthetic\": true }".utf8)
        do {
            let schema = Schema(versionedSchema: MerianSchemaV58.self)
            let container = try ModelContainer(for: schema, configurations: [ModelConfiguration(schema: schema, url: url, cloudKitDatabase: .none)])
            let context = ModelContext(container)
            let scan = MerianSchemaV58.LocalScanRecord(id: observation.uuidString, speciesId: "synthetic", scientificName: "Fixture", commonName: "Fixture")
            let result = try MerianSchemaV58.LocalAnalysisRecord(analysisID: analysis, observationID: observation.uuidString,
                ownerAccountID: owner, completedAt: nil, snapshotVersion: 3, resultSnapshotData: bytes)
            scan.analysisRecords = [result]
            context.insert(scan)
            let queue = MerianSchemaV58.OfflineQueuedScan(id: child.uuidString, scanState: .staged, stagedR2Keys: ["synthetic/key"])
            queue.workKindRaw = "reanalysis"; queue.parentObservationID = observation.uuidString
            queue.sourceAnalysisID = analysis.uuidString; queue.reanalysisOwnerAccountID = owner.uuidString
            context.insert(queue)
            try context.save()
        }
        #expect(ModelStoreRecoveryCoordinator.migrationDecision(at: url, currentSchemaMajor: 59).hint == .recentSource(.v58))
        let schema = Schema(versionedSchema: CurrentSchema.self)
        let migrated = try ModelContainer(for: schema, migrationPlan: MerianRecentV58MigrationPlan.self,
            configurations: [ModelConfiguration(schema: schema, url: url, cloudKitDatabase: .none)])
        let context = ModelContext(migrated)
        #expect(try !PhotoPreparationRepository.hasLiabilities(in: context))
        let result = try #require(context.fetch(FetchDescriptor<LocalAnalysisRecord>()).first)
        #expect(result.resultSnapshotData == bytes)
        let queue = try #require(context.fetch(FetchDescriptor<OfflineQueuedScan>()).first)
        #expect(queue.workKindRaw == "reanalysis" && queue.id == child.uuidString)
        #expect(queue.sourceAnalysisID == analysis.uuidString && queue.parentObservationID == observation.uuidString)
        #expect(queue.reanalysisOwnerAccountID == owner.uuidString && queue.stagedR2Keys == ["synthetic/key"])
        #expect(!queue.permitsOrdinaryInference)
    }
}
