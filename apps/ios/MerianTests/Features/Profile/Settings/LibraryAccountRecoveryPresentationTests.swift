@testable import Merian
import SwiftData
import Testing

@Suite("Library account startup presentation")
@MainActor
struct LibraryAccountRecoveryPresentationTests {
    @Test func recoveryIsScopedToPrivateDestinations() {
        for destination: CaptureWorkspaceViewModel.ActiveSheet in [.scans, .profile, .insight, .reanalysis, .achievement] {
            #expect(destination.libraryAccessTitle != nil)
        }
        for destination: CaptureWorkspaceViewModel.ActiveSheet in [.explore, .paywall, .notificationPrompt, .whatsNew] {
            #expect(destination.libraryAccessTitle == nil)
        }
    }
    @Test func savedLibraryWaitsForInitialAuthEventWithoutShowingRecovery() {
        #expect(presentation(required: true, generation: 0) == .restoringSession)
        // A matching restored identity clears the existing ownership barrier.
        #expect(presentation(required: false, generation: 1) == .none)
    }

    @Test func missingOrForeignSessionStillRequiresRecoveryAfterInitialEvent() {
        #expect(presentation(required: true, generation: 1) == .recoveryRequired)
        #expect(presentation(required: true, generation: 2) == .recoveryRequired)
    }

    @Test func anonymousBootstrapKeepsRecoveryCoveredUntilItFinishes() {
        #expect(presentation(required: true, generation: 1, transition: .anonymousBootstrap) == .restoringSession)
        #expect(presentation(required: true, generation: 1) == .recoveryRequired)
        #expect(presentation(required: false, generation: 2) == .none)
    }

    @Test func providerSignInDoesNotHideConfirmedRecovery() {
        #expect(presentation(required: true, generation: 1, transition: .oauth(.apple)) == .recoveryRequired)
        #expect(presentation(required: true, generation: 1, transition: .oauth(.google)) == .recoveryRequired)
    }

    @Test func emptyLibraryNeedsNoStartupCover() {
        #expect(presentation(required: false, generation: 0) == .none)
    }

    @Test func expiredCachedSessionWaitsForRefreshInsteadOfFlashingRecovery() {
        #expect(presentation(required: true, generation: 1, awaitingRefresh: true) == .restoringSession)
        // Successful refresh releases ownership; terminal sign-out offers recovery.
        #expect(presentation(required: false, generation: 2) == .none)
        #expect(presentation(required: true, generation: 2) == .recoveryRequired)
        // Later runtime uncertainty must not hide an already confirmed recovery.
        #expect(presentation(required: true, generation: 2, awaitingRefresh: true) == .recoveryRequired)
    }

    /// Outside that database the review sheet's queries stay empty, so it says
    /// nothing is pending while the account change is still refused.
    @Test func reviewSheetIsAttachedInsideTheLibraryDatabase() throws {
        let app = try DatabaseActorTestSupport.loadRepositorySource(at: "apps/ios/Merian/App/MerianApp.swift")
        let review = try #require(app.range(of: ".modifier(LibraryTransitionPresentation("))
        let database = try #require(app.range(of: ".modelContainer(container)"))
        #expect(review.lowerBound < database.lowerBound)
    }

    @Test func reviewListsWhatHoldsTheLibraryAndLeavesOutFinishedScans() throws {
        let schema = Schema(CurrentSchema.models)
        let container = try ModelContainer(for: schema,
            configurations: [ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)])
        let context = ModelContext(container)
        let waiting = OfflineQueuedScan(id: "waiting"), finished = OfflineQueuedScan(id: "finished")
        let scans = [waiting, finished]
        let jobs = [
            OfflineJobRecord(id: "scan-ingestion:waiting", kind: .scanIngestion, subjectId: "waiting", status: .needsAttention),
            OfflineJobRecord(id: "scan-ingestion:finished", kind: .scanIngestion, subjectId: "finished", status: .complete),
            OfflineJobRecord(id: "scan-ingestion:orphan", kind: .scanIngestion, subjectId: "orphan", status: .needsAttention),
            OfflineJobRecord(id: "scan-ingestion:deleted", kind: .scanIngestion, subjectId: "deleted", status: .cancelled),
            OfflineJobRecord(id: "history", kind: .future, subjectId: "finished", status: .needsAttention)
        ]
        scans.forEach { context.insert($0) }
        jobs.forEach { context.insert($0) }
        try context.save()

        #expect(LibraryPendingChangesView.unsentScans(scans, jobs: jobs).map(\.id) == ["waiting"])
        #expect(LibraryPendingChangesView.otherChanges(jobs, scans: scans).map(\.id) == ["scan-ingestion:orphan", "history"])

        // Signing out never waits for these, so the list does not show them.
        let saved = LibraryMutationInventory.SavedWork(scanIDs: ["waiting"], jobIDs: ["scan-ingestion:waiting", "history"])
        #expect(LibraryPendingChangesView.unsentScans(scans, jobs: jobs, saved: saved).isEmpty)
        #expect(LibraryPendingChangesView.otherChanges(jobs, scans: scans, saved: saved).map(\.id) == ["scan-ingestion:orphan"])
    }

    private func presentation(
        required: Bool,
        generation: UInt64,
        awaitingRefresh: Bool = false,
        transition: AuthTransitionKind? = nil
    ) -> LibraryAccountRecoveryPresentation {
        .resolve(
            recoveryRequired: required,
            authSessionGeneration: generation,
            hasCachedSessionAwaitingRefresh: awaitingRefresh,
            activeTransitionKind: transition
        )
    }
}
