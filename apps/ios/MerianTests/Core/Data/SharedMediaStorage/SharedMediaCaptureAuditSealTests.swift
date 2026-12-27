import Foundation
@testable import Merian
import SwiftData
import Testing

@MainActor
@Suite("Capture audit reuse", .serialized, .sharedProcessState(.offlineQueueManager))
struct SharedMediaCaptureAuditSealTests {
    typealias Files = SharedMediaCaptureArtifactFilesTests.Store
    typealias Owner = SharedMediaCaptureArtifactWriterTests.Store

    @MainActor private struct Sealed {
        let store: Files, seal: SharedMediaCaptureAuditSeal
        let header: SharedMediaNativeAppEligibility.Header

        init() async throws {
            seal = SharedMediaCaptureAuditSeal()
            store = try Files(fullSchema: true)
            _ = try store.finish()
            let container = store.ledger.container
            let version = seal.version(container)
            #expect(version != nil)
            header = try await store.audit().ledger.header
            store.files.rememberAudit(header: header, totals: nil, graph: nil, before: store.files.physicalStamp())
            let inventory = header.inventory
            try seal.remember(container, profile: store.request.profile, files: store.files, before: version, header: header,
                result: (.init(inventory: inventory, pendingPackages: 0, consumers: 0, receipts: 0, allocations: 1), [store.request.scanID]))
            store.files.forgetAudit()
        }
        func reused(profile: SharedMediaNativeAppProfile? = nil) throws -> Bool {
            try seal.current(store.ledger.container, profile: profile ?? store.request.profile, files: store.files) { header } != nil
        }
    }

    @Test func anUntouchedStoreReusesItsAudit() async throws {
        let sealed = try await Sealed()
        #expect(try sealed.reused())
        #expect(try sealed.reused())
        #expect(try sealed.store.files.unchangedAudit(header: sealed.header) != nil)
    }

    /// The commit counter covers rows that no header or file describes.
    @Test func anyCommitToTheStoreRunsAFreshAudit() async throws {
        let sealed = try await Sealed()
        let context = ModelContext(sealed.store.ledger.container); context.autosaveEnabled = false
        context.insert(OfflineQueueEvent(jobId: "unrelated", scanId: "unrelated", kind: .cancelled, message: "Unrelated"))
        try context.save()
        #expect(try !sealed.reused())
        #expect(try sealed.store.files.unchangedAudit(header: sealed.header) == nil)
        #expect(try !sealed.reused())
    }

    @Test(arguments: ["bytes", "orphan", "missing", "profile"])
    func anyOtherChangeRunsAFreshAudit(_ change: String) async throws {
        let sealed = try await Sealed(), store = sealed.store
        var profile: SharedMediaNativeAppProfile?
        switch change {
        case "bytes": try Data(repeating: 8, count: 48).write(to: store.final)
        case "orphan": try Data([1]).write(to: store.namespace.appendingPathComponent(UUID().uuidString.lowercased()))
        case "missing": try FileManager.default.removeItem(at: store.final)
        default:
            let old = store.request.profile
            profile = .init(ownerID: UUID(), inventoryID: old.inventoryID, generation: old.generation, storeIdentity: old.storeIdentity,
                physicalBinding: old.physicalBinding, receiptDigest: old.receiptDigest, physicalBindingFormat: old.physicalBindingFormat)
        }
        #expect(try !sealed.reused(profile: profile))
        #expect(try !sealed.reused())
    }

    @Test func aCommitDuringTheAuditIsNeverRemembered() async throws {
        let sealed = try await Sealed(), store = sealed.store, container = store.ledger.container
        let before = sealed.seal.version(container)
        let context = ModelContext(container); context.autosaveEnabled = false
        context.insert(OfflineQueueEvent(jobId: "unrelated", scanId: "unrelated", kind: .cancelled, message: "Unrelated"))
        try context.save()
        store.files.rememberAudit(header: sealed.header, totals: nil, graph: nil, before: store.files.physicalStamp())
        try sealed.seal.remember(container, profile: store.request.profile, files: store.files, before: before, header: sealed.header,
            result: (.init(inventory: sealed.header.inventory, pendingPackages: 0, consumers: 0, receipts: 0, allocations: 1), []))
        #expect(try !sealed.reused())
    }

    @Test func uploadsReuseOnlyUnchangedQualifications() async throws {
        let fixture = SharedMediaCaptureResultWriterTests()
        let store = try await Owner(), owner = try await store.open()
        let plan = try await fixture.prepare(store, owner: owner)
        try await owner.resumeAppCaptureRoot()
        var reuses = SharedMediaCaptureAuditSeal.reusesForTesting
        try await owner.resumeAppCaptureRoot()
        #expect(SharedMediaCaptureAuditSeal.reusesForTesting == reuses + 1)
        let page = try await owner.captureExecutionRecoveryPage()
        #expect(page.candidates.map(\.scanID) == [plan.scanID])

        // A commit no capture code made still forces a complete audit.
        let context = ModelContext(store.container); context.autosaveEnabled = false
        context.insert(OfflineQueueEvent(jobId: "unrelated", scanId: "unrelated", kind: .cancelled, message: "Unrelated"))
        try context.save()
        reuses = SharedMediaCaptureAuditSeal.reusesForTesting
        try await owner.resumeAppCaptureRoot()
        #expect(SharedMediaCaptureAuditSeal.reusesForTesting == reuses)

        // Damage without a commit is still found before anything is reused.
        let name = try #require(try FileManager.default.contentsOfDirectory(atPath: store.directory.path).first)
        try Data([1]).write(to: store.directory.appendingPathComponent(name))
        await #expect(throws: (any Error).self) { try await owner.resumeAppCaptureRoot() }
        #expect(await owner.invalidateAndAwaitForAccountTransition())
    }

    @Test func anUploadedScanStillFinishesNormally() async throws {
        let fixture = SharedMediaCaptureResultWriterTests()
        let store = try await Owner(), owner = try await store.open()
        let plan = try await fixture.prepare(store, owner: owner)
        let reuses = SharedMediaCaptureAuditSeal.reusesForTesting
        try await fixture.stage(plan, owner: owner)
        #expect(SharedMediaCaptureAuditSeal.reusesForTesting > reuses)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
    }
}

@MainActor
@Suite("Receipt memory")
struct SharedMediaReceiptMemoTests {
    @Test func onlyAnIdenticalInputSkipsTheCheck() throws {
        let memo = SharedMediaReceiptMemo<Data, Int>(limit: 2)
        var checks = 0
        func read(_ key: String, _ input: Data) throws -> Int {
            try memo.value(key, input) { checks += 1; if input.isEmpty { throw SharedMediaStorageFailure.conflict }; return checks }
        }
        #expect(try read("a", Data([1])) == 1)
        #expect(try read("a", Data([1])) == 1)
        #expect(try read("a", Data([2])) == 2)
        #expect(try read("a", Data([1])) == 3)
        // Failures repeat, and never replace what was accepted.
        for _ in 0..<2 { #expect(throws: SharedMediaStorageFailure.conflict) { _ = try read("a", Data()) } }
        #expect(checks == 5)
        #expect(try read("a", Data([1])) == 3)
        _ = try read("b", Data([1])); _ = try read("c", Data([1]))
        #expect(try read("a", Data([1])) == 8)
        memo.removeAll()
        #expect(try read("a", Data([1])) == 9)
    }

    @Test func aRememberedRequestStillRejectsDamagedBytes() throws {
        let request = try SharedMediaCaptureArtifactLedgerTests.Store().request
        let bytes = try request.encoded(), digest = try request.digest
        #expect(try SharedMediaCaptureArtifactRequest.decode(bytes, sha256: digest) == request)
        var damaged = bytes; damaged[damaged.count - 2] ^= 1
        #expect(throws: (any Error).self) { _ = try SharedMediaCaptureArtifactRequest.decode(damaged, sha256: digest) }
        #expect(throws: (any Error).self) {
            _ = try SharedMediaCaptureArtifactRequest.decode(damaged, sha256: SharedMediaAcquisitionEncoding.digest(damaged + Data([0])))
        }
        #expect(try SharedMediaCaptureArtifactRequest.decode(bytes, sha256: digest) == request)
    }
}
