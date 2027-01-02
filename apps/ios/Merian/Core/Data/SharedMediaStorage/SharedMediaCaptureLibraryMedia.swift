import Foundation
import SwiftData

/// Ordinary library copies of the person's own media. The private originals
/// are released once History holds them, so the finished scan needs files of
/// its own to show. A copy is presentation only: failing to make one never
/// blocks a result, and nothing here changes custody of an original.
@MainActor
enum SharedMediaCaptureLibraryMedia {
    typealias Artifact = CaptureInitialEvidencePlan.Artifact

    /// What the library shows of one captured item. The capture on this phone and
    /// the History record of it pick the same files under the same names.
    enum Piece {
        case image(Artifact), audio(Artifact), description(String)
        case video(playback: Artifact, thumbnail: Artifact?, audio: Artifact?)

        init(_ node: CaptureInitialEvidencePlan.Node) {
            switch node {
            case .image(_, let prepared, _, _): self = .image(prepared)
            case .audio(let audio): self = .audio(audio.source)
            case .description(let text): self = .description(text)
            case .video(let video):
                self = .video(playback: video.playback, thumbnail: video.frames.first, audio: video.audio?.source)
            }
        }

        init(_ node: ObservationInitialEvidence.Node) {
            switch node {
            case .image(_, let prepared, _): self = .image(prepared)
            case .audio(let audio): self = .audio(audio.source)
            case .description(let text): self = .description(text)
            case .video(let video):
                self = .video(playback: video.playback, thumbnail: video.frames.first, audio: video.audio?.source)
            }
        }
    }

    static func items(_ pieces: [Piece], copy: @MainActor (Artifact) async throws -> StoredMediaReference) async throws
        -> [SerializedMediaItem] {
        var items: [SerializedMediaItem] = []
        for piece in pieces {
            switch piece {
            case .image(let photo): items.append(.image(try await copy(photo)))
            case .audio(let sound): items.append(.audio(try await copy(sound)))
            case .description(let text): items.append(.description(ObservationContext(freeText: text)))
            case .video(let playback, let frame, let companion):
                let video = try await copy(playback)
                var thumbnail: StoredMediaReference?, audio: StoredMediaReference?
                if let frame { thumbnail = try await copy(frame) }
                if let companion { audio = try await copy(companion) }
                items.append(.video(.init(video: video, thumbnail: thumbnail, audio: audio)))
            }
        }
        return items
    }

    /// All or nothing. An incomplete set returns empty and is retried before
    /// the originals are released.
    static func copies(scanID: UUID, generation: UUID, container: ModelContainer,
                       authority: SharedMediaNativeAppOperationAuthority,
                       files: SharedMediaCaptureArtifactFiles) async -> [SerializedMediaItem] {
        do {
            let context = ModelContext(container); context.autosaveEnabled = false
            let saved = try SharedMediaCaptureCompletedCustody.read(scanID: scanID, generation: generation,
                ownerID: authority.profile.ownerID, context: context)
            guard saved.release == nil else { return [] }
            func copy(_ artifact: Artifact) async throws -> StoredMediaReference {
                let name = try fileName(artifact, scanID: scanID), url = URL.documentsDirectory.appendingPathComponent(name)
                let size = try? url.resourceValues(forKeys: [.fileSizeKey]).fileSize
                if size != artifact.byteCount {
                    guard let held = saved.artifacts.first(where: { $0.request.mediaID == artifact.mediaID }) else {
                        throw SharedMediaStorageFailure.conflict
                    }
                    let bytes = try await files.readReady(held, container: container, authority: authority)
                    try await write(bytes, to: url)
                }
                return .documents(name)
            }
            return try await items(saved.submission.plan().items.map { Piece($0) }, copy: copy)
        } catch {
            MerianLog.data.error("Library media was not copied: \(error, privacy: .private)")
            return []
        }
    }

    /// Gives a finished scan saved without media its copies while the private
    /// originals still exist. A record that already shows media is left alone.
    static func backfill(scanID: UUID, generation: UUID, container: ModelContainer,
                         authority: SharedMediaNativeAppOperationAuthority, files: SharedMediaCaptureArtifactFiles) async {
        do {
            guard try recordWithoutMedia(scanID, context: ModelContext(container)) != nil else { return }
            let items = await copies(scanID: scanID, generation: generation, container: container, authority: authority, files: files)
            guard !items.isEmpty else { return }
            try ConfirmedSpeciesReviewPersistence.transaction {
                let context = ModelContext(container); context.autosaveEnabled = false
                guard let record = try recordWithoutMedia(scanID, context: context) else { return }
                record.replaceCapturedMedia(with: items)
                files.forgetAudit()
                try context.save()
            }
        } catch {
            MerianLog.data.error("Library media was not restored: \(error, privacy: .private)")
        }
    }

    /// Copies left by an attempt whose result was never saved.
    static func discard(_ submission: SharedMediaCaptureSubmission) {
        remove(((try? submission.plan().uploads) ?? []).compactMap { try? fileName($0.artifact, scanID: submission.scanID) })
    }

    static func remove(_ names: [String]) {
        for name in names { try? FileManager.default.removeItem(at: URL.documentsDirectory.appendingPathComponent(name)) }
    }

    /// A flat app-made name that starts with its scan. Nothing else may be
    /// removed on the word of a saved note.
    static func isCopy(_ name: String, scanID: String) -> Bool {
        name.hasPrefix(scanID + "_") && !name.contains("/") && FileIOActor.isSavedMediaName(name)
    }

    static func fileName(_ artifact: Artifact, scanID: UUID) throws -> String {
        let types = ["image/jpeg": "jpg", "image/png": "png", "image/webp": "webp", "image/heic": "heic",
                     "image/heif": "heif", "audio/wav": "wav", "audio/mp4": "m4a", "video/mp4": "mp4"]
        guard let type = types[artifact.contentType] else { throw SharedMediaStorageFailure.conflict }
        return "\(scanID.uuidString.lowercased())_\(artifact.mediaID.uuidString.lowercased())_capture.\(type)"
    }

    private static func recordWithoutMedia(_ scanID: UUID, context: ModelContext) throws -> LocalScanRecord? {
        try record(scanID, context: context).flatMap { lacksMedia($0) ? $0 : nil }
    }

    fileprivate static func record(_ scanID: UUID, context: ModelContext) throws -> LocalScanRecord? {
        let key = scanID.uuidString.lowercased()
        var query = FetchDescriptor<LocalScanRecord>(predicate: #Predicate { $0.id == key })
        query.fetchLimit = 1
        return try context.fetch(query).first
    }

    /// The person's own words are not media: such a scan still shows a stand-in.
    fileprivate nonisolated static func lacksMedia(_ record: LocalScanRecord) -> Bool {
        let media = record.capturedMediaSnapshot.summary
        return !media.hasImage && !media.hasVideo && !media.hasAudio
    }

    fileprivate nonisolated static func write(_ bytes: Data, to url: URL) async throws {
        try bytes.write(to: url, options: .atomic)
    }
}

/// Brings the library copies back where they are missing, as after signing in
/// again or on a new phone. The server keeps a private capture's media out of
/// its scan row, so the scan's History record names the originals. Files still
/// on this phone are used first; the rest are downloaded and verified.
@MainActor
final class LibraryMediaRestorer {
    private typealias Library = SharedMediaCaptureLibraryMedia
    private struct Pass { let id: UUID, accountID: UUID, task: Task<Void, Never> }
    /// Failures in a row that end a pass. The next library sync starts another.
    private static let failureLimit = 3

    private let loader: ObservationHistoryMediaLoader
    private let documents: URL
    private var pass: Pass?
    /// Scans the server holds no private originals for, so a later pass skips them.
    private var withoutOriginals: Set<String> = []
    /// Scans that failed wait behind the others, so they cannot hold up a pass.
    private var failed: Set<String> = []

    init(loader: ObservationHistoryMediaLoader? = nil, documents: URL = .documentsDirectory) {
        self.loader = loader ?? ObservationHistoryMediaLoader()
        self.documents = documents
    }

    /// Starts one quiet pass, newest scan first. A pass already running for the
    /// account continues; one for another account ends.
    @discardableResult
    func restore(accountID: UUID, in container: ModelContainer, changed: @escaping @MainActor () -> Void) -> Task<Void, Never> {
        if let pass, pass.accountID == accountID { return pass.task }
        pass?.task.cancel()
        let id = UUID()
        let task = Task(priority: .utility) {
            await run(accountID: accountID, container: container, changed: changed)
            if pass?.id == id { pass = nil }
        }
        pass = Pass(id: id, accountID: accountID, task: task)
        return task
    }

    private func run(accountID: UUID, container: ModelContainer, changed: @MainActor () -> Void) async {
        let scans = (try? await Self.scansWithoutMedia(in: container)) ?? []
        var restored = 0, failures = 0
        for scan in scans.filter({ !failed.contains($0) }) + scans.filter(failed.contains) where !withoutOriginals.contains(scan) {
            guard failures < Self.failureLimit, !Task.isCancelled else { break }
            do {
                guard let scanID = UUID(uuidString: scan), scan == scanID.uuidString.lowercased(),
                      let source = try await originals(of: scanID, accountID: accountID) else {
                    withoutOriginals.insert(scan)
                    continue
                }
                try await restore(scanID, from: source, accountID: accountID, container: container)
                failures = 0
                restored += 1
                // Show the first photo at once, then refresh the library in steps.
                if restored % 5 == 1 { changed() }
            } catch ObservationHistoryError.accountChanged {
                break
            } catch {
                failures += 1
                failed.insert(scan)
            }
        }
        if restored > 0 { changed() }
        if restored + failures > 0 {
            MerianLog.data.info("Library media restored: \(restored, privacy: .public), stopped on \(failures, privacy: .public) failures.")
        }
    }

    /// The first History entry of a private capture holds its original evidence.
    private func originals(of scanID: UUID, accountID: UUID) async throws -> ObservationCompositionSource? {
        let request = ObservationHistoryPageRequest(observation_id: scanID.uuidString.lowercased(), before_ordinal: 2, limit: 1)
        let data: Data
        do {
            data = try await whileSignedIn(accountID) { try await loader.account.fetch(request) }
        } catch where ObservationHistoryCloudClient.isMissing(error) {
            return nil
        }
        guard let page = try? ObservationHistoryPage.decode(data, request: request, ownerID: accountID),
              let result = page.results.first, result.initialEvidence != nil else { return nil }
        return try ObservationCompositionSource(ownerID: accountID, observationID: scanID, result: result)
    }

    private func restore(_ scanID: UUID, from source: ObservationCompositionSource, accountID: UUID,
                         container: ModelContainer) async throws {
        var downloaded: [URL] = []
        let items = try await Library.items((source.initialEvidence?.items ?? []).map { Library.Piece($0) }) { artifact in
            let name = try Library.fileName(artifact, scanID: scanID), url = documents.appendingPathComponent(name)
            if !(await Self.holds(artifact, at: url)) {
                let bytes = try await original(artifact, source: source, accountID: accountID)
                try await whileSignedIn(accountID) { try await Library.write(bytes, to: url) }
                downloaded.append(url)
            }
            return .documents(name)
        }
        try await whileSignedIn(accountID) {
            let isSaved = try ConfirmedSpeciesReviewPersistence.transaction {
                let context = ModelContext(container); context.autosaveEnabled = false
                guard let record = try Library.record(scanID, context: context) else { return false }
                guard Library.lacksMedia(record) else { return true }
                record.replaceCapturedMedia(with: CapturedMediaSnapshot.preservingExistingNonVisualItems(
                    in: items, from: record.capturedMediaSnapshot))
                try context.save()
                return true
            }
            // The scan was deleted meanwhile, so nothing else would remove these.
            if !isSaved { downloaded.forEach { try? FileManager.default.removeItem(at: $0) } }
        }
    }

    private func original(_ artifact: SharedMediaCaptureLibraryMedia.Artifact, source: ObservationCompositionSource,
                          accountID: UUID) async throws -> Data {
        let request = ObservationHistoryMediaRequest(observation_id: source.observationID.uuidString.lowercased(),
            analysis_id: source.analysisID.uuidString.lowercased(), media_id: artifact.mediaID.uuidString.lowercased(),
            resolution_protocol: source.resolutionProtocol)
        let ticket = try await whileSignedIn(accountID) { try await loader.resolve(request) }
        try ticket.validateMedia(owner: accountID, request: request, artifact: artifact, now: loader.now(), source: source)
        // No account work is held here, so a slow download cannot delay signing out.
        let bytes = try await loader.download(ticket)
        let digest = await PrivateHistoryPhotoTransport.digest(bytes)
        guard bytes.count == artifact.byteCount, digest == artifact.sha256 else { throw ObservationHistoryError.invalidSnapshot }
        return bytes
    }

    /// Account changes wait for this work, and nothing is kept once one begins.
    private func whileSignedIn<Value>(_ accountID: UUID, _ work: @MainActor () async throws -> Value) async throws -> Value {
        guard !Task.isCancelled, let lease = try? loader.account.begin(accountID) else { throw ObservationHistoryError.accountChanged }
        defer { loader.account.finish(lease) }
        guard lease.session.userID == accountID, loader.account.isCurrent(lease) else { throw ObservationHistoryError.accountChanged }
        let value = try await work()
        guard loader.account.isCurrent(lease) else { throw ObservationHistoryError.accountChanged }
        return value
    }

    private nonisolated static func holds(_ artifact: SharedMediaCaptureLibraryMedia.Artifact, at url: URL) async -> Bool {
        guard let bytes = try? Data(contentsOf: url), bytes.count == artifact.byteCount else { return false }
        return await PrivateHistoryPhotoTransport.digest(bytes) == artifact.sha256
    }

    /// A capture in shared storage gets its copies from there instead.
    private nonisolated static func scansWithoutMedia(in container: ModelContainer) async throws -> [String] {
        let query = FetchDescriptor<LocalScanRecord>(
            predicate: #Predicate { $0.coverImagePath == nil && $0.sharedMediaConsumerID == nil },
            sortBy: [SortDescriptor(\.timestamp, order: .reverse)])
        return try ModelContext(container).fetch(query).filter { SharedMediaCaptureLibraryMedia.lacksMedia($0) }.map(\.id)
    }
}
