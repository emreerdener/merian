import Foundation

/// Deterministic projection of a staged capture into the bottom toolbar.
struct CaptureStagingToolbarPresentation {
    let visibleNodes: [StagedCaptureNode]
    let photoSelectionCount: Int?
    let submitTitle: String
    let submitAccessibilityHint: String
    let isSubmitDisabled: Bool
    let showsProMediaPlaceholder: Bool
    let isRetainedMediaRecovery: Bool

    /// Usable empty slots only; the upgrade placeholder never increases admission.
    var emptyMediaSlotCount: Int { photoSelectionCount ?? 0 }

    init(
        stagedCapture: StagedCapture,
        isRefining: Bool,
        stagedCaptureLimit: Int,
        isRetainedMediaRecovery: Bool = false
    ) {
        self.isRetainedMediaRecovery = isRetainedMediaRecovery
        showsProMediaPlaceholder = !isRetainedMediaRecovery && !isRefining
            && stagedCaptureLimit == 1
            && stagedCapture.physicalItemCount < stagedCaptureCapacity
        visibleNodes = stagedCapture.orderedNodes.filter { node in
            if case .description(_, let description) = node {
                return isRefining && !description.isRefinementSupplement
            }
            if case .video(_, let stagedVideo) = node {
                return stagedVideo.coverImage != nil
            }
            return true
        }

        if isRetainedMediaRecovery {
            photoSelectionCount = nil
        } else if isRefining {
            let slots = stagedCapture.availableEvidenceSlots(
                limit: stagedCaptureLimit,
                isRefining: true
            )
            photoSelectionCount = slots > 0 ? slots : nil
        } else if stagedCapture.physicalItemCount < stagedCaptureLimit {
            photoSelectionCount = max(
                1,
                stagedCapture.availableSlots(limit: stagedCaptureLimit)
            )
        } else {
            photoSelectionCount = nil
        }

        submitTitle = isRetainedMediaRecovery ? "Try again" : (isRefining ? "Reanalyze" : "Identify")
        submitAccessibilityHint = isRetainedMediaRecovery ? "Recover retained media for review"
            : (isRefining ? "Submit scan for reanalysis" : "Submit scan for identification")
        isSubmitDisabled = stagedCapture.isEmpty
    }
}
