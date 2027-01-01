import Foundation
import SwiftData
import Testing

@testable import Merian

extension ScanRepositoryTests {
    // MARK: - Deletion queueing

    @Test func deniedIdentityTransitionFencePreservesScan() throws {
        let context = try ScanRepositoryTestSupport.makeContext()
        let record = LocalScanRecord(speciesId: "fixture", scientificName: "Fixture", commonName: "Fixture")
        context.insert(record)
        try context.save()
        #expect(ScanRepository.shared.eradicateScan(record: record, modelContext: context, allowsMutation: { false }) == nil)
        #expect(try context.fetchCount(FetchDescriptor<LocalScanRecord>()) == 1)
        #expect(try context.fetchCount(FetchDescriptor<PendingCloudDeletionTask>()) == 0)
    }

    @Test func nativeScanDeletionStopsBeforeQueueOrCleanupMutation() throws {
        let context = try ScanRepositoryTestSupport.makeContext()
        let record = LocalScanRecord(speciesId: "fixture", scientificName: "Fixture", commonName: "Fixture")
        record.mediaAuthorityRaw = "sharedDirectNativeInitialV1"; record.sharedMediaConsumerID = UUID()
        context.insert(record); try context.save()
        let held = ScanRepository.shared.eradicateScan(record: record, modelContext: context, allowsMutation: { true })
        #expect(held == nil)
        #expect(try context.fetchCount(FetchDescriptor<LocalScanRecord>()) == 1)
        #expect(try context.fetchCount(FetchDescriptor<PendingCloudDeletionTask>()) == 0)
        #expect(try context.fetchCount(FetchDescriptor<OfflineJobRecord>()) == 0)
        #expect(!context.hasChanges)
    }

    @Test func finishedCaptureIsHandedToItsNativeOwnerOnlyByThePerson() async throws {
        let queue = OfflineQueueManager.shared, original = queue.finishedCaptureRemoval
        defer { queue.finishedCaptureRemoval = original }
        let context = try ScanRepositoryTestSupport.makeContext()
        let record = LocalScanRecord(speciesId: "fixture", scientificName: "Fixture", commonName: "Fixture")
        record.mediaAuthorityRaw = SharedMediaCaptureAcceptance.mediaAuthority
        context.insert(record); try context.save()
        var removed: [UUID] = []
        queue.finishedCaptureRemoval = { removed.append($0); return true }
        #expect(ScanRepository.shared.eradicateScan(record: record, modelContext: context,
            origin: .reanalysisReplacement, allowsMutation: { true }) == nil)
        #expect(ScanRepository.shared.eradicateScan(record: record, modelContext: context, allowsMutation: { false }) == nil)
        let removal = try #require(ScanRepository.shared.eradicateScan(record: record, modelContext: context, allowsMutation: { true }))
        await removal.value
        #expect(removed.map(\.uuidString) == [record.id.uppercased()])
        queue.finishedCaptureRemoval = nil
        #expect(ScanRepository.shared.eradicateScan(record: record, modelContext: context, allowsMutation: { true }) == nil)
        // The repository itself never takes a captured scan apart.
        #expect(try context.fetchCount(FetchDescriptor<LocalScanRecord>()) == 1)
        #expect(try context.fetchCount(FetchDescriptor<PendingCloudDeletionTask>()) == 0)
    }

    @Test func staleLegacyRecordCannotDeleteSavedNativeScan() throws {
        let context = try ScanRepositoryTestSupport.makeContext()
        let stale = LocalScanRecord(speciesId: "fixture", scientificName: "Fixture", commonName: "Fixture")
        let current = LocalScanRecord(id: stale.id, speciesId: "fixture", scientificName: "Fixture", commonName: "Fixture")
        current.mediaAuthorityRaw = "sharedDirectNativeInitialV1"; current.sharedMediaConsumerID = UUID()
        context.insert(current); try context.save()
        #expect(ScanRepository.shared.eradicateScan(record: stale, modelContext: context, allowsMutation: { true }) == nil)
        let fresh = ModelContext(context.container)
        #expect(try fresh.fetchCount(FetchDescriptor<LocalScanRecord>()) == 1)
        #expect(try fresh.fetchCount(FetchDescriptor<PendingCloudDeletionTask>()) == 0)
        #expect(try fresh.fetchCount(FetchDescriptor<OfflineJobRecord>()) == 0)
    }

    @Test func testEradicateScanQueuesPendingCloudDeletionAndRemovesRecord() async throws {
        let ctx = try ScanRepositoryTestSupport.makeContext()
        let record = LocalScanRecord(
            speciesId: "delete-queueing",
            scientificName: "Cardinalis cardinalis",
            commonName: "Northern Cardinal"
        )
        ctx.insert(record)
        try ctx.save()

        let offlineQueue = OfflineQueueManager.shared
        let originalOnline = offlineQueue.isOnline
        defer { offlineQueue.isOnline = originalOnline }
        offlineQueue.modelContext = ctx
        offlineQueue.isOnline = false

        let cleanup = ScanRepository.shared.eradicateScan(record: record, modelContext: ctx, allowsMutation: { true })
        await cleanup?.value

        let recordId = record.id
        let recordDescriptor = FetchDescriptor<LocalScanRecord>(predicate: #Predicate { $0.id == recordId })
        let deletionDescriptor = FetchDescriptor<PendingCloudDeletionTask>(predicate: #Predicate { $0.scanId == recordId })

        #expect(try ctx.fetch(recordDescriptor).isEmpty, "eradicateScan must remove the local record immediately after queueing cloud deletion")
        #expect(try ctx.fetch(deletionDescriptor).count == 1, "eradicateScan must persist exactly one pending cloud deletion task")
    }

    @Test func eradicatedScanTakesItsVideoAndSoundFilesWithIt() async throws {
        let context = try ScanRepositoryTestSupport.makeContext(), prefix = "synthetic-delete-\(UUID().uuidString)"
        let names = ["photo.webp", "clip.mp4", "thumbnail.webp", "clip.wav", "recording.wav"].map { "\(prefix)-\($0)" }
        let urls = names.map { URL.documentsDirectory.appendingPathComponent($0) }
        for url in urls { try Data([1]).write(to: url) }
        defer { for url in urls { try? FileManager.default.removeItem(at: url) } }
        let record = LocalScanRecord(speciesId: "fixture", scientificName: "Fixture", commonName: "Fixture")
        record.replaceCapturedMedia(with: [.image(.documents(names[0])),
            .video(.init(video: .documents(names[1]), thumbnail: .documents(names[2]), audio: .documents(names[3]))),
            .audio(.documents(names[4]))])
        context.insert(record); try context.save()
        let queue = OfflineQueueManager.shared, online = queue.isOnline
        defer { queue.isOnline = online }
        queue.modelContext = context; queue.isOnline = false
        let cleanup = ScanRepository.shared.eradicateScan(record: record, modelContext: context, allowsMutation: { true })
        await cleanup?.value
        #expect(urls.allSatisfy { !FileManager.default.fileExists(atPath: $0.path) })
    }

    @Test func testEradicateScanReusesExistingPendingCloudDeletionTask() async throws {
        let ctx = try ScanRepositoryTestSupport.makeContext()
        let record = LocalScanRecord(
            speciesId: "delete-idempotency",
            scientificName: "Cyanocitta cristata",
            commonName: "Blue Jay"
        )
        let existingTask = PendingCloudDeletionTask(scanId: record.id, timestamp: Date(timeIntervalSince1970: 123))

        ctx.insert(record)
        ctx.insert(existingTask)
        try ctx.save()

        let offlineQueue = OfflineQueueManager.shared
        let originalOnline = offlineQueue.isOnline
        defer { offlineQueue.isOnline = originalOnline }
        offlineQueue.modelContext = ctx
        offlineQueue.isOnline = false

        let cleanup = ScanRepository.shared.eradicateScan(record: record, modelContext: ctx, allowsMutation: { true })
        await cleanup?.value

        let recordId = record.id
        let recordDescriptor = FetchDescriptor<LocalScanRecord>(predicate: #Predicate { $0.id == recordId })
        let deletionDescriptor = FetchDescriptor<PendingCloudDeletionTask>(predicate: #Predicate { $0.scanId == recordId })
        let remainingTasks = try ctx.fetch(deletionDescriptor)

        #expect(try ctx.fetch(recordDescriptor).isEmpty, "eradicateScan should still delete the local record when a deletion task already exists")
        #expect(remainingTasks.count == 1, "eradicateScan must not duplicate pending cloud deletion tasks for the same scan")
        #expect(remainingTasks.first?.timestamp == existingTask.timestamp, "The existing pending cloud deletion task should be reused unchanged")
    }

}
