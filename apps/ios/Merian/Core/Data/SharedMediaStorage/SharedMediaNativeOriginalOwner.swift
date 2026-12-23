import Foundation
import SwiftData
/// Registered acquisition/release settlement owner; production wiring stays disabled.
@MainActor
final class SharedMediaNativeOriginalOwner {
    private var openKind: SharedMediaNativeOriginalOpenKind
    private var scopedIdentity: SharedMediaNativeScopeIdentity?
    private var appProfile: SharedMediaNativeAppProfile?, appParent: URL?
    private let account: PhotoOriginalPreparationOwner.AccountAccess, drain: SharedMediaNativeOriginalDrain
    private var registration: SharedMediaNativeOriginalDrain.Registration?
    private var phase = SharedMediaNativeOriginalPhase.unopened { didSet { draftProof.observe(phase) } }
    private let writerEpoch = UUID()
    private(set) lazy var recoveryPresentationLive = SharedMediaNativeRecoveryPresentationRegistry(writerEpoch: writerEpoch)
    private var pendingSettlement: SharedMediaNativeOriginalPendingSettlement?
    private let releaseStageSettlement = SharedMediaNativeReleaseStageSettlement()
    private var writerActive = false
    private var activeDispatchID: UUID?
    #if DEBUG
    fileprivate let debug = SharedMediaNativeDebugHooks()
    /// Read-only fault-test observation. No capability or mutation grant escapes.
    var heldOriginalAdmissionClosedForTesting: Bool { phase == .suspended }
    var shutdownFailureForTesting: (any Error)? { debug.shutdownFailure }
    var settlementTraceForTesting: [String] { debug.settlementTrace }
    var observedHeldOriginalAbsenceForTesting: Bool {
        releaseStageSettlement.pendingOriginalDisposal?.permit.hasObservedAbsence ?? false
    }
    #endif
    private var storage: SharedMediaNativeStorageRepository?
    private var cancelActive: (() -> Void)?, awaitActive: (() async -> Void)?
    private let draftAdmission = SharedMediaCaptureDraftAdmission()
    let captureNetwork = SharedMediaCaptureNetworkWork(), draftProof = SharedMediaCaptureDraftProof()
    private func capturePhaseIs(_ eligible: SharedMediaNativeOriginalPhase...) -> Bool {
        guard openKind == .appDispatch, let registration else { return false }
        return eligible.contains(phase) && drain.isCurrent(registration)
    }
    var isReadyForAppDispatch: Bool { capturePhaseIs(.ready) }
    var isReadyForCaptureDispatch: Bool { capturePhaseIs(.captureReady) }
    /// Receipt-specific settlement can coexist with a different saved draft.
    var isReadyForCaptureSettlement: Bool { capturePhaseIs(.captureReady, .capturePending) }
    var requiresCaptureRecovery: Bool { capturePhaseIs(.captureRootRecovery) }
    var isReadyForCaptureDraft: Bool { capturePhaseIs(.ready, .captureReady, .capturePending) }

    func whileRetainingCapture<T>(scanID: UUID, _ body: () async throws -> T) async throws -> T {
        try await draftAdmission.whileRetainingCapture(scanID: scanID, network: captureNetwork, body)
    }
    func withCaptureNetwork<T: Sendable>(scanID: UUID, _ body: @escaping @MainActor (@escaping SharedMediaCaptureNetworkWork.Validation) async throws -> T) async throws -> T {
        guard !draftAdmission.retainingMedia.contains(scanID) else { throw SharedMediaStorageFailure.busy }
        return try await captureNetwork.run(scanID: scanID, account: account, validateLease: check, body)
    }
    private init(account: PhotoOriginalPreparationOwner.AccountAccess, drain: SharedMediaNativeOriginalDrain,
                 openKind: SharedMediaNativeOriginalOpenKind = .qualification) throws {
        self.account = account; self.drain = drain; self.openKind = openKind
        registration = try drain.register(account: account) { [weak self] in
            guard let self else { return true }; return await self.invalidateAndAwaitForAccountTransition()
        }
    }
    /// The inactive app entry consumes one discovered profile. Fresh bootstrap
    /// and existing dispatch share this registration and never reopen storage.
    static func app(account: PhotoOriginalPreparationOwner.AccountAccess, drain: SharedMediaNativeOriginalDrain,
                    discovery: SharedMediaNativeBootstrapDiscovery) throws -> SharedMediaNativeOriginalOwner {
        try .init(account: account, drain: drain,
            openKind: discovery.existingProfile == nil ? .appInitialization : .appDispatch)
    }
    func openApp(container: ModelContainer, discovery: SharedMediaNativeBootstrapDiscovery) async throws -> SharedMediaNativeAppOpenResult {
        guard openKind == (discovery.existingProfile == nil ? .appInitialization : .appDispatch) else { throw SharedMediaStorageFailure.closed }
        return try await openAppProfile(container: container, parent: discovery.parent,
            inventoryID: discovery.inventoryID, discovery: discovery, initializationOnly: false)
    }
    /// All entry points retain the same grant minting and one discovery transfer.
    private func openAppProfile(container: ModelContainer, parent: URL, inventoryID: UUID,
                                discovery: SharedMediaNativeBootstrapDiscovery?, initializationOnly: Bool) async throws -> SharedMediaNativeAppOpenResult {
        defer { discovery?.invalidate() }
        guard phase == .unopened, openKind == .appInitialization || openKind == .appDispatch,
              let registration, drain.isCurrent(registration, container: container, discovery: discovery) else { throw SharedMediaStorageFailure.closed }
        phase = .opening
        do {
            return try await performOperation { [self] lease, identity in
                let initialization = openKind == .appInitialization ? SharedMediaNativeAppGrant(owner: self,
                    identity: identity, lease: lease, ownerID: account.ownerID, writerEpoch: writerEpoch) : nil
                #if DEBUG
                debug.inspectionTrace?.enter(.identity)
                #endif
                let result = try await SharedMediaNativeAppOpeningOperations.open(container: container, parent: parent,
                    inventoryID: inventoryID, ownerID: account.ownerID, discovery: discovery,
                    initialization: initialization, initializationOnly: initializationOnly, retain: { storage = $0 }, dispatch: { profile in
                        appProfile = profile; appParent = parent; openKind = .appDispatch
                        return SharedMediaNativeAppDispatchGrant(owner: self, identity: identity, lease: lease,
                            profile: profile, parent: parent, writerEpoch: writerEpoch)
                    })
                try check(lease)
                if case .captureRootRecovery = result { phase = .captureRootRecovery } else { phase = .ready }
                return result
            }
        } catch {
            if phase != .suspended { phase = .failed }
            // Inactive AppDI retains failed opening fences through joined shutdown.
            throw error
        }
    }
    #if DEBUG
    func configureAppOpeningForTesting(pause: (@Sendable () async -> Void)? = nil, trace: SharedMediaNativeDebugHooks.InspectionTrace? = nil,
                                       fault: ((SharedMediaNativeBootstrapBoundary) throws -> Void)? = nil) throws {
        guard phase == .unopened else { throw SharedMediaStorageFailure.closed }
        debug.scopedPagePause = pause; debug.bootstrapFault = fault; debug.inspectionTrace = trace
    }
    func configureCaptureRootRecoveryForTesting(fault: ((SharedMediaCaptureRootBoundary) throws -> Void)?) throws {
        guard TestExecutionCoordinator.isRunningTests, cancelActive == nil else { throw SharedMediaStorageFailure.closed }
        debug.captureRootFault = fault
    }
    func configureCaptureDraftJournalForTesting(_ fault: ((SharedMediaCaptureDraftJournalBoundary) throws -> Void)?) throws {
        guard TestExecutionCoordinator.isRunningTests, cancelActive == nil else { throw SharedMediaStorageFailure.closed }
        debug.captureDraftJournalFault = fault
    }
    func configureCaptureSourceDiscardForTesting(_ fault: ((SharedMediaCaptureSourceDiscardBoundary) throws -> Void)?) throws {
        guard TestExecutionCoordinator.isRunningTests, cancelActive == nil else { throw SharedMediaStorageFailure.closed }
        debug.captureSourceDiscardFault = fault
    }
    func configureCaptureAcceptedReleaseForTesting(_ fault: ((SharedMediaCaptureReleaseBoundary) throws -> Void)?) throws {
        guard TestExecutionCoordinator.isRunningTests, cancelActive == nil else { throw SharedMediaStorageFailure.closed }
        debug.captureAcceptedReleaseFault = fault
    }

    func configureCaptureArtifactWritingForTesting(fault: ((SharedMediaCaptureArtifactWriteBoundary) throws -> Void)? = nil,
                                                   pause: (@Sendable (Int) async -> Void)? = nil) throws {
        guard TestExecutionCoordinator.isRunningTests, cancelActive == nil else { throw SharedMediaStorageFailure.closed }
        debug.captureArtifactWriteFault = fault
        debug.captureArtifactWritePause = pause
    }
    func configureCaptureByteAuditForTesting(_ observed: (() throws -> Void)?) throws {
        guard TestExecutionCoordinator.isRunningTests, cancelActive == nil else { throw SharedMediaStorageFailure.closed }
        debug.captureByteAudit = observed
    }
    func configureCaptureSubmissionWritingForTesting(fault: ((SharedMediaCaptureReservationBoundary) throws -> Void)? = nil,
                                                     availableBytes: Int64? = nil) throws {
        guard TestExecutionCoordinator.isRunningTests, cancelActive == nil else { throw SharedMediaStorageFailure.closed }
        debug.captureSubmissionWriteFault = fault; debug.captureSubmissionAvailableBytes = availableBytes
    }
    func captureResponseReceivedForTesting() throws { try debug.captureExecutionResponseReceived?() }
    func configureCaptureExecutionForTesting(afterResponse: @escaping () throws -> Void) throws {
        guard TestExecutionCoordinator.isRunningTests, cancelActive == nil else { throw SharedMediaStorageFailure.closed }
        debug.captureExecutionResponseReceived = afterResponse
    }
    static func debugOwner(account: PhotoOriginalPreparationOwner.AccountAccess, drain: SharedMediaNativeOriginalDrain,
                           kind: SharedMediaNativeOriginalOpenKind) throws -> SharedMediaNativeOriginalOwner {
        try .init(account: account, drain: drain, openKind: kind)
    }
    func debugOpen(container: ModelContainer, request: SharedMediaNativeDebugOpenRequest) async throws -> SharedMediaNativeAppOpenResult {
        guard openKind == request.kind, phase == .unopened, let registration,
              drain.isCurrent(registration, container: container, discovery: request.discovery) else {
            request.discovery?.invalidate(); throw SharedMediaStorageFailure.closed
        }
        do {
            switch request {
            case .initialization(let parent, let inventoryID, let fault, let bytes, let discovery):
                debug.bootstrapFault = fault; debug.bootstrapAvailableBytes = bytes
                return try await openAppProfile(container: container, parent: parent, inventoryID: inventoryID,
                    discovery: discovery, initializationOnly: true)
            case .existing(let parent, let inventoryID, let pause, let trace, let discovery):
                debug.scopedPagePause = pause; debug.inspectionTrace = trace
                defer { trace?.finish(); if debug.inspectionTrace === trace { debug.inspectionTrace = nil } }
                return try await openAppProfile(container: container, parent: parent, inventoryID: inventoryID,
                    discovery: discovery, initializationOnly: false)
            case .qualification(let authority, let photo, let inbox, let inventoryID, let pause):
                phase = .opening
                return try await perform { [self] grant in
                    let candidate = try SharedMediaNativeStorageRepository.originalAdmission(container: container,
                        authorityRoot: authority, photoRoot: photo, inboxRoot: inbox, inventoryID: inventoryID, grant: grant, pause: pause)
                    storage = candidate
                    let result = try await candidate.inspectOriginals(grant: grant)
                    try grant.validate(); phase = .ready; return .qualification(result)
                }
            case .scoped(let authority, let photo, let inbox, let inventoryID, let pause):
                phase = .opening; debug.scopedPagePause = pause
                return try await performOperation { [self] lease, identity in
                    let scope = try SharedMediaNativeScopedEligibility.identity(container: container, inventoryID: inventoryID,
                        ownerID: account.ownerID, authority: authority, photo: photo, inbox: inbox)
                    scopedIdentity = scope
                    let grant = SharedMediaNativeScopedReadGrant(owner: self, identity: identity, lease: lease,
                        scope: scope, writerEpoch: writerEpoch)
                    let candidate = try SharedMediaNativeStorageRepository.scopedInspection(container: container,
                        authorityRoot: authority, photoRoot: photo, inboxRoot: inbox, grant: grant)
                    storage = candidate
                    let result = try await candidate.inspectScoped(grant: grant)
                    try grant.validate(); phase = .ready; return .dispatch(result)
                }
            }
        } catch {
            if phase != .suspended { phase = .failed }
            storage = nil; scopedIdentity = nil; appProfile = nil; appParent = nil; throw error
        }
    }
    #endif
    func inspectScoped() async throws -> SharedMediaNativeScopedSnapshot {
        guard openKind == .scopedInspection, phase == .ready, let scope = scopedIdentity else { throw SharedMediaStorageFailure.closed }
        return try await performOperation { [self] lease, identity in
            guard let storage else { throw SharedMediaStorageFailure.closed }
            let grant = SharedMediaNativeScopedReadGrant(owner: self, identity: identity, lease: lease,
                scope: scope, writerEpoch: writerEpoch)
            return try await storage.inspectScoped(grant: grant)
        }
    }

    /// Resume or create only the additive root under a fresh registered operation.
    /// No artifact upload, queue admission or cleanup capability escapes.
    func recoverAppCaptureRoot() async throws -> SharedMediaNativeScopedSnapshot {
        try await withCaptureRootDispatch { [self] storage, grant in
            try storage.recoverAppCaptureRoot(grant: grant)
            let snapshot = try await storage.inspectApp(grant: grant)
            try grant.validate()
            phase = .ready
            return snapshot
        }
    }

    /// Publishes only the role proven by fresh whole-store qualification.
    /// Capture readiness never authorizes ordinary or native-photo mutations.
    func resumeAppCaptureRoot(waitForDraftSlot: Bool = false) async throws {
        try await withCaptureRootDispatch(waitForDraftSlot: waitForDraftSlot) { [self] storage, grant in
            let result = try await SharedMediaOpeningDiagnostics.observeAsync(.captureRootResume) { try await storage.resumeAppCaptureRoot(grant: grant) }
            try grant.validate()
            try publishCaptureQualification(result)
        }
    }

    func inspectApp() async throws -> SharedMediaNativeScopedSnapshot {
        try await withAppDispatch(settled: false) { storage, grant in try await storage.inspectApp(grant: grant) }
    }
    func inspectAppCaptureArtifacts() async throws -> SharedMediaNativeScopedSnapshot {
        try await withCaptureRootDispatch { try await $0.inspectAppCaptureArtifacts(grant: $1) }
    }

    /// Supplies only fixed Capture endpoints; neither repository nor grant
    /// crosses this boundary. Requalification occurs after the file borrow ends.
    func captureRootWorkflow<T: Sendable>(
        requalify: Bool = false, waitForDraftSlot: Bool = false, background: Bool = false, admission: SharedMediaCaptureDraftAdmission.RequiredRoot? = nil,
        _ body: @escaping @MainActor (SharedMediaNativeAppCaptureOperations) async throws -> T
    ) async throws -> T {
        try await withCaptureRootDispatch(waitForDraftSlot: waitForDraftSlot, background: background) { [self] storage, grant in
            try await admission?.validate(storage, grant: grant)
            let result = try await storage.appCaptureWorkflow(grant: grant, body: body)
            if requalify { try publishCaptureQualification(await storage.resumeAppCaptureRoot(grant: grant)) }
            try grant.validate()
            return result
        }
    }

    func captureSettlementWorkflow<T: Sendable>(
        _ body: @escaping @MainActor (SharedMediaNativeAppCaptureOperations) async throws -> T
    ) async throws -> T {
        try await withCaptureSettlement { storage, grant in
            try await storage.appCaptureWorkflow(grant: grant, body: body)
        }
    }

    private func publishCaptureQualification(_ result: SharedMediaNativeAppOpenResult) throws {
        switch result {
        case .dispatch: phase = .ready
        case .captureDispatch: phase = .captureReady
        case .capturePending: phase = .capturePending
        default: throw SharedMediaStorageFailure.closed
        }
    }
    private func withCaptureSettlement<T: Sendable>(
        _ body: @escaping @MainActor (SharedMediaNativeStorageRepository, SharedMediaNativeAppDispatchGrant) async throws -> T
    ) async throws -> T {
        guard isReadyForCaptureSettlement,
              pendingSettlement == nil, !releaseStageSettlement.hasPending,
              cancelActive == nil else { throw SharedMediaStorageFailure.closed }
        return try await performCaptureDispatch(body)
    }
    private func withCaptureRootDispatch<T: Sendable>(
        waitForDraftSlot: Bool = false, background: Bool = false,
        _ body: @escaping @MainActor (SharedMediaNativeStorageRepository, SharedMediaNativeAppDispatchGrant) async throws -> T
    ) async throws -> T {
        let ticket = waitForDraftSlot || background ? try await draftAdmission.waitUntilAvailable(
            background: background || SharedMediaCaptureDraftAdmission.restoringRequest, isBusy: { cancelActive != nil }, isCurrent: { phase != .suspended }) : nil
        defer { if let ticket { draftAdmission.release(ticket) } }
        guard openKind == .appDispatch, phase == .ready || phase == .captureRootRecovery || phase == .captureReady || phase == .capturePending,
              pendingSettlement == nil, !releaseStageSettlement.hasPending else { throw SharedMediaOpeningDiagnostics.captureRootClosed(activeOperation: false) }
        guard cancelActive == nil, !captureNetwork.isActive || ticket != nil, draftAdmission.permits(ticket) else { throw SharedMediaOpeningDiagnostics.captureRootClosed(activeOperation: true) }
        phase = .captureRootRecovery
        return try await performCaptureDispatch(ticket: ticket, body)
    }
    private func performCaptureDispatch<T: Sendable>(
        ticket: UUID? = nil, _ body: @escaping @MainActor (SharedMediaNativeStorageRepository, SharedMediaNativeAppDispatchGrant) async throws -> T
    ) async throws -> T {
        try await performOperation(draftTicket: ticket) { [self] lease, identity in
            guard let storage, let appProfile, let appParent else { throw SharedMediaStorageFailure.closed }
            let grant = SharedMediaNativeAppDispatchGrant(owner: self, identity: identity, lease: lease,
                profile: appProfile, parent: appParent, writerEpoch: writerEpoch)
            let result = try await body(storage, grant)
            try grant.validate()
            return result
        }
    }
    func appMetadataWorkflow<T: Sendable>(_ body: @escaping @MainActor (SharedMediaNativeAppMetadataOperations) throws -> T) async throws -> T {
        try await appOperation(settled: false, open: { try await $0.appMetadata(grant: $1) }, body: body)
    }
    func appPreparationWorkflow<T: Sendable>(_ body: @escaping @MainActor (SharedMediaNativeAppPreparationOperations) async throws -> T) async throws -> T {
        try await appOperation(open: { try await $0.appPreparation(grant: $1) }, body: body)
    }
    func appOriginalLifecycle<T: Sendable>(_ body: @escaping @MainActor (SharedMediaNativeAppOriginalOperations) async throws -> T) async throws -> T {
        try await appOperation(open: { try await $0.appOriginal(grant: $1) }, body: body)
    }
    /// Local funding is already claimed. Queue rows and all original holds
    /// commit together; this acknowledgement grants no network dispatch.
    func acceptAppOrdinary(_ admission: SharedMediaOrdinaryQueueAdmission,
                           holds: SharedMediaOrdinaryHoldCohort) async throws -> SharedMediaOrdinarySubmissionAcceptance {
        let scanID = admission.submission.scanID.uuidString.lowercased()
        await ScanInferencePersistenceCoordinator.shared.acquire(scanId: scanID)
        do {
            let result = try await appOperation(open: { try await $0.appOrdinaryAcceptance(grant: $1) },
                body: { try await $0.accept(admission, holds: holds) })
            await ScanInferencePersistenceCoordinator.shared.release(scanId: scanID)
            return result
        } catch {
            await ScanInferencePersistenceCoordinator.shared.release(scanId: scanID)
            throw error
        }
    }
    func appPendingWorkflow<T: Sendable>(_ body: @escaping @MainActor (SharedMediaNativeAppPendingOperations) async throws -> T) async throws -> T {
        try await appOperation(open: { try await $0.appPending(grant: $1) }, body: body)
    }
    private func appOperation<Operation, T: Sendable>(settled: Bool = true,
                                                      open: @escaping @MainActor (SharedMediaNativeStorageRepository, SharedMediaNativeAppDispatchGrant) async throws -> Operation,
                                                      body: @escaping @MainActor (Operation) async throws -> T) async throws -> T {
        try await withAppDispatch(settled: settled) { storage, grant in
            let operation = try await open(storage, grant)
            try grant.validate(); return try await body(operation)
        }
    }
    func appReceivingQuery<Value: Sendable>(_ query: SharedMediaNativeReceivingQuery.Read<Value>) async throws -> Value {
        try await appOperation(open: { try await $0.appReceivingRead(grant: $1, query: query) }, body: { $0 })
    }
    func checkAppReceivedStatus(_ candidate: SharedMediaNativeReceivedCandidate,
                                send: @escaping NativeReceivedStatusTransport.Send) async throws -> Bool {
        try await withAppDispatch { try await self.checkAppReceivedStatus(candidate, storage: $0, grant: $1, send: send) }
    }
    func appReceivingWorkflow<T: Sendable>(lock: SharedMediaNativeReceivingLockGrant, _ body: @escaping @MainActor (SharedMediaNativeAppReceivingOperations) async throws -> T) async throws -> T {
        try lock.validate()
        return try await appOperation(open: { try lock.validate(); return try await $0.appReceiving(grant: $1, lock: lock, releaseStage: self.releaseStageSettlement) },
            body: { try lock.validate(); return try await body($0) })
    }
    func executeAppRecovery(_ action: SharedMediaNativeRecoveryAction) async throws -> SharedMediaNativeRecoveryAction.Result {
        try action.claim(self)
        if !action.needsCandidateRead { return try await executeLockedAppRecovery(action) }
        return try await withAppDispatch { try await self.executeAppRecovery(action, storage: $0, grant: $1) }
    }
    func performLockedAppRecovery(_ action: SharedMediaNativeRecoveryAction, lock: SharedMediaNativeReceivingLockGrant,
                                  prepared: SharedMediaNativeReceivingIntent.Prepared) async throws -> SharedMediaNativeRecoveryAction.Result {
        try await withAppDispatch { storage, grant in
            try action.validateTarget(prepared, storage: storage, grant: grant)
            return try await action.perform(storage.appRecoveryPresentation(grant: grant, lock: lock), prepared: prepared)
        }
    }
    func stageAppReceivingWithAdmission(metadata: SharedMediaNativeAppMetadataRequest, pairIDs: [UUID],
                                        cohortFormat: SharedMediaNativeFrozenCohort.Format = .cohort,
                                        authorize: @escaping @MainActor (UUID) async throws -> IdentificationDispatchAuthorization) async throws -> SharedMediaNativeReceivingIntent.Prepared {
        try await withAppDispatch { try await self.stageAppReceivingWithAdmission(metadata: metadata, pairIDs: pairIDs, cohortFormat: cohortFormat, authorize: authorize, storage: $0, grant: $1, releaseStage: self.releaseStageSettlement) }
    }
    /// One retained account operation also bounds overlapping status attempts.
    func allocateAppPhoto(_ prepared: SharedMediaNativeReceivingIntent.Prepared, reserveRoleMapping: Bool = false,
                          authorizeCreate: @escaping SharedMediaNativePhotoAllocationAccess.Authorize,
                          onBoundCreateSave: @escaping @MainActor () -> Void = {},
                          transport: NativePhotoAllocationTransportAccess) async throws -> SharedMediaNativePhotoAllocation {
        try await withAppDispatch { try await self.allocateAppPhoto(prepared, storage: $0, grant: $1, releaseStage: self.releaseStageSettlement, reserveRoleMapping: reserveRoleMapping, authorizeCreate: authorizeCreate, onBoundCreateSave: onBoundCreateSave, transport: transport) }
    }
    func enrichAppPhotoAllocation(_ prepared: SharedMediaNativeReceivingIntent.Prepared,
                                  send: @escaping SharedMediaNativePhotoEnrichmentAccess.Send) async throws -> SharedMediaNativePhotoAllocation {
        try await withAppDispatch { try await self.enrichAppPhotoAllocation(prepared, storage: $0, grant: $1, send: send) }
    }
    func appPhotoAllocationWorkflow<T: Sendable>(lock: SharedMediaNativeReceivingLockGrant,
                                                 _ body: @escaping @MainActor (@escaping @MainActor () async throws -> NativeAppPhotoAllocationOperations) async throws -> T) async throws -> T {
        try await withAppDispatch { storage, grant in
            try await body { try await storage.appPhotoAllocation(grant: grant, lock: lock) }
        }
    }
    /// An outer audit or lock failure must also spend an existing continuation.
    func abandonAppReleaseContinuation(_ progress: SharedMediaNativeReceivingReleaseValues.Progress) {
        releaseStageSettlement.abandonContinuation(progress)
    }
    func appReleaseStageWorkflow<T: Sendable>(lock: SharedMediaNativeReceivingLockGrant,
                                              _ body: @escaping @MainActor (SharedMediaNativeAppReleaseStageOperations) async throws -> T) async throws -> T {
        try lock.validate()
        guard pendingSettlement == nil else { throw SharedMediaStorageFailure.closed }
        return try await withAppDispatch(settled: false, releaseStage: true) { storage, grant in
            try await body(storage.appReleaseStage(grant: grant, lock: lock, settlement: self.releaseStageSettlement))
        }
    }
    private func withAppDispatch<T: Sendable>(settled: Bool = true, releaseStage: Bool = false,
                                              _ body: @escaping @MainActor (SharedMediaNativeStorageRepository, SharedMediaNativeAppDispatchGrant) async throws -> T) async throws -> T {
        guard openKind == .appDispatch, phase == .ready, !settled || pendingSettlement == nil, releaseStage || !releaseStageSettlement.hasPending else { throw SharedMediaStorageFailure.closed }
        return try await performOperation { [self] lease, identity in
            guard let storage, let appProfile, let appParent else { throw SharedMediaStorageFailure.closed }
            let grant = SharedMediaNativeAppDispatchGrant(owner: self, identity: identity, lease: lease,
                profile: appProfile, parent: appParent, writerEpoch: writerEpoch)
            return try await body(storage, grant)
        }
    }
    func prepareAppOriginal(packageID: UUID, draftGeneration: UUID, ordinal: Int64,
                            kind: SharedMediaAcquisitionIntent.Kind) async throws -> SharedMediaAcquisitionIntent {
        try await appAcquisition(request: nil) { try $0.request(packageID: packageID, draftGeneration: draftGeneration, ordinal: ordinal, kind: kind) }
    }
    func acquireAppOriginal(_ request: SharedMediaAcquisitionIntent,
                            load: @escaping @Sendable () async throws -> Data) async throws -> SharedMediaAcquisitionResult {
        try await appAcquisition(request: request) { [self] operation in
            if let saved = try operation.receipt(request) {
                if case .completed(_, let result) = saved { return result }
                throw PhotoPreparationFailure.cleanupPending
            }
            _ = try operation.settlement(request)
            var loaderStarted = false
            do {
                return try await operation.acquire(request, load: load,
                    writerState: { self.writerActive = $0 }, didStartLoader: { loaderStarted = true })
            } catch {
                pendingSettlement = .init(request: request, loaderStarted: loaderStarted, writerReturned: !writerActive, appTicket: try operation.settlement(request))
                if let result = try? await reconcileAppSettlement() { return result }
                throw error
            }
        }
    }
    private func appAcquisition<T: Sendable>(request: SharedMediaAcquisitionIntent?,
                                             _ body: @escaping @MainActor (SharedMediaNativeAppAcquisitionOperations) async throws -> T) async throws -> T {
        try await withAppDispatch { storage, grant in try await body(storage.appAcquisition(grant: grant, request: request)) }
    }
    private func reconcileAppSettlement() async throws -> SharedMediaAcquisitionResult? {
        guard let pending = pendingSettlement, let ticket = pending.appTicket, let storage else { return nil }
        let grant = SharedMediaNativeAppSettlementGrant(owner: self, identity: pending.id, ticket: ticket,
            loaderStarted: pending.loaderStarted, writerEpoch: writerEpoch)
        // A separate task permits bounded settlement after dispatch cancellation.
        // It stays awaited, retains all fences and can never invoke a writer.
        let result = try await Task { @MainActor in try storage.settleAppOriginal(grant) }.value
        pendingSettlement = nil; return result
    }
    fileprivate func validateAppSettlement(identity: UUID, ticket: SharedMediaNativeAppAcquisitionSettlement, loaderStarted: Bool, epoch: UUID) throws {
        guard openKind == .appDispatch, let pending = pendingSettlement, pending.id == identity,
              pending.appTicket?.request == ticket.request, pending.request == ticket.request,
              pending.loaderStarted == loaderStarted, pending.writerReturned, !writerActive,
              ticket.profile == appProfile, ticket.profile.ownerID == account.ownerID, epoch == writerEpoch,
              phase == .ready || phase == .suspended else { throw SharedMediaStorageFailure.closed }
    }

    func appInitializationSnapshot() async throws -> SharedMediaStorageSnapshot {
        guard openKind == .appInitialization, phase == .ready else { throw SharedMediaStorageFailure.closed }
        return try await performOperation { [self] lease, identity in
            guard let storage else { throw SharedMediaStorageFailure.closed }
            return try storage.appInitializationSnapshot(grant: .init(owner: self, identity: identity, lease: lease,
                ownerID: account.ownerID, writerEpoch: writerEpoch))
        }
    }

    func snapshot() async throws -> SharedMediaNativeOriginalSnapshot {
        guard phase == .ready else { throw SharedMediaStorageFailure.closed }
        return try await perform { [self] grant in
            guard let storage else { throw SharedMediaStorageFailure.closed }
            return try await storage.inspectOriginals(grant: grant)
        }
    }

    #if DEBUG
    func setAcquisitionFault(_ fault: ((SharedMediaNativeAcquisitionBoundary) throws -> Void)?) throws {
        guard phase == .ready || phase == .suspended, cancelActive == nil, storage != nil else { throw SharedMediaStorageFailure.closed }
        debug.acquisitionFault = fault
    }
    func setAcquisitionEntryPause(_ pause: (@Sendable (SharedMediaNativeOriginalIOEntry) async -> Void)?, transferReadFault: (@Sendable (Int64) throws -> Void)? = nil) async throws {
        guard phase == .ready, cancelActive == nil, let storage else { throw SharedMediaStorageFailure.closed }
        await storage.setAcquisitionEntryPause(pause, transferReadFault: transferReadFault)
    }
    func configureIdleDebugHooksForTesting(_ configuration: SharedMediaNativeDebugHooks.Configuration) throws {
        guard phase == .ready, cancelActive == nil, storage != nil else { throw SharedMediaStorageFailure.closed }
        debug.apply(configuration)
    }
    var inspectionAuditCount: Int { debug.inspectionAuditCount }
    var hasInspectionTraceForTesting: Bool { debug.inspectionTrace != nil }

    #endif

    func qualificationWorkflow<T: Sendable>(recovery: Bool = false,
                                            _ body: @escaping @MainActor (SharedMediaNativeQualificationOperations) async throws -> T) async throws -> T {
        guard phase == .ready, pendingSettlement == nil else { throw SharedMediaStorageFailure.closed }
        return try await perform { [self] grant in
            guard let storage else { throw SharedMediaStorageFailure.closed }
            let snapshot = try await storage.inspectOriginals(grant: grant)
            guard recovery || !snapshot.requiresRecovery else { throw PhotoPreparationFailure.cleanupPending }
            return try await body(storage.qualificationOperations(grant: grant))
        }
    }
    /// Exact saved acknowledgement precedes current physical availability checks.
    func freeze(_ request: SharedMediaNativeFreezeRequest) async throws -> SharedMediaNativeFreezeCommit {
        guard phase == .ready, pendingSettlement == nil else { throw SharedMediaStorageFailure.closed }
        return try await perform { [self] grant in
            guard let storage else { throw SharedMediaStorageFailure.closed }
            return try await storage.qualificationOperations(grant: grant).preparationOperations().freeze(request)
        }
    }

    func prepareOriginal(packageID: UUID, draftGeneration: UUID, ordinal: Int64,
                         kind: SharedMediaAcquisitionIntent.Kind) async throws -> SharedMediaAcquisitionIntent {
        try await qualificationWorkflow { [self] operations in
            try operations.originalReadback().request(packageID: packageID, draftGeneration: draftGeneration, ordinal: ordinal, kind: kind, epoch: writerEpoch)
        }
    }

    func acquireOriginal(_ request: SharedMediaAcquisitionIntent,
                         load: @escaping @Sendable () async throws -> Data) async throws -> SharedMediaAcquisitionResult {
        guard phase == .ready, pendingSettlement == nil else { throw SharedMediaStorageFailure.closed }
        return try await perform { [self] grant in
            guard let storage else { throw SharedMediaStorageFailure.closed }
            let snapshot = try await storage.inspectOriginals(grant: grant)
            let operations = try storage.qualificationOperations(grant: grant)
            if let existing = try operations.originalReceipt(request) {
                if case .completed(_, let result) = existing { return result }
                throw PhotoPreparationFailure.cleanupPending
            }
            guard !snapshot.requiresRecovery, request.writerEpoch == writerEpoch else { throw PhotoPreparationFailure.cleanupPending }
            try grant.validate()
            var loaderStarted = false
            do {
                return try await operations.acquireOriginal(request, load: load,
                    writerState: { self.writerActive = $0 }, didStartLoader: { loaderStarted = true })
            } catch {
                pendingSettlement = .init(request: request, loaderStarted: loaderStarted, writerReturned: !writerActive)
                if let result = try? reconcileSettlement() { return result }
                throw error
            }
        }
    }

    /// Called only after the actual loader/file operation has returned. This
    /// settlement path deliberately does not reuse a cancelled dispatch check.
    private func reconcileSettlement() throws -> SharedMediaAcquisitionResult? {
        guard let pending = pendingSettlement, let storage else { return nil }
        let grant = SharedMediaNativeSettlementGrant(owner: self, identity: pending.id,
            request: pending.request, loaderStarted: pending.loaderStarted, ownerID: account.ownerID, writerEpoch: writerEpoch)
        let result = try storage.settleOriginal(grant)
        pendingSettlement = nil
        return result
    }

    fileprivate func validateDispatch(identity: UUID, lease: AccountBoundWorkLease) throws {
        guard openKind == .qualification, pendingSettlement == nil, activeDispatchID == identity else { throw SharedMediaStorageFailure.closed }
        try check(lease)
    }
    fileprivate func validateScoped(identity: UUID, lease: AccountBoundWorkLease,
                                    scope: SharedMediaNativeScopeIdentity, epoch: UUID) throws {
        guard openKind == .scopedInspection, activeDispatchID == identity, pendingSettlement == nil,
              scopedIdentity == scope, scope.ownerID == account.ownerID, writerEpoch == epoch else { throw SharedMediaStorageFailure.closed }
        try check(lease)
    }
    fileprivate func validateApp(identity: UUID, lease: AccountBoundWorkLease, epoch: UUID) throws {
        guard openKind == .appInitialization, activeDispatchID == identity, writerEpoch == epoch,
              pendingSettlement == nil else { throw SharedMediaStorageFailure.closed }; try check(lease)
    }
    fileprivate func validateAppDispatch(identity: UUID, lease: AccountBoundWorkLease, profile: SharedMediaNativeAppProfile, parent: URL, epoch: UUID) throws {
        guard openKind == .appDispatch, activeDispatchID == identity, writerEpoch == epoch,
              appProfile == profile, appParent == parent, profile.ownerID == account.ownerID,
              pendingSettlement == nil else { throw SharedMediaStorageFailure.closed }; try check(lease)
    }
    fileprivate func validateSettlement(identity: UUID, request: SharedMediaAcquisitionIntent, loaderStarted: Bool) throws {
        guard openKind == .qualification, let pending = pendingSettlement, pending.id == identity, pending.request == request,
              pending.loaderStarted == loaderStarted, pending.writerReturned, !writerActive,
              phase == .ready || phase == .suspended else { throw SharedMediaStorageFailure.closed }
    }

    private func check(_ lease: AccountBoundWorkLease) throws {
        guard phase == .opening || phase == .ready || phase == .captureRootRecovery || phase == .captureReady || phase == .capturePending,
              let registration, drain.isCurrent(registration),
              lease.session.userID == account.ownerID, account.isCurrent(lease) else { throw PhotoPreparationFailure.accountChanged }
        try Task.checkCancellation()
    }

    private func perform<T: Sendable>(_ body: @escaping @MainActor (SharedMediaNativeDispatchGrant) async throws -> T) async throws -> T {
        guard openKind == .qualification else { throw SharedMediaStorageFailure.closed }
        return try await performOperation { [self] lease, identity in
            let grant = SharedMediaNativeDispatchGrant(owner: self, identity: identity, lease: lease, ownerID: account.ownerID, writerEpoch: writerEpoch)
            return try await body(grant)
        }
    }

    private func performOperation<T: Sendable>(draftTicket: UUID? = nil, _ body: @escaping @MainActor (AccountBoundWorkLease, UUID) async throws -> T) async throws -> T {
        guard cancelActive == nil, !captureNetwork.isActive || draftTicket != nil,
              draftAdmission.permits(draftTicket), let registration, drain.isCurrent(registration) else { throw PhotoPreparationFailure.busy }
        let lease = try account.begin()
        do { try check(lease) } catch { account.finish(lease); throw error }
        let identity = UUID()
        activeDispatchID = identity
        let task = Task { @MainActor in
            defer { activeDispatchID = nil; account.finish(lease); cancelActive = nil; awaitActive = nil; draftAdmission.signalAvailability() }
            let result = try await body(lease, identity)
            try check(lease)
            return result
        }
        cancelActive = { task.cancel() }
        awaitActive = { _ = await task.result }
        let result = try await withTaskCancellationHandler { try await task.value } onCancel: { task.cancel() }
        guard phase == .ready || phase == .captureRootRecovery || phase == .captureReady || phase == .capturePending,
              drain.isCurrent(registration) else { throw PhotoPreparationFailure.accountChanged }
        try Task.checkCancellation()
        return result
    }
    func invalidateAndAwaitForAccountTransition() async -> Bool {
        phase = .suspended; releaseStageSettlement.closeAdmission(); draftAdmission.signalAvailability()
        if let registration { drain.seal(registration) }
        captureNetwork.close()
        cancelActive?()
        await awaitActive?()
        await captureNetwork.waitForTermination()
        do {
            if pendingSettlement?.appTicket != nil { _ = try await reconcileAppSettlement() } else { _ = try reconcileSettlement() }
            try await releaseStageSettlement.reconcileAfterTermination()
        } catch {
            #if DEBUG
            debug.shutdownFailure = error
            #endif
            return false
        }
        guard pendingSettlement == nil, !releaseStageSettlement.hasPending, !recoveryPresentationLive.hasLiveIntervals else { return false }
        storage = nil; scopedIdentity = nil; appProfile = nil; appParent = nil
        return true
    }
}

/// Read-only identity capability, minted only by this same registered owner.
@MainActor
final class SharedMediaNativeScopedReadGrant {
    private weak var owner: SharedMediaNativeOriginalOwner?
    private let identity: UUID
    private let lease: AccountBoundWorkLease
    let scope: SharedMediaNativeScopeIdentity
    let writerEpoch: UUID
    #if DEBUG
    let debug: SharedMediaNativeDebugHooks
    #endif
    fileprivate init(owner: SharedMediaNativeOriginalOwner, identity: UUID, lease: AccountBoundWorkLease,
                     scope: SharedMediaNativeScopeIdentity, writerEpoch: UUID) {
        self.owner = owner; self.identity = identity; self.lease = lease; self.scope = scope; self.writerEpoch = writerEpoch
        #if DEBUG
        debug = owner.debug
        #endif
    }
    func validate() throws {
        guard let owner else { throw SharedMediaStorageFailure.closed }
        try owner.validateScoped(identity: identity, lease: lease, scope: scope, epoch: writerEpoch)
    }
}

/// Separate initialization-only capability; it cannot enter existing dispatch,
/// scoped-read or settlement APIs.
@MainActor
final class SharedMediaNativeAppGrant {
    private weak var owner: SharedMediaNativeOriginalOwner?
    private let identity: UUID, lease: AccountBoundWorkLease
    let ownerID: UUID, writerEpoch: UUID
    #if DEBUG
    let debug: SharedMediaNativeDebugHooks
    #endif
    fileprivate init(owner: SharedMediaNativeOriginalOwner, identity: UUID, lease: AccountBoundWorkLease,
                     ownerID: UUID, writerEpoch: UUID) {
        self.owner = owner; self.identity = identity; self.lease = lease; self.ownerID = ownerID; self.writerEpoch = writerEpoch
        #if DEBUG
        debug = owner.debug
        #endif
    }
    func validate() throws {
        guard let owner else { throw SharedMediaStorageFailure.closed }
        try owner.validateApp(identity: identity, lease: lease, epoch: writerEpoch)
    }
}

/// Existing V2 authority is separate from both initialization and V1 dispatch.
@MainActor
final class SharedMediaNativeAppDispatchGrant {
    private weak var owner: SharedMediaNativeOriginalOwner?
    private let identity: UUID, lease: AccountBoundWorkLease
    let profile: SharedMediaNativeAppProfile
    let parent: URL
    let writerEpoch: UUID
    #if DEBUG
    let debug: SharedMediaNativeDebugHooks
    #endif
    var ownerID: UUID { profile.ownerID }
    fileprivate init(owner: SharedMediaNativeOriginalOwner, identity: UUID, lease: AccountBoundWorkLease,
                     profile: SharedMediaNativeAppProfile, parent: URL, writerEpoch: UUID) {
        self.owner = owner; self.identity = identity; self.lease = lease
        self.profile = profile; self.parent = parent; self.writerEpoch = writerEpoch
        #if DEBUG
        debug = owner.debug
        #endif
    }
    func validate() throws {
        guard let owner else { throw SharedMediaStorageFailure.closed }
        try owner.validateAppDispatch(identity: identity, lease: lease, profile: profile, parent: parent, epoch: writerEpoch)
    }
}

/// These capabilities can only be minted by this file's registered owner.
/// They are separate types so settlement cannot be supplied to a dispatch API.
@MainActor
final class SharedMediaNativeDispatchGrant {
    private weak var owner: SharedMediaNativeOriginalOwner?
    private let identity: UUID
    private let lease: AccountBoundWorkLease
    let ownerID: UUID
    let writerEpoch: UUID
    let profile = "nativeQualificationV1"
    #if DEBUG
    let debug: SharedMediaNativeDebugHooks
    #endif
    fileprivate init(owner: SharedMediaNativeOriginalOwner, identity: UUID, lease: AccountBoundWorkLease, ownerID: UUID, writerEpoch: UUID) {
        self.owner = owner; self.identity = identity; self.lease = lease; self.ownerID = ownerID; self.writerEpoch = writerEpoch
        #if DEBUG
        debug = owner.debug
        #endif
    }
    func validate() throws {
        guard let owner else { throw SharedMediaStorageFailure.closed }
        try owner.validateDispatch(identity: identity, lease: lease)
    }
}

@MainActor
final class SharedMediaNativeSettlementGrant {
    private weak var owner: SharedMediaNativeOriginalOwner?
    private let identity: UUID
    let request: SharedMediaAcquisitionIntent
    let loaderStarted: Bool
    let ownerID: UUID
    let writerEpoch: UUID
    let profile = "nativeQualificationV1"
    fileprivate init(owner: SharedMediaNativeOriginalOwner, identity: UUID, request: SharedMediaAcquisitionIntent,
                     loaderStarted: Bool, ownerID: UUID, writerEpoch: UUID) {
        self.owner = owner; self.identity = identity; self.request = request; self.loaderStarted = loaderStarted
        self.ownerID = ownerID; self.writerEpoch = writerEpoch
    }
    func validate() throws {
        guard let owner else { throw SharedMediaStorageFailure.closed }
        try owner.validateSettlement(identity: identity, request: request, loaderStarted: loaderStarted)
    }
}

/// Terminated-writer settlement only; V1 grants and app dispatch cannot mint it.
@MainActor
final class SharedMediaNativeAppSettlementGrant {
    private weak var owner: SharedMediaNativeOriginalOwner?
    private let identity: UUID
    let ticket: SharedMediaNativeAppAcquisitionSettlement
    let loaderStarted: Bool
    let writerEpoch: UUID
    fileprivate init(owner: SharedMediaNativeOriginalOwner, identity: UUID, ticket: SharedMediaNativeAppAcquisitionSettlement,
                     loaderStarted: Bool, writerEpoch: UUID) {
        self.owner = owner; self.identity = identity; self.ticket = ticket
        self.loaderStarted = loaderStarted; self.writerEpoch = writerEpoch
    }
    func validate() throws {
        guard let owner else { throw SharedMediaStorageFailure.closed }
        try owner.validateAppSettlement(identity: identity, ticket: ticket, loaderStarted: loaderStarted, epoch: writerEpoch)
    }
}
