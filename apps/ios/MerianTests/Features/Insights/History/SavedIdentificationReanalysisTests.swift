import Foundation
@testable import Merian
import SwiftData
import Testing

@MainActor @Suite(.serialized, .sharedProcessState(.offlineQueueManager))
struct SavedIdentificationReanalysisTests {
    let fixture = ObservationHistoryEnrollmentTests()
    var observation: UUID { UUID(uuidString: fixture.support.support.observation)! }
    var owner: UUID { fixture.support.support.owner }

    @Test func explicitLegacyTapEnrollsOnceAndReturnsExactImportedSourceWithoutChangingDisplay() async throws {
        let container = try fixture.container(), routes = AppRouteCoordinator()
        var cloud = fixture.service().cloud, calls = 0
        let enroll = cloud.enroll
        cloud.enroll = { id in calls += 1; return try await enroll(id) }
        let access = make(cloud: cloud, container: container, routes: routes)
        let baseline = try ObservationHistoryEnrollmentService.baseline(observation: observation, container: container)
        let request = try access.prepare(observation.uuidString, baseline, container)
        #expect(calls == 0 && routes.pendingRequests.isEmpty)
        #expect(try ModelContext(container).fetchCount(FetchDescriptor<OfflineJobRecord>()) == 0)
        let action = try await request.resolve()
        let target = try action.resolve()
        #expect(target.analysisID.uuidString.lowercased() == fixture.support.analysisID && target.ownerID == owner)
        #expect(calls == 1 && routes.pendingRequests.isEmpty)
        let current = try ObservationHistoryStateSyncService.displayBaseline(observation: observation, container: container)
        #expect(current.retainsIdentification(of: baseline))
        let source = try ObservationReanalysisSource.capture(observationID: observation, analysisID: target.analysisID, ownerID: owner, container: container)
        #expect(source.photos.isEmpty && source.evidence.isEmpty)
        access.dispatch(target)
        #expect(routes.pendingRequests.first?.route == .historicalReanalysis(target))
        #expect(try ModelContext(container).fetchCount(FetchDescriptor<OfflineQueuedScan>()) == 0)
    }

    @Test func legacyDisplayConflictKeepsSavedScanAndCannotAdmitUnrestorableHistory() async throws {
        let container = try fixture.container()
        try fixture.support.update(container) { scan, _ in
            scan.speciesId = "99999999-9999-4999-8999-999999999999"
            scan.aiReasoning = "Newer synthetic saved result"
        }
        let baseline = try ObservationHistoryEnrollmentService.baseline(observation: observation, container: container)
        let access = make(cloud: fixture.service().cloud, container: container)
        let request = try access.prepare(observation.uuidString, baseline, container)
        await #expect(throws: ObservationHistoryEnrollmentService.AdmissionError.reconciliationRequired) { try await request.resolve() }
        try fixture.expectUnenrolled(container)
        #expect(try ObservationHistoryEnrollmentService.baseline(observation: observation, container: container) == baseline)
        #expect(try ModelContext(container).fetchCount(FetchDescriptor<OfflineQueuedScan>()) == 0)
    }

    @Test(arguments: ["absent", "primary", "prePrimary"]) func legacyReanalysisRetainsOriginalAcrossSelectionAndUndo(_ kind: String) async throws {
        let support = SavedIdentificationDisplayBaselineTests()
        let (container, response) = try kind == "prePrimary" ? support.prePrimaryFixture() : support.legacyPrimaryFixture(primaryPresent: kind == "primary")
        try fixture.support.update(container) { scan, _ in
            scan.confirmedSpeciesIdentityData = nil; scan.userReviewStateRaw = nil
        }
        let baseline = try ObservationHistoryEnrollmentService.baseline(observation: observation, container: container)
        let access = make(cloud: fixture.service(state: response).cloud, container: container)
        let action = try await access.prepare(observation.uuidString, baseline, container).resolve()
        #expect(try action.resolve().analysisID.uuidString.lowercased() == fixture.support.analysisID)
        let admitted = try ObservationHistoryStateSyncService.displayBaseline(observation: observation, container: container)
        #expect(!admitted.retainsIdentification(of: baseline))
        let proof = try #require(try SavedIdentificationDisplayBaseline.legacyAcknowledgement(observation: observation, owner: owner, container: container))
        #expect(admitted.retainsIdentification(of: baseline, legacyAcknowledgement: proof))
        #expect(try SavedIdentificationDisplayBaseline.legacyAcknowledgement(observation: observation, owner: UUID(), container: container) == nil)
        let beforeContext = ModelContext(container), before = try #require(beforeContext.fetch(FetchDescriptor<LocalScanRecord>()).first)
        let originalDisplay = AnalysisDisplaySnapshot(analysisID: proof.analysisID, record: before)
        let originalBytes = try #require(before.analysisRecords?.first?.resultSnapshotData)
        let selection = ObservationHistorySelectionIntentTests()
        var preview = selection.support.support.support.client(fetch: { _ in Data() })
        var page = try JSONSerialization.jsonObject(with: selection.response(revision: 10)) as! [String: Any]
        page["selected_analysis_id"] = fixture.support.analysisID
        let previewBytes = try JSONSerialization.data(withJSONObject: page)
        preview.fetchState = { _ in previewBytes }
        _ = try await ObservationHistoryPreviewService(cloud: preview).preview(observationID: observation.uuidString,
            analysisID: selection.target, container: container)
        let request = try selection.prepare(container)
        _ = try await selection.service().sendPending(observationID: observation.uuidString, container: container)
        #expect(try selection.support.parent(container).selectedAnalysisID == selection.support.otherID)
        let undo = try selection.service().prepareUndo(observationID: observation.uuidString,
            operationID: #require(UUID(uuidString: request.operation_id)), ownerID: owner, container: container)
        #expect(undo.analysis_id == fixture.support.analysisID)
        var restored = try JSONSerialization.jsonObject(with: response) as! [String: Any]
        restored["state_revision"] = 12
        var back = selection.service(state: try JSONSerialization.data(withJSONObject: restored))
        back.cloud.select = { request in try selection.receipt(request, previous: selection.support.otherID) }
        _ = try await back.sendPending(observationID: observation.uuidString, container: container)
        let fresh = try selection.support.parent(container)
        #expect(fresh.selectedAnalysisID == fixture.support.analysisID)
        #expect(AnalysisDisplaySnapshot(analysisID: proof.analysisID, record: fresh) == originalDisplay)
        #expect(fresh.fieldNotes == "Preserved private note" && fresh.customTags == ["Preserved tag"])
        #expect(fresh.analysisRecords?.first(where: { $0.id == fixture.support.analysisID })?.resultSnapshotData == originalBytes)
    }

    @Test(arguments: ["revision", "selection", "review", "malformedReview", "display", "missingCache"], [false, true])
    func legacyAcknowledgementRejectsChangedCommittedState(_ change: String, _ primaryPresent: Bool) async throws {
        let (container, response) = try SavedIdentificationDisplayBaselineTests().legacyPrimaryFixture(primaryPresent: primaryPresent)
        try fixture.support.update(container) { scan, _ in
            scan.confirmedSpeciesIdentityData = nil; scan.userReviewStateRaw = nil
        }
        let access = make(cloud: fixture.service(state: response).cloud, container: container)
        let before = try ObservationHistoryEnrollmentService.baseline(observation: observation, container: container)
        _ = try await access.prepare(observation.uuidString, before, container).resolve()
        try fixture.support.update(container) { scan, _ in
            switch change {
            case "revision": scan.observationStateRevision = 11
            case "selection": scan.selectedAnalysisID = UUID().uuidString.lowercased()
            case "review": scan.userIdentificationOverride = "Newer local review"
            case "malformedReview": scan.confirmedSpeciesIdentityData = Data("{}".utf8)
            case "display": scan.commonName = "Newer local display"
            default: scan.analysisRecords?.first?.state = nil
            }
        }
        #expect(try SavedIdentificationDisplayBaseline.legacyAcknowledgement(observation: observation, owner: owner, container: container) == nil)
    }

    @Test func enrolledTapUsesSavedSourceWithoutEnrollmentOrInferenceConsent() async throws {
        let seed = try ObservationReanalysisSourceTests().seed(), routes = AppRouteCoordinator()
        let seedOwner = ObservationReanalysisSourceTests().fixture.owner
        var cloud = ObservationReanalysisProducerTests().account()
        cloud.enroll = { _ in Issue.record("Already enrolled tap requested enrollment"); throw MerianError.invalidResponse }
        let access = SavedIdentificationReanalysisAccess.prepared(cloud: cloud, enrollment: .init(), currentOwner: { seedOwner },
            generation: { 1 }, sessionIsCurrent: { _ in true }, containerIsCurrent: { $0 === seed.container },
            dispatch: { routes.request(.historicalReanalysis($0), source: .internalUserAction) })
        let baseline = try ObservationHistoryStateSyncService.displayBaseline(observation: seed.observationID, container: seed.container)
        let request = try access.prepare(seed.observationID.uuidString, baseline, seed.container)
        let action = try await request.resolve(), target = try action.resolve()
        #expect(target.analysisID == seed.result.analysisID)
        #expect(try ModelContext(seed.container).fetchCount(FetchDescriptor<OfflineJobRecord>()) == 0)
    }

    @Test func staleDisplayedCorrectionFailsBeforeEnrollment() throws {
        let container = try fixture.container()
        let baseline = try ObservationHistoryEnrollmentService.baseline(observation: observation, container: container)
        let context = ModelContext(container), scan = try #require(context.fetch(FetchDescriptor<LocalScanRecord>()).first)
        scan.commonName = "Different synthetic correction"; try context.save()
        let access = make(cloud: fixture.service().cloud, container: container)
        #expect(throws: ObservationHistoryEnrollmentService.AdmissionError.localStateChanged) {
            try access.prepare(observation.uuidString, baseline, container)
        }
        #expect(try context.fetchCount(FetchDescriptor<OfflineJobRecord>()) == 0)
    }

    @Test(arguments: ["owner", "generation", "session", "container"])
    func staleAccountEnvironmentCannotAdmitOrReturnPrivateResult(_ reason: String) async throws {
        let container = try fixture.container()
        var currentOwner = owner, generation: UInt64 = 1, session = true, activeContainer = container
        let cloud = fixture.service(duringEnroll: {
            switch reason {
            case "owner": currentOwner = UUID()
            case "generation": generation += 2
            case "session": session = false
            default: activeContainer = try fixture.container()
            }
        }).cloud
        let access = SavedIdentificationReanalysisAccess.prepared(cloud: cloud, enrollment: .init(), currentOwner: { currentOwner },
            generation: { generation }, sessionIsCurrent: { _ in session }, containerIsCurrent: { $0 === activeContainer }, dispatch: { _ in Issue.record("Stale dispatch") })
        let baseline = try ObservationHistoryEnrollmentService.baseline(observation: observation, container: container)
        let request = try access.prepare(observation.uuidString, baseline, container)
        await #expect(throws: ObservationHistoryError.accountChanged) { try await request.resolve() }
        try fixture.expectUnenrolled(container)
        #expect(try ObservationHistoryEnrollmentIntent.holds(observation.uuidString, context: ModelContext(container)))
    }

    @Test(arguments: ["selection", "revision", "source", "deletion", "pending-review"])
    func resolvedActionCannotRetargetAfterParentOrSourceChanges(_ reason: String) async throws {
        let container = try fixture.container()
        let access = make(cloud: fixture.service().cloud, container: container)
        let request = try access.prepare(observation.uuidString,
            ObservationHistoryEnrollmentService.baseline(observation: observation, container: container), container)
        let action = try await request.resolve()
        let context = ModelContext(container), scan = try #require(context.fetch(FetchDescriptor<LocalScanRecord>()).first)
        switch reason {
        case "selection": scan.selectedAnalysisID = UUID().uuidString.lowercased()
        case "revision": scan.observationStateRevision = try #require(scan.observationStateRevision) + 1
        case "source": context.delete(try #require(context.fetch(FetchDescriptor<LocalAnalysisRecord>()).first))
        case "pending-review": context.insert(OfflineJobRecord(id: "fixture-pending-review", kind: .identificationReviewSync, subjectId: scan.id))
        default: context.delete(scan)
        }
        try context.save()
        #expect(throws: (any Error).self) { try action.resolve() }
    }

    @Test func cancelledWaiterCannotRouteButCommittedEnrollmentSurvives() async throws {
        let container = try fixture.container(), entered = AsyncStream<Void>.makeStream()
        defer { entered.continuation.finish() }
        var release: CheckedContinuation<Void, Never>?
        var cloud = fixture.service().cloud
        cloud.enroll = { _ in
            await withCheckedContinuation { release = $0; entered.continuation.yield() }
            return try fixture.receipt()
        }
        let access = make(cloud: cloud, container: container)
        let request = try access.prepare(observation.uuidString,
            ObservationHistoryEnrollmentService.baseline(observation: observation, container: container), container)
        let task = Task { try await request.resolve() }
        for await _ in entered.stream { break }
        task.cancel(); release?.resume()
        await #expect(throws: CancellationError.self) { try await task.value }
        let source = try ObservationReanalysisSource.capture(observationID: observation, ownerID: owner, container: container)
        #expect(source.analysisID.uuidString.lowercased() == fixture.support.analysisID)
    }

    @Test(arguments: [false, true]) func historyOpenImportsOlderScanAndReopenDoesNotEnrollAgain(_ hasProvenance: Bool) async throws {
        let support = SavedIdentificationDisplayBaselineTests()
        let (container, response) = try hasProvenance ? support.prePrimaryFixture() : support.legacyPrimaryFixture(primaryPresent: false)
        var cloud = fixture.service(state: response).cloud
        var calls = 0
        let original = cloud.enroll
        cloud.enroll = { calls += 1; return try await original($0) }
        let access = historyAccess(cloud: cloud, container: container)
        #expect(!access.hasMultiple(observation.uuidString, container))
        #expect(calls == 0)
        let first = try await openHistory(access, container)
        #expect(try first.context().selected.uuidString.lowercased() == fixture.support.analysisID)
        first.close()
        let next = try await openHistory(access, container)
        #expect(calls == 1)
        let entry = try ObservationHistoryListingService(cloud: cloud).cached(observationID: observation.uuidString,
            analysisID: UUID(uuidString: fixture.support.analysisID)!, container: container)
        let row = try IdentificationHistoryPresentation.row(entry)
        #expect(row.isImported && row.title == "Fixture species")
        #expect(try ModelContext(container).fetchCount(FetchDescriptor<LocalAnalysisRecord>()) == 1)
        next.close()
    }

    @Test func concurrentHistoryAndReanalysisShareOneLegacyImport() async throws {
        let (container, response) = try SavedIdentificationDisplayBaselineTests().legacyPrimaryFixture(primaryPresent: false)
        let ownerService = ObservationHistoryEnrollmentOwner(), entered = AsyncStream<Void>.makeStream()
        let joining = AsyncStream<Void>.makeStream()
        var resolvingStarted = false
        defer { entered.continuation.finish(); joining.continuation.finish() }
        var release: CheckedContinuation<Void, Never>?, calls = 0
        var cloud = fixture.service(state: response).cloud
        cloud.enroll = { _ in
            calls += 1
            await withCheckedContinuation { release = $0; entered.continuation.yield() }
            return try fixture.receipt()
        }
        let history = historyAccess(cloud: cloud, container: container, enrollment: ownerService)
        let reanalysis = SavedIdentificationReanalysisAccess.prepared(cloud: cloud, enrollment: ownerService,
            currentOwner: { owner }, generation: { 1 }, sessionIsCurrent: { session in
                if resolvingStarted { joining.continuation.yield() }
                return session.userID == owner
            }, containerIsCurrent: { $0 === container }, dispatch: { _ in Issue.record("No automatic dispatch") })
        let before = try ObservationHistoryEnrollmentService.baseline(observation: observation, container: container)
        let request = try reanalysis.prepare(observation.uuidString, before, container)
        let opening = Task { try await openHistory(history, container) }
        for await _ in entered.stream { break }
        resolvingStarted = true
        let resolving = Task { try await request.resolve() }
        // The resolver reaches its owner without another suspension after this check.
        for await _ in joining.stream { break }
        release?.resume()
        let session = try await opening.value
        let action = try await resolving.value
        #expect(try action.resolve().analysisID == session.context().selected)
        #expect(calls == 1)
        #expect(try ModelContext(container).fetchCount(FetchDescriptor<LocalAnalysisRecord>()) == 1)
        session.close()
    }

    @Test func cancelledHistoryOpenKeepsOneImportForNextOpen() async throws {
        let (container, response) = try SavedIdentificationDisplayBaselineTests().legacyPrimaryFixture(primaryPresent: false)
        let entered = AsyncStream<Void>.makeStream()
        defer { entered.continuation.finish() }
        var release: CheckedContinuation<Void, Never>?, calls = 0
        var cloud = fixture.service(state: response).cloud
        cloud.enroll = { _ in
            calls += 1
            await withCheckedContinuation { release = $0; entered.continuation.yield() }
            return try fixture.receipt()
        }
        let access = historyAccess(cloud: cloud, container: container)
        let task = Task { try await openHistory(access, container) }
        for await _ in entered.stream { break }
        task.cancel(); release?.resume()
        await #expect(throws: CancellationError.self) { try await task.value }
        let reopened = try await openHistory(access, container)
        #expect(calls == 1)
        #expect(try ModelContext(container).fetchCount(FetchDescriptor<LocalAnalysisRecord>()) == 1)
        reopened.close()
    }

    @Test(arguments: ["account", "generation", "session", "container", "display", "review", "deletion"])
    func historyImportRejectsChangesDuringEnrollment(_ change: String) async throws {
        let (container, response) = try SavedIdentificationDisplayBaselineTests().legacyPrimaryFixture(primaryPresent: false)
        var currentOwner = owner, generation: UInt64 = 1, sessionCurrent = true, containerCurrent = true
        let cloud = fixture.service(state: response, duringEnroll: {
            switch change {
            case "account": currentOwner = UUID()
            case "generation": generation += 1
            case "session": sessionCurrent = false
            case "container": containerCurrent = false
            default:
                try fixture.support.update(container) { scan, context in
                    if change == "display" { scan.commonName = "Newer saved identification" } else if change == "review" { scan.userIdentificationOverride = "Newer review" } else { context.delete(scan) }
                }
            }
        }).cloud
        let access = IdentificationHistoryAccess.prepared(cloud: cloud, session: { id, store in
            try IdentificationHistorySession(observation: id, container: store, cloud: cloud,
                currentGeneration: { generation }, sessionIsCurrent: { $0.userID == currentOwner && sessionCurrent })
        }).importingSaved(cloud: cloud, enrollment: .init(), currentOwner: { currentOwner }, generation: { generation },
            sessionIsCurrent: { $0.userID == currentOwner && sessionCurrent }, containerIsCurrent: { $0 === container && containerCurrent })
        await #expect(throws: (any Error).self) {
            try await openHistory(access, container)
        }
        try fixture.expectUnenrolled(container)
    }

    private func openHistory(_ access: IdentificationHistoryAccess, _ container: ModelContainer) async throws -> IdentificationHistoryDependencies {
        let open = try #require(access.openImportingSaved)
        return try await open(observation.uuidString, container)
    }

    private func historyAccess(cloud: ObservationHistoryCloudClient, container: ModelContainer,
                               enrollment: ObservationHistoryEnrollmentOwner? = nil) -> IdentificationHistoryAccess {
        IdentificationHistoryAccess.prepared(cloud: cloud, session: { id, store in
            try IdentificationHistorySession(observation: id, container: store, cloud: cloud,
                currentGeneration: { 1 }, sessionIsCurrent: { $0.userID == owner })
        }).importingSaved(cloud: cloud, enrollment: enrollment ?? .init(), currentOwner: { owner }, generation: { 1 },
            sessionIsCurrent: { $0.userID == owner }, containerIsCurrent: { $0 === container })
    }

    private func make(cloud: ObservationHistoryCloudClient, container: ModelContainer,
                      routes: AppRouteCoordinator? = nil) -> SavedIdentificationReanalysisAccess {
        let routes = routes ?? AppRouteCoordinator()
        return .prepared(cloud: cloud, enrollment: .init(), currentOwner: { self.owner }, generation: { 1 },
            sessionIsCurrent: { $0.userID == self.owner }, containerIsCurrent: { $0 === container },
            dispatch: { routes.request(.historicalReanalysis($0), source: .internalUserAction) })
    }
}
