import Foundation
import Supabase
import SwiftData
import Testing

@testable import Merian

extension ScanRepositoryTests {
    @Test(arguments: [false, true])
    func restorationStagesLegacyNotesBeforeAcceptingEmptyCloudBaseline(targeted: Bool) async throws {
        let context = try ScanRepositoryTestSupport.makeContext()
        let record = LocalScanRecord(speciesId: "fixture", scientificName: "Fixture", commonName: "Fixture")
        context.insert(record)
        try context.save()
        FieldNotesStore.setFieldNotes("Legacy private note", for: record.id)
        defer { FieldNotesStore.setFieldNotes(nil, for: record.id) }
        let manager = OfflineQueueManager.shared
        let originalContext = manager.modelContext
        manager.modelContext = context
        defer { manager.modelContext = originalContext }
        let lease = AccountBoundWorkLease(id: UUID(), session: AuthTransitionSession(userID: UUID(), isAnonymous: false))
        let fetch: @MainActor () throws -> Data = {
            let job = try #require(context.fetch(FetchDescriptor<OfflineJobRecord>()).first)
            #expect(job.status == .pending)
            #expect(record.fieldNotes == "Legacy private note")
            return Data("""
            [{"id":"\(record.id)","explore_posts":null,"library_details":{"owner_id":"\(lease.session.userID)","field_notes":null,"is_favorite":false}}]
            """.utf8)
        }
        let client = HistoricalSyncCloudClient(
            beginAccountWork: { lease }, finishAccountWork: { _ in }, isAccountWorkCurrent: { $0 == lease },
            fetchScanPage: { _ in try fetch() }, fetchScan: { _ in try fetch() }, fetchCollectionPage: { _ in [] }
        )
        let repository = ScanRepository(historicalCloudClient: client)
        if targeted {
            #expect(await repository.syncHistoricalScanDown(scanId: record.id, modelContext: context) == .reconciled)
        } else {
            await repository.syncHistoricalScansDown(modelContext: context)
            #expect(repository.libraryRestoration.status == .complete)
        }
        let verification = ModelContext(context.container)
        #expect(try verification.fetch(FetchDescriptor<LocalScanRecord>()).first?.fieldNotes == "Legacy private note")
        #expect(try verification.fetch(FetchDescriptor<OfflineJobRecord>()).first?.status == .pending)
    }

    /// SwiftData saves whole rows. Only the main thread may rewrite a scan that
    /// is already saved, or a note typed during a sync would be lost.
    @Test func syncAddsScansInTheBackgroundAndRewritesOnlyChangedOnes() async throws {
        let container = try ScanRepositoryTestSupport.makeContext().container
        let owner = UUID(), plain = UUID().uuidString.lowercased(), favorite = UUID().uuidString.lowercased()
        func page(location: String) throws -> [HistoricalScanResponse] {
            try [(plain, false), (favorite, true)].map { id, isFavorite in
                var response = try JSONDecoder().decode(HistoricalScanResponse.self, from: Data("""
                {"id":"\(id)","timestamp":"2026-01-01T00:00:00Z","semantic_location":"\(isFavorite ? "Meadow" : location)","custom_tags":["tag"]}
                """.utf8))
                response.library_details = HistoricalLibraryDetails(owner_id: owner, field_notes: "Cloud note", is_favorite: isFavorite)
                return response
            }
        }
        let saves = SaveThreads(container)

        #expect(try await HistoricalDatabaseActor.reconcile(page(location: "Forest"), in: container) == 2)
        #expect(saves.take() == [.background, .main], "The favorite joins a shared folder, so it is saved on the main thread.")

        let main = container.mainContext
        let onScreen = try #require(main.fetch(FetchDescriptor<LocalScanRecord>(predicate: #Predicate { $0.id == plain })).first)
        #expect(onScreen.locationName == "Forest" && onScreen.fieldNotes == "Cloud note")

        #expect(try await HistoricalDatabaseActor.reconcile(page(location: "Forest"), in: container) == 0)
        #expect(saves.take().isEmpty, "An unchanged library must not be rewritten.")

        #expect(try await HistoricalDatabaseActor.reconcile(page(location: "Lake"), in: container) == 0)
        #expect(saves.take() == [.main])
        let scans = try main.fetch(FetchDescriptor<LocalScanRecord>())
        #expect(scans.count == 2 && onScreen.locationName == "Lake")
        #expect(scans.first { $0.id == favorite }?.collections?.map(\.name) == ["Favorites"])
    }

    @Test func privateDetailsRestoreSurvivesReservedRemoteCollection() async throws {
        let context = try ScanRepositoryTestSupport.makeContext()
        let scanID = UUID().uuidString.lowercased()
        let remoteID = UUID().uuidString.lowercased()
        let owner = UUID()
        context.insert(LocalScanRecord(id: scanID, speciesId: "fixture", scientificName: "Fixture", commonName: "Fixture"))
        try context.save()
        let actor = HistoricalDatabaseActor(modelContainer: context.container)
        var response = try JSONDecoder().decode(HistoricalScanResponse.self, from: Data("{\"id\":\"\(scanID)\",\"custom_tags\":[\"cloud-tag\"]}".utf8))
        response.library_details = HistoricalLibraryDetails(owner_id: owner, field_notes: "Restored private note", is_favorite: true)
        try await actor.reconcileScanPage(responses: [response])
        let remote = try JSONDecoder().decode(CloudCollectionResponse.self, from: Data("""
        {"id":"\(remoteID)","name":"Favorites","created_at":"2026-01-01T00:00:00Z","collection_scans":[{"scan_id":"\(scanID)"}]}
        """.utf8))
        try await actor.syncCollectionsDown(remoteCollections: [remote])
        try await actor.syncCollectionsDown(remoteCollections: [remote])
        let verification = ModelContext(context.container)
        let record = try #require(verification.fetch(FetchDescriptor<LocalScanRecord>()).first)
        #expect(record.fieldNotes == "Restored private note")
        #expect(record.customTags == ["cloud-tag"])
        #expect(record.collections?.filter { $0.name == "Favorites" }.count == 1)
        #expect(record.collections?.contains { $0.id == remoteID && $0.name != "Favorites" } == true)
        let outbound = try await BackgroundDatabaseActor(modelContainer: context.container).collectionSyncSnapshots()
        #expect(outbound.count == 1)
        #expect(outbound.first?.id == remoteID)
        #expect(outbound.first?.name == "Favorites (restored \(remoteID))")
        #expect(outbound.first?.scanIDs == [scanID])
    }

    @Test(arguments: [false, true])
    func existingReservedRemoteCollectionKeepsPrivateFavoriteOnReconciliation(hasSystemFolder: Bool) async throws {
        let context = try ScanRepositoryTestSupport.makeContext()
        let record = LocalScanRecord(speciesId: "fixture", scientificName: "Fixture", commonName: "Fixture")
        let collision = ScanCollection(name: "Favorites", scans: [record])
        context.insert(record)
        context.insert(collision)
        record.collections = [collision]
        if hasSystemFolder { context.insert(ScanCollection(name: "Favorites")) }
        try context.save()
        let actor = HistoricalDatabaseActor(modelContainer: context.container)
        var response = try JSONDecoder().decode(HistoricalScanResponse.self, from: Data("{\"id\":\"\(record.id)\"}".utf8))
        response.library_details = HistoricalLibraryDetails(owner_id: UUID(), field_notes: "Restored note", is_favorite: true)
        try await actor.reconcileScanPage(responses: [response])
        let remote = try JSONDecoder().decode(CloudCollectionResponse.self, from: Data("""
        {"id":"\(collision.id)","name":"fávORites","created_at":"2026-01-01T00:00:00Z","collection_scans":[]}
        """.utf8))
        try await actor.syncCollectionsDown(remoteCollections: [remote])
        let verification = ModelContext(context.container)
        let restored = try #require(verification.fetch(FetchDescriptor<LocalScanRecord>()).first)
        #expect(restored.collections?.filter { $0.name == "Favorites" }.count == 1)
        #expect(restored.collections?.contains { $0.id == collision.id } == false)
        #expect(try verification.fetchCount(FetchDescriptor<ScanCollection>()) == 2)
    }

    @Test(arguments: [false, true])
    func ordinaryLegacyFavoritesMembershipDoesNotBecomePrivateFavorite(hasCancelledNewerEvidence: Bool) async throws {
        let context = try ScanRepositoryTestSupport.makeContext()
        let record = LocalScanRecord(speciesId: "fixture", scientificName: "Fixture", commonName: "Fixture")
        let collection = ScanCollection(name: "Favorites", scans: [record])
        context.insert(record)
        context.insert(collection)
        record.collections = [collection]
        if hasCancelledNewerEvidence {
            let owner = UUID()
            try LibraryDetailsSyncService.stage(record, ownerID: owner, context: context)
            let old = try #require(context.fetch(FetchDescriptor<OfflineJobRecord>()).first)
            old.status = .complete
            old.updatedAt = Date(timeIntervalSince1970: 10)
            record.collections = []
            try LibraryDetailsSyncService.stage(record, ownerID: owner, context: context)
            let cancelled = try #require(context.fetch(FetchDescriptor<OfflineJobRecord>()).first { $0.id != old.id })
            cancelled.status = .cancelled
            cancelled.updatedAt = Date(timeIntervalSince1970: 20)
            record.collections = [collection]
        }
        try context.save()
        let remote = try JSONDecoder().decode(CloudCollectionResponse.self, from: Data("""
        {"id":"\(collection.id)","name":"Favorites","created_at":"2026-01-01T00:00:00Z","collection_scans":[{"scan_id":"\(record.id)"}]}
        """.utf8))
        try await HistoricalDatabaseActor(modelContainer: context.container).syncCollectionsDown(remoteCollections: [remote])
        let restored = try #require(ModelContext(context.container).fetch(FetchDescriptor<LocalScanRecord>()).first)
        #expect(restored.collections?.contains { $0.name == "Favorites" } == false)
        #expect(restored.collections?.map(\.id) == [collection.id])
    }

    @Test func pendingPrivateDetailsWinOverStaleRestoration() async throws {
        let context = try ScanRepositoryTestSupport.makeContext()
        let owner = UUID()
        let record = LocalScanRecord(speciesId: "fixture", scientificName: "Fixture", commonName: "Fixture", fieldNotes: "Local edit")
        record.customTags = ["local-tag"]
        let favorites = ScanCollection(name: "Favorites", scans: [record])
        context.insert(record)
        context.insert(favorites)
        record.collections = [favorites]
        try LibraryDetailsSyncService.stage(record, ownerID: owner, context: context)
        try context.save()
        var response = try JSONDecoder().decode(HistoricalScanResponse.self, from: Data("{\"id\":\"\(record.id)\",\"custom_tags\":[\"old-tag\"]}".utf8))
        response.library_details = HistoricalLibraryDetails(owner_id: owner, field_notes: nil, is_favorite: false)
        try await HistoricalDatabaseActor(modelContainer: context.container).reconcileScanPage(responses: [response])
        let verification = ModelContext(context.container)
        let restored = try #require(verification.fetch(FetchDescriptor<LocalScanRecord>()).first)
        #expect(restored.fieldNotes == "Local edit")
        #expect(restored.customTags == ["local-tag"])
        #expect(restored.collections?.contains { $0.name == "Favorites" } == true)
        #expect(try verification.fetch(FetchDescriptor<OfflineJobRecord>()).first?.status == .pending)
    }

    @Test func cancelledCollectionReconciliationPreservesLocalRows() async throws {
        let context = try ScanRepositoryTestSupport.makeContext()
        let retainedCollection = ScanCollection(name: "Retained Collection")
        context.insert(retainedCollection)
        try context.save()
        let retainedId = retainedCollection.id

        let actor = HistoricalDatabaseActor(
            modelContainer: context.container
        )
        let task = Task {
            withUnsafeCurrentTask { $0?.cancel() }
            try await actor.syncCollectionsDown(remoteCollections: [])
        }

        await #expect(throws: CancellationError.self) {
            try await task.value
        }

        let verificationContext = ModelContext(context.container)
        let collections = try verificationContext.fetch(
            FetchDescriptor<ScanCollection>()
        )
        #expect(collections.map(\.id) == [retainedId])
    }

}

// MARK: - Private captures

extension ScanRepositoryTests {
    @Test(arguments: [false, true])
    func privateCaptureShowsItsOwnMediaAfterSigningInAgain(filesStayedOnThePhone: Bool) async throws {
        let capture = try PrivateCaptureFixture(), container = try ScanRepositoryTestSupport.makeContext().container
        defer { try? FileManager.default.removeItem(at: capture.documents) }
        try capture.saveRow(in: container)
        if filesStayedOnThePhone {
            for file in capture.files { try file.bytes.write(to: capture.documents.appendingPathComponent(file.name)) }
        }
        var changes = 0
        let restorer = LibraryMediaRestorer(loader: capture.loader(), documents: capture.documents)
        await restorer.restore(accountID: capture.owner, in: container) { changes += 1 }.value
        let shown: [SerializedMediaItem] = [.image(.documents(capture.files[0].name)), .audio(.documents(capture.files[1].name)),
            .description(ObservationContext(freeText: PrivateCaptureFixture.note))]
        #expect(try capture.media(in: container) == shown)
        for file in capture.files {
            #expect(try Data(contentsOf: capture.documents.appendingPathComponent(file.name)) == file.bytes)
        }
        #expect(capture.resolved == (filesStayedOnThePhone ? 0 : 2))
        #expect(changes == 2)

        // The next sync still finds a row without media. It must not undo this.
        let row = try JSONDecoder().decode(HistoricalScanResponse.self, from: Data("""
        {"id":"\(capture.scanID)","image_storage_urls":[],"video_storage_urls":[],"audio_storage_urls":[],
         "user_observation_context":{"free_text":"\(PrivateCaptureFixture.note)"}}
        """.utf8))
        try await HistoricalDatabaseActor(modelContainer: container).reconcileScanPage(responses: [row])
        #expect(try capture.media(in: container) == shown)
        await restorer.restore(accountID: capture.owner, in: container) { changes += 1 }.value
        #expect(capture.fetched == 1 && changes == 2)
    }

    @Test(arguments: ["altered", "signedOut", "deleted"])
    func privateCaptureKeepsNoMediaItCannotVerifyOrShow(_ problem: String) async throws {
        let capture = try PrivateCaptureFixture(), container = try ScanRepositoryTestSupport.makeContext().container
        defer { try? FileManager.default.removeItem(at: capture.documents) }
        try capture.saveRow(in: container)
        if problem == "altered" { capture.served = Data(repeating: 9, count: capture.files[0].bytes.count) }
        capture.onResolve = { count in
            if problem == "signedOut" { capture.signedIn = false }
            if problem == "deleted", count == 2 {
                let context = ModelContext(container)
                try context.delete(model: LocalScanRecord.self); try context.save()
            }
        }
        var changes = 0
        await LibraryMediaRestorer(loader: capture.loader(), documents: capture.documents)
            .restore(accountID: capture.owner, in: container) { changes += 1 }.value
        #expect(try FileManager.default.contentsOfDirectory(atPath: capture.documents.path).isEmpty)
        if problem == "deleted" {
            #expect(try ModelContext(container).fetchCount(FetchDescriptor<LocalScanRecord>()) == 0)
        } else {
            #expect(try capture.media(in: container) == [.description(ObservationContext(freeText: PrivateCaptureFixture.note))])
            #expect(changes == 0)
        }
    }

    @Test func mediaRestoreSkipsScansWithoutOriginalsAndStopsWhenTheServerIsUnreachable() async throws {
        let capture = try PrivateCaptureFixture(), container = try ScanRepositoryTestSupport.makeContext().container
        defer { try? FileManager.default.removeItem(at: capture.documents) }
        let context = ModelContext(container)
        for _ in 0..<5 {
            context.insert(LocalScanRecord(id: UUID().uuidString.lowercased(), speciesId: "fixture", scientificName: "Fixture", commonName: "Fixture"))
        }
        try context.save()
        let restorer = LibraryMediaRestorer(loader: capture.loader(), documents: capture.documents)
        capture.fetchError = URLError(.notConnectedToInternet)
        await restorer.restore(accountID: capture.owner, in: container) {}.value
        #expect(capture.fetched == 3)
        await restorer.restore(accountID: capture.owner, in: container) {}.value
        #expect(Set(capture.requested).count == 5)
        capture.fetched = 0; capture.fetchError = PostgrestError(code: "P0002", message: "analysis_history_not_found")
        await restorer.restore(accountID: capture.owner, in: container) {}.value
        #expect(capture.fetched == 5)
        await restorer.restore(accountID: capture.owner, in: container) {}.value
        #expect(capture.fetched == 5)
    }
}

/// One photo, one recording and a note, saved online as private evidence. The
/// scan row restored from the server lists the note only.
@MainActor
private final class PrivateCaptureFixture {
    struct File { let mediaID: UUID, type: String, name: String, bytes: Data }
    static let note = "Found under a log"

    let owner = UUID(), scan = UUID(), analysis = UUID()
    let documents: URL
    let files: [File]
    var scanID: String { scan.uuidString.lowercased() }
    var signedIn = true, fetched = 0, resolved = 0, requested: [String] = []
    var fetchError: (any Error)?
    var served: Data?
    var onResolve: (Int) throws -> Void = { _ in }
    private let page: Data

    init() throws {
        documents = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        try FileManager.default.createDirectory(at: documents, withIntermediateDirectories: true)
        let scanID = scan.uuidString.lowercased(), generation = UUID().uuidString.lowercased()
        func file(_ type: String, _ suffix: String, _ bytes: Data) -> File {
            let id = UUID()
            return File(mediaID: id, type: type, name: "\(scanID)_\(id.uuidString.lowercased())_capture.\(suffix)", bytes: bytes)
        }
        files = [file("image/jpeg", "jpg", Data(repeating: 1, count: 80)), file("audio/wav", "wav", Data(repeating: 2, count: 90))]
        var fields = ["merian.initial-evidence", "1", scanID, generation, "8", "3"]
        func artifact(_ id: UUID, _ type: String, _ bytes: Data) -> [String: Any] {
            let sha = SharedMediaAcquisitionEncoding.digest(bytes)
            fields += [id.uuidString.lowercased(), type, String(bytes.count), sha]
            return ["media_id": id.uuidString.lowercased(), "content_type": type, "byte_count": bytes.count, "sha256": sha]
        }
        fields.append("image")
        let original = artifact(UUID(), "image/heic", Data(repeating: 3, count: 120))
        let photo = artifact(files[0].mediaID, files[0].type, files[0].bytes)
        fields += ["prepared_image_top_left_v1", "0", "audio"]
        let recording = artifact(files[1].mediaID, files[1].type, files[1].bytes)
        let prepared = artifact(UUID(), "audio/wav", Data(repeating: 4, count: 60))
        fields += ["description", Self.note]
        let digest = SharedMediaAcquisitionEncoding.digest(Data(fields.map { "\($0.utf8.count):\($0)," }.joined().utf8))

        let text = try DatabaseActorTestSupport.loadRepositorySource(at:
            "services/supabase/functions/_shared/analysisHistory/fixtures/page-v8-originals.json")
        var page = try #require(JSONSerialization.jsonObject(with: Data(text.utf8)) as? [String: Any])
        let sample = try #require((page["items"] as? [[String: Any]])?.first?["snapshot"] as? String)
        var snapshot = try #require(JSONSerialization.jsonObject(with: Data(sample.utf8)) as? [String: Any])
        var result = try #require(snapshot["result"] as? [String: Any]); result["scan_id"] = scanID
        snapshot["observation_id"] = scanID; snapshot["analysis_id"] = analysis.uuidString.lowercased()
        snapshot["result"] = result; snapshot["request_digest"] = digest
        snapshot["initial_evidence"] = ["schema_version": 1, "owner_id": owner.uuidString.lowercased(), "scan_id": scanID,
            "generation": generation, "evidence_digest": digest]
        snapshot["evidence_manifest"] = ["schema_version": 8, "items": [
            ["kind": "image", "source": original, "prepared": photo, "coordinate_basis": "prepared_image_top_left_v1", "focus_region": NSNull()],
            ["kind": "audio", "source": recording, "prepared": prepared], ["kind": "description", "text": Self.note]
        ] as [[String: Any]]]
        page["owner_id"] = owner.uuidString.lowercased(); page["observation_id"] = scanID
        page["items"] = [["ordinal": 1, "snapshot": try #require(String(
            bytes: JSONSerialization.data(withJSONObject: snapshot, options: [.sortedKeys]), encoding: .utf8))]]
        self.page = try JSONSerialization.data(withJSONObject: page)
    }

    func loader() -> ObservationHistoryMediaLoader {
        let bytes = Dictionary(uniqueKeysWithValues: files.map { ($0.mediaID.uuidString.lowercased(), $0) }), served = served
        return ObservationHistoryMediaLoader(account: ObservationHistoryCloudClient(
            begin: { [self] account in
                guard signedIn else { throw ObservationHistoryError.accountChanged }
                return AccountBoundWorkLease(id: UUID(), session: AuthTransitionSession(userID: account, isAnonymous: false))
            }, isCurrent: { [self] _ in signedIn }, finish: { _ in },
            fetch: { [self] request in
                fetched += 1; requested.append(request.observation_id)
                if let fetchError { throw fetchError }
                return page
            }), resolve: { [self] request in
                resolved += 1
                try onResolve(resolved)
                let file = try #require(bytes[request.media_id])
                return try JSONDecoder().decode(ObservationHistoryMediaTicket.self, from: JSONSerialization.data(withJSONObject: [
                    "schema_version": 1, "owner_id": owner.uuidString.lowercased(), "observation_id": request.observation_id,
                    "analysis_id": request.analysis_id, "media_id": request.media_id, "content_type": file.type,
                    "byte_count": file.bytes.count, "sha256": SharedMediaAcquisitionEncoding.digest(file.bytes),
                    "url": "https://00000000000000000000000000000000.r2.cloudflarestorage.com/synthetic",
                    "expires_at_ms": Int64(Date().addingTimeInterval(25).timeIntervalSince1970 * 1000)
                ]))
            }, download: { ticket in
                if let served { return served }
                return try #require(bytes[ticket.media_id]).bytes
            })
    }

    func saveRow(in container: ModelContainer) throws {
        let context = ModelContext(container)
        let record = LocalScanRecord(id: scanID, speciesId: "fixture", scientificName: "Fixture", commonName: "Fixture")
        record.replaceCapturedMedia(with: [.description(ObservationContext(freeText: Self.note))])
        context.insert(record); try context.save()
    }

    func media(in container: ModelContainer) throws -> [SerializedMediaItem] {
        try #require(ModelContext(container).fetch(FetchDescriptor<LocalScanRecord>()).first).capturedMediaSnapshot.items
    }
}

/// Records which thread saved one container's library.
private final class SaveThreads: @unchecked Sendable {
    enum Place { case main, background }
    private let lock = NSLock()
    private var places: [Place] = []
    private var token: (any NSObjectProtocol)?

    init(_ container: ModelContainer) {
        token = NotificationCenter.default.addObserver(forName: ModelContext.didSave, object: nil, queue: nil) { [weak self] note in
            guard (note.object as? ModelContext)?.container === container, let self else { return }
            lock.withLock { self.places.append(Thread.isMainThread ? .main : .background) }
        }
    }

    deinit { token.map(NotificationCenter.default.removeObserver) }

    func take() -> [Place] {
        lock.withLock {
            defer { places = [] }
            return places
        }
    }
}
