import Foundation
import Observation

/// The review presentation keeps one identity while its selected media changes.
/// Child navigation never dismisses the presentation or releases the camera.
/// The workspace toolbar reads `command` and sends actions through `request`.
@MainActor @Observable
final class CaptureMediaReviewSession: Identifiable {
    struct ToolbarRequest: Equatable {
        let id = UUID()
        let action: CapturePhotoReviewAction
    }

    let id = UUID()
    let draftGeneration: UUID
    let accountID: UUID?
    var selectedNodeID: String
    var historicalDescriptionID: UUID?
    /// The playback, edit-commit or submission step currently running in review.
    var command: Task<Void, Never>?
    private(set) var toolbarRequest: ToolbarRequest?

    init(draftGeneration: UUID, accountID: UUID?, selectedNodeID: String) {
        self.draftGeneration = draftGeneration
        self.accountID = accountID
        self.selectedNodeID = selectedNodeID
    }

    func request(_ action: CapturePhotoReviewAction) {
        toolbarRequest = ToolbarRequest(action: action)
    }
}
