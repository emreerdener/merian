import CoreData
import MapKit
import SwiftData
import SwiftUI
import UIKit
import XCTest

@testable import Merian

extension CaptureWorkspaceViewModelRefinementTests {
    func testLegacyRefinementRouteDeniesEnrolledStagedDamagedAndUnavailableScopes() throws {
        let previous = OfflineQueueManager.shared.modelContext
        defer { OfflineQueueManager.shared.modelContext = previous }
        for protection in ["acknowledged", "staged", "damaged", "missingContext", "missingRecord", "legacy"] {
            let context = try makeModelContext()
            let record = LocalScanRecord(speciesId: "refinement-fence", scientificName: "Danaus plexippus", commonName: "Monarch")
            context.insert(record)
            let id = record.id
            if protection == "acknowledged" {
                record.analysisOwnerAccountID = UUID().uuidString.lowercased()
            } else if protection == "staged" || protection == "damaged" {
                _ = try ObservationHistoryEnrollmentIntent.stage(observationID: XCTUnwrap(UUID(uuidString: id)), ownerID: UUID(), context: context)
                if protection == "damaged" {
                    try context.fetchOfflineJob(id: ObservationHistoryEnrollmentIntent.jobID(id))?.metadataJSON = nil
                }
            } else if protection == "missingRecord" {
                context.delete(record)
            }
            try context.save()
            OfflineQueueManager.shared.modelContext = protection == "missingContext" ? nil : context
            let viewModel = CaptureWorkspaceViewModel(diContainer: .preview, preparedImageLoader: { _ in nil }, prewarmHeadersOnInit: false)
            deliverRoute(.refinement(scanId: id, initialDescription: "User supplement", entryPoint: .standard), source: .internalUserAction, to: viewModel)
            if protection == "legacy" {
                XCTAssertEqual(viewModel.baseRefinementContext?.scanId, id)
                viewModel.cancelRefinementStaging()
            } else {
                XCTAssertNil(viewModel.baseRefinementContext, protection)
                XCTAssertFalse(viewModel.isStagingRefinement, protection)
                XCTAssertNil(viewModel.activeSheet, protection)
            }
        }
    }

    func testExternalImportHandoffFromWhatsNewSuppressesLaunchExplore() {
        let viewModel = CaptureWorkspaceViewModel(
            diContainer: .preview,
            preparedImageLoader: { _ in nil },
            prewarmHeadersOnInit: false,
            initialActiveSheet: .whatsNew,
            opensExploreAfterWhatsNew: true
        )
        XCTAssertTrue(viewModel.prepareForExternalImageImportPresentation())
        viewModel.operationState.deferExternalImageImportUntilSheetDismissal()
        XCTAssertEqual(viewModel.handleRootSheetDismissed(), .whatsNew)
        XCTAssertNil(viewModel.activeSheet, "Explore cannot take the slot reserved for the resuming import")
    }

    func testSessionTimeoutPreservesUnreadWhatsNewAndExploreFollowup() {
        let container = AppDIContainer.preview
        let viewModel = CaptureWorkspaceViewModel(
            diContainer: container,
            preparedImageLoader: { _ in nil },
            prewarmHeadersOnInit: false,
            initialActiveSheet: .whatsNew,
            opensExploreAfterWhatsNew: true
        )
        let presentationID = viewModel.activePresentation?.id
        container.appEventPublisher.send(.appDidResumeAfterTimeout)
        XCTAssertEqual(viewModel.activePresentation?.id, presentationID)
        XCTAssertEqual(viewModel.activeSheet, .whatsNew)
        XCTAssertFalse(viewModel.isRootPresentationDismissing)
        XCTAssertNil(viewModel.handleRootSheetDismissed())
        viewModel.dismissActivePresentation()
        XCTAssertEqual(viewModel.handleRootSheetDismissed(), .whatsNew)
        XCTAssertEqual(viewModel.activeSheet, .explore)
    }

    func testWhatsNewDismissalReportsOnceAndRevealsCapture() {
        let viewModel = CaptureWorkspaceViewModel(
            diContainer: .preview,
            preparedImageLoader: { _ in nil },
            prewarmHeadersOnInit: false,
            initialActiveSheet: .whatsNew
        )
        XCTAssertEqual(viewModel.activeSheet, .whatsNew)
        XCTAssertNil(viewModel.handleRootSheetDismissed())
        XCTAssertEqual(viewModel.activeSheet, .whatsNew)
        viewModel.dismissActivePresentation()
        XCTAssertTrue(viewModel.isRootPresentationDismissing)
        XCTAssertEqual(viewModel.handleRootSheetDismissed(), .whatsNew)
        XCTAssertNil(viewModel.activeSheet)
        XCTAssertFalse(viewModel.isRootPresentationDismissing)
        XCTAssertNil(viewModel.handleRootSheetDismissed())
    }

    func testWhatsNewPreservesExplorePreferenceUntilExactDismissal() {
        let viewModel = CaptureWorkspaceViewModel(
            diContainer: .preview,
            preparedImageLoader: { _ in nil },
            prewarmHeadersOnInit: false,
            initialActiveSheet: .whatsNew,
            opensExploreAfterWhatsNew: true
        )
        XCTAssertEqual(viewModel.activeSheet, .whatsNew)
        viewModel.dismissActivePresentation()
        XCTAssertNil(viewModel.activeSheet)
        XCTAssertEqual(viewModel.handleRootSheetDismissed(), .whatsNew)
        XCTAssertEqual(viewModel.activeSheet, .explore)
        viewModel.dismissActivePresentation()
        viewModel.handleRootSheetDismissed()
        XCTAssertNil(viewModel.activeSheet)
    }

    func testDeepLinkDuringWhatsNewWinsOverExplorePreference() {
        let container = AppDIContainer.preview
        let viewModel = CaptureWorkspaceViewModel(
            diContainer: container,
            preparedImageLoader: { _ in nil },
            prewarmHeadersOnInit: false,
            initialActiveSheet: .whatsNew,
            opensExploreAfterWhatsNew: true
        )
        container.appRouteCoordinator.request(.scansLibrary, source: .deepLink)
        viewModel.consumeNextAppRoute()
        XCTAssertNil(viewModel.activeSheet)
        XCTAssertTrue(viewModel.isRootPresentationDismissing)
        XCTAssertEqual(viewModel.handleRootSheetDismissed(), .whatsNew)
        XCTAssertNil(viewModel.activeSheet)
        viewModel.consumeNextAppRoute()
        XCTAssertEqual(viewModel.activeSheet, .scans)
        viewModel.dismissActivePresentation()
        viewModel.handleRootSheetDismissed()
        XCTAssertNil(viewModel.activeSheet, "Launch Explore must not appear after the requested route")
    }

    func testExploreDeepLinkSurvivesImmediateSessionTimeoutReset() async throws {
        let postId = "widget-post-123"
        let diContainer = AppDIContainer.preview
        let viewModel = CaptureWorkspaceViewModel(
            diContainer: diContainer,
            preparedImageLoader: { _ in nil },
            prewarmHeadersOnInit: false,
            initialActiveSheet: .explore
        )

        deliverRoute(
            .explorePost(
                postId: postId,
                targetCommentId: nil,
                targetReplyParentCommentId: nil
            ),
            source: .deepLink,
            to: viewModel
        )
        try await waitUntil {
            viewModel.activeSheet == .explore && viewModel.pendingExplorePostId == postId
        }

        diContainer.appEventPublisher.send(.appDidResumeAfterTimeout)
        try await Task.sleep(nanoseconds: 50_000_000)

        XCTAssertEqual(viewModel.activeSheet, .explore)
        XCTAssertEqual(viewModel.pendingExplorePostId, postId)
    }

    func testSpeciesDictionaryDeepLinkOverridesConflictsAndSurvivesTimeoutReset() async throws {
        let speciesId = "1cf79982-e5ee-4e3d-8d65-274527e6ae01"
        let diContainer = AppDIContainer.preview
        let viewModel = CaptureWorkspaceViewModel(
            diContainer: diContainer,
            preparedImageLoader: { _ in nil },
            prewarmHeadersOnInit: false,
            initialActiveSheet: .explore
        )
        viewModel.pendingExplorePostId = "stale-post"
        viewModel.pendingCommunityIdentificationRequestId = "stale-request"
        viewModel.pendingExploreShowsFieldTrips = true

        deliverRoute(
            .speciesDictionary(speciesId: speciesId),
            source: .deepLink,
            to: viewModel
        )
        try await waitUntil {
            viewModel.activeSheet == .explore &&
                viewModel.pendingSpeciesDictionaryRoute?.speciesId == speciesId
        }

        XCTAssertEqual(viewModel.pendingSpeciesDictionaryRoute?.entryPoint, .deepLink)
        XCTAssertNil(viewModel.pendingExplorePostId)
        XCTAssertNil(viewModel.pendingCommunityIdentificationRequestId)
        XCTAssertFalse(viewModel.pendingExploreShowsFieldTrips)

        diContainer.appEventPublisher.send(.appDidResumeAfterTimeout)
        try await Task.sleep(nanoseconds: 50_000_000)

        XCTAssertEqual(viewModel.activeSheet, .explore)
        XCTAssertEqual(viewModel.pendingSpeciesDictionaryRoute?.speciesId, speciesId)
    }

    func testCommunityAndLibraryRoutesOverrideGenericLaunchExplore() async throws {
        let requestId = "community-request-123"
        let diContainer = AppDIContainer.preview
        let viewModel = CaptureWorkspaceViewModel(
            diContainer: diContainer,
            preparedImageLoader: { _ in nil },
            prewarmHeadersOnInit: false,
            initialActiveSheet: .explore
        )

        deliverRoute(
            .communityIdentification(requestId: requestId),
            source: .internalUserAction,
            to: viewModel
        )
        try await waitUntil {
            viewModel.activeSheet == .explore &&
                viewModel.pendingCommunityIdentificationRequestId == requestId
        }

        diContainer.appRouteCoordinator.request(.scansLibrary, source: .appIntent)
        XCTAssertEqual(viewModel.activeSheet, .explore)
        viewModel.dismissActivePresentation()
        viewModel.handleRootSheetDismissed()
        viewModel.consumeNextAppRoute()
        try await waitUntil { viewModel.activeSheet == .scans }

        XCTAssertNil(viewModel.pendingCommunityIdentificationRequestId)
        XCTAssertNil(viewModel.pendingExplorePostId)
        XCTAssertNil(viewModel.pendingScansRecoveryContext)
    }

    func testRapidLocalSheetHandoffWaitsForDismissalAndKeepsLatestDestination() {
        let viewModel = CaptureWorkspaceViewModel(
            diContainer: .preview,
            preparedImageLoader: { _ in nil },
            prewarmHeadersOnInit: false,
            initialActiveSheet: .insight
        )
        let insightPresentationID = viewModel.activePresentation?.id

        viewModel.activeSheet = .profile
        XCTAssertNil(viewModel.activePresentation)

        viewModel.activeSheet = .scans
        XCTAssertNil(viewModel.activePresentation)

        viewModel.handleRootSheetDismissed()

        XCTAssertEqual(viewModel.activeSheet, .scans)
        XCTAssertNotEqual(viewModel.activePresentation?.id, insightPresentationID)
    }

    func testRouteArrivingDuringRootSheetTeardownDefersUntilExactDismissal() {
        let diContainer = AppDIContainer.preview
        let viewModel = CaptureWorkspaceViewModel(
            diContainer: diContainer,
            preparedImageLoader: { _ in nil },
            prewarmHeadersOnInit: false,
            initialActiveSheet: .insight
        )

        viewModel.dismissActivePresentation()
        let requestID = diContainer.appRouteCoordinator.request(
            .scansLibrary,
            source: .deepLink
        )
        viewModel.consumeNextAppRoute()

        XCTAssertEqual(diContainer.appRouteCoordinator.inFlightRequest?.id, requestID)
        XCTAssertEqual(
            diContainer.appRouteCoordinator.inFlightOutcome,
            .deferred(reason: .presentationOccupied)
        )
        XCTAssertNil(viewModel.activePresentation)

        viewModel.handleRootSheetDismissed()
        viewModel.consumeNextAppRoute()

        XCTAssertEqual(viewModel.activeSheet, .scans)
        XCTAssertEqual(viewModel.activePresentation?.routeRequestID, requestID)
    }

    func testRouteDefersAcrossFeatureLocalPresentationUntilOnDismiss() {
        let diContainer = AppDIContainer.preview
        let viewModel = CaptureWorkspaceViewModel(
            diContainer: diContainer,
            preparedImageLoader: { _ in nil },
            prewarmHeadersOnInit: false
        )
        let requestID = diContainer.appRouteCoordinator.request(
            .scansLibrary,
            source: .deepLink
        )

        viewModel.consumeNextAppRoute(isFeaturePresentationOccupied: true)
        XCTAssertEqual(
            diContainer.appRouteCoordinator.inFlightOutcome,
            .deferred(reason: .presentationOccupied)
        )
        XCTAssertNil(viewModel.activePresentation)

        viewModel.handleFeaturePresentationDismissed()
        viewModel.consumeNextAppRoute()

        XCTAssertEqual(viewModel.activeSheet, .scans)
        XCTAssertEqual(viewModel.activePresentation?.routeRequestID, requestID)
    }

    func testNonBiologicalLibraryRoutePreservesCollectionDestination() async throws {
        let diContainer = AppDIContainer.preview
        let viewModel = CaptureWorkspaceViewModel(
            diContainer: diContainer,
            preparedImageLoader: { _ in nil },
            prewarmHeadersOnInit: false,
            initialActiveSheet: .insight
        )

        deliverRoute(
            .nonBiologicalScans,
            source: .internalUserAction,
            to: viewModel
        )
        try await waitUntil {
            viewModel.activeSheet == .scans &&
                viewModel.pendingScansShowsNonBiologicalCollection
        }

        XCTAssertNil(viewModel.pendingScansRecoveryContext)
    }

    func testProfileRouteReplacesTheOpenSheet() async throws {
        let viewModel = CaptureWorkspaceViewModel(
            diContainer: AppDIContainer.preview,
            preparedImageLoader: { _ in nil },
            prewarmHeadersOnInit: false,
            initialActiveSheet: .explore
        )

        deliverRoute(.profile, source: .internalUserAction, to: viewModel)
        try await waitUntil { viewModel.activeSheet == .profile }

        XCTAssertNotNil(viewModel.activePresentation?.routeRequestID)
    }

    func testProfileRecoveryRouteRejectsMismatchedOwnerWithoutStalling() async throws {
        let context = ExploreMediaRecoveryRouteContext(
            ownerUserId: "5d8372cc-1078-49a4-af27-e32d10290bad"
        )
        let diContainer = AppDIContainer.preview
        let viewModel = CaptureWorkspaceViewModel(
            diContainer: diContainer,
            preparedImageLoader: { _ in nil },
            prewarmHeadersOnInit: false,
            initialActiveSheet: .profile
        )

        deliverRoute(
            .scansLibraryRecovery(context),
            source: .internalUserAction,
            to: viewModel
        )

        XCTAssertNil(viewModel.activeSheet)
        XCTAssertNil(viewModel.pendingScansRecoveryContext)
        XCTAssertEqual(
            diContainer.appRouteCoordinator.recentOutcomes.last?.outcome,
            .rejected(reason: .staleAccount)
        )
    }

    func testProfileFieldTripsRouteOpensExistingExploreFieldTripsRoot() async throws {
        let diContainer = AppDIContainer.preview
        let viewModel = CaptureWorkspaceViewModel(
            diContainer: diContainer,
            preparedImageLoader: { _ in nil },
            prewarmHeadersOnInit: false,
            initialActiveSheet: .profile
        )
        viewModel.pendingExplorePostId = "stale-post"

        deliverRoute(.fieldTrips, source: .internalUserAction, to: viewModel)
        try await waitUntil {
            viewModel.activeSheet == .explore && viewModel.pendingExploreShowsFieldTrips
        }

        XCTAssertNil(viewModel.pendingExplorePostId)
        XCTAssertNil(viewModel.pendingCommunityIdentificationRequestId)
        XCTAssertNil(viewModel.pendingCaptureGoalDestination)
    }

    func testNativeScanRouteMountsLoaderBeforeChangingEngine() async throws {
        let context = try makeModelContext(), previous = OfflineQueueManager.shared.modelContext
        OfflineQueueManager.shared.modelContext = context
        defer { OfflineQueueManager.shared.modelContext = previous }
        let record = LocalScanRecord(speciesId: "native-route", scientificName: "Danaus plexippus", commonName: "Monarch Butterfly")
        record.mediaAuthorityRaw = "sharedDirectNativeInitialV1"; record.sharedMediaConsumerID = UUID()
        context.insert(record); try context.save()
        let di = AppDIContainer.preview, generation = di.inferenceEngine.scanPresentationGeneration
        let viewModel = CaptureWorkspaceViewModel(diContainer: di, preparedImageLoader: { _ in nil }, prewarmHeadersOnInit: false)
        deliverRoute(.scan(scanId: record.id), source: .internalUserAction, to: viewModel)
        try await waitUntil { viewModel.activeSheet == .insight }
        XCTAssertEqual(viewModel.activePresentation?.localScanID, record.id)
        XCTAssertEqual(di.inferenceEngine.scanPresentationGeneration, generation)
        viewModel.dismissActivePresentation()
        XCTAssertNil(viewModel.activePresentation)
    }

    func testScanRouteOverridesGenericLaunchExplore() async throws {
        let modelContext = try makeModelContext()
        let previousModelContext = OfflineQueueManager.shared.modelContext
        OfflineQueueManager.shared.modelContext = modelContext
        defer { OfflineQueueManager.shared.modelContext = previousModelContext }

        let record = LocalScanRecord(
            speciesId: "launch-route-species",
            scientificName: "Danaus plexippus",
            commonName: "Monarch Butterfly"
        )
        let laterSelection = UUID().uuidString.lowercased()
        record.selectedAnalysisID = laterSelection
        record.observationStateRevision = 8
        modelContext.insert(record)
        try modelContext.save()

        let viewModel = CaptureWorkspaceViewModel(
            diContainer: AppDIContainer.preview,
            preparedImageLoader: { _ in nil },
            prewarmHeadersOnInit: false,
            initialActiveSheet: .explore
        )

        deliverRoute(
            .scan(scanId: record.id),
            source: .internalUserAction,
            to: viewModel
        )
        try await waitUntil { viewModel.activeSheet == .insight }

        XCTAssertEqual(record.selectedAnalysisID, laterSelection)
        XCTAssertEqual(record.observationStateRevision, 8)
        XCTAssertNil(viewModel.pendingExplorePostId)
        XCTAssertNil(viewModel.pendingCommunityIdentificationRequestId)
    }

    func testMissingScanIsRejectedAndDoesNotStallTheQueue() {
        let now = Date(timeIntervalSince1970: 1_800_000_000)
        let container = AppDIContainer.preview
        let viewModel = CaptureWorkspaceViewModel(
            diContainer: container,
            preparedImageLoader: { _ in nil },
            prewarmHeadersOnInit: false
        )
        let requestID = container.appRouteCoordinator.request(
            .scan(scanId: "definitely-missing-scan"),
            source: .deepLink,
            now: now
        )

        viewModel.consumeNextAppRoute(now: now)

        XCTAssertNil(container.appRouteCoordinator.inFlightRequest)
        XCTAssertNil(container.appRouteCoordinator.nextRequestID)
        XCTAssertEqual(
            container.appRouteCoordinator.recentOutcomes.last?.requestID,
            requestID
        )
        XCTAssertEqual(
            container.appRouteCoordinator.recentOutcomes.last?.outcome,
            .rejected(reason: .targetUnavailable)
        )
    }

    func testSessionTimeoutResetClearsStaleExploreRoute() async throws {
        let diContainer = AppDIContainer.preview
        let viewModel = CaptureWorkspaceViewModel(
            diContainer: diContainer,
            preparedImageLoader: { _ in nil },
            prewarmHeadersOnInit: false
        )
        viewModel.pendingExplorePostId = "stale-post"
        viewModel.activeSheet = .explore

        diContainer.appEventPublisher.send(.appDidResumeAfterTimeout)

        try await waitUntil {
            viewModel.activeSheet == nil && viewModel.pendingExplorePostId == nil
        }
    }
}
