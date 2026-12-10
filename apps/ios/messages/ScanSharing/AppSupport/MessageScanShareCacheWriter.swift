import Foundation
import SwiftData
import UIKit

@MainActor
enum MessageScanShareCacheWriter {
    struct Source: Sendable {
        let id: String
        let commonName: String
        let scientificName: String
        let timestamp: Date
        let locationName: String?
        let confidenceScore: Double?
        let publicExplorePostId: String?
        let fieldNotes: String?
        let imageURL: URL?
    }

    private static var refreshRevision: UInt64 = 0

    static func refresh(
        records: [LocalScanRecord],
        defaultGeoprivacy: String,
        fileManager: FileManager = .default
    ) async {
        guard !Task.isCancelled, let rootURL = MessageScanShareCacheStore.appGroupRootURL(fileManager: fileManager) else {
            return
        }

        // Issue the revision on the main actor before the renderer can suspend.
        refreshRevision += 1
        let revision = refreshRevision
        let sources = records
            .filter(\.isBiological)
            .sorted { $0.timestamp > $1.timestamp }
            .prefix(MessageScanShareCacheConstants.maxRecordCount)
            .map { source(from: $0, defaultGeoprivacy: defaultGeoprivacy, fileManager: fileManager) }

        await MessageScanShareCacheRenderActor.shared.writeCache(
            sources: Array(sources),
            revision: revision,
            rootURL: rootURL,
            fileManager: fileManager
        )
    }

    private static func source(
        from record: LocalScanRecord,
        defaultGeoprivacy: String,
        fileManager: FileManager
    ) -> Source {
        Source(
            id: record.id,
            commonName: record.commonName,
            scientificName: record.scientificName,
            timestamp: record.timestamp,
            locationName: visibleLocationName(record.locationName, defaultGeoprivacy: defaultGeoprivacy),
            confidenceScore: record.confidenceScore,
            publicExplorePostId: ExploreShareStateStore.sharedPostId(for: record.id),
            fieldNotes: trimmedNonEmpty(record.fieldNotes),
            imageURL: firstImageURL(for: record, fileManager: fileManager)
        )
    }

    private static func visibleLocationName(
        _ locationName: String?,
        defaultGeoprivacy: String
    ) -> String? {
        guard let trimmed = trimmedNonEmpty(locationName) else { return nil }

        switch defaultGeoprivacy {
        case "private":
            return nil
        case "obscured":
            return ExploreLocationPrivacy.displayLabel(from: trimmed)
        default:
            return trimmed
        }
    }

    private static func firstImageURL(
        for record: LocalScanRecord,
        fileManager: FileManager
    ) -> URL? {
        for reference in record.capturedMediaSnapshot.imageReferences {
            if let url = imageURL(from: reference, fileManager: fileManager) {
                return url
            }
        }

        if let coverImagePath = trimmedNonEmpty(record.coverImagePath) {
            return imageURL(
                from: StoredMediaReference(legacyPath: coverImagePath),
                fileManager: fileManager
            )
        }

        return nil
    }

    private static func imageURL(
        from reference: StoredMediaReference,
        fileManager: FileManager
    ) -> URL? {
        guard let url = reference.resolvedURL else {
            return nil
        }

        if reference.isRemote {
            let scheme = url.scheme?.lowercased()
            return scheme == "http" || scheme == "https" ? url : nil
        }

        return fileManager.fileExists(atPath: url.path) ? url : nil
    }

    private static func trimmedNonEmpty(_ value: String?) -> String? {
        let trimmed = value?.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed?.isEmpty == false ? trimmed : nil
    }
}

actor MessageScanShareCacheRenderActor {
    static let shared = MessageScanShareCacheRenderActor()
    typealias Download = @Sendable (URL, FileManager) async -> URL?
    private var latestRevision: UInt64 = 0
    private var stagingFile: FileHandle?
    private let download: Download

    init(download: @escaping Download = { url, fileManager in
        await MessageScanShareCacheRenderActor.downloadRemoteImage(from: url, fileManager: fileManager)
    }) {
        self.download = download
    }

    func writeCache(
        sources: [MessageScanShareCacheWriter.Source],
        revision: UInt64,
        rootURL: URL,
        fileManager: FileManager
    ) async {
        guard revision > latestRevision else { return }
        latestRevision = revision
        // Superseded downloads may stay suspended. Their staged bytes can be released now.
        stagingFile = nil
        defer { if latestRevision == revision { stagingFile = nil } }
        do {
            try fileManager.createDirectory(
                at: MessageScanShareCacheStore.thumbnailDirectoryURL(rootURL: rootURL),
                withIntermediateDirectories: true
            )
            try fileManager.createDirectory(
                at: MessageScanShareCacheStore.attachmentDirectoryURL(rootURL: rootURL),
                withIntermediateDirectories: true
            )

            var images: [(thumbnail: PreparedImage?, attachment: PreparedImage?)] = []
            for source in sources {
                let pair = await renderImages(for: source, revision: revision, rootURL: rootURL, fileManager: fileManager)
                guard revision == latestRevision else { return }
                images.append(pair)
            }

            // No actor suspension between publishing the images, snapshot and prune.
            let previous = MessageScanShareCacheStore.loadSnapshot(fileManager: fileManager, rootURL: rootURL)
            let published = Dictionary((previous?.records ?? []).map { ($0.id, $0) }, uniquingKeysWith: { first, _ in first })
            let records = zip(sources, images).map { source, pair in
                let prior = published[source.id]
                return MessageScanShareCacheRecord(
                    id: source.id, commonName: source.commonName, scientificName: source.scientificName,
                    timestamp: source.timestamp, locationName: source.locationName, confidenceScore: source.confidenceScore,
                    thumbnailFilename: publish(pair.thumbnail, previous: prior?.thumbnailFilename, fileManager: fileManager),
                    attachmentFilename: publish(pair.attachment, previous: prior?.attachmentFilename, fileManager: fileManager),
                    publicExplorePostId: source.publicExplorePostId, fieldNotes: source.fieldNotes
                )
            }

            let snapshot = MessageScanShareCacheSnapshot(generatedAt: Date(), records: records)
            try MessageScanShareCacheStore.writeSnapshot(
                snapshot,
                fileManager: fileManager,
                rootURL: rootURL
            )
            MessageScanShareCacheStore.removeImagesNotReferenced(
                by: snapshot,
                fileManager: fileManager,
                rootURL: rootURL
            )
        } catch {
            MerianLog.general.error("Failed to write Messages scan share cache: \(error.localizedDescription, privacy: .private)")
        }
    }

    private struct PreparedImage {
        let destination: URL
        enum Content {
            case existing, staged(Range<UInt64>), stagingFailed
        }
        var content: Content = .existing
    }

    // Keep at most one downloaded original and one encoded JPEG in memory at a
    // time. The anonymous file is released even if the app dies during a download.
    private func stage(_ data: Data, for destination: URL, fileManager: FileManager) throws -> PreparedImage {
        if stagingFile == nil {
            let temporary = fileManager.temporaryDirectory.appendingPathComponent(UUID().uuidString)
            try Data().write(to: temporary, options: .withoutOverwriting)
            do {
                let opened = try FileHandle(forUpdating: temporary)
                try fileManager.removeItem(at: temporary)
                stagingFile = opened
            } catch {
                try? fileManager.removeItem(at: temporary)
                throw error
            }
        }
        guard let file = stagingFile else { throw CocoaError(.fileWriteUnknown) }
        let offset = try file.offset()
        try file.write(contentsOf: data)
        return PreparedImage(destination: destination, content: .staged(offset..<(offset + UInt64(data.count))))
    }

    private func publish(_ image: PreparedImage?, previous: String?, fileManager: FileManager) -> String? {
        guard let image else { return nil }
        let filename = image.destination.lastPathComponent
        switch image.content {
        case .existing:
            return filename
        case .staged(let range):
            do {
                guard let file = stagingFile else { throw CocoaError(.fileReadUnknown) }
                try file.seek(toOffset: range.lowerBound)
                guard let data = try file.read(upToCount: range.count), data.count == range.count else {
                    throw CocoaError(.fileReadCorruptFile)
                }
                try data.write(to: image.destination, options: .atomic)
                return filename
            } catch {
                MerianLog.general.error("Failed to publish Messages share image: \(error.localizedDescription, privacy: .private)")
            }
        case .stagingFailed:
            break
        }
        // Preserve a published same-scan attachment if staging or replacement
        // failed. The newest record still supplies the current privacy projection.
        guard previous == filename, fileManager.fileExists(atPath: image.destination.path) else { return nil }
        return previous
    }

    private func renderImages(
        for source: MessageScanShareCacheWriter.Source,
        revision: UInt64,
        rootURL: URL,
        fileManager: FileManager
    ) async -> (thumbnail: PreparedImage?, attachment: PreparedImage?) {
        guard revision == latestRevision, let imageURL = source.imageURL else {
            return (nil, nil)
        }

        let safeID = safeFilenameComponent(source.id)
        let thumbnailFilename = "thumb-square-v2-\(safeID).jpg"
        let attachmentFilename = "attachment-square-v2-\(safeID).jpg"

        let thumbnailURL = MessageScanShareCacheStore.thumbnailDirectoryURL(rootURL: rootURL)
            .appendingPathComponent(thumbnailFilename)
        let attachmentURL = MessageScanShareCacheStore.attachmentDirectoryURL(rootURL: rootURL)
            .appendingPathComponent(attachmentFilename)

        if !imageURL.isFileURL,
           fileManager.fileExists(atPath: thumbnailURL.path),
           fileManager.fileExists(atPath: attachmentURL.path) {
            return (PreparedImage(destination: thumbnailURL), PreparedImage(destination: attachmentURL))
        }

        let temporaryDownloadURL: URL?
        if imageURL.isFileURL {
            temporaryDownloadURL = nil
        } else {
            temporaryDownloadURL = await download(imageURL, fileManager)
        }

        defer {
            if let temporaryDownloadURL {
                try? fileManager.removeItem(at: temporaryDownloadURL)
            }
        }

        guard revision == latestRevision,
              let renderSourceURL = temporaryDownloadURL ?? (imageURL.isFileURL ? imageURL : nil) else {
            return (nil, nil)
        }

        let thumbnail = prepareJPEG(
            sourceURL: renderSourceURL,
            originalSourceURL: imageURL,
            destinationURL: thumbnailURL,
            maxDimension: CGFloat(MessageScanShareCacheConstants.thumbnailMaxDimension),
            fileManager: fileManager
        )
        let attachment = prepareJPEG(
            sourceURL: renderSourceURL,
            originalSourceURL: imageURL,
            destinationURL: attachmentURL,
            maxDimension: CGFloat(MessageScanShareCacheConstants.attachmentMaxDimension),
            fileManager: fileManager
        )

        return (thumbnail, attachment)
    }

    private func prepareJPEG(
        sourceURL: URL,
        originalSourceURL: URL,
        destinationURL: URL,
        maxDimension: CGFloat,
        fileManager: FileManager
    ) -> PreparedImage? {
        if originalSourceURL.isFileURL,
           fileManager.fileExists(atPath: destinationURL.path),
           let sourceAttributes = try? fileManager.attributesOfItem(atPath: sourceURL.path),
           let destinationAttributes = try? fileManager.attributesOfItem(atPath: destinationURL.path),
           let sourceModifiedAt = sourceAttributes[.modificationDate] as? Date,
           let destinationModifiedAt = destinationAttributes[.modificationDate] as? Date,
           destinationModifiedAt >= sourceModifiedAt {
            return PreparedImage(destination: destinationURL)
        }

        guard let cgImage = ImageDownsampler.downsample(url: sourceURL, maxSize: maxDimension),
              let squareImage = centerSquareCroppedImage(cgImage),
              let data = UIImage(cgImage: squareImage).jpegData(
                compressionQuality: MessageScanShareCacheConstants.imageCompressionQuality
              ) else {
            return nil
        }

        do {
            return try stage(data, for: destinationURL, fileManager: fileManager)
        } catch {
            MerianLog.general.error("Failed to write Messages share image: \(error.localizedDescription, privacy: .private)")
            return PreparedImage(destination: destinationURL, content: .stagingFailed)
        }
    }

    private func centerSquareCroppedImage(_ image: CGImage) -> CGImage? {
        let side = min(image.width, image.height)
        guard side > 0 else {
            return nil
        }

        let cropRect = CGRect(
            x: CGFloat((image.width - side) / 2),
            y: CGFloat((image.height - side) / 2),
            width: CGFloat(side),
            height: CGFloat(side)
        )
        return image.cropping(to: cropRect) ?? image
    }

    static func downloadRemoteImage(from url: URL, fileManager: FileManager) async -> URL? {
        do {
            let (temporaryURL, response) = try await URLSession.shared.download(from: url)
            guard let httpResponse = response as? HTTPURLResponse,
                  (200..<300).contains(httpResponse.statusCode) else {
                try? fileManager.removeItem(at: temporaryURL)
                return nil
            }

            let destinationURL = fileManager.temporaryDirectory
                .appendingPathComponent("merian-message-cache-\(UUID().uuidString)")
                .appendingPathExtension(url.pathExtension.isEmpty ? "img" : url.pathExtension)
            try fileManager.moveItem(at: temporaryURL, to: destinationURL)
            return destinationURL
        } catch {
            MerianLog.general.error("Failed to download Messages share image: \(error.localizedDescription, privacy: .private)")
            return nil
        }
    }

    private func safeFilenameComponent(_ rawValue: String) -> String {
        let joined = rawValue
            .components(separatedBy: CharacterSet.alphanumerics.inverted)
            .filter { !$0.isEmpty }
            .joined(separator: "-")

        return joined.isEmpty ? UUID().uuidString : joined
    }
}
