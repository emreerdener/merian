#if DEBUG
import Foundation
import SwiftData

extension UITestSeedCoordinator {
    static let savedReanalysisFixtureID = "00000000-0000-4000-8000-000000000004"
    static var savedReanalysisFailureEnabled: Bool {
        isEnabled && ProcessInfo.processInfo.arguments.contains("-seedSavedReanalysisFailure")
    }

    /// Fail the real menu's prepared waiter, without a provider or production route.
    @MainActor static var savedReanalysisFailureAccess: SavedIdentificationReanalysisAccess? {
        guard savedReanalysisFailureEnabled else { return nil }
        return .init(prepare: { _, _, _ in .init(resolve: { throw ObservationHistoryError.unavailable }) },
            dispatch: { _ in assertionFailure("Failed protected entry must not route") })
    }

    // Keep the scripted failure sequence stable when SwiftUI reconstructs the shell.
    @MainActor static let identificationHistoryAccess: IdentificationHistoryAccess? = {
        guard isEnabled, ProcessInfo.processInfo.arguments.contains("-seedIdentificationHistory") else { return nil }
        let exercisesOpenFailures = ProcessInfo.processInfo.arguments.contains("-seedIdentificationHistoryOpenFailure")
        let importsSaved = ProcessInfo.processInfo.arguments.contains("-seedIdentificationHistoryAsyncImport")
        var openAttempts = 0
        var failedSessionCloseCount = 0
        // Sparse-cache regression: the real menu must open the bounded page
        // even when a local count cannot establish multiple saved versions.
        let open: (String, ModelContainer) throws -> IdentificationHistoryDependencies = { _, _ in
            let fixture = IdentificationHistoryUIFixture(imported: importsSaved)
            if exercisesOpenFailures {
                openAttempts += 1
                if openAttempts == 1 { throw ObservationHistoryError.unavailable }
                if openAttempts == 2 {
                    var failed = fixture.dependencies
                    failed.context = { throw ObservationHistoryError.accountChanged }
                    failed.close = { failedSessionCloseCount += 1 }
                    failed.publicationConsent = .init(
                        prepare: { _ in throw ObservationHistoryError.unavailable },
                        stage: { _ in throw ObservationHistoryError.unavailable },
                        status: { _, _ in throw ObservationHistoryError.unavailable },
                        recoverTarget: { _ in throw ObservationHistoryError.unavailable }, generation: { 0 })
                    return failed
                }
                // Retry cannot succeed unless the partially opened service was
                // closed exactly once after its admission check failed.
                guard failedSessionCloseCount == 1 else { throw ObservationHistoryError.unavailable }
            }
            return fixture.dependencies
        }
        var access = IdentificationHistoryAccess(hasMultiple: { _, _ in false }, open: open)
        if importsSaved {
            access.openImportingSaved = { id, container in
                await Task.yield()
                try Task.checkCancellation()
                return try open(id, container)
            }
        }
        return access
    }()
}

/// Domain-value fixture for the production sheet/state machine. No live account,
/// provider, photo URL, history writer or rollout switch is involved.
@MainActor private final class IdentificationHistoryUIFixture {
    let owner = UUID(uuidString: "00000000-0000-4000-8000-000000000001")!
    let a = UUID(uuidString: "00000000-0000-4000-8000-000000000002")!
    let b = UUID(uuidString: "00000000-0000-4000-8000-000000000003")!
    var selected = UUID(uuidString: "00000000-0000-4000-8000-000000000002")!
    var target: UUID?
    var operation: UUID?
    var receipt: UUID?
    var revision = 1
    var closed = false
    let imported: Bool
    init(imported: Bool = false) { self.imported = imported }
    var context: ObservationHistoryListingService.Context {
        .init(owner: owner, selected: selected, revision: revision, pendingOperation: operation, undoOperation: receipt)
    }
    var rows: [IdentificationHistoryRow] {
        [a, b].map { .init(id: $0, title: $0 == a ? "First identification" : "Second identification", scientificName: nil,
            completedAt: Date(timeIntervalSince1970: 1_700_000_000), confidence: "Possible match", review: "Not confirmed", isImported: imported && $0 == a, confidenceStyle: .possible) }
    }
    var dependencies: IdentificationHistoryDependencies {
        .init(context: { [self] in context }, page: { [self] _ in .init(rows: rows, nextBeforeOrdinal: nil, context: context) },
            preview: { [self] id in
                guard let row = rows.first(where: { $0.id == id }) else { throw ObservationHistoryError.unavailable }
                return .init(row: row, reasoning: "Synthetic saved analysis used only for UI verification.", alternatives: [], evidenceDescription: "Synthetic observation.", photoIDs: [], canRestore: id != selected, isCached: false)
            }, prepare: { [self] id in target = id; operation = UUID() },
            prepareUndo: { [self] id in
                guard id == receipt else { throw ObservationHistorySelectionIntent.Failure.staleUndo }
                target = selected == a ? b : a; operation = UUID()
            }, sendPending: { [self] in
                guard let target, let operation else { throw ObservationHistoryError.unavailable }
                let previous = selected; selected = target; revision += 1; receipt = operation
                self.operation = nil; self.target = nil
                return .selected(.init(schema_version: 1, operation_id: operation.uuidString.lowercased(), observation_id: owner.uuidString.lowercased(),
                    previous_analysis_id: previous.uuidString.lowercased(), selected_analysis_id: selected.uuidString.lowercased(), observation_revision: revision, review_revision: 0))
            }, photo: { _, _ in throw ObservationHistoryError.unavailable }, isCurrent: { [self] in !closed }, close: { [self] in closed = true })
    }
}
#endif
