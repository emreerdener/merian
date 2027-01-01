import Foundation
@testable import Merian
import SwiftData
import Testing
import UIKit

@Suite("Initial Capture cold draft recovery", .serialized)
@MainActor
struct CaptureInitialDraftRecoveryTests {
    typealias Store = SharedMediaCaptureArtifactWriterTests.Store

    @Test func freshCameraEditorDoesNotOpenStorageOrAdoptRetainedDrafts() async throws {
        let store = try await Store(), owner = try await store.open()
        let oldDrafts = [makeSession(store, owner: owner), makeSession(store, owner: owner)]
        var oldReceipts: [SharedMediaCaptureDraftJournalReceipt.Snapshot] = []
        for draft in oldDrafts {
            _ = try await draft.retain(itemID: UUID(), bytes: store.bytes, role: .sourceAudio,
                contentType: "audio/wav", context: .init(origin: .microphone, cameraVerticalCenter: nil))
            oldReceipts.append(try #require(draft.journal))
        }
        #expect(await owner.invalidateAndAwaitForAccountTransition())
        let cold = try await store.open()
        var ownerReads = 0
        let access = CaptureInitialDraftAccess(ownerID: store.base.ownerID, requireCurrent: {}) { _ in
            ownerReads += 1
            return cold
        }
        let camera = try access.fresh()
        #expect(ownerReads == 0)
        #expect(camera.journal == nil && camera.sources.isEmpty)
        #expect(oldDrafts.allSatisfy { $0.identity.scanID != camera.identity.scanID && $0.identity.generation != camera.identity.generation })
        let still = cameraStill()
        let staged = try await camera.retainSources([still.request], coalesceNewStill: true)
        let savedPhoto = try #require(staged.first)

        let entries = try await access.savedEntries()
        #expect(entries.count == 3)
        for previous in oldReceipts {
            #expect(entries.first { $0.id == previous.value.generation }?.receipt == previous)
        }
        let selected = try #require(entries.first { $0.identity == oldDrafts[1].identity })
        let resumed = try await access.resume(selected)
        #expect(resumed.journal == oldReceipts[1])
        let original = try #require(resumed.sources.first?.input)
        #expect(try await resumed.read(original) == store.bytes)
        #expect(try await camera.read(savedPhoto) == still.request.bytes)
        #expect(await cold.invalidateAndAwaitForAccountTransition())
    }

    @Test func scanLibraryListsPreviewsAndDiscardsRetainedDrafts() async throws {
        let store = try await Store(), owner = try await store.open()
        let ownerID = store.base.ownerID
        let photo = makeSession(store, owner: owner), audio = makeSession(store, owner: owner)
        let open = makeSession(store, owner: owner), accepted = makeSession(store, owner: owner)
        let still = cameraStill()
        let retained = try await photo.retainSources([still.request], coalesceNewStill: true)
        let input = try #require(retained.first)
        for draft in [audio, open] {
            _ = try await draft.retain(itemID: UUID(), bytes: store.bytes, role: .sourceAudio,
                contentType: "audio/wav", context: .init(origin: .microphone, cameraVerticalCenter: nil))
        }
        let recording = try await accepted.retain(itemID: UUID(), bytes: store.bytes, role: .sourceAudio,
            contentType: "audio/wav", context: .init(origin: .microphone, cameraVerticalCenter: nil))
        let plan = try await accepted.prepare(items: [.audio(recording)])
        _ = try await accepted.accept(context: SharedMediaCaptureSubmissionContextTests.context(plan))

        let library = CaptureLibraryDraftStore()
        let unsaved = CaptureInitialDraftSession.Identity(ownerID: ownerID, scanID: UUID(), generation: UUID())
        let parked = [CaptureInitialDraftAccess.Entry(identity: unsaved, date: nil),
                      .init(identity: photo.identity, date: nil)]
        func read() -> CaptureLibraryDraftStore.Projection {
            library.projection(container: store.container, ownerID: ownerID,
                openGeneration: open.identity.generation, parked: parked)
        }
        let listed = read()
        #expect(Set(listed.drafts.map(\.identity.generation)) == [photo.identity.generation, audio.identity.generation, unsaved.generation])
        #expect(listed.drafts.first { $0.identity == photo.identity }?.receipt == photo.journal)
        #expect(listed.previewSources == [photo.identity.scanID.uuidString.lowercased(): input])
        #expect(library.projection(container: store.container, ownerID: UUID(), openGeneration: nil, parked: []).drafts.isEmpty)
        #expect(read().drafts == listed.drafts)

        await library.loadPreviews([input]) { owner }
        #expect(library.previews[input.id] != nil)
        #expect(owner.isReadyForCaptureSettlement)

        try await photo.discard(itemID: still.request.itemID)
        let remaining = library.projection(container: store.container, ownerID: ownerID,
            openGeneration: open.identity.generation, parked: [])
        #expect(remaining.drafts.map(\.identity) == [audio.identity])
        #expect(library.previews.isEmpty)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
    }

    @Test func acceptedPhotoKeepsItsLibraryPictureWhileStorageCannotBeRead() async throws {
        let store = try await Store(), owner = try await store.open(), ownerID = store.base.ownerID
        let session = makeSession(store, owner: owner), still = cameraStill()
        async let pixels = CaptureInitialPhotoPresentation().prepareStill(still.request.bytes, recipe: still.recipe)
        let input = try #require(try await session.retainSources([still.request], coalesceNewStill: true).first)
        let image = try await CaptureInitialDraftPresentation.newStill(itemID: still.request.itemID, input: input,
            prepared: pixels, receipt: #require(session.journal))
        var staged = StagedCapture(); staged.images = [image]
        let plan = try await session.prepare(items: [.photo(input, still.recipe)])
        _ = try await session.accept(context: SharedMediaCaptureSubmissionContextTests.context(plan))

        let library = CaptureLibraryDraftStore()
        library.remember(staged, journal: try #require(session.journal).value, ownerID: ownerID)
        func read() -> CaptureLibraryDraftStore.Projection {
            library.projection(container: store.container, ownerID: ownerID, openGeneration: nil, parked: [])
        }
        let listed = read()
        #expect(listed.drafts.isEmpty)
        #expect(listed.previewSources == [session.identity.scanID.uuidString.lowercased(): input])
        #expect(library.previews[input.id] === image.uiImage)
        // An upload or identification refuses this read for as long as it runs.
        await library.loadPreviews([input]) {
            Issue.record("Read a stored original for a picture already in memory")
            throw SharedMediaStorageFailure.busy
        }
        #expect(library.previews[input.id] === image.uiImage)
        _ = library.projection(container: store.container, ownerID: UUID(), openGeneration: nil, parked: [])
        #expect(library.previews.isEmpty)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
    }

    @Test func consecutiveCameraStillsStageFromTheirReadyReceiptsAndSurviveReopen() async throws {
        let store = try await Store(), owner = try await store.open()
        let session = makeSession(store, owner: owner)
        let clock = ContinuousClock()
        let photos = [cameraStill(), cameraStill()]
        var originals: [SharedMediaCaptureDraftSourceInput] = []
        for still in photos {
            let start = clock.now
            async let pixels = CaptureInitialPhotoPresentation().prepareStill(still.request.bytes, recipe: still.recipe)
            let saved = try await session.retainSources([still.request], coalesceNewStill: true)
            let input = try #require(saved.first)
            let receipt = try #require(session.journal)
            let image = try await CaptureInitialDraftPresentation.newStill(itemID: still.request.itemID, input: input,
                prepared: pixels, receipt: receipt)
            print("Synthetic ready original and tray projection: \(start.duration(to: clock.now))")
            #expect(receipt.value.sources.count == originals.count + 1)
            #expect(receipt.value.sources.allSatisfy { $0.state == .ready })
            #expect(image.original.id == still.request.itemID)
            #expect(image.original.allowsReframing)
            #expect(image.compressedData.isEmpty && image.displayData.isEmpty)
            #expect(image.uiImage.size.width > 0)
            // The analyzing screen decodes this still; an empty one draws black.
            var staged = StagedCapture(); staged.images = [image]
            let shown = await CaptureInitialDraftPresentation.acceptedStills(staged)
            let shownStill = try #require(shown.first.flatMap(UIImage.init(data:))?.cgImage)
            let source = try #require(image.original.image.cgImage)
            #expect(shown.count == 1 && shownStill.width == shownStill.height && shownStill.width == min(source.width, source.height))
            staged.images = [image.replacing(displayData: Data([1, 2, 3]))]
            #expect(await CaptureInitialDraftPresentation.acceptedStills(staged) == [Data([1, 2, 3])])
            originals.append(input)
        }
        let receipt = try #require(session.journal)
        try await session.updateReview(items: receipt.value.items)
        #expect(owner.requiresCaptureRecovery && !owner.isReadyForCaptureDispatch)
        let still = photos[0]
        // PNG decoders ignore a suffix, but those bytes are a different original.
        let different = try await CaptureInitialPhotoPresentation().prepareStill(still.request.bytes + Data([0]), recipe: still.recipe)
        #expect(throws: SharedMediaStorageFailure.conflict) {
            _ = try CaptureInitialDraftPresentation.newStill(itemID: still.request.itemID, input: originals[0],
                prepared: different, receipt: receipt)
        }
        try await owner.resumeAppCaptureRoot(waitForDraftSlot: true)
        #expect(owner.isReadyForCaptureDraft)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
        let cold = try await store.open()
        try await cold.resumeAppCaptureRoot()
        let restored = try await CaptureInitialDraftSession.discover(owner: cold, ownerID: store.base.ownerID,
            requireCurrent: {}, resolveOwner: { cold })
        #expect(restored.journal == receipt)
        for (input, photo) in zip(originals, photos) {
            #expect(try await restored.read(input) == photo.request.bytes)
        }
        #expect(try store.rows().count == photos.count)
        #expect(await cold.invalidateAndAwaitForAccountTransition())
    }

    /// An import saves like a camera photo and opens Review from memory. The
    /// tile must still match one read back from storage.
    @Test func importedPhotosStageFromMemoryAndMatchTheirStoredOriginals() async throws {
        let store = try await Store(), owner = try await store.open()
        let session = makeSession(store, owner: owner)
        let recipe = SharedMediaNativePreparationRecipe(format: .stillImage, isPro: false, cropDisplaySize: 1,
            quarterTurns: 0, scale: 1, offsetX: 0, offsetY: 0)
        let bytes = PhotoPreparationTestHarness.image()
        var staged: [StagedImage] = [], inputs: [SharedMediaCaptureDraftSourceInput] = []
        for _ in 0..<2 {
            let request = CaptureInitialDraftSession.Retention(itemID: UUID(), bytes: bytes, role: .sourceImage,
                contentType: "image/png", context: .init(origin: .imported, cameraVerticalCenter: nil), review: .photo(recipe))
            async let pixels = CaptureInitialPhotoPresentation().prepareImport(bytes, recipe: recipe)
            let input = try #require(try await session.retainSources([request], coalesceNewStill: true).first)
            // The one-lock save leaves the full root check to the next consumer.
            #expect(owner.requiresCaptureRecovery && !owner.isReadyForCaptureDispatch)
            staged.append(try await CaptureInitialDraftPresentation.newStill(itemID: request.itemID, input: input,
                prepared: pixels, receipt: #require(session.journal)))
            inputs.append(input)
        }
        let receipt = try #require(session.journal)
        #expect(receipt.value.items.map(\.id) == staged.map(\.original.id))
        #expect(receipt.value.sources.allSatisfy { $0.state == .ready })
        let camera = try await CaptureInitialPhotoPresentation().prepareStill(bytes, recipe: cameraStill().recipe)
        #expect(throws: SharedMediaStorageFailure.conflict) {
            _ = try CaptureInitialDraftPresentation.newStill(itemID: staged[0].original.id, input: inputs[0],
                prepared: camera, receipt: receipt)
        }

        try await owner.resumeAppCaptureRoot(waitForDraftSlot: true)
        let stored = try await session.editingPresentation()
        #expect(stored.capture.images.count == staged.count)
        for (tile, reloaded) in zip(staged, stored.capture.images) {
            #expect(tile.original.id == reloaded.original.id && tile.original.isFromGallery)
            #expect(!tile.displayData.isEmpty && tile.displayData == reloaded.displayData)
            #expect(tile.compressedData == reloaded.compressedData)
        }
        await stored.discard()
        #expect(try await session.read(inputs[1]) == bytes)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
    }

    @Test func cameraStillRecoversSameOriginalAfterReadyLedgerAcknowledgementIsLost() async throws {
        let store = try await Store(), owner = try await store.open()
        let session = makeSession(store, owner: owner)
        let still = cameraStill()
        try owner.configureCaptureArtifactWritingForTesting { point in
            if point == .afterReadySave { throw SharedMediaStorageFailure.unavailable }
        }
        await #expect(throws: SharedMediaStorageFailure.unavailable) {
            _ = try await session.retainSources([still.request], coalesceNewStill: true)
        }
        let pending = try #require(session.journal)
        let input = try #require(pending.value.sources.first?.input)
        #expect(pending.value.sources.first?.state == .pending)
        #expect(session.sources.first?.ready == false)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
        let cold = try await store.open()
        try await cold.resumeAppCaptureRoot()
        let recovered = try await CaptureInitialDraftSession.discover(owner: cold, ownerID: store.base.ownerID,
            requireCurrent: {}, resolveOwner: { cold })
        #expect(recovered.sources.first?.input == input)
        #expect(recovered.journal?.value.sources.first?.state == .ready)
        #expect(try await recovered.read(input) == still.request.bytes)
        #expect(try store.rows().count == 1)
        #expect(await cold.invalidateAndAwaitForAccountTransition())
    }

    @Test func nextCameraStillRejectsChangedRetainedBytesBeforeSavingAnotherJournal() async throws {
        let store = try await Store(), owner = try await store.open()
        let session = makeSession(store, owner: owner)
        let first = cameraStill()
        _ = try await session.retainSources([first.request], coalesceNewStill: true)
        let receipt = try #require(session.journal)
        let row = try #require(try store.rows().first)
        let saved = try SharedMediaCaptureArtifactLedger.receipt(row)
        let original = store.directory.appendingPathComponent(saved.request.finalName)
        var changed = first.request.bytes
        changed[0] ^= 1
        try changed.write(to: original)

        let next = cameraStill()
        await #expect(throws: (any Error).self) {
            _ = try await session.retainSources([next.request], coalesceNewStill: true)
        }
        #expect(session.journal == receipt)
        #expect(try store.rows().count == 1)
        #expect(try Data(contentsOf: original) == changed)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
    }

    /// An account was once refused its fifth unfinished capture.
    @Test func captureLimitRefusesTheNextPhotoUntilOneIsDeleted() async throws {
        let store = try await Store(), owner = try await store.open()
        let first = makeSession(store, owner: owner)
        _ = try await first.retainSources([cameraStill().request], coalesceNewStill: true)
        for _ in 1..<PhotoPreparationPolicy.maximumCaptures {
            _ = try await makeSession(store, owner: owner).retainSources([cameraStill().request], coalesceNewStill: true)
        }
        let access = CaptureInitialDraftAccess(ownerID: store.base.ownerID, requireCurrent: {}) { _ in owner }
        #expect(try await access.savedEntries().count == PhotoPreparationPolicy.maximumCaptures)

        let next = cameraStill(), refused = makeSession(store, owner: owner)
        await #expect(throws: SharedMediaStorageFailure.capacity) {
            _ = try await refused.retainSources([next.request], coalesceNewStill: true)
        }
        #expect(refused.journal == nil)
        for itemID in first.sources.map(\.itemID) { try await first.discard(itemID: itemID) }
        // The same photo is then saved by the banner's Retry.
        _ = try await refused.retainSources([next.request])
        #expect(refused.journal?.value.sources.map(\.state) == [.ready])
        #expect(await owner.invalidateAndAwaitForAccountTransition())
    }

    /// Captures that cannot be deleted keep their slots and block new photos.
    /// `marked` and `interrupted` are deletes that stopped part-way.
    @Test(arguments: ["saved", "marked", "interrupted"])
    func deletingCapturesWithChangedTimestampsFreesEverySlot(_ stage: String) async throws {
        let store = try await Store(), owner = try await store.open()
        for _ in 0..<4 {
            let draft = makeSession(store, owner: owner)
            _ = try await draft.retainSources([cameraStill().request], coalesceNewStill: true)
            guard stage != "saved" else { continue }
            let saved = try #require(draft.journal)
            var sources = saved.value.sources
            for index in sources.indices { sources[index].state = .discarding }
            _ = try await owner.saveAppCaptureDraftJournal(scanID: draft.identity.scanID,
                generation: draft.identity.generation, replacing: saved, sources: sources, items: saved.value.items)
            guard stage == "interrupted" else { continue }
            try owner.configureCaptureSourceDiscardForTesting { point in
                if point == .beforeUnlink { throw SharedMediaStorageFailure.unavailable }
            }
            await #expect(throws: SharedMediaStorageFailure.unavailable) {
                try await owner.discardAppCaptureSource(sources[0].input)
            }
            try owner.configureCaptureSourceDiscardForTesting(nil)
        }
        #expect(await owner.invalidateAndAwaitForAccountTransition())
        for name in try FileManager.default.contentsOfDirectory(atPath: store.directory.path) {
            try FileManager.default.setAttributes([.modificationDate: Date(timeIntervalSince1970: 1_700_000_000)],
                ofItemAtPath: store.directory.appendingPathComponent(name).path)
        }
        let cold = try await store.open()
        let access = CaptureInitialDraftAccess(ownerID: store.base.ownerID, requireCurrent: {}) { _ in cold }
        for entry in try await access.savedEntries() {
            let session = try await access.resume(entry)
            for itemID in Set(session.sources.map(\.itemID)) { try await session.discard(itemID: itemID) }
        }
        let library = CaptureLibraryDraftStore().projection(container: store.container, ownerID: store.base.ownerID,
            openGeneration: nil, parked: [])
        #expect(library.drafts.isEmpty)
        #expect(try FileManager.default.contentsOfDirectory(atPath: store.directory.path).isEmpty)
        let next = cameraStill(), session = makeSession(store, owner: cold)
        let input = try #require(try await session.retainSources([next.request], coalesceNewStill: true).first)
        #expect(try await session.read(input) == next.request.bytes)
        #expect(await cold.invalidateAndAwaitForAccountTransition())
    }

    /// Storage refuses every operation while the app has an unsaved edit. A
    /// delete made just then failed once and told the person to try again.
    @Test func deletingAnUnsentCaptureWaitsForAnUnsavedEdit() async throws {
        let store = try await Store(), owner = try await store.open()
        _ = try await makeSession(store, owner: owner).retainSources([cameraStill().request], coalesceNewStill: true)
        let access = CaptureInitialDraftAccess(ownerID: store.base.ownerID, requireCurrent: {}) { _ in owner }
        let entry = try #require(try await access.savedEntries().first)
        let main = store.container.mainContext
        main.autosaveEnabled = false
        main.insert(ScanCollection(name: "Unsaved"))

        await #expect(throws: (any Error).self) { try await access.discard(entry, retries: []) }
        let edit = Task { @MainActor in
            try await Task.sleep(for: .milliseconds(200))
            main.rollback()
        }
        try await access.discard(entry)
        try await edit.value
        #expect(try await access.savedEntries().isEmpty)
        #expect(try FileManager.default.contentsOfDirectory(atPath: store.directory.path).isEmpty)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
    }

    /// The first attempt records its intent, so the receipt in the list is out
    /// of date when the delete is tried again.
    @Test func deleteStoppedPartWayContinuesFromItsSavedReceipt() async throws {
        let store = try await Store(), owner = try await store.open()
        _ = try await makeSession(store, owner: owner).retainSources([cameraStill().request], coalesceNewStill: true)
        let access = CaptureInitialDraftAccess(ownerID: store.base.ownerID, requireCurrent: {}) { _ in owner }
        let entry = try #require(try await access.savedEntries().first)
        let generation = entry.id, scanID = entry.identity.scanID
        var saves = 0
        try owner.configureCaptureDraftJournalForTesting { point in
            guard point == .beforeSave else { return }
            saves += 1
            if saves == 2 { throw SharedMediaStorageFailure.busy }
        }
        try await access.discard(entry, retries: [.milliseconds(10)])
        try owner.configureCaptureDraftJournalForTesting(nil)
        #expect(saves == 3)
        #expect(try await owner.readAppCaptureDraftJournal(scanID: scanID, generation: generation)?.value.phase == .released)
        #expect(try FileManager.default.contentsOfDirectory(atPath: store.directory.path).isEmpty)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
    }

    /// A retry never widens the delete to a photo added after the list was drawn.
    @Test func deleteRetryRefusesACaptureThatGainedAPhoto() async throws {
        let store = try await Store(), owner = try await store.open()
        let draft = makeSession(store, owner: owner)
        _ = try await draft.retainSources([cameraStill().request], coalesceNewStill: true)
        var reads = 0
        let access = CaptureInitialDraftAccess(ownerID: store.base.ownerID, requireCurrent: {}) { _ in
            reads += 1
            if reads == 2 {
                _ = try await draft.retainSources([self.cameraStill().request], coalesceNewStill: true)
                throw SharedMediaStorageFailure.busy
            }
            return owner
        }
        let entry = try #require(try await access.savedEntries().first)
        await #expect(throws: SharedMediaStorageFailure.busy) {
            try await access.discard(entry, retries: [.milliseconds(10)])
        }
        #expect(try await access.savedEntries().first?.receipt?.value.sources.map(\.state) == [.ready, .ready])
        #expect(await owner.invalidateAndAwaitForAccountTransition())
    }

    private func makeSession(_ store: Store, owner: SharedMediaNativeOriginalOwner) -> CaptureInitialDraftSession {
        .init(identity: .init(ownerID: store.base.ownerID, scanID: UUID(), generation: UUID()),
            requireCurrent: {}, resolveOwner: { owner })
    }

    private func cameraStill() -> (request: CaptureInitialDraftSession.Retention, recipe: SharedMediaNativePreparationRecipe) {
        let recipe = SharedMediaNativePreparationRecipe(format: .cameraStill, isPro: false, cropDisplaySize: nil,
            quarterTurns: 0, scale: 1, offsetX: 0, offsetY: 0, cameraVerticalCenter: 0.5)
        return (.init(itemID: UUID(), bytes: PhotoPreparationTestHarness.image(), role: .sourceImage, contentType: "image/png",
            context: .init(origin: .camera, cameraVerticalCenter: 0.5), review: .photo(recipe)), recipe)
    }

    @Test(.timeLimit(.minutes(2))) func acceptedObservationAndInterruptedPhotoVideoJournalsSurviveColdOpen() async throws {
        let store = try await Store(), owner = try await store.open()
        func session() -> CaptureInitialDraftSession {
            .init(identity: .init(ownerID: store.base.ownerID, scanID: UUID(), generation: UUID()), requireCurrent: {}, resolveOwner: { owner })
        }
        let accepted = session(), photo = session(), video = session()
        let audio = try await accepted.retain(itemID: UUID(), bytes: store.bytes, role: .sourceAudio,
            contentType: "audio/wav", context: .init(origin: .microphone, cameraVerticalCenter: nil))
        let plan = try await accepted.prepare(items: [.audio(audio)])
        _ = try await accepted.accept(context: SharedMediaCaptureSubmissionContextTests.context(plan))
        let acceptedJournal = try #require(try await owner.readAppCaptureDraftJournal(scanID: plan.scanID, generation: plan.generation))
        #expect(acceptedJournal.value.phase == .accepted)
        let photoBytes = PhotoPreparationTestHarness.image()
        let photoInput = try await photo.retain(itemID: UUID(), bytes: photoBytes, role: .sourceImage,
            contentType: "image/jpeg", context: .init(origin: .imported, cameraVerticalCenter: nil),
            review: .photo(.init(format: .stillImage, isPro: false, cropDisplaySize: nil,
                quarterTurns: 0, scale: 1, offsetX: 0, offsetY: 0)))
        try owner.configureCaptureArtifactWritingForTesting { if $0 == .afterReadySave { throw SharedMediaStorageFailure.unavailable } }
        await #expect(throws: (any Error).self) {
            _ = try await video.retain(itemID: UUID(), bytes: store.bytes, role: .sourceVideo,
                contentType: "video/mp4", context: .init(origin: .camera, cameraVerticalCenter: 0.5),
                review: .video(.init(duration: 2, isPro: true, composingCenter: 0.5,
                    scale: 1, offsetX: 0, offsetY: 0, displaySize: nil, quarterTurns: 0)))
        }
        let journals = [acceptedJournal, try #require(photo.journal), try #require(video.journal)]
        let videoInput = try #require(video.sources.first?.input)
        try owner.configureCaptureArtifactWritingForTesting()
        #expect(await owner.invalidateAndAwaitForAccountTransition())
        let cold = try await store.open()
        try await cold.resumeAppCaptureRoot()
        #expect(try await cold.selectAppCaptureDraftForRestore() == .ambiguous)
        for saved in journals {
            #expect(try await cold.readAppCaptureDraftJournal(scanID: saved.value.scanID, generation: saved.value.generation) == saved)
        }
        #expect(try await cold.readAppCaptureSource(photoInput) == photoBytes)
        let pendingVideo = try #require(try await cold.readAppCaptureDraftJournal(scanID: videoInput.scanID, generation: videoInput.submissionGeneration))
        #expect(pendingVideo.value.sources.first?.state == .pending)
        let restoredVideo = try await CaptureInitialDraftSession.reopen(pendingVideo, requireCurrent: {}, resolveOwner: { cold })
        #expect(restoredVideo.journal?.value.revision == pendingVideo.value.revision + 1)
        #expect(restoredVideo.journal?.value.sources.first?.state == .ready)
        #expect(try await restoredVideo.read(videoInput) == store.bytes)
        #expect(try ModelContext(store.container).fetchCount(FetchDescriptor<OfflineQueuedScan>()) == 1)
        // Root workflows intentionally require fresh qualification before a
        // subsequent feature admission can publish readiness again.
        #expect(cold.requiresCaptureRecovery)
        try await cold.resumeAppCaptureRoot()
        #expect(cold.isReadyForCaptureDraft)
        #expect(await cold.invalidateAndAwaitForAccountTransition())
    }

    @Test(arguments: SharedMediaCaptureDraftJournalBoundary.allCases)
    func recoveryPromotionSurvivesLostAcknowledgement(_ fault: SharedMediaCaptureDraftJournalBoundary) async throws {
        let store = try await Store(), owner = try await store.open()
        let input = CaptureDraftSourceBindingTests().source(store), itemID = UUID()
        let pending = try await owner.saveAppCaptureDraftJournal(scanID: input.scanID, generation: input.submissionGeneration,
            replacing: nil, sources: [.init(itemID: itemID, input: input, state: .pending)],
            items: [.audio(id: itemID, source: input.id)])
        _ = try await owner.materializeAppCaptureSource(input, bytes: store.bytes)
        var reached = false
        try owner.configureCaptureDraftJournalForTesting { point in
            if point == fault { reached = true; throw SharedMediaStorageFailure.unavailable }
        }
        do {
            let reply = try await owner.recoverReadyAppCaptureDraft(pending)
            #expect(fault == .afterSave && reply.value.sources.first?.state == .ready)
        } catch { #expect(fault != .afterSave) }
        #expect(reached)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
        let cold = try await store.open()
        try await cold.resumeAppCaptureRoot()
        let page = try await cold.captureDraftJournalPage()
        let discovered = try #require(page.drafts.first)
        #expect(discovered.value.sources.first?.state == (fault == .beforeSave ? .pending : .ready))
        let recovered = try await CaptureInitialDraftSession.reopen(discovered, requireCurrent: {}, resolveOwner: { cold })
        #expect(recovered.journal?.value.revision == pending.value.revision + 1)
        #expect(try await recovered.read(input) == store.bytes)
        #expect(try store.rows().count == 1)
        #expect(await cold.invalidateAndAwaitForAccountTransition())
    }

    @Test func coldReopenAcknowledgesOnlyTheAlreadyCommittedOriginal() async throws {
        let store = try await Store(), owner = try await store.open()
        let input = CaptureDraftSourceBindingTests().source(store), itemID = UUID()
        let pending = try await owner.saveAppCaptureDraftJournal(scanID: input.scanID, generation: input.submissionGeneration,
            replacing: nil, sources: [.init(itemID: itemID, input: input, state: .pending)],
            items: [.audio(id: itemID, source: input.id)])
        _ = try await owner.materializeAppCaptureSource(input, bytes: store.bytes)
        // Process death after original commit but before review acknowledgement.
        #expect(await owner.invalidateAndAwaitForAccountTransition())
        let cold = try await store.open()
        try await cold.resumeAppCaptureRoot()
        let recovered = try await CaptureInitialDraftSession.discover(owner: cold, ownerID: store.base.ownerID,
            requireCurrent: {}, resolveOwner: { cold })
        #expect(recovered.sources.first?.input == input && recovered.sources.first?.ready == true)
        #expect(recovered.journal?.value.revision == pending.value.revision + 1)
        #expect(try await recovered.read(input) == store.bytes)
        #expect(try store.rows().count == 1)
        #expect(await cold.invalidateAndAwaitForAccountTransition())
    }

    @Test func timestampChangeDoesNotBlockColdCaptureOrRewriteTheRetainedReceipt() async throws {
        let store = try await Store(), owner = try await store.open()
        let photo = PhotoPreparationTestHarness.image()
        let draft = CaptureInitialDraftSession(identity: .init(ownerID: store.base.ownerID,
            scanID: UUID(), generation: UUID()), requireCurrent: {}, resolveOwner: { owner })
        let first = try await draft.retain(itemID: UUID(), bytes: photo, role: .sourceImage,
            contentType: "image/jpeg", context: .init(origin: .imported, cameraVerticalCenter: nil),
            review: .photo(.init(format: .stillImage, isPro: false, cropDisplaySize: nil,
                quarterTurns: 0, scale: 1, offsetX: 0, offsetY: 0)))
        let journal = try #require(draft.journal)
        let row = try #require(try store.rows().first)
        let receipt = try #require(row.stageReceiptData)
        let final = store.directory.appendingPathComponent(first.id.uuidString.lowercased())
        #expect(await owner.invalidateAndAwaitForAccountTransition())
        try FileManager.default.setAttributes([.modificationDate: Date(timeIntervalSince1970: 1_700_000_000)],
            ofItemAtPath: final.path)
        let cold = try await store.open()
        try await cold.resumeAppCaptureRoot()
        #expect(cold.isReadyForCaptureDraft)
        let recovered = try await CaptureInitialDraftSession.discover(owner: cold, ownerID: store.base.ownerID,
            requireCurrent: {}, resolveOwner: { cold })
        #expect(recovered.journal == journal)
        #expect(try await recovered.read(first) == photo)
        let next = try await recovered.retain(itemID: UUID(), bytes: photo, role: .sourceImage,
            contentType: "image/jpeg", context: .init(origin: .camera, cameraVerticalCenter: 0.5),
            review: .photo(.init(format: .cameraStill, isPro: false, cropDisplaySize: nil,
                quarterTurns: 0, scale: 1, offsetX: 0, offsetY: 0, cameraVerticalCenter: 0.5)))
        #expect(next.id != first.id)
        #expect(try await recovered.read(next) == photo)
        #expect(try store.rows().first(where: { $0.id == first.id })?.stageReceiptData == receipt)
        #expect(try Data(contentsOf: final) == photo)
        #expect(await cold.invalidateAndAwaitForAccountTransition())
    }

    @Test func draftDiscoveryWaitsForAnActiveRootAndAnAbandonedWaitCannotOpenIt() async throws {
        let store = try await Store(), owner = try await store.open()
        let draft = CaptureInitialDraftSession(identity: .init(ownerID: store.base.ownerID,
            scanID: UUID(), generation: UUID()), requireCurrent: {}, resolveOwner: { owner })
        let source = try await draft.retain(itemID: UUID(), bytes: store.bytes, role: .sourceAudio,
            contentType: "audio/wav", context: .init(origin: .microphone, cameraVerticalCenter: nil))
        let journal = try #require(draft.journal)
        let entered = AsyncStream<Void>.makeStream(), release = AsyncStream<Void>.makeStream()
        defer { release.continuation.finish() }
        let active = Task {
            defer { entered.continuation.finish() }
            try await owner.captureRootWorkflow { _ in
                entered.continuation.yield(())
                _ = await release.stream.first { _ in true }
            }
        }
        guard await entered.stream.first(where: { _ in true }) != nil else {
            try await active.value
            Issue.record("The other root operation never entered")
            return
        }
        await #expect(throws: SharedMediaStorageFailure.closed) { try await owner.resumeAppCaptureRoot() }
        let cancelled = Task { try await owner.captureDraftJournalPage() }
        cancelled.cancel()
        await #expect(throws: CancellationError.self) { _ = try await cancelled.value }
        let requested = AsyncStream<Void>.makeStream()
        let waiting = Task {
            requested.continuation.yield(())
            requested.continuation.finish()
            try await owner.resumeAppCaptureRoot(waitForDraftSlot: true)
            return try await owner.captureDraftJournalPage()
        }
        _ = await requested.stream.first { _ in true }
        // A valid startup audit can hold the root past the old five-second deadline.
        try await Task.sleep(for: .seconds(6))
        release.continuation.finish()
        try await active.value
        #expect(try await waiting.value.drafts == [journal])
        #expect(try await draft.read(source) == store.bytes)
        #expect(try store.rows().count == 1)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
    }

    @Test func waitingRestoreTakesPriorityAndCancellationReopensAdmission() async throws {
        let admission = SharedMediaCaptureDraftAdmission()
        let entered = AsyncStream<Void>.makeStream()
        let waiter = Task {
            try await admission.waitUntilAvailable(isBusy: {
                entered.continuation.yield(())
                return true
            }, isCurrent: { true })
        }
        _ = await entered.stream.first { _ in true }
        #expect(!admission.permits(nil))

        waiter.cancel()
        await #expect(throws: CancellationError.self) { _ = try await waiter.value }
        #expect(admission.permits(nil))
    }

    @Test func coldDiscoveryRestoresExactItemsAndLastRemovalClearsNotes() async throws {
        let store = try await Store(), owner = try await store.open()
        let input = CaptureDraftSourceBindingTests().source(store), itemID = UUID(), noteID = UUID()
        let items: [SharedMediaCaptureDraftJournal.Item] = [
            .description(id: noteID, text: "Synthetic retained note"), .audio(id: itemID, source: input.id)
        ]
        let pending = try await owner.saveAppCaptureDraftJournal(scanID: input.scanID, generation: input.submissionGeneration,
            replacing: nil, sources: [.init(itemID: itemID, input: input, state: .pending)], items: items)
        _ = try await owner.materializeAppCaptureSource(input, bytes: store.bytes)
        let ready = try await owner.saveAppCaptureDraftJournal(scanID: input.scanID, generation: input.submissionGeneration,
            replacing: pending, sources: [.init(itemID: itemID, input: input, state: .ready)], items: items)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
        let cold = try await store.open()
        try await cold.resumeAppCaptureRoot()
        let page = try await cold.captureDraftJournalPage()
        #expect(page.drafts == [ready] && page.nextCursor == nil)
        let restored = try await CaptureInitialDraftSession.reopen(ready, requireCurrent: {}, resolveOwner: { cold })
        #expect(restored.identity.scanID == input.scanID && restored.identity.generation == input.submissionGeneration)
        #expect(restored.journal == ready && restored.sources.map(\.itemID) == [itemID])
        #expect(try await restored.read(input) == store.bytes)
        try await restored.discard(itemID: itemID)
        #expect(restored.sources.isEmpty && restored.journal?.value.items.isEmpty == true)
        #expect(restored.journal?.value.phase == .released)
        let terminalPage = try await cold.captureDraftJournalPage()
        #expect(terminalPage.drafts.isEmpty)
        #expect(await cold.invalidateAndAwaitForAccountTransition())
    }

    @Test func staleDiscoveryCannotReopenOrReplaceAChangedDraft() async throws {
        let store = try await Store(), owner = try await store.open()
        let input = CaptureDraftSourceBindingTests().source(store), itemID = UUID()
        let sources: [SharedMediaCaptureDraftJournal.Source] = [.init(itemID: itemID, input: input, state: .pending)]
        let initial = try await owner.saveAppCaptureDraftJournal(scanID: input.scanID, generation: input.submissionGeneration,
            replacing: nil, sources: sources, items: [.audio(id: itemID, source: input.id)])
        let changed = try await owner.saveAppCaptureDraftJournal(scanID: input.scanID, generation: input.submissionGeneration,
            replacing: initial, sources: sources,
            items: [.audio(id: itemID, source: input.id), .description(id: UUID(), text: "Synthetic later edit")])
        await #expect(throws: (any Error).self) {
            _ = try await CaptureInitialDraftSession.reopen(initial, requireCurrent: {}, resolveOwner: { owner })
        }
        #expect(try await owner.readAppCaptureDraftJournal(scanID: input.scanID, generation: input.submissionGeneration) == changed)
        let restored = try await CaptureInitialDraftSession.reopen(changed, requireCurrent: {}, resolveOwner: { owner })
        #expect(restored.sources.count == 1 && restored.sources.first?.ready == false)
        await #expect(throws: (any Error).self) { _ = try await restored.read(input) }
        try await restored.discard(itemID: itemID)
        #expect(restored.journal?.value.phase == .released)
        #expect(try store.rows().isEmpty)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
    }

    @Test func secondStillKeepsFieldNotesLastAcrossReopenAndIdentify() async throws {
        let store = try await Store(), owner = try await store.open()
        let session = makeSession(store, owner: owner)
        let workspace = CaptureWorkspaceViewModel(diContainer: .preview, preparedImageLoader: { _ in nil }, prewarmHeadersOnInit: false)
        let first = cameraStill().request, second = cameraStill().request
        let note = StagedObservationContext(context: .init(freeText: "Synthetic field note"))
        _ = try await session.retainSources([first], coalesceNewStill: true)
        workspace.stagedCapture.observationContexts = [note]
        try await workspace.persistInitialDraftNotes(session)
        _ = try await session.retainSources([second], coalesceNewStill: true)
        try await workspace.persistInitialDraftNotes(session)

        let saved = try #require(session.journal)
        #expect(saved.value.items.map(\.id) == [first.itemID, second.itemID, note.id])
        try await workspace.persistInitialDraftNotes(session)
        #expect(session.journal == saved)
        #expect(await owner.invalidateAndAwaitForAccountTransition())

        let cold = try await store.open()
        try await cold.resumeAppCaptureRoot()
        let reopened = try await CaptureInitialDraftSession.reopen(saved, requireCurrent: {}, resolveOwner: { cold })
        let plan = try await reopened.prepareReview()
        #expect(plan.items.last == .description(note.context.freeText))
        #expect(plan.uploads.filter { $0.role == .sourceImage }.map(\.itemIndex) == [0, 1])
        #expect(await cold.invalidateAndAwaitForAccountTransition())
    }

    @Test func optionalReviewPersistsOrderingAndNotesWithoutConfirmingItems() async throws {
        let store = try await Store(), owner = try await store.open()
        let session = CaptureInitialDraftSession(identity: .init(ownerID: store.base.ownerID,
            scanID: store.input.scanID, generation: store.input.submissionGeneration), requireCurrent: {}, resolveOwner: { owner })
        let firstID = UUID(), secondID = UUID(), noteID = UUID()
        let first = try await session.retain(itemID: firstID, bytes: store.bytes, role: .sourceAudio,
            contentType: "audio/wav", context: .init(origin: .microphone, cameraVerticalCenter: nil))
        let second = try await session.retain(itemID: secondID, bytes: store.bytes, role: .sourceAudio,
            contentType: "audio/wav", context: .init(origin: .microphone, cameraVerticalCenter: nil))
        let ordered: [SharedMediaCaptureDraftJournal.Item] = [.audio(id: secondID, source: second.id),
            .description(id: noteID, text: "Synthetic edited note"), .audio(id: firstID, source: first.id)]
        try await session.updateReview(items: ordered)
        let saved = try #require(session.journal)
        await #expect(throws: (any Error).self) { try await session.updateReview(items: Array(ordered.prefix(2))) }
        #expect(session.journal == saved)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
        let cold = try await store.open()
        try await cold.resumeAppCaptureRoot()
        let restored = try await CaptureInitialDraftSession.reopen(saved, requireCurrent: {}, resolveOwner: { cold })
        #expect(restored.journal?.value.items == ordered)
        let plan = try await restored.prepare(items: [.audio(second), .description("Synthetic edited note"), .audio(first)])
        #expect(plan.uploads.map(\.artifact.mediaID) == [second.mediaID, first.mediaID])
        await #expect(throws: (any Error).self) { try await restored.updateReview(items: ordered) }
        #expect(await cold.invalidateAndAwaitForAccountTransition())
    }
}
