import Darwin
import Foundation
@testable import Merian
import XCTest

@MainActor
final class StartupStoreFenceTests: XCTestCase {
    func testDirectoryOpenExpandsOnlyVerifiedSystemVarAlias() throws {
        for target in ["private/var", "/private/var"] {
            for path in ["/var", "/var/mobile/container", "/var/mobile/caller-link/child"] {
                XCTAssertEqual(try SharedMediaStorageFileOwner.directoryPathResolvingSystemVarAlias(
                    path, aliasTarget: target), "/private" + path)
            }
        }
        for path in ["/various/container", "/private/var/mobile/container", "/fixture/caller-link/child"] {
            XCTAssertEqual(try SharedMediaStorageFileOwner.directoryPathResolvingSystemVarAlias(
                path, aliasTarget: nil), path)
        }
    }

    func testDirectoryOpenRejectsMissingOrUnexpectedSystemAliasTarget() {
        for target: String? in [nil, "", "tmp", "private/var/extra", "/private/var/extra", "../private/var"] {
            for path in ["/var", "/var/mobile/container"] {
                XCTAssertThrowsError(try SharedMediaStorageFileOwner.directoryPathResolvingSystemVarAlias(
                    path, aliasTarget: target)) {
                    XCTAssertEqual($0 as? SharedMediaStorageFailure, .unavailable)
                }
            }
        }
    }

    func testSearchOnlyAncestorDoesNotPreventContainerFenceOrRevalidation() throws {
        let root = try StoreRecoveryTestSupport.makeTempDirectory().resolvingSymlinksInPath()
        let ancestor = root.appendingPathComponent("search-only")
        let anchor = ancestor.appendingPathComponent("container")
        try FileManager.default.createDirectory(at: anchor, withIntermediateDirectories: true)
        defer {
            _ = chmod(ancestor.path, 0o700)
            try? FileManager.default.removeItem(at: root)
        }
        XCTAssertEqual(chmod(ancestor.path, 0o111), 0)
        // This is the operation the old component-by-component walk required.
        let denied = Darwin.open(ancestor.path, O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC)
        let deniedError = errno
        if denied >= 0 { Darwin.close(denied) }
        XCTAssertLessThan(denied, 0)
        XCTAssertEqual(deniedError, EACCES)

        let store = anchor.appendingPathComponent("Library/Support/default.store")
        var fence: SharedMediaStoreReadFence? = try SharedMediaStoreReadFence(
            store: store, access: .sharedWriter, creationAnchor: anchor
        )
        let binding = try XCTUnwrap(fence).binding()
        let bytes = Data("synthetic retained store".utf8)
        try bytes.write(to: store)
        try XCTUnwrap(fence).check()
        XCTAssertThrowsError(try SharedMediaStoreReadFence(store: store, access: .sharedWriter))
        fence = nil
        let reopened = try SharedMediaStoreReadFence(store: store, access: .sharedWriter, requireExisting: true)
        XCTAssertEqual(try reopened.binding(), binding)
        XCTAssertEqual(try Data(contentsOf: store), bytes)
    }

    func testDirectoryOpenRejectsAncestorAndLeafSymlinks() throws {
        let root = try StoreRecoveryTestSupport.makeTempDirectory().resolvingSymlinksInPath()
        defer { try? FileManager.default.removeItem(at: root) }
        let real = root.appendingPathComponent("real")
        let child = real.appendingPathComponent("child")
        try FileManager.default.createDirectory(at: child, withIntermediateDirectories: true)
        let link = root.appendingPathComponent("link")
        try FileManager.default.createSymbolicLink(at: link, withDestinationURL: real)
        for path in [link, link.appendingPathComponent("child")] {
            XCTAssertThrowsError(try SharedMediaStorageFileOwner.openDirectory(path))
        }
        let descriptor = try SharedMediaStorageFileOwner.openDirectory(child)
        Darwin.close(descriptor)
    }

    func testDirectoryOpenStillRequiresReadAccessToTarget() throws {
        let root = try StoreRecoveryTestSupport.makeTempDirectory().resolvingSymlinksInPath()
        defer {
            _ = chmod(root.path, 0o700)
            try? FileManager.default.removeItem(at: root)
        }
        XCTAssertEqual(chmod(root.path, 0o111), 0)
        XCTAssertThrowsError(try SharedMediaStorageFileOwner.openDirectory(root))
    }

    func testCreatesOnlyAnchoredParentsAndRetainsExclusiveOwnership() throws {
        let root = try StoreRecoveryTestSupport.makeTempDirectory().resolvingSymlinksInPath()
        defer { try? FileManager.default.removeItem(at: root) }
        let store = root.appendingPathComponent("Library/Support/default.store")
        var fence: SharedMediaStoreReadFence? = try SharedMediaStoreReadFence(
            store: store, access: .sharedWriter, creationAnchor: root
        )
        let binding = try XCTUnwrap(fence).binding()
        XCTAssertFalse(FileManager.default.fileExists(atPath: store.path))
        XCTAssertThrowsError(try SharedMediaStoreReadFence(store: store, access: .sharedWriter))
        XCTAssertThrowsError(try SharedMediaStoreReadFence(store: store))
        fence = nil
        let reopened = try SharedMediaStoreReadFence(store: store, access: .sharedWriter)
        XCTAssertEqual(try reopened.binding(), binding)
        let control = store.deletingLastPathComponent().appendingPathComponent(SharedMediaStoreReadFence.name)
        XCTAssertEqual(try Data(contentsOf: control).count, 0)
    }

    func testInterruptedParentCreationIsReestablishedByFreshOwner() throws {
        let root = try StoreRecoveryTestSupport.makeTempDirectory().resolvingSymlinksInPath()
        defer { try? FileManager.default.removeItem(at: root) }
        let store = root.appendingPathComponent("Library/Support/default.store")
        XCTAssertThrowsError(try SharedMediaStoreReadFence(
            store: store, access: .sharedWriter, creationAnchor: root,
            synchronization: .init(failing: .parent)
        ))
        XCTAssertTrue(FileManager.default.fileExists(atPath: root.appendingPathComponent("Library").path))
        XCTAssertFalse(FileManager.default.fileExists(atPath: store.deletingLastPathComponent().path))
        let fresh = try SharedMediaStoreReadFence(store: store, access: .sharedWriter, creationAnchor: root)
        try fresh.check()
        XCTAssertFalse(FileManager.default.fileExists(atPath: store.path))
    }

    func testOrdinaryOwnerDoesNotCreateMissingParents() throws {
        let root = try StoreRecoveryTestSupport.makeTempDirectory().resolvingSymlinksInPath()
        defer { try? FileManager.default.removeItem(at: root) }
        let parent = root.appendingPathComponent("missing")
        XCTAssertThrowsError(try SharedMediaStoreReadFence(store: parent.appendingPathComponent("default.store")))
        XCTAssertFalse(FileManager.default.fileExists(atPath: parent.path))
    }

    func testRejectsEscapingSymlinkAndWrongTypeParents() throws {
        let root = try StoreRecoveryTestSupport.makeTempDirectory().resolvingSymlinksInPath()
        let outside = try StoreRecoveryTestSupport.makeTempDirectory().resolvingSymlinksInPath()
        defer {
            try? FileManager.default.removeItem(at: root)
            try? FileManager.default.removeItem(at: outside)
        }
        XCTAssertThrowsError(try SharedMediaStoreReadFence(
            store: outside.appendingPathComponent("no-create/default.store"),
            access: .sharedWriter, creationAnchor: root
        ))
        let link = root.appendingPathComponent("link")
        try FileManager.default.createSymbolicLink(at: link, withDestinationURL: outside)
        XCTAssertThrowsError(try SharedMediaStoreReadFence(
            store: link.appendingPathComponent("no-create/default.store"),
            access: .sharedWriter, creationAnchor: root
        ))
        XCTAssertFalse(FileManager.default.fileExists(atPath: outside.appendingPathComponent("no-create").path))
        let file = root.appendingPathComponent("file")
        try Data([1]).write(to: file)
        XCTAssertThrowsError(try SharedMediaStoreReadFence(
            store: file.appendingPathComponent("default.store"), access: .sharedWriter, creationAnchor: root
        ))
        XCTAssertEqual(try Data(contentsOf: file), Data([1]))
    }

    func testReplacementInvalidatesHeldOwnerWithoutReacquisition() throws {
        let root = try StoreRecoveryTestSupport.makeTempDirectory().resolvingSymlinksInPath()
        defer { try? FileManager.default.removeItem(at: root) }
        let parent = root.appendingPathComponent("store")
        let store = parent.appendingPathComponent("default.store")
        let fence = try SharedMediaStoreReadFence(store: store, access: .sharedWriter, creationAnchor: root)
        try FileManager.default.moveItem(at: parent, to: root.appendingPathComponent("retained"))
        try FileManager.default.createDirectory(at: parent, withIntermediateDirectories: false)
        XCTAssertThrowsError(try fence.check())
        XCTAssertThrowsError(try fence.binding())
        XCTAssertFalse(FileManager.default.fileExists(atPath: parent.appendingPathComponent(SharedMediaStoreReadFence.name).path))
    }

    func testSynchronizationFailurePreservesStoreAndAllowsLaterFreshOwner() throws {
        for stage in [SharedMediaFenceSyncStage.file, .parent] {
            let root = try StoreRecoveryTestSupport.makeTempDirectory().resolvingSymlinksInPath()
            defer { try? FileManager.default.removeItem(at: root) }
            let store = root.appendingPathComponent("default.store")
            try Data([2, 3]).write(to: store)
            XCTAssertThrowsError(try SharedMediaStoreReadFence(
                store: store, access: .sharedWriter, creationAnchor: root,
                synchronization: .init(failing: stage)
            ))
            XCTAssertEqual(try Data(contentsOf: store), Data([2, 3]))
            let fresh = try SharedMediaStoreReadFence(store: store, access: .sharedWriter, creationAnchor: root)
            try fresh.check()
        }
    }
}
