import Foundation
import os
import SwiftData
import Testing
@testable import Merian

private final class InitialBindingFixtureAnchor: NSObject {}

@Suite("Original server facts stay closed", .serialized)
@MainActor
struct SharedMediaNativeInitialBindingFoundationTests {
    typealias Row = SharedMediaNativeReceivingIntentGraph.Row
    typealias Fixture = SharedMediaNativeReleaseLiveFixture
    typealias Intent = SharedMediaNativeReceivingIntent
    private var variants: [(Data?, String?)] {
        [(Data(), nil), (nil, ""), (Data([0, 1, 255]), String(repeating: "a", count: 64))]
    }

    @Test func retainedAISelectionFreezesHistoricalProvenanceAndCopiesChildOwnedInputs() async throws {
        let (store, owner, prepared, allocation) = try await allocatedFixture()
        let reply = try originalAcknowledgement(allocation)
        let admission = try #require(await owner.recoverAppInitialAdmission(prepared) { _, _ in reply })
        let acquisition = try completionAcquisition(admission)
        _ = try await owner.recoverAppInitialCompletion(prepared) { _, _ in acquisition }
        _ = try #require(await owner.applyAppInitialResult(prepared) { _, _ in acquisition })
        let baselineID = try await enrollInitialFixture(store, prepared: prepared, acquisition: acquisition, advancedSelection: true)
        _ = try #require(await owner.acknowledgeAppInitialHistory(prepared) { _, _ in acquisition })
        let source = try ObservationReanalysisSource.capture(observationID: prepared.observationID,
            analysisID: baselineID, ownerID: store.ownerID, container: store.container)
        #expect(source.photos.isEmpty && source.evidence.isEmpty)
        let account = ObservationHistoryCloudClient(begin: { expected in
            #expect(expected == store.ownerID)
            return AccountBoundWorkLease(id: UUID(), session: AuthTransitionSession(userID: expected, isAnonymous: false))
        }, isCurrent: { _ in true }, finish: { _ in }, fetch: { _ in throw ObservationHistoryError.unavailable })
        let loader = CaptureReanalysisEvidenceLoader(account: account, retainedOwner: { owner }, loadPhoto: { _, _, _ in
            Issue.record("Native AI input must never resolve a protected server reference"); throw MerianError.invalidResponse
        })
        let expected = try await owner.readRetainedAppPhotos(prepared, role: .ai)
        let input = try #require(await loader.retained(source: source, container: store.container, isCurrent: { true }))
        #expect(input.photos.map { $0.bytes } == expected.photos.map(\.bytes))
        #expect(input.photos.map { $0.photo.pairID } == expected.photos.map(\.pairID))
        let frozen = try SharedMediaNativeFrozenCohort.decode(prepared.cohort.bytes)
        let frozenFocus = try frozen.entries.map { try SharedMediaNativeDerivativeIntent.decode($0.intent.bytes).focus }
        #expect(input.photos.map { $0.photo.focusRegion } == frozenFocus)
        #expect(throws: (any Error).self) { try input.selection([UUID()]) }
        let context = store.context(), scan = try Fixture.one(context, FetchDescriptor<LocalScanRecord>())
        let selectedID = try #require(scan.selectedAnalysisID.flatMap(UUID.init(uuidString:)))
        let otherSource = try ObservationReanalysisSource.capture(observationID: prepared.observationID,
            analysisID: selectedID, ownerID: store.ownerID, container: store.container)
        #expect(try await loader.retained(source: otherSource, container: store.container, isCurrent: { true }) == nil)
        let laterSelection = UUID().uuidString.lowercased()
        scan.selectedAnalysisID = laterSelection; scan.observationStateRevision = 9
        scan.fieldNotes = "Mutable parent text must not become submitted evidence"; try context.save()
        try input.validate(container: store.container)
        var current = true
        await #expect(throws: (any Error).self) {
            _ = try await ObservationReanalysisRetainedInput.read(source: source, container: store.container,
                owner: { current = false; return owner }, isCurrent: { current })
        }
        let root = try ObservationReanalysisFileStoreTests().directory()
        defer { try? FileManager.default.removeItem(at: root) }
        let producer = ObservationReanalysisProducer(files: .init(documents: root), ownership: .init(), account: account,
            loadOriginal: { _, _, _ in Issue.record("Retained input became a server original"); throw MerianError.invalidResponse })
        let editor = CaptureReanalysisEditor(source: source, container: store.container, account: account,
            loader: loader, producer: producer, isCurrent: { true }, requestSubmitted: { _ in }, requestCleanup: {})
        #expect(!editor.canContinue)
        await editor.loadSelection() // Continue wins scheduling before the view's discovery task.
        #expect(editor.phase == .choosing && editor.capture.isEmpty)
        await editor.loadRetainedOptions()
        #expect(editor.canContinue)
        #expect(editor.retainedPhotoIDs == expected.photos.map(\.pairID) && editor.selectedPhotoIDs.isEmpty)
        for id in editor.retainedPhotoIDs { editor.toggle(id) }
        await editor.loadSelection()
        #expect(editor.phase == .editing && editor.capture.images.count == expected.photos.count)
        #expect(editor.capture.observationContexts.map { $0.context.freeText } == ["Exact submitted supporting description"])
        let capture = editor.capture
        for (image, value) in zip(capture.images, input.photos) {
            #expect(image.compressedData == value.bytes && image.photoOriginalReference == nil)
            #expect(image.focusRegion == value.photo.focusRegion)
            #expect(image.reanalysisProvenance == .retained(value.photo, edited: false))
            #expect(image.replacing(compressedData: image.compressedData).reanalysisProvenance == .retained(value.photo, edited: true))
            #expect(throws: (any Error).self) {
                try ObservationReanalysisPreparationPlan(source: source, choices: [.photo(.retained(value.photo, Data([0]), edited: false))])
            }
        }
        let session = CaptureReanalysisSession(source: source, generation: UUID())
        let deletion = PendingCloudDeletionTask(scanId: prepared.observationID.uuidString.lowercased())
        context.insert(deletion); try context.save()
        #expect(throws: (any Error).self) {
            try session.preparation(capture: capture, generation: session.generation, container: store.container)
        }
        #expect(session.plan == nil)
        context.delete(deletion); try context.save()
        let plan = try session.preparation(capture: capture, generation: session.generation, container: store.container)
        let originalJobs = try context.fetchCount(FetchDescriptor<OfflineJobRecord>())
        scan.sharedMediaConsumerID = UUID(); try context.save()
        await #expect(throws: (any Error).self) {
            _ = try await session.stage(capture: capture, generation: session.generation, container: store.container,
                producer: producer, action: .submit, isCurrent: { true })
        }
        #expect(try store.context().fetchCount(FetchDescriptor<OfflineJobRecord>()) == originalJobs)
        scan.sharedMediaConsumerID = prepared.bindingID; try context.save()
        let result = try await session.stage(capture: capture, generation: session.generation, container: store.container,
            producer: producer, action: .submit, isCurrent: { true })
        guard case let .submitted(submission) = result else { Issue.record("Expected a durable submitted child"); return }
        #expect(submission.draft.identity.sourceAnalysisID == baselineID && submission.draft.identity.analysisID == plan.analysisID)
        #expect(submission.draft.identity.analysisID != baselineID)
        for path in submission.draft.photoPaths { #expect(FileManager.default.fileExists(atPath: root.appendingPathComponent(path).path)) }
        let childJobCount = try store.context().fetchCount(FetchDescriptor<OfflineJobRecord>())
        // Once the exact draft/files are owned by the child, retry never needs a
        // fresh native read or current native binding. Source/account fences stay.
        scan.sharedMediaConsumerID = UUID(); try context.save()
        _ = try await session.stage(capture: capture, generation: session.generation, container: store.container,
            producer: producer, action: .submit, isCurrent: { true })
        #expect(try session.plan?.analysisID == plan.analysisID && store.context().fetchCount(FetchDescriptor<OfflineJobRecord>()) == childJobCount)
        scan.sharedMediaConsumerID = prepared.bindingID; try context.save()
        let saved = try Fixture.one(store.context(), FetchDescriptor<LocalScanRecord>())
        #expect(saved.selectedAnalysisID == laterSelection && saved.observationStateRevision == 9)
        #expect(try store.context().fetchCount(FetchDescriptor<LocalAnalysisRecord>()) == 2)
        editor.invalidate(); #expect(editor.retainedPhotoIDs.isEmpty && editor.capture.isEmpty)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
    }

    @Test func retainedPhotoChildRecoversOnceAndHistorySelectionUndoPreservesBothVersions() async throws {
        var phase = "applying original"
        defer { if phase != "complete" { print("Retained photo journey stopped: " + phase) } }
        let (store, owner, prepared, allocation) = try await allocatedFixture()
        let reply = try originalAcknowledgement(allocation)
        let admission = try #require(await owner.recoverAppInitialAdmission(prepared) { _, _ in reply })
        let acquisition = try completionAcquisition(admission)
        _ = try await owner.recoverAppInitialCompletion(prepared) { _, _ in acquisition }
        _ = try #require(await owner.applyAppInitialResult(prepared) { _, _ in acquisition })
        let displayed = try ObservationHistoryEnrollmentService.baseline(observation: prepared.observationID, container: store.container)
        #expect(displayed.isPristineNativeReview)
        phase = "enrolling original"
        let baselineID = try await enrollInitialFixture(store, prepared: prepared, acquisition: acquisition)
        phase = "acknowledging original"
        _ = try #require(await owner.acknowledgeAppInitialHistory(prepared) { _, _ in acquisition })
        phase = "reading acknowledged review"
        let enrolled = try ObservationHistoryStateSyncService.displayBaseline(observation: prepared.observationID, container: store.container)
        #expect(enrolled.retainsIdentification(of: displayed))
        let restoredClear = try ConfirmedSpeciesReview.restoring(enrolled.species)
        let clear = try #require(restoredClear)
        #expect(clear.revision == 0 && clear.identity == nil && clear.userReviewState == .unreviewed && enrolled.ai == nil)
        try await checkPreservedChild(store: store, owner: owner, prepared: prepared, baselineID: baselineID)
        phase = "complete"
    }

    private func checkPreservedChild(store: SharedMediaNativeAppMetadataTests.Store, owner: SharedMediaNativeOriginalOwner,
                                     prepared: Intent.Prepared, baselineID: UUID, expectedAI: [Data]? = nil,
                                     expectedDescriptions: [String]? = nil) async throws {
        var phase = "capturing original"
        defer { if phase != "complete" { print("Retained child journey stopped: " + phase) } }
        let source = try ObservationReanalysisSource.capture(observationID: prepared.observationID,
            analysisID: baselineID, ownerID: store.ownerID, container: store.container)
        let account = ObservationReanalysisProducerTests().account()
        let loader = CaptureReanalysisEvidenceLoader(account: account, retainedOwner: { owner })
        phase = "loading retained evidence"
        let input = try #require(await loader.retained(source: source, container: store.container, isCurrent: { true }))
        let originalMedia = input.photos.map { $0.bytes }
        if let expectedAI { #expect(originalMedia == expectedAI) }
        if let expectedDescriptions {
            #expect(input.descriptions.map { Data($0.utf8) } == expectedDescriptions.map { Data($0.utf8) })
        }
        let capture = try await loader.load(input, selected: Set(input.photos.map { $0.photo.pairID }),
            container: store.container, isCurrent: { true })
        let root = try ObservationReanalysisFileStoreTests().directory()
        defer { try? FileManager.default.removeItem(at: root) }
        let files = ObservationReanalysisFileStore(documents: root)
        let producer = ObservationReanalysisProducer(files: files, ownership: .init(), account: account)
        let session = CaptureReanalysisSession(source: source, generation: UUID())
        phase = "submitting child"
        let staged = try await session.stage(capture: capture, generation: session.generation, container: store.container,
            producer: producer, action: .submit, isCurrent: { true })
        guard case let .submitted(submitted) = staged else { Issue.record("Expected submitted child"); return }
        let clock = Date(timeIntervalSince1970: 1_780_000_000)
        let advisory = ObservationReanalysisAdmission(account: account, preflight: { request, expectedOwner, validate in
            try validate(); #expect(expectedOwner == store.ownerID)
            #expect(request.analysisID == submitted.draft.identity.analysisID)
            return IdentificationDispatchAuthorization(recipient: .gemini, validate: validate)
        }, now: { clock })
        phase = "admitting child"
        let admitted = try await advisory.admit(submitted.draft, container: store.container, isCurrent: { true })
        let request = admitted.intent.request
        var (_, result) = try ObservationReanalysisResultTests().fixture()
        let body = try #require(JSONSerialization.jsonObject(with: request.body) as? [String: Any])
        for key in ["observation_id", "analysis_id", "source_analysis_id", "request_digest", "evidence_manifest"] { result[key] = body[key] }
        result["ordinal"] = 2
        var identification = try #require(result["result"] as? [String: Any])
        identification["scan_id"] = source.observationID.uuidString.lowercased(); result["result"] = identification
        let resultBytes = try JSONSerialization.data(withJSONObject: result, options: [.sortedKeys])
        _ = try ObservationReanalysisResult.decode(resultBytes, matching: request)
        var phases: [String] = [], executed = false
        let dependencies = ObservationReanalysisExecutor.Dependencies(recover: { saved, validate in
            try validate(); #expect(saved.request.body == request.body); phases.append("recover")
            return executed ? resultBytes : nil
        }, authorize: { saved, validate in
            try validate(); #expect(saved == admitted.intent); phases.append("authorize")
            return IdentificationDispatchAuthorization(recipient: .gemini, validate: validate)
        }, read: { draft, validate in
            phases.append("read")
            return try await files.readPhotos(draft: draft, validateBeforeRead: validate, validateBeforeReturn: validate)
        }, upload: { upload, expectedOwner, validate in
            try validate(); #expect(expectedOwner == store.ownerID); phases.append("upload")
            let value = try upload.prepare()
            return .init(observationID: value.observationID, analysisID: value.analysisID, items: value.references)
        }, analyze: { saved, authorization in
            try authorization.validate(); #expect(saved == admitted.intent && !executed)
            phases.append("analyze"); executed = true
            throw URLError(.networkConnectionLost) // Server outcome exists, its reply is lost.
        })
        var executor = ObservationReanalysisExecutor(dependencies: dependencies, account: account, now: { clock })
        phase = "executing child"
        guard case .waiting = try await executor.execute(admitted, admission: .initial, container: store.container,
            isCurrent: { true }) else { Issue.record("Expected exact unresolved child"); return }
        let waiting = try ObservationReanalysisExecutionStore.read(admitted.intent.identity, container: store.container, isCurrent: { true })
        #expect(waiting.intent.request.body == request.body && waiting.dispatch != .ready)
        let next = try #require(waiting.nextRun); executor.now = { next }
        phase = "recovering child"
        guard case .completed = try await executor.execute(waiting, admission: .dueRetry, container: store.container,
            isCurrent: { true }) else { Issue.record("Expected recovered immutable result"); return }
        #expect(phases == ["recover", "authorize", "read", "upload", "analyze", "recover"])
        try await checkChildSelectionUndo(store: store, prepared: prepared, source: source,
            baselineID: baselineID, child: request.analysisID, resultBytes: resultBytes, account: account)
        phase = "rereading original media"
        let retained = try await owner.readRetainedAppPhotos(prepared, role: .ai)
        #expect(retained.photos.map(\.bytes) == originalMedia)
        #expect(await owner.invalidateAndAwaitForAccountTransition())
        phase = "complete"
    }

    @Test func initialHistorySubmitsFreshAudioChildAndRecoversWithoutReplacingSource() async throws {
        let (store, owner, prepared, allocation) = try await allocatedFixture()
        let acknowledgement = try originalAcknowledgement(allocation)
        let admission = try #require(await owner.recoverAppInitialAdmission(prepared) { _, _ in acknowledgement })
        let acquisition = try completionAcquisition(admission)
        _ = try await owner.recoverAppInitialCompletion(prepared) { _, _ in acquisition }
        _ = try #require(await owner.applyAppInitialResult(prepared) { _, _ in acquisition })
        let baselineID = try await enrollInitialFixture(store, prepared: prepared, acquisition: acquisition)
        _ = try #require(await owner.acknowledgeAppInitialHistory(prepared) { _, _ in acquisition })
        #expect(try NativeInitialHistoryBaseline.read(prepared, context: store.context())?.association.baselineAnalysisID == baselineID)
        let target = HistoricalReanalysisTarget(observationID: prepared.observationID, analysisID: baselineID, ownerID: store.ownerID)
        let source = try ObservationReanalysisSource.captureForAudio(observationID: prepared.observationID,
            analysisID: baselineID, ownerID: store.ownerID, container: store.container)
        #expect(source.audio == nil) // The initial baseline supplies identity, not the new WAV.
        let wav = makeInferenceTestPCM16WAVData(sampleRate: 44_100, frameCount: 64, sampleAt: { Int16($0) })
        let before = "  Fresh audio\u{FEFF}\n", after = "e\u{301} 🐾\u{0}"
        let root = try ObservationReanalysisFileStoreTests().directory()
        defer { try? FileManager.default.removeItem(at: root) }
        let inputURL = root.appendingPathComponent("fresh.wav")
        try wav.write(to: inputURL)
        let account = ObservationReanalysisProducerTests().account()
        let queue = ObservationAudioExecutionOwner()
        let exits = AsyncStream<Void>.makeStream()
        defer { exits.continuation.finish() }
        var iterator = exits.stream.makeAsyncIterator()
        var audioSeed: ObservationAudioPreparationTests.Seed?
        var boundary: ObservationAudioExecutionServiceTests.Boundary?
        var outcomes: [ObservationAudioExecutionService.Outcome] = []
        var starts = 0, authorizations = 0
        let composition = PreparedHistoryReanalysisComposition(routes: AppRouteCoordinator(), cloud: account,
            currentOwner: { store.ownerID }, generation: { 1 }, sessionIsCurrent: { $0.userID == store.ownerID },
            preparationOwner: .init(), enrollmentOwner: .init(), containerIsCurrent: { $0 === store.container },
            submitted: { _ in Issue.record("Audio entered photo submission") }, cleanup: {},
            audio: .init(authorize: { ownerID, validate in
                try validate(); #expect(ownerID == store.ownerID); authorizations += 1
                return IdentificationDispatchAuthorization(recipient: .gemini, validate: validate)
            }, start: { key, proof, container, _ in
                starts += 1
                do {
                    #expect(container === store.container && key.snapshot.work.intent.identity.sourceAnalysisID == baselineID)
                    if audioSeed == nil {
                        let seed = ObservationAudioPreparationTests.Seed(container: container, source: source,
                            preparation: proof.preparation, bytes: wav, root: root)
                        #expect(try Data(contentsOf: seed.file) == wav)
                        #expect(proof.preparation.audio.mediaID != baselineID)
                        audioSeed = seed
                        let serviceBoundary = try ObservationAudioExecutionServiceTests.Boundary(seed)
                        let fixtureBytes = try #require(serviceBoundary.bytes)
                        var result = try #require(JSONSerialization.jsonObject(with: fixtureBytes) as? [String: Any])
                        var identification = try #require(result["result"] as? [String: Any])
                        identification["scan_id"] = source.observationID.uuidString.lowercased()
                        result["result"] = identification
                        serviceBoundary.bytes = try JSONSerialization.data(withJSONObject: result, options: [.sortedKeys])
                        _ = try ObservationReanalysisResult.decode(#require(serviceBoundary.bytes), matching: key.snapshot.work.intent.request)
                        serviceBoundary.hook = { phase in
                            if phase == "analyze" { throw URLError(.networkConnectionLost) }
                        }
                        boundary = serviceBoundary
                    }
                    let serviceBoundary = try #require(boundary)
                    #expect(proof.preparation == audioSeed?.preparation)
                    return queue.start(key, account: account, isCurrent: { true }, operation: { scope in
                        let result = await serviceBoundary.service.run(key.snapshot, proof: proof, container: container,
                            scope: scope, cleanup: serviceBoundary.cleanup)
                        outcomes.append(result)
                    }, didFinish: { exits.continuation.yield(()) })
                } catch {
                    Issue.record("Audio queue handoff failed: \(error)")
                    exits.continuation.yield(())
                    return .unavailable
                }
            }), documents: { root })
        let host = try composition.openAudioHost(target: target, container: store.container)
        #expect(host.present())
        host.prepareInput(from: inputURL, using: .init(directory: root, transcode: { url, directory in
            let output = directory.appendingPathComponent("prepared.wav")
            try FileManager.default.copyItem(at: url, to: output)
            return output
        }))
        while host.isPreparingInput { await Task.yield() }
        try #require(host.preparedInput == wav)
        host.submitPrepared(descriptionsBefore: [before], descriptionsAfter: [after])
        while host.isBusy { await Task.yield() }
        try #require(starts == 1)
        _ = await iterator.next()
        let seed = try #require(audioSeed), serviceBoundary = try #require(boundary)
        #expect(outcomes == [.held] && starts == 1 && authorizations == 1)
        let held = try ObservationAudioExecutionStore.read(seed.proof, container: store.container, isCurrent: { true })
        #expect(held.work.consumedAttempt == 1 && held.work.state == .held)
        #expect(held.work.intent.request.evidence == seed.preparation.evidence)
        #expect(seed.preparation.evidence == [.description(before), .audio(seed.preparation.audio), .description(after)])
        #expect(try Fixture.one(store.context(), FetchDescriptor<LocalScanRecord>()).selectedAnalysisID == baselineID.uuidString.lowercased())
        host.close(); #expect(host.present())
        host.retry()
        while host.isBusy { await Task.yield() }
        try #require(starts == 2)
        _ = await iterator.next()
        #expect(outcomes == [.held, .completed] && starts == 2 && authorizations == 1)
        #expect(serviceBoundary.events == ["read", "upload", "authorize", "analyze", "outcome", "cleanup"])
        let resultBytes = try #require(serviceBoundary.bytes)
        try await checkChildSelectionUndo(store: store, prepared: prepared, source: source, baselineID: baselineID,
            child: seed.preparation.identity.analysisID, resultBytes: resultBytes, account: account)
        host.close(); await queue.invalidateAndAwait()
        #expect(await owner.invalidateAndAwaitForAccountTransition())
    }

    private func checkChildSelectionUndo(store: SharedMediaNativeAppMetadataTests.Store, prepared: Intent.Prepared,
                                         source: ObservationReanalysisSource, baselineID: UUID, child: UUID,
                                         resultBytes: Data, account: ObservationHistoryCloudClient) async throws {
        var phase = "checking both versions"
        defer { if phase != "complete" { print("Child History selection stopped: " + phase) } }
        let observation = source.observationID.uuidString.lowercased()
        let snapshots = Dictionary(uniqueKeysWithValues: try store.context().fetch(FetchDescriptor<LocalAnalysisRecord>())
            .map { ($0.id, $0.resultSnapshotData) })
        #expect(snapshots == [baselineID.uuidString.lowercased(): source.snapshot, child.uuidString.lowercased(): resultBytes])
        #expect(try Fixture.one(store.context(), FetchDescriptor<LocalScanRecord>()).selectedAnalysisID == baselineID.uuidString.lowercased())
        #expect(try ObservationHistoryListingService(cloud: account).hasMultiple(observationID: observation, container: store.container))
        var serverSelected = baselineID.uuidString.lowercased(), serverRevision = 1
        var cloud = account
        cloud.fetchState = { lookup in
            #expect(lookup.observation_id == observation)
            let target = lookup.analysis_id ?? serverSelected
            var state = try ObservationHistoryStateTests().fixture()
            state["owner_id"] = store.ownerID.uuidString.lowercased(); state["observation_id"] = observation
            state["state_revision"] = serverRevision; state["selected_analysis_id"] = serverSelected
            var analysis = try #require(state["analysis"] as? [String: Any])
            analysis["snapshot"] = String(decoding: try #require(snapshots[target]), as: UTF8.self)
            state["analysis"] = analysis
            return try JSONSerialization.data(withJSONObject: state, options: [.sortedKeys])
        }
        cloud.select = { selection in
            #expect(selection.expected_observation_revision == serverRevision)
            let previous = serverSelected
            serverSelected = selection.analysis_id; serverRevision += 1
            return try JSONEncoder().encode(ObservationHistorySelectionReceipt(schema_version: 1,
                operation_id: selection.operation_id, observation_id: observation, previous_analysis_id: previous,
                selected_analysis_id: serverSelected, observation_revision: serverRevision,
                review_revision: selection.expected_review_revision))
        }
        phase = "previewing child"
        _ = try await ObservationHistoryPreviewService(cloud: cloud).preview(observationID: observation, analysisID: child, container: store.container)
        let selection = ObservationHistorySelectionService(cloud: cloud)
        let editedContext = store.context()
        let edited = try Fixture.one(editedContext, FetchDescriptor<LocalScanRecord>())
        let priorName = edited.scientificName
        edited.scientificName = "Later visible edit"; try editedContext.save()
        #expect(throws: ObservationHistoryStateSyncService.AdmissionError.selectionProjectionRequired) {
            try selection.prepare(observationID: observation, analysisID: child, ownerID: store.ownerID, container: store.container)
        }
        edited.scientificName = priorName; try editedContext.save()
        phase = "selecting child"
        let selected = try selection.prepare(observationID: observation, analysisID: child, ownerID: store.ownerID, container: store.container)
        #expect(throws: SharedMediaStorageFailure.conflict) {
            _ = try SharedMediaNativeReceivingRows.appliedConsumer(prepared, in: store.context())
        }
        _ = try await selection.sendPending(observationID: observation, container: store.container)
        #expect(try Fixture.one(store.context(), FetchDescriptor<LocalScanRecord>()).selectedAnalysisID == child.uuidString.lowercased())
        let operation = try #require(UUID(uuidString: selected.operation_id))
        phase = "undoing selection"
        _ = try selection.prepareUndo(observationID: observation, operationID: operation, ownerID: store.ownerID, container: store.container)
        _ = try await selection.sendPending(observationID: observation, container: store.container)
        phase = "checking original association"
        let parent = try Fixture.one(store.context(), FetchDescriptor<LocalScanRecord>())
        #expect(parent.selectedAnalysisID == baselineID.uuidString.lowercased() && parent.observationStateRevision == 3)
        #expect(parent.sharedMediaConsumerID == prepared.bindingID)
        #expect(try NativeInitialHistoryBaseline.read(prepared, context: store.context())?.association.baselineAnalysisID == baselineID)
        #expect(try store.context().fetchCount(FetchDescriptor<OfflineQueuedScan>()) == 0)
        #expect(try Dictionary(uniqueKeysWithValues: store.context().fetch(FetchDescriptor<LocalAnalysisRecord>())
            .map { ($0.id, $0.resultSnapshotData) }) == snapshots)
        phase = "checking competing jobs after Undo"
        let collisionContext = store.context()
        let unknown = OfflineJobRecord(id: "unrecognized-photo-consumer", kind: .future, subjectId: observation, status: .complete)
        collisionContext.insert(unknown); try collisionContext.save()
        #expect(throws: SharedMediaStorageFailure.conflict) {
            _ = try SharedMediaNativeReceivingRows.appliedConsumer(prepared, in: store.context())
        }
        collisionContext.delete(unknown); try collisionContext.save()
        phase = "complete"
    }

    func enrollInitialFixture(_ store: SharedMediaNativeAppMetadataTests.Store,
                                      prepared: Intent.Prepared, acquisition: InitialCompletionDocuments.CpmAcquisition,
                                      baselineID: UUID = UUID(), recovery: NativeInitialEnrollmentRecovery? = nil, advancedSelection: Bool = false,
                                      fault: String? = nil, didDispatch: @escaping () -> Void = {}) async throws -> UUID {
        let ownerID = prepared.profile.ownerID, observationID = prepared.observationID
        let observation = observationID.uuidString.lowercased(), baseline = baselineID.uuidString.lowercased()
        // Frozen result-v1 encodes decimals as strings. Reuse its qualified
        // application projection for synthetic V3 JSON, never mutable display.
        func originalField(_ key: String) throws -> Any {
            guard let bytes = try acquisition.result.applicationFieldJSON(key) else { return NSNull() }
            return try JSONSerialization.jsonObject(with: bytes, options: [.fragmentsAllowed])
        }
        let projection = try #require(JSONSerialization.jsonObject(with: acquisition.record.projection) as? [String: Any])
        let association = projection["species_association"] as? [String: Any]
        var state = try ObservationHistoryStateTests().fixture()
        state["owner_id"] = ownerID.uuidString.lowercased(); state["observation_id"] = observation
        state["selected_analysis_id"] = baseline
        var analysis = try #require(state["analysis"] as? [String: Any])
        let sourceSnapshot = try #require(analysis["snapshot"] as? String)
        var snapshot = try #require(JSONSerialization.jsonObject(with: Data(sourceSnapshot.utf8)) as? [String: Any])
        snapshot["observation_id"] = observation; snapshot["analysis_id"] = baseline
        snapshot["result"] = ["scan_id": observation, "species_id": association?["species_id"] ?? NSNull(),
            "primary_identification": try originalField("primary_identification"),
            "identification_provenance": try JSONSerialization.jsonObject(with: acquisition.result.applicationProvenance()),
            "is_biological_subject": try originalField("is_biological_subject"), "candidates": try originalField("candidates"),
            "pet_identification": try originalField("pet_identification"), "ai_confidence_score": try originalField("confidence_score"),
            "ai_reasoning": try originalField("ai_reasoning"), "inference_tier": try originalField("inference_tier")] as [String: Any]
        analysis["snapshot"] = String(decoding: try JSONSerialization.data(withJSONObject: snapshot, options: [.sortedKeys]), as: UTF8.self)
        state["analysis"] = analysis
        var selected = state
        var pairData: Data?
        if advancedSelection {
            let fixture = Data(try DatabaseActorTestSupport.loadRepositorySource(at:
                "services/supabase/functions/_shared/analysisHistory/fixtures/enrollment-selection-v1.json").utf8)
            let pair = try #require(JSONSerialization.jsonObject(with: fixture) as? [String: Any])
            selected = try #require(pair["selected_state"] as? [String: Any])
            let later = UUID().uuidString.lowercased()
            selected["owner_id"] = ownerID.uuidString.lowercased(); selected["observation_id"] = observation
            selected["selected_analysis_id"] = later; selected["state_revision"] = 2
            var selectedAnalysis = try #require(selected["analysis"] as? [String: Any])
            let text = try #require(selectedAnalysis["snapshot"] as? String)
            var laterSnapshot = try #require(JSONSerialization.jsonObject(with: Data(text.utf8)) as? [String: Any])
            laterSnapshot["analysis_id"] = later; laterSnapshot["observation_id"] = observation
            var result = try #require(laterSnapshot["result"] as? [String: Any]); result["scan_id"] = observation
            laterSnapshot["result"] = result
            selectedAnalysis["snapshot"] = String(decoding: try JSONSerialization.data(withJSONObject: laterSnapshot, options: [.sortedKeys]), as: UTF8.self)
            selected["analysis"] = selectedAnalysis
            state["state_revision"] = 2; state["selected_analysis_id"] = later
            let original = try #require(analysis["snapshot"] as? String)
            pairData = try JSONSerialization.data(withJSONObject: ["schema_version": 1,
                "baseline_sha256": ObservationHistoryEnrollmentIntent.baselineDigest(Data(original.utf8)),
                "baseline_state": state, "selected_state": selected], options: [.sortedKeys])
        }
        let stateData = try JSONSerialization.data(withJSONObject: selected, options: [.sortedKeys])
        let receipt = try JSONSerialization.data(withJSONObject: ["schema_version": 1, "owner_id": ownerID.uuidString.lowercased(),
            "observation_id": observation, "baseline_analysis_id": baseline])
        var cloud = ObservationHistoryCloudClient(begin: { expected in
            #expect(expected == ownerID)
            return AccountBoundWorkLease(id: UUID(), session: AuthTransitionSession(userID: ownerID, isAnonymous: false))
        }, isCurrent: { _ in true }, finish: { _ in }, fetch: { _ in throw ObservationHistoryError.unavailable })
        cloud.enroll = { requested in
            didDispatch(); #expect(requested == observationID)
            if fault == "reply" { throw SharedMediaStorageFailure.unavailable }
            return receipt
        }
        cloud.fetchState = { request in #expect(request.observation_id == observation && request.analysis_id == nil); return stateData }
        cloud.reconcileEnrollment = { requested in
            #expect(requested == observationID)
            return try #require(pairData)
        }
        var service = ObservationHistoryEnrollmentService(cloud: cloud)
        var saves = 0
        service.save = { context in
            saves += 1
            if fault == "import" && saves == 2 { throw SharedMediaStorageFailure.unavailable }
            try context.save()
        }
        return try await service.enroll(observationID: observation,
            expectedOwnerID: ownerID, container: store.container, recovery: recovery)
    }

    private func allocatedFixture(cohortFormat: SharedMediaNativeFrozenCohort.Format = .cohort) async throws -> (SharedMediaNativeAppMetadataTests.Store, SharedMediaNativeOriginalOwner, Intent.Prepared, SharedMediaNativePhotoAllocation) {
        let (store, owner, p) = try await SharedMediaNativePhotoAllocationSupport().fixture(cohortFormat: cohortFormat)
        return (store, owner, p, try await allocateFixture(owner: owner, prepared: p))
    }
    private func allocateFixture(owner: SharedMediaNativeOriginalOwner, prepared: Intent.Prepared) async throws -> SharedMediaNativePhotoAllocation {
        try await owner.allocateAppPhotoRoles(prepared, backendBinding: true, authorizeCreate: { prepared, _ in
            .init(recipient: try #require(prepared.photoAdmission).expectedProcessorPermission, validate: {})
        }) { request, validate, settle in
            try validate(); try settle()
            let entries = try SharedMediaNativePhotoRoleMapping.references(request.allocation.claim).enumerated().map { index, reference in
                SharedMediaNativePhotoRoleMapping.Entry(photoOrdinal: index / 3,
                    role: SharedMediaNativePhotoRoleMapping.Role.allCases[index % 3], referenceID: reference, objectID: UUID())
            }
            return .allocated(.init(receipt: .init(assignmentDigest: String(repeating: "a", count: 64),
                createdAtMilliseconds: 1, expiresAtMilliseconds: 1_800_001), entries: entries,
                backendBinding: InitialPhotoUploadTicketTests().binding()))
        }
    }
    private func stored(_ store: SharedMediaNativeAppMetadataTests.Store) throws -> Row {
        let id = store.packageID
        return .init(try Fixture.one(store.context(), FetchDescriptor<SharedMediaReceivingIntentRecord>(predicate: #Predicate { $0.id == id })))
    }
    private func revision(_ store: SharedMediaNativeAppMetadataTests.Store) throws -> Int64 {
        try SharedMediaNativeReceivingStagingSupport().inventory(store).revision
    }

    private func completionAcquisition(_ admission: InitialCompletionDocuments.CpmAdmission,
                                       reasoning: String? = nil) throws -> InitialCompletionDocuments.CpmAcquisition {
        struct FixtureFile: Decodable {
            struct Vector: Decodable {
                struct Evidence: Decodable { let result_canonical: String }
                let evidence: Evidence
            }
            let retained_results: [Vector]
        }
        let url = try #require(Bundle(for: InitialBindingFixtureAnchor.self).url(forResource: "InitialCompletionFixtures", withExtension: "json"))
        let fixture = try #require(JSONDecoder().decode(FixtureFile.self, from: Data(contentsOf: url)).retained_results.first)
        let record = try completionRecord(admission)
        let reference = try #require(InitialAnalysisCanonical.parse(record.reference).object)
        var result = try #require(InitialAnalysisCanonical.parse(Data(fixture.evidence.result_canonical.utf8)).object)
        for key in ["scan_id", "invocation_id", "submission_digest", "config_digest", "funding_binding_digest"] { result[key] = reference[key] }
        var data = try #require(result["data"]?.object)
        data["scan_id"] = reference["scan_id"]
        if let reasoning { data["ai_reasoning"] = .string(reasoning) }
        result["data"] = .object(data)
        let resultBytes = try InitialAnalysisCanonical.encode(.object(result))
        let digest = SharedMediaAcquisitionEncoding.digest(Data("merian.initial-analysis.result.v1\n".utf8) + resultBytes)
        let retained = try InitialRetainedResult(reference: record.reference, result: resultBytes, provenance: record.originalProvenance,
            resultDigest: digest, provenanceDigest: SharedMediaAcquisitionEncoding.digest(Data("merian.initial-analysis.result-provenance.v1\n".utf8) + record.originalProvenance),
            expectedReference: record.reference, originalProvenance: record.originalProvenance)
        var r = try #require(InitialAnalysisCanonical.parse(record.receipt).object)
        var p = try #require(InitialAnalysisCanonical.parse(record.projection).object)
        r["result_digest"] = .string(digest); p["result_digest"] = .string(digest)
        let projection = try InitialAnalysisCanonical.encode(.object(p))
        r["completion_projection_digest"] = .string(SharedMediaAcquisitionEncoding.digest(Data("merian.initial-analysis.completion-projection.v1\n".utf8) + projection))
        return try .init(result: retained,
            documents: .init(receipt: InitialAnalysisCanonical.encode(.object(r)), projection: projection), admission: admission)
    }

    private func completionRecord(_ admission: InitialCompletionDocuments.CpmAdmission) throws -> InitialCompletionDocuments.CpmRecoveryRecord {
        struct FixtureFile: Decodable {
            struct Record: Decodable { let receipt: String, projection: String, reference: String, provenance: String }
            let recovery_record: Record
        }
        let url = try #require(Bundle(for: InitialBindingFixtureAnchor.self).url(forResource: "InitialCompletionFixtures", withExtension: "json"))
        let fixture = try JSONDecoder().decode(FixtureFile.self, from: Data(contentsOf: url)).recovery_record
        let a = try #require(InitialAnalysisCanonical.parse(admission.admission).object)
        var r = try #require(InitialAnalysisCanonical.parse(Data(fixture.receipt.utf8)).object)
        var p = try #require(InitialAnalysisCanonical.parse(Data(fixture.projection.utf8)).object)
        for (key, value) in a { r[key] = value }
        r["operation_id"] = a["scan_id"]
        p["owner_id"] = a["owner_id"]; p["scan_id"] = a["scan_id"]
        var capture = try #require(p["capture_context"]?.object)
        capture["submission_digest"] = a["submission_digest"]; p["capture_context"] = .object(capture)
        let projection = try InitialAnalysisCanonical.encode(.object(p))
        r["completion_projection_digest"] = .string(SharedMediaAcquisitionEncoding.digest(
            Data("merian.initial-analysis.completion-projection.v1\n".utf8) + projection))
        var reference = try #require(InitialAnalysisCanonical.parse(Data(fixture.reference.utf8)).object)
        for key in reference.keys where key != "invocation_id" { reference[key] = r[key] }
        return try .init(reference: InitialAnalysisCanonical.encode(.object(reference)),
            originalProvenance: Data(fixture.provenance.utf8),
            documents: .init(receipt: InitialAnalysisCanonical.encode(.object(r)), projection: projection), admission: admission)
    }

    func originalAcknowledgement(_ allocation: SharedMediaNativePhotoAllocation) throws -> Data {
        typealias V = InitialAnalysisCanonical.Value
        let original = try InitialCompletionDocuments.CpmBinding.saved(allocation)
        let candidate = try #require(InitialAnalysisCanonical.parse(Data(original.candidateCanonical.utf8)).object)
        let contentText = try #require(candidate["content_canonical"]?.string)
        let content = try #require(InitialAnalysisCanonical.parse(Data(contentText.utf8)).object)
        let contexts = try #require(content["contexts"]?.array)
        let contextBytes = try InitialAnalysisCanonical.encode(.array(contexts))
        let hash = String(repeating: "c", count: 64)
        let admission = try InitialAnalysisCanonical.encode(.object([
            "version": .integer(1), "owner_id": .string(original.ownerID), "scan_id": .string(original.scanID),
            "route": .string("identify-multimodal"), "input_schema_version": .integer(2),
            "submission_digest": .string(original.contentDigest), "config_digest": .string(hash),
            "funding_binding_id": .string(UUID().uuidString.lowercased()), "funding_binding_digest": .string(hash),
            "funding_binding_version": .integer(1), "ordered_description_count": .integer(Int64(contexts.count)),
            "ordered_description_digest": .string(SharedMediaAcquisitionEncoding.digest(
                Data("merian.initial-analysis.cpm-photo-contexts.v1\n".utf8) + contextBytes)),
        ]))
        return try InitialAnalysisCanonical.encode(V.object([
            "version": .integer(1), "variant": .string("cpm_completion_admission_v1"), "authority": .string("none"),
            "owner_id": .string(original.ownerID), "scan_id": .string(original.scanID),
            "candidate_digest": .string(original.candidateDigest), "assignment_digest": .string(original.assignmentDigest),
            "backend_generation": .string(original.backendGeneration), "backend_configuration_digest": .string(original.backendConfigurationDigest),
            "admission_receipt_id": .string(UUID().uuidString.lowercased()), "admission_receipt_digest": .string(hash),
            "admission_canonical": .string(try #require(String(data: admission, encoding: .utf8))),
        ]))
    }

    private func set(_ row: SharedMediaReceivingIntentRecord, completion: Bool, data: Data?, digest: String?) {
        if completion { row.initialCompletionData = data; row.initialCompletionSHA256 = digest }
        else { row.initialAdmissionData = data; row.initialAdmissionSHA256 = digest }
    }
}
