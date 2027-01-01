import Foundation
import Testing
import SwiftData
import UIKit
@testable import Merian

@Suite("Native Capture local holding presentation", .serialized)
@MainActor
struct CaptureNativeRecoveryModelTests {
    @Test(arguments: [0, 1, 2])
    func discoveryNeverSelectsOrAuthorizesAnOperation(_ count: Int) async {
        let candidates = (0..<count).map { _ in candidate() }
        let ownerID = candidates.first?.profile.ownerID ?? Self.ownerID
        var reads = 0
        let model = CaptureNativeRecoveryModel(ownerID: ownerID, isCurrent: { true }) {
            reads += 1; return candidates
        }
        await model.open()
        #expect(model.state == .unselected(candidates))
        await model.select(candidate()) // unlisted identity cannot be selected
        #expect(reads == 1)
        if let selected = candidates.last {
            await model.select(selected)
            #expect(model.state == .holding(selected) && reads == 2)
        }
        model.close()
        #expect(model.state == .closed)
    }

    @Test(arguments: ["missing", "changed", "foreign", "profile"])
    func exactRefreshRejectsChangedDurableIdentity(_ change: String) async {
        let original = candidate()
        var returned = [original]
        let model = CaptureNativeRecoveryModel(ownerID: Self.ownerID, isCurrent: { true }) { returned }
        await model.open()
        await model.select(original)
        #expect(model.state == .holding(original))
        switch change {
        case "missing": returned = []
        case "foreign": returned = [candidate(ownerID: UUID())]
        case "profile": returned = [candidate(inventoryID: UUID())]
        default: returned = [candidate(packageID: original.packageID)]
        }
        await model.refresh()
        #expect(model.state == .unavailable)
    }

    @Test(arguments: ["account", "close", "cancel"])
    func lateReadCannotRestoreInvalidPresentation(_ change: String) async {
        let entered = ImageFocusEngineTests.Signal(), release = ImageFocusEngineTests.Signal()
        var current = true, reads = 0
        let value = candidate()
        let model = CaptureNativeRecoveryModel(ownerID: Self.ownerID, isCurrent: { current }) {
            reads += 1; await entered.open(); await release.wait(); return [value]
        }
        let task = Task { await model.open() }
        await entered.wait()
        await model.open()
        #expect(reads == 1)
        switch change {
        case "account": current = false
        case "close": model.close()
        default: task.cancel()
        }
        await release.open(); await task.value
        #expect(model.state == (change == "close" ? .closed : .unavailable))
    }

    @Test func closeDuringDiscoveryCannotAttachLateLifetime() async throws {
        let drain = SharedMediaNativeOriginalDrain()
        let account = PhotoOriginalPreparationOwner.syntheticAccount(ownerID: Self.ownerID, runtime: AuthRuntimeState())
        _ = try drain.register(account: account) { true }
        let entered = ImageFocusEngineTests.Signal(), release = ImageFocusEngineTests.Signal()
        var providers = 0
        let model = CaptureNativeRecoveryModel(ownerID: Self.ownerID, isCurrent: { true }, lifetime: {
            providers += 1; return drain
        }) { await entered.open(); await release.wait(); return [] }
        let reading = Task { await model.open() }
        await entered.wait()
        var closed = false
        let closing = Task { await model.closeAndWait(); closed = true }
        while model.state != .closed { await Task.yield() }
        #expect(!closed && providers == 0)
        await release.open(); await reading.value; await closing.value
        #expect(model.state == .closed && providers == 0)
        let token = try drain.registerRecoveryPresentation(ownerID: Self.ownerID, close: {})
        drain.unregisterRecoveryPresentation(token)
        #expect(await drain.shutdown())
    }

    @Test func admittedDiscoveryIsJoinedByAccountLifetime() async throws {
        let drain = SharedMediaNativeOriginalDrain()
        let account = PhotoOriginalPreparationOwner.syntheticAccount(ownerID: Self.ownerID, runtime: AuthRuntimeState())
        var ownerEnded = false
        _ = try drain.register(account: account) { ownerEnded = true; return true }
        let entered = ImageFocusEngineTests.Signal(), release = ImageFocusEngineTests.Signal(), value = candidate()
        var reads = 0
        let model = CaptureNativeRecoveryModel(ownerID: Self.ownerID, isCurrent: { true }, lifetime: { drain }) {
            reads += 1
            if reads == 2 { await entered.open(); await release.wait() }
            return [value]
        }
        await model.open()
        let selection = Task { await model.select(value) }
        await entered.wait()
        let shutdown = Task { await drain.shutdown() }
        while model.state != .closed { await Task.yield() }
        #expect(!ownerEnded)
        await release.open(); await selection.value
        #expect(await shutdown.value && ownerEnded && model.state == .closed)
    }

    @Test func concurrentReopenWaitersCannotOverwriteOwnedDiscovery() async throws {
        let firstEntered = ImageFocusEngineTests.Signal(), firstRelease = ImageFocusEngineTests.Signal()
        let nextEntered = ImageFocusEngineTests.Signal(), nextRelease = ImageFocusEngineTests.Signal()
        var reads = 0
        let model = CaptureNativeRecoveryModel(ownerID: Self.ownerID, isCurrent: { true }) {
            reads += 1
            if reads == 1 { await firstEntered.open(); await firstRelease.wait() }
            else { await nextEntered.open(); await nextRelease.wait() }
            return []
        }
        let initial = Task { await model.open() }
        await firstEntered.wait(); model.close()
        var waiters = 0
        let first = Task { waiters += 1; await model.open() }
        let second = Task { waiters += 1; await model.open() }
        while waiters != 2 { await Task.yield() }
        await firstRelease.open(); await initial.value; await nextEntered.wait()
        #expect(reads == 2)
        var closed = false
        let closing = Task { await model.closeAndWait(); closed = true }
        while model.state != .closed { await Task.yield() }
        #expect(!closed)
        await nextRelease.open(); await first.value; await second.value; await closing.value
        #expect(closed && reads == 2 && model.state == .closed)
    }

    @Test func savedPagesReplaceWithoutSelectingOrStartingWork() async throws {
        let first = candidate(), last = candidate(), header = pageHeader()
        let cursor = SharedMediaNativeInitialPage.Cursor(kind: .enrollment, profile: first.profile,
            header: header, after: ObservationHistoryEnrollmentIntent.prefix + UUID().uuidString.lowercased())
        var pages = 0, selections = 0, actions = 0
        let model = CaptureNativeRecoveryModel(ownerID: Self.ownerID, isCurrent: { true }, lifetime: { nil },
            initialRead: { _ in selections += 1; return nil },
            initialCompletion: { _, _ in actions += 1; return nil }, initialPageRead: { kind, after in
                pages += 1; #expect(kind == .enrollment)
                if pages == 1 { #expect(after == nil); return .init(candidates: [first], next: cursor) }
                #expect(after == cursor); return .init(candidates: [last], next: nil)
            }, discover: { throw SharedMediaStorageFailure.unavailable })
        await model.open()
        #expect(model.state == .unavailable)
        await model.findSavedInitial(.enrollment)
        #expect(model.state == .savedResults(.enrollment) && selections == 0 && actions == 0)
        await model.selectSavedInitial(last)
        #expect(selections == 0)
        await model.findSavedInitial(.enrollment, next: true)
        #expect(model.savedInitialPage?.candidates == [last] && pages == 2)
        await model.selectSavedInitial(first)
        #expect(selections == 0)
        await model.selectSavedInitial(last)
        #expect(selections == 1 && actions == 0 && model.state == .unavailable)
        await model.closeAndWait()
    }

    @Test(arguments: ["duplicate", "foreign", "profile", "overfull"])
    func savedPageRejectsInvalidBoundedIdentities(_ change: String) async {
        let first = candidate()
        let values: [SharedMediaNativeReceivedCandidate]
        switch change {
        case "duplicate": values = [first, first]
        case "foreign": values = [candidate(ownerID: UUID())]
        case "profile": values = [first, candidate(inventoryID: UUID())]
        default: values = (0...SharedMediaStoragePolicy.pageSize).map { _ in candidate() }
        }
        let model = CaptureNativeRecoveryModel(ownerID: Self.ownerID, isCurrent: { true },
            initialPageRead: { _, _ in .init(candidates: values, next: nil) }, discover: { [] })
        await model.findSavedInitial(.retained)
        #expect(model.state == .unavailable && model.savedInitialPage == nil)
    }

    @Test(arguments: ["close", "hidden", "account", "cancel"])
    func savedPageLateReadCannotRestorePresentation(_ boundary: String) async {
        let entered = ImageFocusEngineTests.Signal(), release = ImageFocusEngineTests.Signal()
        let value = candidate()
        var current = true, reads = 0, providers = 0
        let model = CaptureNativeRecoveryModel(ownerID: Self.ownerID, isCurrent: { current }, lifetime: {
            providers += 1; return nil
        }, initialPageRead: { _, _ in
            reads += 1; await entered.open(); await release.wait()
            return .init(candidates: [value], next: nil)
        }, discover: { [] })
        let task = Task { await model.findSavedInitial(.enrollment) }
        await entered.wait()
        await model.findSavedInitial(.enrollment)
        #expect(reads == 1)
        switch boundary {
        case "close": model.close()
        case "hidden": model.setVisible(false)
        case "account": current = false
        default: task.cancel()
        }
        await release.open(); await task.value; await model.waitForStatusCleanup()
        #expect(model.state == (boundary == "close" ? .closed : .unavailable))
        #expect(model.savedInitialPage == nil && providers == 0)
    }

    @Test(arguments: ["absent", "valid", "sealed", "changed"])
    func enrollmentPageDistinguishesAbsentFromRejectedLifetime(_ boundary: String) async throws {
        let drain = SharedMediaNativeOriginalDrain()
        let account = PhotoOriginalPreparationOwner.syntheticAccount(ownerID: Self.ownerID, runtime: AuthRuntimeState())
        _ = try drain.register(account: account) { true }
        if boundary == "sealed" { #expect(await drain.shutdown()) }
        var supplied: SharedMediaNativeOriginalDrain? = boundary == "absent" ? nil : drain
        let value = candidate()
        let model = CaptureNativeRecoveryModel(ownerID: Self.ownerID, isCurrent: { true }, lifetime: { supplied },
            initialPageRead: { _, _ in .init(candidates: [value], next: nil) }, discover: { [] })
        await model.findSavedInitial(.enrollment)
        #expect(model.state == (boundary == "sealed" ? .unavailable : .savedResults(.enrollment)))
        if boundary == "changed" {
            supplied = nil
            await model.findSavedInitial(.enrollment)
            #expect(model.state == .unavailable)
        }
        if boundary == "absent" {
            await model.findSavedInitial(.retained)
            #expect(model.state == .unavailable)
        }
        await model.closeAndWait()
        #expect(await drain.shutdown())
    }

    private func pageHeader() -> SharedMediaNativeAppEligibility.Header {
        .init(inventory: .init(generation: Self.generation, revision: 1, phase: "ready", cursor: ""),
            bootstrapID: UUID(), bootstrapGeneration: Self.generation, bootstrapContract: 1, bootstrapRevision: 1)
    }

    @Test(arguments: ["visible", "close", "background", "account", "refresh"])
    func originalPreviewLateReadCannotOutliveSelection(_ action: String) async throws {
        let value = candidate()
        let entered = ImageFocusEngineTests.Signal(), release = ImageFocusEngineTests.Signal()
        var current = true, validations = 0
        let bytes = UIGraphicsImageRenderer(size: CGSize(width: 16, height: 16)).jpegData(withCompressionQuality: 0.8) { $0.fill(CGRect(x: 0, y: 0, width: 16, height: 16)) }
        let image = try #require(ImageDownsampler.downsampledSendableImage(data: bytes, maxSize: 2048))
        let model = CaptureNativeRecoveryModel(ownerID: Self.ownerID, isCurrent: { current }, originalRead: { candidate, index, _ in
            #expect(candidate == value && index == 0)
            await entered.open(); await release.wait()
            return .init(image: image, index: index, count: 1, validate: { validations += 1 })
        }, discover: { [value] })
        #expect(!model.canViewOriginal)
        await model.open(); #expect(!model.canViewOriginal)
        await model.select(value); #expect(model.canViewOriginal)
        let reading = Task { await model.viewOriginal() }; await entered.wait()
        var closing: Task<Void, Never>?, closed = false
        switch action {
        case "close": closing = Task { await model.closeAndWait(); closed = true }; while model.state != .closed { await Task.yield() }; #expect(!closed)
        case "background": model.setVisible(false)
        case "account": current = false
        case "refresh":
            // Refresh joins the cancelled read before rediscovering the same identity.
            closing = Task { await model.refresh() }
            while model.canViewOriginal { await Task.yield() }
            await Task.yield()
        default: break
        }
        await release.open(); await reading.value; await closing?.value
        #expect((model.originalPreview != nil) == (action == "visible"))
        if action == "visible" {
            #expect(validations == 1)
            await model.checkOriginalScope(); #expect(validations == 2)
            current = false; await model.checkOriginalScope(); #expect(model.originalPreview == nil)
        }
        await model.closeAndWait()
    }

    @Test func originalScopeCheckIsDrainedBeforeClosing() async throws {
        let value = candidate(), entered = ImageFocusEngineTests.Signal(), release = ImageFocusEngineTests.Signal()
        let bytes = UIGraphicsImageRenderer(size: CGSize(width: 8, height: 8)).jpegData(withCompressionQuality: 0.8) { $0.fill(CGRect(x: 0, y: 0, width: 8, height: 8)) }
        let image = try #require(ImageDownsampler.downsampledSendableImage(data: bytes, maxSize: 2048))
        var validations = 0, closed = false
        let model = CaptureNativeRecoveryModel(ownerID: Self.ownerID, isCurrent: { true }, originalRead: { _, _, _ in
            .init(image: image, index: 0, count: 1, validate: {
                validations += 1
                if validations == 2 { await entered.open(); await release.wait() }
            })
        }, discover: { [value] })
        await model.open(); await model.select(value); await model.viewOriginal()
        let checking = Task { await model.checkOriginalScope() }; await entered.wait()
        let closing = Task { await model.closeAndWait(); closed = true }
        while model.state != .closed { await Task.yield() }
        #expect(!closed && model.originalPreview == nil)
        await release.open(); await checking.value; await closing.value
        #expect(closed && model.originalPreview == nil)
    }

    private static let ownerID = UUID(), inventoryID = UUID(), generation = UUID()
    private func candidate(ownerID: UUID? = nil, inventoryID: UUID? = nil,
                           packageID: UUID = UUID()) -> SharedMediaNativeReceivedCandidate {
        .init(profile: .init(ownerID: ownerID ?? Self.ownerID, inventoryID: inventoryID ?? Self.inventoryID, generation: Self.generation,
            storeIdentity: "synthetic", physicalBinding: "synthetic", receiptDigest: "synthetic"),
            packageID: packageID, draftGeneration: UUID(), operationID: UUID(), revision: 1,
            preparedSHA256: String(repeating: "a", count: 64), receivedSHA256: String(repeating: "b", count: 64))
    }
}
