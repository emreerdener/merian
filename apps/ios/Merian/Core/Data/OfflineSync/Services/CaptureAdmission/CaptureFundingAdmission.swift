import Foundation

/// Shared initial-Capture funding admission. Only proven pre-persistence
/// failures refund the local meter; uncertain native writes retain admission.
@MainActor
enum CaptureFundingAdmission {
    static func claimFundingAdmission(
        scanId: String,
        timeline: [CaptureSubmissionMediaItem]
    ) -> ScanFundingReservation? {
        claimFundingAdmission(scanId: scanId, flashFallbackEligible: isFlashFallbackEligible(timeline))
    }

    static func claimFundingAdmission(
        scanId: String, flashFallbackEligible: Bool, consumeLocalMeter: Bool = true, queue: OfflineQueueManager? = nil) -> ScanFundingReservation? {
        let existing = EntitlementManager.shared.fundingReservation(scanId: scanId)
        guard let funding = EntitlementManager.shared.claimFunding(
            scanId: scanId,
            flashFallbackEligible: flashFallbackEligible
        ) else {
            UsageManager.shared.showPaywall = true
            return nil
        }
        if funding.source == .immediateFlash ||
            funding.source == .deferredFlash {
            guard let holds = try? (queue ?? .shared).otherPendingFlashRequests(for: funding) else {
                if existing == nil { EntitlementManager.shared.releaseFundingAfterProvenLocalFailure(scanId: funding.scanId) }
                return nil
            }
            guard UsageManager.shared.canPerformScan(isProActive: false, pendingScanIDs: holds) else {
                if existing == nil { EntitlementManager.shared.releaseFundingAfterProvenLocalFailure(scanId: funding.scanId) }
                UsageManager.shared.showPaywall = true
                return nil
            }
            // Native admission has not persisted its context yet. Only its
            // qualified accepted-work recovery may record the advisory meter.
            if consumeLocalMeter { UsageManager.shared.consumeScan(scanId: funding.scanId) }
        }
        return funding
    }

    static func releaseUnsubmittedRequest(_ funding: ScanFundingReservation) {
        let entitlements = EntitlementManager.shared
        guard entitlements.activeAccountID == funding.accountId,
              entitlements.fundingReservation(scanId: funding.scanId) == funding else { return }
        entitlements.releaseFundingAfterProvenLocalFailure(scanId: funding.scanId)
    }

    static func rollbackFundingAdmission(_ funding: ScanFundingReservation) {
        if funding.source == .immediateFlash ||
            funding.source == .deferredFlash {
            UsageManager.shared.refundScan(scanId: funding.scanId)
        }
        EntitlementManager.shared.releaseFundingAfterProvenLocalFailure(
            scanId: funding.scanId
        )
    }

    private static func isFlashFallbackEligible(
        _ timeline: [CaptureSubmissionMediaItem]
    ) -> Bool {
        CaptureSubmissionPolicy.isFlashFallbackEligible(timeline)
    }

}
