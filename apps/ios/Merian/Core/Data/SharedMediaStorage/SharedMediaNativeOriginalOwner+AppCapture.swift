import Foundation

/// Capture endpoint composition owns scan persistence locking and funding
/// reconciliation. Private root/epoch admission stays in the lifecycle owner.
@MainActor
extension SharedMediaNativeOriginalOwner {
    /// Ordinary dispatch stays closed while a single interrupted preparation is
    /// held. The typed recovery audit validates the journal and file namespace.
    ///
    /// The audit can repeat safely after brief contention. It refuses to run
    /// beside unsaved main-context edits, so give those a bounded moment to save.
    func qualifyCaptureRootForAdmission(waitForDraftSlot: Bool = false,
                                        hasUnsavedEdits: @MainActor () -> Bool = { false }) async throws {
        do {
            for remaining in (0...2).reversed() {
                for _ in 0..<5 where hasUnsavedEdits() { try await Task.sleep(for: .milliseconds(100)) }
                do {
                    return try await resumeAppCaptureRoot(waitForDraftSlot: waitForDraftSlot)
                } catch where remaining > 0 && (SharedMediaStorageFailure.isContention(error) || hasUnsavedEdits()) {
                    try await Task.sleep(for: .milliseconds(200))
                }
            }
        } catch SharedMediaStorageFailure.closed {
            // Queued work may have published readiness while this audit waited.
            draftProof.clear()
            guard requiresCaptureRecovery, try await capturePreparationAbortRecovery(forAdmission: true).count == 1 else {
                throw SharedMediaStorageFailure.closed
            }
        }
    }

    func permitsCaptureDraftAccess(forSavedObservation: Bool) -> Bool {
        isReadyForCaptureDraft || (requiresCaptureRecovery && (forSavedObservation || draftProof.isCurrent))
    }

    /// A failed handoff preserves the draft, its stable plan and funding. A
    /// cancellation or lost reply is never evidence that reservation was absent.
    func acceptAppCaptureDraft(plan: CaptureInitialEvidencePlan, context: SharedMediaCaptureSubmissionContext,
                               expectedJournal: SharedMediaCaptureDraftJournalReceipt.Snapshot? = nil,
                               readArtifact: @escaping SharedMediaCaptureDraftAcceptance.ReadArtifact) async throws -> SharedMediaCaptureSubmissionAcceptance {
        // A previous failed operation left its liabilities intact. Requalify
        // them before retrying, including when the feature retains this owner.
        return try await withCapturePersistence(scanID: plan.scanID) { [self] in
            try await captureRootWorkflow(requalify: true, waitForDraftSlot: true, admission: .draft) { operations in
                let accepted = try await operations.acceptAppCaptureDraft(plan: plan, context: context,
                    expectedJournal: expectedJournal,
                    readArtifact: readArtifact)
                // Other drafts remain pending. Acceptance proves this exact
                // observation; it need not grant global capture dispatch.
                return accepted
            }
        }
    }
    func stageAppCaptureSubmission(_ claim: SharedMediaCaptureExecutionRecovery.Candidate,
                                   transport: CaptureStageTransport) async throws -> SharedMediaCaptureSubmissionReceipt.Snapshot {
        guard claim.status == .running, claim.dispatch == nil else { throw SharedMediaStorageFailure.stale }
        return try await stageCaptureMembers(scanID: claim.scanID, generation: claim.generation, claim: claim, transport: transport)
    }

    #if DEBUG
    func stageAppCaptureSubmission(scanID: UUID, generation: UUID,
                                   transport: CaptureStageTransport) async throws -> SharedMediaCaptureSubmissionReceipt.Snapshot {
        guard TestExecutionCoordinator.isRunningTests else { throw SharedMediaStorageFailure.closed }
        return try await stageCaptureMembers(scanID: scanID, generation: generation, claim: nil, transport: transport)
    }
    #endif

    private func stageCaptureMembers(scanID: UUID, generation: UUID, claim: SharedMediaCaptureExecutionRecovery.Candidate?,
                                     transport: CaptureStageTransport) async throws -> SharedMediaCaptureSubmissionReceipt.Snapshot {
        try await withCapturePersistence(scanID: scanID) { [self] in
            try await withCaptureNetwork(scanID: scanID) { [self] validate in
                var expected: SharedMediaCaptureUploadWorker.Target?
                while true {
                    let previous = expected
                    let next = try await captureRootWorkflow(requalify: true, background: true) { [self] operations in
                        let step = try await operations.nextUploadMember(scanID: scanID, generation: generation, claim: claim, expected: previous)
                        if case .upload(let member) = step { _ = try captureNetwork.beginStage(scanID: scanID, header: member.header) }
                        return step
                    }
                    switch next {
                    case .complete(let snapshot): return snapshot
                    case .upload(let member):
                        guard let revision = captureNetwork.stageRevision else { throw SharedMediaStorageFailure.closed }
                        let receipt = try await transport.upload(member.wire, previous: member.previous, validateAttempt: { [self] in
                            try validate()
                            _ = try await captureRootWorkflow(background: true) { try await $0.validateUpload(member, revision: revision) }
                            try validate()
                        }, validateResponse: validate)
                        expected = try await captureRootWorkflow(requalify: true, background: true) {
                            try await $0.validateUpload(member, revision: revision, binding: receipt)
                        }
                    }
                }
            }
        }
    }
    func completeAppCaptureSubmission(scanID: UUID, submissionGeneration: UUID, attemptGeneration: UUID,
                                      resultData: Data, account: InferenceCompletionAccountScope,
                                      settleFunding: ((SharedMediaCaptureResultWriter.FundingHandoff) throws -> Void)? = nil) async throws -> SharedMediaCaptureResultWriter.Outcome {
        let funding = try SharedMediaCaptureFundingSettlement.Delivery(testOverride: settleFunding)
        defer { funding.reconcileAfterPersistence() }
        return try await withCapturePersistence(scanID: scanID) { [self] in
            try await captureSettlementWorkflow {
                try await $0.completeAppCaptureSubmission(scanID: scanID, submissionGeneration: submissionGeneration,
                    attemptGeneration: attemptGeneration, resultData: resultData, account: account, funding: funding)
            }
        }
    }
    func releaseAppCaptureSubmission(scanID: UUID, generation: UUID) async throws -> SharedMediaCaptureAcceptedRelease {
        try await withCapturePersistence(scanID: scanID) { [self] in
            try await captureRootWorkflow(requalify: true) { operations in
                let result = try await operations.releaseAppCaptureSubmission(scanID: scanID, generation: generation)
                return result
            }
        }
    }
    func captureCompletedRecoveryPage(after cursor: String? = nil) async throws -> SharedMediaCaptureCompletedRecovery.Page {
        try await captureRootWorkflow(requalify: true) { operations in
            let result = try await operations.captureCompletedRecoveryPage(after: cursor)
            return result
        }
    }
    func inspectCompletedAppCapture(_ candidate: SharedMediaCaptureCompletedRecovery.Candidate) async throws -> SharedMediaCaptureCompletedRecovery.Candidate {
        try await captureRootWorkflow(requalify: true) { operations in
            let current = try await operations.inspectCompletedAppCapture(candidate)
            return current
        }
    }
    func captureFundingRecoveryPage(after cursor: String? = nil) async throws -> SharedMediaCaptureFundingRecovery.Page {
        try await captureSettlementWorkflow { try await $0.captureFundingRecoveryPage(after: cursor) }
    }
    func captureExecutionRecoveryPage(after cursor: String? = nil) async throws -> SharedMediaCaptureExecutionRecovery.Page {
        try await captureSettlementWorkflow { try await $0.captureExecutionRecoveryPage(after: cursor) }
    }
    func capturePreparationFunding(_ candidate: SharedMediaCaptureExecutionRecovery.Candidate) async throws -> ScanFundingReservation {
        try await withCapturePersistence(scanID: candidate.scanID) { [self] in
            try await captureSettlementWorkflow { try await $0.capturePreparationFunding(candidate) }
        }
    }
    func restoreCaptureAdmissionFunding(forDraft: Bool = false) async throws {
        // The repository reads and restores this bounded snapshot without an
        // intervening suspension. It writes no scan row or dispatch state.
        if forDraft {
            try await captureRootWorkflow(requalify: true, waitForDraftSlot: true, admission: .settlement) { try await $0.restoreCaptureAdmissionFunding() }
        } else {
            try await captureSettlementWorkflow { try await $0.restoreCaptureAdmissionFunding() }
        }
    }
    func captureFundingOwnership(_ reservation: ScanFundingReservation) async throws -> [String: SharedMediaCaptureFundingQualification.Entry] {
        try await captureSettlementWorkflow { try await $0.captureFundingOwnership(reservation) }
    }
    func resolveCaptureFunding(_ candidate: SharedMediaCaptureExecutionRecovery.Candidate,
                               decision: CaptureDeferredFundingDecision,
                               requireEvidence: @escaping @MainActor () throws -> Void) async throws -> SharedMediaCaptureExecutionRecovery.Candidate {
        try await withCapturePersistence(scanID: candidate.scanID) { [self] in
            try await captureSettlementWorkflow {
                try await $0.resolveCaptureFunding(candidate, decision: decision, requireEvidence: requireEvidence)
            }
        }
    }
    func beginAppCaptureExecution(_ candidate: SharedMediaCaptureExecutionRecovery.Candidate, now: Date) async throws -> SharedMediaCaptureExecutionRecovery.Candidate {
        try await withCapturePersistence(scanID: candidate.scanID) { [self] in
            try await captureSettlementWorkflow { try await $0.beginAppCaptureExecution(candidate, now: now) }
        }
    }
    func postponeAppCaptureExecution(_ candidate: SharedMediaCaptureExecutionRecovery.Candidate, until due: Date) async throws -> SharedMediaCaptureExecutionRecovery.Candidate {
        try await withCapturePersistence(scanID: candidate.scanID) { [self] in
            try await captureSettlementWorkflow { try await $0.postponeAppCaptureExecution(candidate, until: due) }
        }
    }
    /// The worker's own restart of a scan it paused during an outage.
    func resumePausedAppCapture(scanID: UUID, now: Date) async throws -> SharedMediaCaptureExecutionRecovery.Candidate {
        try await withCapturePersistence(scanID: scanID) { [self] in
            try await captureSettlementWorkflow { try await $0.retryAppCapture(scanID: scanID, now: now) }
        }
    }
    /// The person's own retry or delete of an unfinished scan. Neither
    /// interrupts a request that is on the network for that same scan.
    @discardableResult
    func retryAppCapture(scanID: UUID, now: Date = Date()) async throws -> SharedMediaCaptureExecutionRecovery.Candidate {
        guard captureNetwork.activeScanID != scanID else { throw SharedMediaStorageFailure.busy }
        return try await withCapturePersistence(scanID: scanID) { [self] in
            try await captureRootWorkflow(requalify: true, waitForDraftSlot: true) { operations in
                let retried = try await operations.retryAppCapture(scanID: scanID, now: now)
                return retried
            }
        }
    }
    /// Returns the private follow-up analyses that left with a finished scan.
    @discardableResult
    func removeAppCapture(scanID: UUID, finished: Bool = false, now: Date = Date()) async throws -> [String] {
        guard captureNetwork.activeScanID != scanID else { throw SharedMediaStorageFailure.busy }
        return try await withCapturePersistence(scanID: scanID) { [self] in
            try await captureRootWorkflow(requalify: true, waitForDraftSlot: true) { operations in
                try await operations.removeAppCapture(scanID: scanID, finished: finished, now: now)
            }
        }
    }
    func reserveAppCaptureDispatch(_ candidate: SharedMediaCaptureExecutionRecovery.Candidate) async throws -> SharedMediaCaptureExecutionRecovery.Candidate {
        try await withCapturePersistence(scanID: candidate.scanID) { [self] in
            try await captureSettlementWorkflow { try await $0.reserveAppCaptureDispatch(candidate) }
        }
    }
    func executeAppCapture(_ candidate: SharedMediaCaptureExecutionRecovery.Candidate,
                           network: MerianNetworkClient, account: InferenceCompletionAccountScope,
                           canUseNetwork: @escaping @MainActor @Sendable () -> Bool) async throws -> SharedMediaCaptureResultWriter.Outcome {
        let funding = try SharedMediaCaptureFundingSettlement.Delivery(testOverride: nil)
        defer { funding.reconcileAfterPersistence() }
        guard isReadyForCaptureSettlement || requiresCaptureRecovery else { throw SharedMediaStorageFailure.closed }
        return try await withCapturePersistence(scanID: candidate.scanID) { [self] in
            try await withCaptureNetwork(scanID: candidate.scanID) { [self] current in
                let validate: SharedMediaCaptureNetworkWork.Validation = {
                    try current()
                    try account.validate()
                }
                let validateSend: SharedMediaCaptureNetworkWork.Validation = {
                    try validate()
                    guard canUseNetwork() else { throw SharedMediaStorageFailure.closed }
                }
                let saved = try await captureRootWorkflow(requalify: true, background: true) {
                    try await $0.readyForCaptureRequest(candidate)
                }
                let plan = try saved.submission.plan()
                var dispatched = candidate
                let validateAttempt: @MainActor @Sendable () async throws -> Void = { [self] in
                    try validateSend()
                    if dispatched.dispatch != nil {
                        let claim = dispatched
                        let current = try await captureRootWorkflow(background: true) { try await $0.readyForCaptureRequest(claim) }
                        guard current == saved else { throw SharedMediaStorageFailure.stale }
                        try validateSend()
                    }
                }
                let result: Data
                if candidate.dispatch != nil {
                    guard let recovered = try await network.captureCompletionTransport().recover(plan, validate: validate, validateSend: validateAttempt) else {
                        throw SharedMediaStorageFailure.unavailable
                    }
                    result = recovered
                } else {
                    let request = try await network.buildPrivateCaptureRequest(plan: plan, context: saved.submission.context, validateAttempt: validateSend)
                    result = try await network.capturePrimaryTransport().submit(request, plan: plan, validate: validateAttempt) { [self] in
                        dispatched = try await captureRootWorkflow(requalify: true, background: true) {
                            try await $0.reserveCaptureRequest(candidate, matching: saved, validateSend: validateSend)
                        }
                    }
                }
                #if DEBUG
                try captureResponseReceivedForTesting()
                #endif
                // Caller cancellation after a complete response cannot lose a known
                // result. Owner invalidation still revokes this exact account and claim.
                let claim = dispatched
                let settlement = Task { @MainActor [self] in
                    try validate()
                    return try await self.captureRootWorkflow(requalify: true, background: true) {
                        try await $0.settleCaptureResponse(result, claim: claim, matching: saved, account: account, funding: funding)
                    }
                }
                return try await settlement.value
            }
        }
    }
    func postponeAppCaptureFunding(_ candidate: SharedMediaCaptureFundingRecovery.Candidate, until due: Date) async throws {
        try await withCapturePersistence(scanID: candidate.scanID) { [self] in
            try await captureSettlementWorkflow { try await $0.postponeAppCaptureFunding(candidate, until: due) }
        }
    }
    func recoverAppCaptureFunding(scanID: UUID, submissionGeneration: UUID, account: InferenceCompletionAccountScope,
                                  settleFunding: ((SharedMediaCaptureResultWriter.FundingHandoff) throws -> Void)? = nil) async throws {
        let funding = try SharedMediaCaptureFundingSettlement.Delivery(testOverride: settleFunding)
        defer { funding.reconcileAfterPersistence() }
        try await withCapturePersistence(scanID: scanID) { [self] in
            try await captureSettlementWorkflow {
                try await $0.recoverAppCaptureFunding(scanID: scanID, submissionGeneration: submissionGeneration,
                    account: account, funding: funding)
            }
        }
    }
    #if DEBUG
    func acceptAppCaptureSubmission(scanID: UUID, generation: UUID) async throws -> SharedMediaCaptureSubmissionAcceptance {
        guard TestExecutionCoordinator.isRunningTests else { throw SharedMediaStorageFailure.closed }
        return try await withCapturePersistence(scanID: scanID) { [self] in
            try await captureRootWorkflow {
                try await $0.acceptAppCaptureSubmission(scanID: scanID, generation: generation)
            }
        }
    }
    func reserveAppCaptureSubmission(_ plan: CaptureInitialEvidencePlan,
                                     context: SharedMediaCaptureSubmissionContext) async throws -> SharedMediaCaptureSubmissionReceipt.Snapshot {
        guard TestExecutionCoordinator.isRunningTests else { throw SharedMediaStorageFailure.closed }
        return try await captureRootWorkflow { try await $0.reserveAppCaptureSubmission(plan, context: context) }
    }
    /// Qualification only until the whole-plan receipt can derive membership.
    /// Exact file custody is not a media-validity or submission capability.
    func materializeAppCaptureArtifact(_ input: SharedMediaCaptureArtifactInput, bytes: Data) async throws -> SharedMediaCaptureArtifactLedger.Snapshot {
        guard TestExecutionCoordinator.isRunningTests else { throw SharedMediaStorageFailure.closed }
        return try await captureRootWorkflow { try await $0.materializeAppCaptureArtifact(input, bytes: bytes) }
    }
    #endif

    func saveAppCaptureDraftJournal(scanID: UUID, generation: UUID,
                                    replacing expected: SharedMediaCaptureDraftJournalReceipt.Snapshot?,
                                    sources: [SharedMediaCaptureDraftJournal.Source], items: [SharedMediaCaptureDraftJournal.Item],
                                    phase: SharedMediaCaptureDraftJournal.Phase = .editing,
                                    publishRoot: Bool = true, identifyIntent: SharedMediaCaptureDraftJournal.IdentifyIntent? = nil) async throws -> SharedMediaCaptureDraftJournalReceipt.Snapshot {
        try await withCapturePersistence(scanID: scanID) { [self] in
            try await captureRootWorkflow(requalify: publishRoot, waitForDraftSlot: true) { operations in
                let saved = try await operations.saveAppCaptureDraftJournal(scanID: scanID, generation: generation,
                    replacing: expected, sources: sources, items: items, phase: phase, identifyIntent: identifyIntent)
                return saved
            }
        }
    }
    func saveAppCaptureStill(_ input: SharedMediaCaptureDraftSourceInput, bytes: Data,
                             replacing expected: SharedMediaCaptureDraftJournalReceipt.Snapshot?,
                             sources: [SharedMediaCaptureDraftJournal.Source], items: [SharedMediaCaptureDraftJournal.Item],
                             didSavePending: @escaping @MainActor (SharedMediaCaptureDraftJournalReceipt.Snapshot) -> Void) async throws
        -> SharedMediaCaptureDraftJournalReceipt.Snapshot {
        try await withCapturePersistence(scanID: input.scanID) { [self] in
            // The exact ready receipt is sufficient for Review. Leave the
            // root in recovery until a consumer needs dispatch qualification.
            try await captureRootWorkflow(waitForDraftSlot: true) {
                try await $0.saveAppCaptureStill(input, bytes: bytes, replacing: expected, sources: sources,
                    items: items, didSavePending: didSavePending)
            }
        }
    }

    func readAppCaptureDraftJournal(scanID: UUID, generation: UUID) async throws -> SharedMediaCaptureDraftJournalReceipt.Snapshot? {
        try await captureRootWorkflow(waitForDraftSlot: true) { try await $0.readAppCaptureDraftJournal(scanID: scanID, generation: generation) }
    }

    func captureDraftJournalPage(after cursor: String? = nil) async throws -> SharedMediaCaptureDraftJournalRecovery.Page {
        try await captureRootWorkflow(waitForDraftSlot: true) { try await $0.captureDraftJournalPage(after: cursor) }
    }

    func selectAppCaptureDraftForRestore() async throws -> SharedMediaCaptureDraftJournalRecovery.Selection {
        try await captureRootWorkflow(waitForDraftSlot: true) { try await $0.selectAppCaptureDraftForRestore() }
    }

    func listSavedAppCaptureDrafts() async throws -> [SharedMediaCaptureDraftJournalReceipt.Snapshot] {
        try await captureRootWorkflow(waitForDraftSlot: true) { try await $0.listSavedAppCaptureDrafts() }
    }

    func recoverReadyAppCaptureDraft(_ expected: SharedMediaCaptureDraftJournalReceipt.Snapshot) async throws -> SharedMediaCaptureDraftJournalReceipt.Snapshot {
        try await withCapturePersistence(scanID: expected.value.scanID) { [self] in
            try await captureRootWorkflow(requalify: true, waitForDraftSlot: true) { operations in
                let saved = try await operations.recoverReadyAppCaptureDraft(expected)
                return saved
            }
        }
    }

    func discardAppCaptureDraftItem(itemID: UUID, expected: SharedMediaCaptureDraftJournalReceipt.Snapshot) async throws -> SharedMediaCaptureDraftJournalReceipt.Snapshot {
        return try await withCapturePersistence(scanID: expected.value.scanID) { [self] in
            try await captureRootWorkflow(requalify: true, waitForDraftSlot: true, admission: .draft) { operations in
                let saved = try await operations.discardAppCaptureDraftItem(itemID: itemID, expected: expected)
                return saved
            }
        }
    }

    func capturePreparationAbortRecovery(forAdmission: Bool = false) async throws -> [SharedMediaCaptureAbortRecovery.Handle] {
        try await captureRootWorkflow(waitForDraftSlot: true) { try await $0.capturePreparationAbortRecovery(forAdmission: forAdmission) }
    }

    func cancelRequestedIdentification(_ expected: SharedMediaCaptureDraftJournalReceipt.Snapshot) async throws -> SharedMediaCaptureDraftJournalReceipt.Snapshot {
        try await withCapturePersistence(scanID: expected.value.scanID) { [self] in
            try await captureRootWorkflow(waitForDraftSlot: true) { try await $0.cancelRequestedIdentification(expected) }
        }
    }

    func abortAppCapturePreparation(_ handle: SharedMediaCaptureAbortRecovery.Handle) async throws -> SharedMediaCaptureDraftJournalReceipt.Snapshot {
        try await withCapturePersistence(scanID: handle.scanID) { [self] in
            try await captureRootWorkflow(requalify: true, waitForDraftSlot: true) { operations in
                let saved = try await operations.abortAppCapturePreparation(handle)
                return saved
            }
        }
    }

    func abortAppCapturePreparation(_ expected: SharedMediaCaptureDraftJournalReceipt.Snapshot) async throws -> SharedMediaCaptureDraftJournalReceipt.Snapshot {
        try await withCapturePersistence(scanID: expected.value.scanID) { [self] in
            try await captureRootWorkflow(requalify: true, waitForDraftSlot: true) { operations in
                let saved = try await operations.abortAppCapturePreparation(expected)
                return saved
            }
        }
    }

    func materializeAppCaptureSource(_ input: SharedMediaCaptureDraftSourceInput, bytes: Data) async throws -> SharedMediaCaptureArtifactLedger.Snapshot {
        try await withCapturePersistence(scanID: input.scanID) { [self] in
            try await captureRootWorkflow(waitForDraftSlot: true) { try await $0.materializeAppCaptureSource(input, bytes: bytes) }
        }
    }
    func discardAppCaptureSource(_ input: SharedMediaCaptureDraftSourceInput) async throws {
        try await withCapturePersistence(scanID: input.scanID) { [self] in
            try await captureRootWorkflow(requalify: true, waitForDraftSlot: true) { operations in
                try await operations.discardAppCaptureSource(input)

            }
        }
    }
    func readAppCaptureSource(_ expected: SharedMediaCaptureDraftSourceInput) async throws -> Data {
        try await captureRootWorkflow(waitForDraftSlot: true) { try await $0.readAppCaptureSource(expected) }
    }
    /// Decorative reads yield to capture and skip while a request is active.
    /// Requalifying restores the phase that dispatch and settlement require,
    /// so a request that began while this waited must not make the body throw.
    func readAppCapturePreviews(_ inputs: [SharedMediaCaptureDraftSourceInput], maxDimension: CGFloat) async throws -> [UUID: ImageDownsampler.SendableImage] {
        guard !captureNetwork.isActive else { throw SharedMediaStorageFailure.busy }
        let images: [UUID: ImageDownsampler.SendableImage]? = try await captureRootWorkflow(requalify: true, background: true) { [self] operations in
            guard !captureNetwork.isActive else { return nil }
            return try await operations.readAppCapturePreviews(inputs, maxDimension: maxDimension)
        }
        guard let images else { throw SharedMediaStorageFailure.busy }
        return images
    }
    func captureDraftSourcePage(after cursor: String? = nil) async throws -> SharedMediaCaptureDraftSourceRecovery.Page {
        try await captureRootWorkflow { try await $0.captureDraftSourcePage(after: cursor) }
    }

    private func withCapturePersistence<T: Sendable>(scanID: UUID, _ body: @MainActor () async throws -> T) async throws -> T {
        let key = scanID.uuidString.lowercased()
        await ScanInferencePersistenceCoordinator.shared.acquire(scanId: key)
        do {
            try Task.checkCancellation()
            let writer = SharedMediaCaptureStageRevision.LocalWriter(scanID: scanID, network: captureNetwork)
            let value = try await SharedMediaCaptureStageRevision.$localWriter.withValue(writer) { try await body() }
            await ScanInferencePersistenceCoordinator.shared.release(scanId: key)
            return value
        } catch {
            await ScanInferencePersistenceCoordinator.shared.release(scanId: key)
            throw error
        }
    }

}

/// Foreground draft operations take the next slot after the current borrower.
/// Waiting never holds an account lease and never interrupts an admitted writer.
@MainActor
final class SharedMediaCaptureDraftAdmission {
    enum RequiredRoot {
        case draft, settlement

        @MainActor
        func validate(_ storage: SharedMediaNativeStorageRepository, grant: SharedMediaNativeAppDispatchGrant) async throws {
            switch try await storage.resumeAppCaptureRoot(grant: grant) {
            case .captureDispatch, .capturePending: return
            case .dispatch where self == .draft: return
            default: throw SharedMediaStorageFailure.closed
            }
        }
    }

    private var queue: [UUID] = []
    private var backgroundQueue: [(id: UUID, heldScanID: UUID?)] = []
    private var admitted: UUID?
    @TaskLocal static var restoringRequest = false
    private(set) var retainingMedia: Set<UUID> = []
    private var waiting: [UUID: CheckedContinuation<Void, Never>] = [:]

    func permits(_ ticket: UUID?) -> Bool {
        if let admitted { return admitted == ticket }
        if let foreground = queue.first { return foreground == ticket }
        if retainingMedia.isEmpty { return backgroundQueue.first?.id == ticket }
        guard let ticket else { return false }
        // A scan permit already held by a restore must be released before a
        // stale editor for that same scan can finish its own retention.
        return backgroundQueue.first { $0.heldScanID.map(retainingMedia.contains) == true }?.id == ticket
    }

    func whileRetainingCapture<T>(scanID: UUID, network: SharedMediaCaptureNetworkWork, _ body: () async throws -> T) async throws -> T {
        guard network.activeScanID != scanID else { throw SharedMediaStorageFailure.stale }
        guard retainingMedia.insert(scanID).inserted else { throw SharedMediaStorageFailure.busy }
        signalAvailability()
        defer { retainingMedia.remove(scanID); signalAvailability() }
        return try await body()
    }

    func waitUntilAvailable(background: Bool = false, isBusy: () -> Bool, isCurrent: () -> Bool) async throws -> UUID {
        let ticket = UUID()
        if background {
            backgroundQueue.append((ticket, SharedMediaCaptureStageRevision.localWriter?.scanID))
        } else {
            queue.append(ticket)
        }
        do {
            while true {
                try Task.checkCancellation()
                guard isCurrent() else { throw SharedMediaStorageFailure.closed }
                if permits(ticket), !isBusy() {
                    admitted = ticket
                    return ticket
                }
                await withTaskCancellationHandler {
                    await withCheckedContinuation { continuation in
                        if Task.isCancelled { continuation.resume() } else { waiting[ticket] = continuation }
                    }
                } onCancel: {
                    Task { @MainActor in self.release(ticket) }
                }
            }
        } catch {
            release(ticket)
            throw error
        }
    }

    func release(_ ticket: UUID) {
        if admitted == ticket { admitted = nil }
        queue.removeAll { $0 == ticket }
        backgroundQueue.removeAll { $0.id == ticket }
        waiting.removeValue(forKey: ticket)?.resume()
        signalAvailability()
    }

    func signalAvailability() {
        let continuations = waiting.values
        waiting.removeAll()
        for continuation in continuations { continuation.resume() }
    }
}

/// Another capture's queued work can borrow the root between a successful
/// qualification and its caller resuming. That borrow is not a held partial
/// preparation, so the caller may still join the queue; every operation repeats
/// its own audit before it writes. A failed or held qualification clears this.
@MainActor
final class SharedMediaCaptureDraftProof {
    private(set) var isCurrent = false

    func observe(_ phase: SharedMediaNativeOriginalPhase) {
        switch phase {
        case .ready, .captureReady, .capturePending: isCurrent = true
        case .captureRootRecovery: break
        default: isCurrent = false
        }
    }

    func clear() { isCurrent = false }
}

extension SharedMediaStorageFailure {
    /// Another operation holds the root, or a concurrent save moved its header.
    static func isContention(_ error: any Error) -> Bool {
        switch error {
        case SharedMediaStorageFailure.busy, SharedMediaStorageFailure.stale, PhotoPreparationFailure.busy: true
        default: false
        }
    }
}
