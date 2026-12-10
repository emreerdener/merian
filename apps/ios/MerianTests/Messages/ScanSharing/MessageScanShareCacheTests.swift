import Foundation
@testable import Merian
import UIKit
import XCTest

final class MessageScanShareCacheTests: XCTestCase {
    private var temporaryRootURL: URL!

    override func setUpWithError() throws {
        temporaryRootURL = FileManager.default.temporaryDirectory
            .appendingPathComponent("merian-message-cache-tests-\(UUID().uuidString)", isDirectory: true)
        try FileManager.default.createDirectory(at: temporaryRootURL, withIntermediateDirectories: true)
    }

    override func tearDownWithError() throws {
        if let temporaryRootURL {
            try? FileManager.default.removeItem(at: temporaryRootURL)
        }
        temporaryRootURL = nil
    }

    func testCacheSnapshotRoundTripsThroughInjectedRootURL() throws {
        let record = makeRecord(
            id: "scan-1",
            publicExplorePostId: "post-1",
            thumbnailFilename: "thumb-scan-1.jpg",
            attachmentFilename: "attachment-scan-1.jpg"
        )
        let snapshot = MessageScanShareCacheSnapshot(
            generatedAt: Date(timeIntervalSince1970: 10),
            records: [record]
        )

        try MessageScanShareCacheStore.writeSnapshot(
            snapshot,
            rootURL: temporaryRootURL
        )

        let loaded = MessageScanShareCacheStore.loadSnapshot(rootURL: temporaryRootURL)
        XCTAssertEqual(loaded, snapshot)
        XCTAssertEqual(
            MessageScanShareCacheStore.thumbnailURL(for: record, rootURL: temporaryRootURL)?.lastPathComponent,
            "thumb-scan-1.jpg"
        )
        XCTAssertEqual(
            MessageScanShareCacheStore.attachmentURL(for: record, rootURL: temporaryRootURL)?.lastPathComponent,
            "attachment-scan-1.jpg"
        )
    }

    func testDescriptionUsesShortShareCopy() {
        let record = makeRecord(fieldNotes: "Private garden note", publicExplorePostId: "post-1")

        let text = MessageScanShareTextBuilder.descriptionText(for: record)

        XCTAssertEqual(text, "Check out this Monarch Butterfly (Danaus plexippus) I discovered!")
        XCTAssertFalse(text.contains("Private garden note"))
        XCTAssertFalse(text.contains("Austin, TX"))
        XCTAssertFalse(text.contains("https://naturebook.earth/explore/post/post-1"))
    }

    func testDescriptionDoesNotIncludeFieldNotesWhenRequested() {
        let record = makeRecord(fieldNotes: "Private garden note")

        let text = MessageScanShareTextBuilder.descriptionText(
            for: record,
            includeFieldNotes: true
        )

        XCTAssertEqual(text, "Check out this Monarch Butterfly (Danaus plexippus) I discovered!")
        XCTAssertFalse(text.contains("Private garden note"))
    }

    func testCardCaptionUsesDiscoveredLabel() {
        let record = makeRecord()

        let caption = MessageScanShareTextBuilder.cardCaption(for: record)

        XCTAssertTrue(caption.contains("Discovered"))
        XCTAssertFalse(caption.contains("Seen"))
    }

    func testCacheWriterRendersLocalImagesIntoAppGroupCache() async throws {
        let imageURL = try makeJPEGFixture(size: CGSize(width: 96, height: 48))
        defer { try? FileManager.default.removeItem(at: imageURL) }

        let source = MessageScanShareCacheWriter.Source(
            id: "scan-1",
            commonName: "Monarch Butterfly",
            scientificName: "Danaus plexippus",
            timestamp: Date(timeIntervalSince1970: 1_769_436_000),
            locationName: "Austin, TX",
            confidenceScore: 0.98,
            publicExplorePostId: nil,
            fieldNotes: nil,
            imageURL: imageURL
        )

        await MessageScanShareCacheRenderActor().writeCache(
            sources: [source], revision: 1,
            rootURL: temporaryRootURL,
            fileManager: .default
        )

        let snapshot = try XCTUnwrap(MessageScanShareCacheStore.loadSnapshot(rootURL: temporaryRootURL))
        let record = try XCTUnwrap(snapshot.records.first)
        let thumbnailFilename = try XCTUnwrap(record.thumbnailFilename)
        let attachmentFilename = try XCTUnwrap(record.attachmentFilename)
        let thumbnailURL = MessageScanShareCacheStore.thumbnailDirectoryURL(rootURL: temporaryRootURL)
            .appendingPathComponent(thumbnailFilename)
        let attachmentURL = MessageScanShareCacheStore.attachmentDirectoryURL(rootURL: temporaryRootURL)
            .appendingPathComponent(attachmentFilename)

        XCTAssertTrue(FileManager.default.fileExists(atPath: thumbnailURL.path))
        XCTAssertTrue(FileManager.default.fileExists(atPath: attachmentURL.path))

        let thumbnailImage = try XCTUnwrap(UIImage(contentsOfFile: thumbnailURL.path))
        let attachmentImage = try XCTUnwrap(UIImage(contentsOfFile: attachmentURL.path))
        XCTAssertEqual(thumbnailImage.size.width, thumbnailImage.size.height)
        XCTAssertEqual(attachmentImage.size.width, attachmentImage.size.height)
    }

    func testOlderImageDownloadCannotReplacePublishedSnapshotAndAttachments() async throws {
        let root = try XCTUnwrap(temporaryRootURL)
        let delayed = try makeJPEGFixture(size: CGSize(width: 20, height: 20))
        let newer = try makeJPEGFixture(size: CGSize(width: 44, height: 44))
        let newerDownload = try makeJPEGFixture(size: CGSize(width: 44, height: 44))
        let reachedDownload = expectation(description: "Older refresh reached transport")
        let (resume, release) = AsyncStream<Void>.makeStream()
        defer { release.finish() }
        let renderer = MessageScanShareCacheRenderActor { url, _ in
            if url.lastPathComponent == "new.jpg" { return newerDownload }
            reachedDownload.fulfill()
            for await _ in resume { break }
            return delayed
        }
        let remote = try XCTUnwrap(URL(string: "https://example.invalid/fixture.jpg"))
        let freshRemote = try XCTUnwrap(URL(string: "https://example.invalid/new.jpg"))
        let olderSources = [source("first", location: "Test location", image: delayed),
                            source("paused", location: nil, image: remote)]
        let older = Task { await renderer.writeCache(sources: olderSources, revision: 1, rootURL: root, fileManager: .default) }
        await fulfillment(of: [reachedDownload], timeout: 5)
        await renderer.writeCache(sources: [source("first", location: nil, image: freshRemote), source("second", location: nil, image: newer)],
                                  revision: 2, rootURL: root, fileManager: .default)
        let published = try XCTUnwrap(MessageScanShareCacheStore.loadSnapshot(rootURL: root))
        XCTAssertEqual(published.records.map(\.id), ["first", "second"])
        XCTAssertTrue(published.records.allSatisfy { $0.locationName == nil })
        let files = try published.records.flatMap { record in
            [try XCTUnwrap(MessageScanShareCacheStore.thumbnailURL(for: record, rootURL: root)),
             try XCTUnwrap(MessageScanShareCacheStore.attachmentURL(for: record, rootURL: root))]
        }
        let expected = try files.map { try Data(contentsOf: $0) }
        XCTAssertEqual(expected[0], expected[2])
        XCTAssertEqual(expected[1], expected[3])
        release.finish()
        await older.value
        // An earlier main-actor request may also arrive at the renderer after its successor.
        await renderer.writeCache(sources: [], revision: 1, rootURL: root, fileManager: .default)
        XCTAssertEqual(MessageScanShareCacheStore.loadSnapshot(rootURL: root), published)
        XCTAssertEqual(files.map { try? Data(contentsOf: $0) }, expected.map(Optional.some))
    }

    func testPublishedImagesRemainUsableAndCancelledCurrentDownloadKeepsLatestPrivacy() async throws {
        let root = try XCTUnwrap(temporaryRootURL)
        let legacy = makeRecord(id: "legacy", thumbnailFilename: "thumb-square-v2-legacy.jpg", attachmentFilename: "attachment-square-v2-legacy.jpg")
        try MessageScanShareCacheStore.writeSnapshot(.init(generatedAt: Date(), records: [legacy]), rootURL: root)
        let image = try makeJPEGFixture()
        let thumb = try XCTUnwrap(MessageScanShareCacheStore.thumbnailURL(for: legacy, rootURL: root))
        let attachment = try XCTUnwrap(MessageScanShareCacheStore.attachmentURL(for: legacy, rootURL: root))
        try FileManager.default.copyItem(at: image, to: thumb)
        try FileManager.default.copyItem(at: image, to: attachment)
        let reached = expectation(description: "Uncached download started")
        let (gate, release) = AsyncStream<Void>.makeStream()
        defer { release.finish() }
        let renderer = MessageScanShareCacheRenderActor { url, _ in
            guard url.lastPathComponent == "uncached.jpg" else { XCTFail("Published images were downloaded again"); return nil }
            reached.fulfill()
            for await _ in gate { break }
            return nil
        }
        let remote = try XCTUnwrap(URL(string: "https://example.invalid/published.jpg"))
        await renderer.writeCache(sources: [source("legacy", location: nil, image: remote)], revision: 1, rootURL: root, fileManager: .default)
        let reused = try XCTUnwrap(MessageScanShareCacheStore.loadSnapshot(rootURL: root)?.records.first)
        XCTAssertNil(reused.locationName)
        XCTAssertEqual(reused.attachmentFilename, legacy.attachmentFilename)
        let originalBytes = try Data(contentsOf: attachment)
        XCTAssertEqual(originalBytes, try Data(contentsOf: image))
        let updated = try makeJPEGFixture(size: CGSize(width: 58, height: 58))
        try FileManager.default.setAttributes([.modificationDate: Date().addingTimeInterval(60)], ofItemAtPath: updated.path)
        await renderer.writeCache(sources: [source("legacy", location: nil, image: updated)], revision: 2, rootURL: root, fileManager: .default)
        let changed = try XCTUnwrap(MessageScanShareCacheStore.loadSnapshot(rootURL: root)?.records.first)
        XCTAssertEqual(changed.attachmentFilename, legacy.attachmentFilename)
        XCTAssertNotEqual(try Data(contentsOf: attachment), originalBytes)

        let uncached = try XCTUnwrap(URL(string: "https://example.invalid/uncached.jpg"))
        let privateRows = [source("private", location: nil, image: uncached)]
        let current = Task { await renderer.writeCache(sources: privateRows, revision: 3, rootURL: root, fileManager: .default) }
        await fulfillment(of: [reached], timeout: 5)
        current.cancel()
        release.finish()
        await current.value
        let latest = try XCTUnwrap(MessageScanShareCacheStore.loadSnapshot(rootURL: root))
        XCTAssertEqual(latest.records.map(\.id), ["private"])
        XCTAssertNil(latest.records.first?.locationName)
        XCTAssertNil(latest.records.first?.attachmentFilename)
    }

    func testStagingIOFailureRetainsPublishedAttachmentAndUpdatesLocationPrivacy() async throws {
        let root = try XCTUnwrap(temporaryRootURL)
        let original = try makeJPEGFixture(), updated = try makeJPEGFixture(size: CGSize(width: 52, height: 52))
        let renderer = MessageScanShareCacheRenderActor()
        await renderer.writeCache(sources: [source("same", location: "Test location", image: original)], revision: 1,
                                  rootURL: root, fileManager: .default)
        let first = try XCTUnwrap(MessageScanShareCacheStore.loadSnapshot(rootURL: root)?.records.first)
        let attachment = try XCTUnwrap(MessageScanShareCacheStore.attachmentURL(for: first, rootURL: root))
        let bytes = try Data(contentsOf: attachment)
        // A regular file cannot host staging scratch. The App Group remains writable.
        let manager = UnavailableScratchManager(blocked: original)
        try FileManager.default.setAttributes([.modificationDate: Date().addingTimeInterval(60)], ofItemAtPath: updated.path)
        await renderer.writeCache(sources: [source("same", location: nil, image: updated)], revision: 2,
                                  rootURL: root, fileManager: manager)
        let next = try XCTUnwrap(MessageScanShareCacheStore.loadSnapshot(rootURL: root)?.records.first)
        XCTAssertNil(next.locationName)
        XCTAssertEqual(next.attachmentFilename, first.attachmentFilename)
        XCTAssertEqual(next.thumbnailFilename, first.thumbnailFilename)
        XCTAssertEqual(try Data(contentsOf: attachment), bytes)
    }

    private final class UnavailableScratchManager: FileManager, @unchecked Sendable {
        let blocked: URL
        init(blocked: URL) { self.blocked = blocked; super.init() }
        override var temporaryDirectory: URL { blocked }
    }

    func testCancelledSnapshotProducerCannotPublishAfterPrivateRefresh() async throws {
        let root = try XCTUnwrap(temporaryRootURL)
        let snapshot = MessageScanShareCacheSnapshot(generatedAt: Date(), records: [makeRecord(id: "private", locationName: nil)])
        try MessageScanShareCacheStore.writeSnapshot(snapshot, rootURL: root)
        let manager = GroupFileManager(root: root)
        await Task { @MainActor in
            withUnsafeCurrentTask { $0?.cancel() }
            await MessageScanShareCacheWriter.refresh(records: [], defaultGeoprivacy: "open", fileManager: manager)
        }.value
        XCTAssertEqual(MessageScanShareCacheStore.loadSnapshot(rootURL: root), snapshot)
    }

    private final class GroupFileManager: FileManager, @unchecked Sendable {
        let root: URL
        init(root: URL) { self.root = root; super.init() }

        override func containerURL(forSecurityApplicationGroupIdentifier _: String) -> URL? { root }
    }

    func testMerianDeepLinkParsingAcceptsNaturebookAndLegacyLinks() {
        let speciesId = "1cf79982-e5ee-4e3d-8d65-274527e6ae01"

        XCTAssertEqual(
            MerianDeepLinkRoute(url: URL(string: "naturebook://scan/abc-123")!),
            .scan("abc-123")
        )
        XCTAssertEqual(
            MerianDeepLinkRoute(url: URL(string: "naturebook://scans")!),
            .scansLibrary
        )
        XCTAssertEqual(
            MerianDeepLinkRoute(url: URL(string: "naturebook://explore/post/post-123")!),
            .explorePost("post-123")
        )
        XCTAssertEqual(
            MerianDeepLinkRoute(url: URL(string: "https://naturebook.earth/explore/post/post-123")!),
            .explorePost("post-123")
        )
        XCTAssertEqual(
            MerianDeepLinkRoute(url: URL(string: "merian://scan/abc-123")!),
            .scan("abc-123")
        )
        XCTAssertEqual(
            MerianDeepLinkRoute(url: URL(string: "merian://scans")!),
            .scansLibrary
        )
        XCTAssertEqual(
            MerianDeepLinkRoute(url: URL(string: "merian://explore/post/post-123")!),
            .explorePost("post-123")
        )
        XCTAssertEqual(
            MerianDeepLinkRoute(url: URL(string: "https://merian.earth/explore/post/post-123")!),
            .explorePost("post-123")
        )
        XCTAssertEqual(
            MerianDeepLinkRoute(url: URL(string: "https://naturebook.earth/species/\(speciesId)")!),
            .speciesDictionary(speciesId)
        )
        XCTAssertEqual(
            MerianDeepLinkRoute(
                url: URL(
                    string: "https://naturebook.earth/species/\(speciesId)/mwanza-flat-headed-rock-agama"
                )!
            ),
            .speciesDictionary(speciesId)
        )
        XCTAssertEqual(
            MerianDeepLinkRoute(
                url: URL(string: "https://merian.earth/species/\(speciesId.uppercased())/stale-name")!
            ),
            .speciesDictionary(speciesId)
        )
        XCTAssertEqual(
            MerianDeepLinkRoute(url: URL(string: "naturebook://species/\(speciesId)")!),
            .speciesDictionary(speciesId)
        )
        XCTAssertEqual(
            MerianDeepLinkRoute(url: URL(string: "merian://species/\(speciesId)")!),
            .speciesDictionary(speciesId)
        )
        XCTAssertNil(MerianDeepLinkRoute(url: URL(string: "merian://scan")!))
        XCTAssertNil(MerianDeepLinkRoute(url: URL(string: "naturebook://species/not-a-uuid")!))
        XCTAssertNil(MerianDeepLinkRoute(url: URL(string: "https://naturebook.earth/species/not-a-uuid")!))
        XCTAssertNil(
            MerianDeepLinkRoute(
                url: URL(string: "https://naturebook.earth/species/\(speciesId)/extra/path")!
            )
        )
        XCTAssertNil(MerianDeepLinkRoute(url: URL(string: "https://merian.earth")!))
        XCTAssertNil(MerianDeepLinkRoute(url: URL(string: "https://merian.earth/privacy")!))
        XCTAssertNil(MerianDeepLinkRoute(url: URL(string: "https://naturebook.app/explore/post/post-123")!))
        XCTAssertNil(MerianDeepLinkRoute(url: URL(string: "https://example.com/explore/post/post-123")!))
    }

    func testMerianDeepLinkGenerationUsesCanonicalNaturebookScheme() {
        XCTAssertEqual(
            MerianDeepLinkRoute.scan("abc-123").url?.absoluteString,
            "naturebook://scan/abc-123"
        )
        XCTAssertEqual(
            MerianDeepLinkRoute.scansLibrary.url?.absoluteString,
            "naturebook://scans"
        )
        XCTAssertEqual(
            MerianDeepLinkRoute.speciesDictionary("1cf79982-e5ee-4e3d-8d65-274527e6ae01").url?.absoluteString,
            "naturebook://species/1cf79982-e5ee-4e3d-8d65-274527e6ae01"
        )
    }

    private func source(_ id: String, location: String?, image: URL) -> MessageScanShareCacheWriter.Source {
        .init(id: id, commonName: "Synthetic", scientificName: "Synthetic observation",
              timestamp: Date(timeIntervalSince1970: 1), locationName: location, confidenceScore: nil,
              publicExplorePostId: nil, fieldNotes: nil, imageURL: image)
    }

    private func makeRecord(
        id: String = "scan-1",
        locationName: String? = "Austin, TX",
        fieldNotes: String? = nil,
        publicExplorePostId: String? = nil,
        thumbnailFilename: String? = nil,
        attachmentFilename: String? = nil
    ) -> MessageScanShareCacheRecord {
        MessageScanShareCacheRecord(
            id: id,
            commonName: "Monarch Butterfly",
            scientificName: "Danaus plexippus",
            timestamp: Date(timeIntervalSince1970: 1_769_436_000),
            locationName: locationName,
            confidenceScore: 0.98,
            thumbnailFilename: thumbnailFilename,
            attachmentFilename: attachmentFilename,
            publicExplorePostId: publicExplorePostId,
            fieldNotes: fieldNotes
        )
    }

    private func makeJPEGFixture(size: CGSize = CGSize(width: 24, height: 24)) throws -> URL {
        let renderer = UIGraphicsImageRenderer(size: size)
        let image = renderer.image { context in
            UIColor.systemGreen.setFill()
            context.fill(CGRect(origin: .zero, size: size))
        }

        let url = temporaryRootURL
            .appendingPathComponent(UUID().uuidString)
            .appendingPathExtension("jpg")
        let data = try XCTUnwrap(image.jpegData(compressionQuality: 0.9))
        try data.write(to: url, options: [.atomic])
        return url
    }
}
