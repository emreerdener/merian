import Darwin
import Foundation
import SwiftData
import Testing
@testable import Merian

@Suite("Isolated durable source inbox", .serialized)
@MainActor
struct SharedMediaInboxTests {
    enum Fault: Error { case injected }

    @Test func legacyImportCannotReadAdoptOrEraseBoundNamespace() async throws {
        let h = try Harness(), bytes = PhotoPreparationTestHarness.image()
        var owner: SharedMediaInboxOwner? = try h.owner()
        let handle = try await owner!.stage { bytes }
        owner = nil
        for root in [h.inbox, h.namespace] {
            let legacy = ExternalImageImportStore(rootURL: root)
            #expect(await legacy.pendingImports().isEmpty)
            let pending = PendingExternalImageImport(id: handle.id, storedFilename: handle.id.uuidString.lowercased(), receivedAt: Date())
            #expect(await legacy.fileURL(for: pending) == nil)
            await legacy.remove(pending)
            await #expect(throws: (any Error).self) { try await legacy.stageIncomingImage(at: h.namespace.appendingPathComponent(pending.storedFilename)) }
        }
        #expect(try await h.owner().originalData(handle) == bytes)
    }

    @Test func markedRootRejectsStaleMissingFileError() throws {
        let h = try Harness()
        var owner: SharedMediaInboxOwner? = try h.owner()
        #expect(owner != nil)
        owner = nil
        errno = ENOENT
        #expect(throws: (any Error).self) {
            try SharedMediaInboxLegacyFence(root: h.inbox, createIfMissing: true)
        }
        #expect(try FileManager.default.contentsOfDirectory(atPath: h.inbox.path) == ["InboxSources"])
    }

    @Test func symlinkedAncestorCannotCreateDescendantInBoundInbox() throws {
        let h = try Harness()
        var owner: SharedMediaInboxOwner? = try h.owner()
        #expect(owner != nil)
        owner = nil
        let alias = h.base.appendingPathComponent("inbox-alias")
        try FileManager.default.createSymbolicLink(at: alias, withDestinationURL: h.inbox)
        #expect(throws: (any Error).self) {
            try SharedMediaInboxLegacyFence(root: alias.appendingPathComponent("missing/child"), createIfMissing: true)
        }
        #expect(try FileManager.default.contentsOfDirectory(atPath: h.inbox.path) == ["InboxSources"])
        #expect(try FileManager.default.contentsOfDirectory(atPath: h.namespace.path).isEmpty)
    }

    @MainActor private struct Harness {
        let base: URL, authority: URL, inbox: URL, photo: URL, namespace: URL
        let container: ModelContainer
        let inventory = UUID()
        init() throws {
            base = FileManager.default.temporaryDirectory.resolvingSymlinksInPath().appendingPathComponent("shared-inbox-" + UUID().uuidString)
            authority = base.appendingPathComponent("authority"); inbox = base.appendingPathComponent("inbox")
            photo = base.appendingPathComponent("photo"); namespace = inbox.appendingPathComponent("InboxSources")
            let db = base.appendingPathComponent("database")
            for root in [authority, inbox, photo, db] { try FileManager.default.createDirectory(at: root, withIntermediateDirectories: true) }
            let schema = Schema(versionedSchema: CurrentSchema.self)
            container = try ModelContainer(for: schema, configurations: [ModelConfiguration(schema: schema, url: db.appendingPathComponent("ledger.store"), cloudKitDatabase: .none)])
        }
        func owner() throws -> SharedMediaInboxOwner {
            try .init(container: container, authorityRoot: authority, inboxRoot: inbox, photoRoot: photo, inventoryID: inventory)
        }
    }
    private actor Calls {
        var count = 0
        func hit() { count += 1 }
    }
    private actor Gate {
        var began = false
        var continuation: CheckedContinuation<Void, Never>?
        func wait() async { began = true; await withCheckedContinuation { continuation = $0 } }
        func started() async { while !began { await Task.yield() } }
        func release() { continuation?.resume(); continuation = nil }
    }
}
