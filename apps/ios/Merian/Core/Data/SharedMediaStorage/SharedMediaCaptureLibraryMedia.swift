import Foundation
import SwiftData

/// Ordinary library copies of the person's own media. The private originals
/// are released once History holds them, so the finished scan needs files of
/// its own to show. A copy is presentation only: failing to make one never
/// blocks a result, and nothing here changes custody of an original.
@MainActor
enum SharedMediaCaptureLibraryMedia {
    typealias Artifact = CaptureInitialEvidencePlan.Artifact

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
            var items: [SerializedMediaItem] = []
            for node in try saved.submission.plan().items {
                switch node {
                case .image(_, let prepared, _, _): items.append(.image(try await copy(prepared)))
                case .audio(let audio): items.append(.audio(try await copy(audio.source)))
                case .description(let text): items.append(.description(ObservationContext(freeText: text)))
                case .video(let video):
                    let playback = try await copy(video.playback)
                    var thumbnail: StoredMediaReference?, audio: StoredMediaReference?
                    if let frame = video.frames.first { thumbnail = try await copy(frame) }
                    if let companion = video.audio { audio = try await copy(companion.source) }
                    items.append(.video(.init(video: playback, thumbnail: thumbnail, audio: audio)))
                }
            }
            return items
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
                     "image/heif": "heif", "audio/wav": "wav", "video/mp4": "mp4"]
        guard let type = types[artifact.contentType] else { throw SharedMediaStorageFailure.conflict }
        return "\(scanID.uuidString.lowercased())_\(artifact.mediaID.uuidString.lowercased())_capture.\(type)"
    }

    private static func recordWithoutMedia(_ scanID: UUID, context: ModelContext) throws -> LocalScanRecord? {
        let key = scanID.uuidString.lowercased()
        var query = FetchDescriptor<LocalScanRecord>(predicate: #Predicate { $0.id == key })
        query.fetchLimit = 1
        guard let record = try context.fetch(query).first, record.capturedMediaSnapshot.items.isEmpty else { return nil }
        return record
    }

    private nonisolated static func write(_ bytes: Data, to url: URL) async throws {
        try bytes.write(to: url, options: .atomic)
    }
}
