import Foundation

/// Native evidence admission retains one identity and frozen context across
/// uncertain writer acknowledgements, independently of legacy media copying.
extension OfflineQueueManager {
    /// A retained context may replay an uncertain native acceptance, including
    /// a queue row whose save acknowledgement was lost. It cannot enter either
    /// legacy enqueue path or claim a second funding reservation.
    func beginNativeCaptureAdmission(
        plan: CaptureInitialEvidencePlan,
        retained: SharedMediaCaptureSubmissionContext?,
        makeContext: (CaptureInitialEvidencePlan, ScanFundingReservation) throws -> SharedMediaCaptureSubmissionContext
    ) throws -> SharedMediaCaptureSubmissionContext {
        let scanID = plan.scanID.uuidString.lowercased()
        guard captureLibraryAdmission(plan.ownerID), !inFlightInitialCaptureIDs.contains(scanID) else {
            throw SharedMediaStorageFailure.closed
        }
        if let retained {
            try retained.validate(plan: plan)
            inFlightInitialCaptureIDs.insert(scanID)
            return retained
        }
        guard beginInitialCaptureAdmission(scanID) else { throw SharedMediaStorageFailure.conflict }
        var funding: ScanFundingReservation?
        do {
            var images = 0, audio = 0, descriptions = 0, videos = 0
            for item in plan.items {
                switch item {
                case .image: images += 1
                case .audio: audio += 1
                case .description: descriptions += 1
                case .video: videos += 1
                }
            }
            guard let claimed = CaptureFundingAdmission.claimFundingAdmission(scanId: scanID,
                flashFallbackEligible: IdentificationEvidenceAllowance.permitsFreeScan(
                    images: images, audio: audio, descriptions: descriptions, videos: videos),
                consumeLocalMeter: false, queue: self) else {
                throw SharedMediaStorageFailure.closed
            }
            funding = claimed
            let context = try makeContext(plan, claimed)
            try context.validate(plan: plan)
            guard try context.metadata(plan: plan).funding == claimed else { throw SharedMediaStorageFailure.conflict }
            return context
        } catch {
            // No native writer has been invoked. Only this pre-write failure
            // proves local rollback is safe; acceptance errors retain funding.
            if let funding { CaptureFundingAdmission.rollbackFundingAdmission(funding) }
            inFlightInitialCaptureIDs.remove(scanID)
            throw error
        }
    }

    func beginRequestedIdentification(_ journal: SharedMediaCaptureDraftJournal,
                                      items: [SharedMediaCaptureDraftJournal.Item]) throws -> ScanFundingReservation {
        let id = journal.scanID.uuidString.lowercased()
        guard captureLibraryAdmission(journal.profile.ownerID), journal.phase == .editing,
              journal.primarySourceFacts != nil, beginInitialCaptureAdmission(id) else { throw SharedMediaStorageFailure.closed }
        var images = 0, audio = 0, descriptions = 0, videos = 0
        for item in items {
            switch item {
            case .photo: images += 1
            case .audio: audio += 1
            case .description: descriptions += 1
            case .video: videos += 1
            }
        }
        guard let funding = CaptureFundingAdmission.claimFundingAdmission(scanId: id,
            flashFallbackEligible: IdentificationEvidenceAllowance.permitsFreeScan(
                images: images, audio: audio, descriptions: descriptions, videos: videos), consumeLocalMeter: false, queue: self) else {
            inFlightInitialCaptureIDs.remove(id)
            throw SharedMediaStorageFailure.closed
        }
        return funding
    }

    /// Include a sibling between claim and journal commit as well as durable
    /// requests restored after relaunch. Reading this set can only withhold a slot.
    func otherPendingFlashRequests(for funding: ScanFundingReservation) throws -> Set<String> {
        let saved = try modelContext.map {
            try SharedMediaCaptureDraftJournalReceipt.requested(container: $0.container, ownerID: funding.accountId)
        } ?? []
        let claims = saved.compactMap { $0.value.identifyIntent?.funding } +
            inFlightInitialCaptureIDs.compactMap { EntitlementManager.shared.fundingReservation(scanId: $0) }
        return Set(claims.filter {
            $0.scanId != funding.scanId && $0.accountId == funding.accountId &&
                ($0.source == .immediateFlash || $0.source == .deferredFlash)
        }.map(\.scanId))
    }

    func endNativeCaptureAdmission(scanID: UUID) {
        inFlightInitialCaptureIDs.remove(scanID.uuidString.lowercased())
    }

}
