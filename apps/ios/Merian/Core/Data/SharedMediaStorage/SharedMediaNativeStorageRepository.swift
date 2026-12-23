import Foundation
import SwiftData
/// Fenced native repository; production composition remains disabled.
@MainActor
final class SharedMediaNativeStorageRepository {
    private var openKind: SharedMediaNativeRepositoryOpenKind, scopedIdentity: SharedMediaNativeScopeIdentity?
    private struct Roots { let authority: URL; let photo: URL; let inbox: URL }
    private var scopedRoots: Roots?
    private static let mode = "nativeQualificationV1"
    private static let phase = "readyNativeAccountingV1"
    private let container: ModelContainer, files: SharedMediaStorageFileOwner, photos: PhotoPreparationLockedFiles
    private let originals: Bool, expectedOwnerID: UUID?, originalWriterEpoch: UUID?
    private let originalIO: SharedMediaNativeOriginalIO, inbox: SharedMediaInboxFiles
    private let inventoryID: UUID, generation: UUID, storeIdentity: String, rootBinding: String
    private let binding: Data, nativeBinding: SharedMediaNativeBinding
    #if DEBUG
    private var debug: SharedMediaNativeDebugHooks?
    private func measuredInspection<T>(_ part: SharedMediaNativeInspectionComponent, _ body: () throws -> T) rethrows -> T { do { if let trace = debug?.inspectionTrace { return try trace.measure(part, body) }; return try body() } catch { SharedMediaOpeningDiagnostics.inspectionFailure(error, component: part); throw error } }
    #else
    private func measuredInspection<T>(_ part: SharedMediaNativeInspectionComponent, _ body: () throws -> T) rethrows -> T { do { return try body() } catch { SharedMediaOpeningDiagnostics.inspectionFailure(error, component: part); throw error } }
    #endif
    private let sources: [String: URL]
    #if DEBUG
    static func qualification(container: ModelContainer, authorityRoot: URL, photoRoot: URL,
                              inboxRoot: URL, inventoryID: UUID,
                              fault: ((SharedMediaNativeInitializationBoundary) throws -> Void)? = nil) throws -> SharedMediaNativeStorageRepository {
        try .init(container: container, authorityRoot: authorityRoot, photoRoot: photoRoot,
            inboxRoot: inboxRoot, inventoryID: inventoryID, fault: fault)
    }
    #endif
    private init(container: ModelContainer, authorityRoot: URL, photoRoot: URL, inboxRoot: URL,
                 inventoryID: UUID, fault: ((SharedMediaNativeInitializationBoundary) throws -> Void)?,
                 originals: Bool = false, expectedOwnerID: UUID? = nil, originalWriterEpoch: UUID? = nil, pause: (@Sendable () async -> Void)? = nil) throws {
        openKind = originals ? .qualificationOriginal : .qualificationEmpty
        scopedIdentity = nil; scopedRoots = nil
        guard container.configurations.count == 1, let configuration = container.configurations.first,
              !configuration.isStoredInMemoryOnly, SharedMediaOpeningDiagnostics.cleanContext(container.mainContext.hasChanges, failure: .invalid) else { throw SharedMediaStorageFailure.invalid }
        try SharedMediaNativeEligibility.requireTopology(storeURL: configuration.url, authorityRoot: authorityRoot, photoRoot: photoRoot, inboxRoot: inboxRoot)
        self.originalWriterEpoch = originalWriterEpoch
        self.container = container; self.inventoryID = inventoryID; self.originals = originals; self.expectedOwnerID = expectedOwnerID
        sources = [SharedMediaPhotoLedger.namespace: photoRoot, SharedMediaInboxFiles.namespace: inboxRoot]
        // The supplied container already exists. Fence before eligibility reads,
        // metadata/bindings and every subsequent operation, not before its creation.
        files = try SharedMediaStorageFileOwner(root: authorityRoot, storeURL: configuration.url, sources: sources)
        try files.requireEmpty()
        rootBinding = try SharedMediaStorageLookup.binding(authority: files.identity, sources: sources)
        storeIdentity = try SharedMediaNativeEligibility.storeIdentity(at: configuration.url)
        binding = try JSONEncoder().encode([Self.mode, inventoryID.uuidString, storeIdentity, rootBinding])
        let context = ModelContext(container); context.autosaveEnabled = false
        let existing = try originals
            ? SharedMediaNativeEligibility.originalState(context, inventoryID: inventoryID, storeIdentity: storeIdentity, rootBinding: rootBinding)
            : SharedMediaNativeEligibility.emptyState(context, inventoryID: inventoryID, storeIdentity: storeIdentity, rootBinding: rootBinding)
        if originals {
            guard let expectedOwnerID else { throw SharedMediaStorageFailure.invalid }
            try SharedMediaNativeEligibility.requireOriginalAccount(context, ownerID: expectedOwnerID)
        }
        let initializing = existing == nil
        generation = existing?.generation ?? UUID()
        if initializing { try SharedMediaNativeEligibility.requireEmptyBootstrapRoots([photoRoot, inboxRoot]) }
        let native = SharedMediaNativeBinding(bytes: binding, initializing: initializing, epoch: UUID())
        nativeBinding = SharedMediaNativeBinding(bytes: binding, initializing: false, epoch: native.epoch)
        photos = try PhotoPreparationLockedFiles(root: photoRoot, sharedBinding: .init(native: native))
        originalIO = SharedMediaNativeOriginalIO(files: photos, binding: nativeBinding, pause: pause)
        try fault?(.afterPhotoBinding)
        inbox = try SharedMediaInboxFiles(root: inboxRoot, binding: .init(native: native))
        try fault?(.afterInboxBinding)
        try files.bindStore(binding, initializing: initializing)
        try fault?(.afterAuthorityBinding)
        if initializing {
            context.insert(SharedMediaInventoryRecord(id: inventoryID, rootIdentity: rootBinding,
                storeIdentity: storeIdentity, generation: generation, revision: 0,
                modeRaw: Self.mode, phaseRaw: Self.phase, cursor: ""))
            context.insert(SharedMediaMembershipBootstrapRecord(inventoryID: inventoryID, inventoryGeneration: generation))
            try fault?(.beforeSave)
            try context.save()
            try fault?(.afterSave)
        }
        if !originals { _ = try snapshot() }
    }
    /// Exact fresh read only. Nonempty native graphs remain unsupported here;
    /// an audit snapshot is not a constructor, writer or cleanup capability.
    func snapshot() throws -> SharedMediaStorageSnapshot {
        guard openKind == .qualificationEmpty, !originals else { throw SharedMediaStorageFailure.closed }
        guard SharedMediaOpeningDiagnostics.cleanContext(container.mainContext.hasChanges) else { throw SharedMediaStorageFailure.conflict }
        try files.requireEmpty()
        try files.bindStore(binding, initializing: false)
        guard rootBinding == (try SharedMediaStorageLookup.binding(authority: files.identity, sources: sources)) else {
            throw SharedMediaStorageFailure.conflict
        }
        try photos.requireSharedEmptyNamespace()
        try SharedMediaNativeEligibility.requireOnlyPhotoNamespace(sources[SharedMediaPhotoLedger.namespace])
        try inbox.validateInventory([])
        return try SharedMediaNativeRepositoryFacts.empty(container, inventoryID: inventoryID, storeIdentity: storeIdentity, rootBinding: rootBinding, generation: generation)
    }
    static func scopedInspection(container: ModelContainer, authorityRoot: URL, photoRoot: URL,
                                 inboxRoot: URL, grant: SharedMediaNativeScopedReadGrant) throws -> SharedMediaNativeStorageRepository {
        try grant.validate()
        return try .init(scoped: container, authorityRoot: authorityRoot, photoRoot: photoRoot, inboxRoot: inboxRoot, grant: grant)
    }
    /// Exact existing profile only. No bootstrap, marker creation, source scan,
    /// media processing or mutation capability is available from this branch.
    private init(scoped container: ModelContainer, authorityRoot: URL, photoRoot: URL, inboxRoot: URL,
                 grant: SharedMediaNativeScopedReadGrant) throws {
        try grant.validate()
        guard container.configurations.count == 1, let configuration = container.configurations.first,
              !configuration.isStoredInMemoryOnly, SharedMediaOpeningDiagnostics.cleanContext(container.mainContext.hasChanges) else { throw SharedMediaStorageFailure.conflict }
        try SharedMediaNativeScopedEligibility.requireRoots(authority: authorityRoot, photo: photoRoot, inbox: inboxRoot)
        openKind = .scopedInspection; scopedIdentity = grant.scope
        scopedRoots = .init(authority: authorityRoot, photo: photoRoot, inbox: inboxRoot)
        self.container = container; inventoryID = grant.scope.inventoryID; generation = grant.scope.generation
        originals = false; expectedOwnerID = grant.scope.ownerID; originalWriterEpoch = grant.writerEpoch
        sources = [SharedMediaPhotoLedger.namespace: photoRoot, SharedMediaInboxFiles.namespace: inboxRoot]
        files = try SharedMediaStorageFileOwner(root: authorityRoot, storeURL: configuration.url,
            sources: sources, requireExistingFence: true)
        rootBinding = try SharedMediaStorageLookup.binding(authority: files.identity, sources: sources)
        storeIdentity = try SharedMediaNativeEligibility.storeIdentity(at: configuration.url)
        guard rootBinding == grant.scope.rootBinding, storeIdentity == grant.scope.storeIdentity else { throw SharedMediaStorageFailure.conflict }
        binding = try grant.scope.binding
        nativeBinding = .init(bytes: binding, initializing: false, epoch: UUID())
        let context = ModelContext(container); context.autosaveEnabled = false
        _ = try SharedMediaNativeScopedEligibility.header(context: context, scope: grant.scope)
        try files.bindStore(binding, initializing: false)
        photos = try PhotoPreparationLockedFiles(root: photoRoot, sharedBinding: .init(native: nativeBinding))
        inbox = try SharedMediaInboxFiles(root: inboxRoot, binding: .init(native: nativeBinding))
        originalIO = SharedMediaNativeOriginalIO(files: photos, binding: nativeBinding, pause: nil)
        #if DEBUG
        debug = grant.debug
        #endif
        try requireScoped(grant)
    }
    func inspectScoped(grant: SharedMediaNativeScopedReadGrant) async throws -> SharedMediaNativeScopedSnapshot {
        try await SharedMediaNativeScopedAudit.runExisting(container: container, scope: grant.scope,
            header: { try self.requireScoped(grant); return try SharedMediaNativeRepositoryFacts.scoped(self.container, scope: grant.scope) },
            betweenPages: {
                #if DEBUG
                await self.debug?.scopedPagePause?()
                #endif
                await Task.yield()
            })
    }
    private func requireScoped(_ grant: SharedMediaNativeScopedReadGrant) throws {
        try grant.validate()
        guard openKind == .scopedInspection, scopedIdentity == grant.scope,
              originalWriterEpoch == grant.writerEpoch, let roots = scopedRoots,
              SharedMediaOpeningDiagnostics.cleanContext(container.mainContext.hasChanges, failure: .closed) else { throw SharedMediaStorageFailure.closed }
        try SharedMediaNativeScopedEligibility.requireRoots(authority: roots.authority, photo: roots.photo, inbox: roots.inbox)
        try files.check(); try files.bindStore(binding, initializing: false)
        try photos.checkIdentity(); try inbox.check()
        guard rootBinding == (try SharedMediaStorageLookup.binding(authority: files.identity, sources: sources)) else { throw SharedMediaStorageFailure.conflict }
    }

    static func initializeApp(container: ModelContainer, parent: URL, inventoryID: UUID,
                              grant: SharedMediaNativeAppGrant, discovery: SharedMediaNativeBootstrapDiscovery? = nil) throws -> SharedMediaNativeStorageRepository {
        try grant.validate()
        let identity = try SharedMediaNativeAppEligibility.storeIdentity(container: container)
        return try .init(app: container, control: .init(parent: parent, inventoryID: inventoryID,
            storeIdentity: identity, container: container, grant: grant), discovery: discovery)
    }
    /// Initialization and existing-profile opening use the same physical owners;
    /// their sealed control grants retain distinct admission and mutation rules.
    private init(app container: ModelContainer, control: SharedMediaNativeBootstrapAuthority,
                 discovery: SharedMediaNativeBootstrapDiscovery?) throws {
        try control.validate()
        guard control.containerIdentity == ObjectIdentifier(container), let configuration = container.configurations.first else { throw SharedMediaStorageFailure.closed }
        let parent = control.parent
        self.container = container; inventoryID = control.inventoryID; storeIdentity = control.storeIdentity
        openKind = control.existingOnly ? .appDispatch : .appInitialization
        originals = false; expectedOwnerID = control.ownerID; originalWriterEpoch = try control.writerEpoch
        let authorityRoot = parent.appendingPathComponent("authority", isDirectory: true)
        let photoRoot = parent.appendingPathComponent("photo", isDirectory: true), inboxRoot = parent.appendingPathComponent("inbox", isDirectory: true)
        scopedRoots = control.existingOnly ? .init(authority: authorityRoot, photo: photoRoot, inbox: inboxRoot) : nil
        sources = [SharedMediaPhotoLedger.namespace: photoRoot, SharedMediaInboxFiles.namespace: inboxRoot]
        files = try SharedMediaStorageFileOwner(root: authorityRoot, storeURL: configuration.url, sources: sources,
            requireExistingFence: control.existingOnly, bootstrap: control, discovery: discovery)
        let profile = try files.bootstrapProfile()
        generation = profile.generation; rootBinding = try profile.rootIdentity; binding = try profile.binding
        scopedIdentity = control.existingOnly ? .init(inventoryID: inventoryID, generation: generation,
            ownerID: control.ownerID, storeIdentity: storeIdentity, rootBinding: rootBinding) : nil
        nativeBinding = .init(bytes: binding, initializing: false, epoch: UUID())
        photos = try PhotoPreparationLockedFiles(root: photoRoot, sharedBinding: .init(native: nativeBinding), nativeRoot: files.bootstrapRoot("photo"))
        inbox = try SharedMediaInboxFiles(root: inboxRoot, binding: .init(native: nativeBinding), nativeRoot: files.bootstrapRoot("inbox"))
        originalIO = SharedMediaNativeOriginalIO(files: photos, binding: nativeBinding, pause: nil)
        #if DEBUG
        debug = control.debug
        #endif
        if !control.existingOnly {
            try files.check(); try files.bindStore(binding, initializing: false)
            try photos.requireSharedEmptyNamespace(); try inbox.validateInventory([])
            try control.validateDatabase(profile: profile)
            let context = ModelContext(container); context.autosaveEnabled = false
            let id = inventoryID
            let rows = try context.fetch(FetchDescriptor<SharedMediaInventoryRecord>(predicate: #Predicate { $0.id == id }))
            if rows.isEmpty {
                context.insert(SharedMediaInventoryRecord(id: inventoryID, rootIdentity: rootBinding,
                    storeIdentity: storeIdentity, generation: generation, revision: 0,
                    modeRaw: SharedMediaNativeAppProfile.mode, phaseRaw: SharedMediaNativeAppProfile.phase, cursor: ""))
                let membership = SharedMediaMembershipBootstrapRecord(inventoryID: inventoryID, inventoryGeneration: generation)
                membership.contractVersion = 2; context.insert(membership)
                try control.boundary(.beforeSave); try files.check(); try context.save(); try control.boundary(.afterSave)
            }
        }
        try control.validateDatabase(profile: profile)
        if control.existingOnly { try requireAppIdentity(profile: profile, epoch: try control.writerEpoch) }
        try control.validate()
    }
    func appInitializationSnapshot(grant: SharedMediaNativeAppGrant) throws -> SharedMediaStorageSnapshot {
        try grant.validate()
        guard openKind == .appInitialization, expectedOwnerID == grant.ownerID,
              originalWriterEpoch == grant.writerEpoch, SharedMediaOpeningDiagnostics.cleanContext(container.mainContext.hasChanges, failure: .closed) else { throw SharedMediaStorageFailure.closed }
        try files.bindStore(binding, initializing: false); try photos.checkIdentity(); try inbox.check()
        return try SharedMediaNativeBootstrapDatabase.initialSnapshot(container, inventoryID: inventoryID,
            rootBinding: rootBinding, storeIdentity: storeIdentity, generation: generation)
    }
    /// One-way promotion of this exact fenced repository. Every throwing check
    /// precedes the mode change; no descriptor, I/O actor or binding is replaced.
    func promoteInitializedApp(grant: SharedMediaNativeAppGrant, parent: URL) throws -> SharedMediaNativeAppProfile {
        _ = try appInitializationSnapshot(grant: grant)
        let profile = try SharedMediaNativeAppEligibility.identity(container: container,
            inventoryID: inventoryID, ownerID: grant.ownerID)
        let roots = Roots(authority: parent.appendingPathComponent("authority", isDirectory: true),
            photo: parent.appendingPathComponent("photo", isDirectory: true),
            inbox: parent.appendingPathComponent("inbox", isDirectory: true))
        guard sources == [SharedMediaPhotoLedger.namespace: roots.photo, SharedMediaInboxFiles.namespace: roots.inbox] else {
            throw SharedMediaStorageFailure.conflict
        }
        try SharedMediaNativeScopedEligibility.requireRoots(authority: roots.authority, photo: roots.photo, inbox: roots.inbox)
        try files.bootstrapProfile().requireMatch(profile, generation: generation, authority: files.identity, sources: sources)
        try SharedMediaNativeBootstrapDatabase.validate(container, inventoryID: inventoryID,
            ownerID: grant.ownerID, storeIdentity: storeIdentity, existingProfile: nil, expectedProfile: profile)
        try grant.validate()
        scopedRoots = roots
        scopedIdentity = .init(inventoryID: inventoryID, generation: generation, ownerID: grant.ownerID,
            storeIdentity: storeIdentity, rootBinding: rootBinding)
        openKind = .appDispatch
        return profile
    }
    static func openApp(container: ModelContainer, parent: URL, inventoryID: UUID,
                        grant: SharedMediaNativeAppDispatchGrant, discovery: SharedMediaNativeBootstrapDiscovery? = nil) throws -> SharedMediaNativeStorageRepository {
        try grant.validate()
        guard parent == grant.parent, inventoryID == grant.profile.inventoryID else { throw SharedMediaStorageFailure.closed }
        return try .init(app: container, control: .init(existingParent: parent, inventoryID: inventoryID,
            storeIdentity: SharedMediaNativeAppEligibility.storeIdentity(container: container), container: container, grant: grant), discovery: discovery)
    }
    var captureRootNeedsRecovery: Bool { files.captureRootNeedsRecovery }
    /// A fresh feature admission distinguishes an empty additive root from
    /// accepted capture work. Neither branch relaxes ordinary inspection.
    func resumeAppCaptureRoot(grant: SharedMediaNativeAppDispatchGrant) async throws -> SharedMediaNativeAppOpenResult {
        try grant.validate(); try requireAppIdentity(profile: grant.profile, epoch: grant.writerEpoch)
        let context = ModelContext(container); context.autosaveEnabled = false
        let format = SharedMediaCaptureSubmission.Format.v1.rawValue
        let authority = SharedMediaCaptureAcceptance.mediaAuthority
        if try context.fetchCount(FetchDescriptor<SharedMediaCaptureDraftJournalRecord>()) > 0
            || context.fetchCount(FetchDescriptor<SharedMediaOrdinaryArtifactRecord>()) > 0
            || context.fetchCount(FetchDescriptor<SharedMediaOrdinarySubmissionRecord>(predicate: #Predicate { $0.formatRaw == format })) > 0
            || context.fetchCount(FetchDescriptor<OfflineQueuedScan>(predicate: #Predicate { $0.mediaAuthorityRaw == authority })) > 0 {
            let inspected = try await inspectAppCaptureArtifacts(grant: grant, qualify: true)
            return inspected.pending.isEmpty ? .captureDispatch(inspected.snapshot) : .capturePending(inspected.snapshot)
        }
        try recoverAppCaptureRoot(grant: grant)
        return .dispatch(try await inspectApp(grant: grant))
    }
    func recoverAppCaptureRoot(grant: SharedMediaNativeAppDispatchGrant) throws {
        try grant.validate()
        try requireAppIdentity(profile: grant.profile, epoch: grant.writerEpoch)
        let before = try appHeader()
        let authority = SharedMediaNativeBootstrapAuthority(existingParent: grant.parent,
            inventoryID: inventoryID, storeIdentity: storeIdentity, container: container, grant: grant)
        try files.recoverCaptureRoot(authority: authority)
        try requireApp(grant)
        guard try appHeader() == before else { throw SharedMediaStorageFailure.conflict }
    }
    private func requireApp(_ grant: SharedMediaNativeAppDispatchGrant) throws {
        guard !files.captureRootNeedsRecovery else { throw SharedMediaStorageFailure.closed }
        try grant.validate()
        try requireAppIdentity(profile: grant.profile, epoch: grant.writerEpoch)
    }
    /// The typed endpoints borrow the namespace and authority for this one
    /// callback. Even an escaped endpoint object rejects after the callback exits.
    func appCaptureWorkflow<T: Sendable>(
        grant: SharedMediaNativeAppDispatchGrant,
        body: @MainActor (SharedMediaNativeAppCaptureOperations) async throws -> T
    ) async throws -> T {
        try grant.validate(); try requireAppIdentity(profile: grant.profile, epoch: grant.writerEpoch)
        let bootstrap = SharedMediaNativeBootstrapAuthority(existingParent: grant.parent,
            inventoryID: inventoryID, storeIdentity: storeIdentity, container: container, grant: grant)
        return try await files.withCaptureArtifactFiles(authority: bootstrap) { capture in
            var active = true
            defer { active = false }
            let authority = SharedMediaNativeAppOperationAuthority(container: self.container,
                profile: grant.profile, writerEpoch: grant.writerEpoch, auditRead: {
                    guard active else { throw SharedMediaStorageFailure.closed }
                    return try self.readAppAuditHeader(grant)
                }) {
                guard active else { throw SharedMediaStorageFailure.closed }
                try grant.validate(); try self.requireAppIdentity(profile: grant.profile, epoch: grant.writerEpoch, insideCaptureBorrow: true)
                return try self.appHeader()
            }
            var hooks = SharedMediaNativeAppCaptureOperations.Hooks()
            #if DEBUG
            hooks.debug = self.debug
            capture.afterByteAudit = self.debug?.captureByteAudit
            #endif
            return try await SharedMediaNativeAppCaptureOperations.withValidatedFiles(
                container: self.container, capture: capture, authority: authority,
                auditRead: { try self.readAppAuditHeader(grant) },
                availableBytes: { try self.files.availableBytes() }, qualifyRoot: { partial in
                    _ = try authority.header(self.container)
                    _ = try await self.inspectCaptureFiles(capture, grant: grant, qualify: true, cleanupTarget: partial, authority: authority)
                    _ = try authority.header(self.container)
                }, hooks: hooks, revoke: { active = false }, body: body)
        }
    }
    /// Explicit artifact accounting under one current dispatch operation. The
    /// file owner cannot escape into the repository or qualify ordinary writes.
    func inspectAppCaptureArtifacts(grant: SharedMediaNativeAppDispatchGrant) async throws -> SharedMediaNativeScopedSnapshot {
        try await inspectAppCaptureArtifacts(grant: grant, qualify: false).snapshot
    }
    private func inspectAppCaptureArtifacts(grant: SharedMediaNativeAppDispatchGrant, qualify: Bool) async throws
        -> (snapshot: SharedMediaNativeScopedSnapshot, pending: Set<UUID>) {
        try grant.validate()
        try requireAppIdentity(profile: grant.profile, epoch: grant.writerEpoch)
        let authority = SharedMediaNativeBootstrapAuthority(existingParent: grant.parent,
            inventoryID: inventoryID, storeIdentity: storeIdentity, container: container, grant: grant)
        return try await files.withCaptureArtifactFiles(authority: authority) { captureFiles in
            try await self.inspectCaptureFiles(captureFiles, grant: grant, qualify: qualify)
        }
    }
    /// Full native graph and physical-root proof stays inside the same held
    /// capture namespace as the target operation; budget checks cannot replace it.
    private func inspectCaptureFiles(_ captureFiles: SharedMediaCaptureArtifactFiles,
                                     grant: SharedMediaNativeAppDispatchGrant, qualify: Bool, cleanupTarget: UUID? = nil,
                                     authority: SharedMediaNativeAppOperationAuthority? = nil) async throws
        -> (snapshot: SharedMediaNativeScopedSnapshot, pending: Set<UUID>) {
        let before = try self.appHeader()
        let check = {
            try grant.validate()
            guard try self.appHeader() == before else { throw SharedMediaStorageFailure.stale }
        }
        let pending = qualify ? try SharedMediaCaptureDispatchQualification.pendingGenerations(
            container: self.container, profile: grant.profile,
            rootBindingSHA256: captureFiles.rootBindingSHA256, checkpoint: check) : []
        let betweenPages: () async throws -> Void = {
            #if DEBUG
            await self.debug?.scopedPagePause?()
            #endif
            await Task.yield()
        }
        let result: SharedMediaNativeScopedSnapshot
        if let authority, cleanupTarget == nil {
            // Always a fresh audit. The operation that asked for it may then
            // use its result while this borrow and every audited fact hold.
            result = try await SharedMediaCaptureBudget.auditGraph(self.container, authority: authority, files: captureFiles,
                betweenPages: betweenPages, configure: { grant.configureInspection(&$0) })
        } else {
            result = try await SharedMediaNativeScopedAudit.runAppCapture(container: self.container, profile: grant.profile,
                files: captureFiles, cleanupTarget: cleanupTarget, header: {
                    try grant.validate()
                    try self.requireAppIdentity(profile: grant.profile, epoch: grant.writerEpoch, insideCaptureBorrow: true)
                    return try self.appHeader()
                }, readCheckpoint: { try self.readAppAuditHeader(grant) }, betweenPages: betweenPages,
                configure: { grant.configureInspection(&$0) })
        }
        if qualify {
            guard try SharedMediaCaptureDispatchQualification.pendingGenerations(container: self.container, profile: grant.profile,
                rootBindingSHA256: captureFiles.rootBindingSHA256, checkpoint: check) == pending else { throw SharedMediaStorageFailure.stale }
        }
        try check()
        return (result, pending)
    }
    private func requireAppIdentity(profile: SharedMediaNativeAppProfile, epoch: UUID, databaseReadOnly: Bool = false, insideCaptureBorrow: Bool = false) throws {
        guard openKind == .appDispatch, expectedOwnerID == profile.ownerID,
              originalWriterEpoch == epoch, let roots = scopedRoots,
              SharedMediaOpeningDiagnostics.cleanContext(container.mainContext.hasChanges, failure: .closed) else { throw SharedMediaStorageFailure.closed }
        if databaseReadOnly { try files.checkAuditReadIdentity(); return }
        try measuredInspection(.roots) { try SharedMediaNativeScopedEligibility.requireRoots(authority: roots.authority, photo: roots.photo, inbox: roots.inbox) }
        try measuredInspection(.storeBinding) { try files.revalidateStoreBinding(binding, insideCaptureBorrow: insideCaptureBorrow) }; try measuredInspection(.photoIdentity) { try photos.checkIdentity() }; try measuredInspection(.inboxIdentity) { try inbox.check() }
        try measuredInspection(.profileMatch) { try files.bootstrapProfile().requireMatch(profile, generation: generation, authority: files.identity, sources: sources) }
    }
    private func appHeader() throws -> SharedMediaNativeAppEligibility.Header { try measuredInspection(.databaseHeader) { try SharedMediaNativeRepositoryFacts.app(container, scope: scopedIdentity) } }
    private func readAppAuditHeader(_ grant: SharedMediaNativeAppDispatchGrant) throws -> SharedMediaNativeAppEligibility.Header {
        try grant.validate()
        try requireAppIdentity(profile: grant.profile, epoch: grant.writerEpoch, databaseReadOnly: true)
        return try appHeader()
    }

    func inspectApp(grant: SharedMediaNativeAppDispatchGrant) async throws -> SharedMediaNativeScopedSnapshot {
        try await SharedMediaNativeScopedAudit.runAppAcceptedOrdinary(container: container,
            profile: { try self.files.bootstrapProfile() },
            header: { try self.requireApp(grant); return try self.appHeader() },
            readCheckpoint: { try self.readAppAuditHeader(grant) }, betweenPages: {
                #if DEBUG
                await self.debug?.scopedPagePause?()
                #endif
                await Task.yield()
            }, configure: { audit in
                grant.configureInspection(&audit)
            })
    }
    func appMetadata(grant: SharedMediaNativeAppDispatchGrant) async throws -> SharedMediaNativeAppMetadataOperations {
        try requireApp(grant)
        let authority = SharedMediaNativeAppOperationAuthority(container: container, profile: grant.profile, writerEpoch: grant.writerEpoch) {
            try self.requireApp(grant); return try self.appHeader()
        }
        return try await .audited(container: container, authority: authority,
            availableBytes: { try self.files.availableBytes() }, boundary: grant.metadataBoundary)
    }
    func appPreparation(grant: SharedMediaNativeAppDispatchGrant) async throws -> SharedMediaNativeAppPreparationOperations {
        try requireApp(grant)
        let authority = SharedMediaNativeAppOperationAuthority(container: container, profile: grant.profile, writerEpoch: grant.writerEpoch) { try self.requireApp(grant); return try self.appHeader() }
        var focus = ImageFocusWorkFactory()
        #if DEBUG
        focus = debug?.preparationFocusFactory ?? focus
        #endif
        return try await .audited(container: container, authority: authority, availableBytes: {
            var bytes = try self.files.availableBytes()
            #if DEBUG
            if let limit = self.debug?.preparationAvailableBytes { bytes = min(bytes, limit) }
            #endif
            return bytes
        }, boundary: { point in
            #if DEBUG
            try self.debug?.preparationFault?(point)
            #endif
        }, io: originalIO, focusFactory: focus, files: photos, binding: nativeBinding, observed: { proof in
            #if DEBUG
            self.debug?.preparationFileEpochObserved?(proof.epoch)
            #endif
        })
    }
    func appOriginal(grant: SharedMediaNativeAppDispatchGrant) async throws -> SharedMediaNativeAppOriginalOperations {
        try requireApp(grant)
        let authority = SharedMediaNativeAppOperationAuthority(container: container, profile: grant.profile, writerEpoch: grant.writerEpoch) { try self.requireApp(grant); return try self.appHeader() }
        return try await .audited(container: container, authority: authority, io: originalIO, binding: nativeBinding, files: photos,
            availableBytes: {
                let bytes = try self.files.availableBytes()
                #if DEBUG
                if let limit = self.debug?.lifecycleAvailableBytes { return min(bytes, limit) }
                #endif
                return bytes
            }, boundary: { point in
                #if DEBUG
                try self.debug?.lifecycleFault?(point)
                #endif
            })
    }
    func appOrdinaryAcceptance(grant: SharedMediaNativeAppDispatchGrant) async throws -> SharedMediaOrdinaryAcceptanceOperations {
        try requireApp(grant)
        let before = try appHeader()
        _ = try await inspectApp(grant: grant)
        try requireApp(grant)
        guard try appHeader() == before else { throw SharedMediaStorageFailure.stale }
        let authority = SharedMediaNativeAppOperationAuthority(container: container, profile: grant.profile, writerEpoch: grant.writerEpoch) {
            try self.requireApp(grant); return try self.appHeader()
        }
        return .init(container: container, authority: authority, io: originalIO, binding: nativeBinding, files: photos,
            availableBytes: {
                let bytes = try self.files.availableBytes()
                #if DEBUG
                if let limit = self.debug?.lifecycleAvailableBytes { return min(bytes, limit) }
                #endif
                return bytes
            }, boundary: { point in
                #if DEBUG
                try self.debug?.lifecycleFault?(point)
                #endif
            })
    }
    func appPending(grant: SharedMediaNativeAppDispatchGrant) async throws -> SharedMediaNativeAppPendingOperations {
        try requireApp(grant)
        let authority = SharedMediaNativeAppOperationAuthority(container: container, profile: grant.profile, writerEpoch: grant.writerEpoch) { try self.requireApp(grant); return try self.appHeader() }
        return try await .audited(container: container, authority: authority, io: originalIO, binding: nativeBinding, files: photos, boundary: { point in
            #if DEBUG
            try self.debug?.lifecycleFault?(point)
            #endif
        })
    }
    func appReceivingRead<T: Sendable>(grant: SharedMediaNativeAppDispatchGrant, query: SharedMediaNativeReceivingQuery.Read<T>) async throws -> T {
        try await readAppReceiving(grant: grant) { try self.requireAppReceivingRead(grant: grant, query: query) }
    }
    func requireAppReceivingRead<T: Sendable>(grant: SharedMediaNativeAppDispatchGrant, query: SharedMediaNativeReceivingQuery.Read<T>) throws -> T {
        try requireApp(grant)
        return try query.read(container, profile: grant.profile)
    }
    private func readAppReceiving<T: Sendable>(grant: SharedMediaNativeAppDispatchGrant, facts: () throws -> T) async throws -> T {
        try await SharedMediaNativeReceivingDiscovery.read(check: { try self.requireApp(grant); return try self.appHeader() },
            inspect: { _ = try await self.inspectApp(grant: grant) }, facts: facts)
    }
    func appReceiving(grant: SharedMediaNativeAppDispatchGrant, lock: SharedMediaNativeReceivingLockGrant, releaseStage: SharedMediaNativeReleaseStageSettlement) async throws -> SharedMediaNativeAppReceivingOperations {
        let authority = SharedMediaNativeAppOperationAuthority(container: container, profile: grant.profile, writerEpoch: grant.writerEpoch) { try lock.validate(); try self.requireApp(grant); return try self.appHeader() }
        return try await .audited(container: container, authority: authority, io: originalIO, binding: nativeBinding,
            availableBytes: { try self.files.availableBytes() }, boundary: grant.metadataBoundary,
            received: { try releaseStage.received($0, profile: $1) }, verifyCompletion: { try self.photos.requireCurrentPairCompletion($0, binding: self.nativeBinding) }, verify: { try self.photos.requireCurrentSharedInspection($0) })
    }
    func appPhotoAllocation(grant: SharedMediaNativeAppDispatchGrant, lock: SharedMediaNativeReceivingLockGrant) async throws -> NativeAppPhotoAllocationOperations {
        let authority = SharedMediaNativeAppOperationAuthority(container: container, profile: grant.profile, writerEpoch: grant.writerEpoch) { try lock.validate(); try self.requireApp(grant); return try self.appHeader() }
        let seal: (SharedMediaPhotoRetirementInspection, SharedMediaNativePairCompletion?) throws -> Void = { try self.photos.requireCurrentSharedInspection($0); if let proof = $1 { try self.photos.requireCurrentPairCompletion(proof, binding: self.nativeBinding) } }
        return try await .audited(container: container, authority: authority, io: originalIO, sealTransfer: seal, availableBytes: { try grant.limitingAllocationAvailableBytes(self.files.availableBytes()) }, boundary: grant.metadataBoundary, readCheckpoint: { try lock.validate(); return try self.readAppAuditHeader(grant) }, configureAudit: grant.configureInspection)
    }
    func appRecoveryPresentation(grant: SharedMediaNativeAppDispatchGrant, lock: SharedMediaNativeReceivingLockGrant) -> SharedMediaNativeAppRecoveryPresentationOperations {
        let authority = SharedMediaNativeAppOperationAuthority(container: container, profile: grant.profile, writerEpoch: grant.writerEpoch) { try lock.validate(); try self.requireApp(grant); return try self.appHeader() }
        return .init(container: container, authority: authority, availableBytes: { try grant.limitingAllocationAvailableBytes(self.files.availableBytes()) }, boundary: grant.metadataBoundary, configureAudit: grant.configureInspection)
    }
    func appReleaseStage(grant: SharedMediaNativeAppDispatchGrant, lock: SharedMediaNativeReceivingLockGrant,
                         settlement: SharedMediaNativeReleaseStageSettlement) async throws -> SharedMediaNativeAppReleaseStageOperations {
        let authority = SharedMediaNativeAppOperationAuthority(container: container, profile: grant.profile, writerEpoch: grant.writerEpoch) { try lock.validate(); try self.requireApp(grant); return try self.appHeader() }
        let profile = grant.profile, epoch = grant.writerEpoch
        return try await .audited(container: container, authority: authority, settlement: settlement,
            io: originalIO, fileBinding: nativeBinding, verifyInspection: { try self.photos.requireCurrentPairInspection($0, binding: self.nativeBinding) }, verifyAbsence: { try self.photos.requireCurrentPairAbsence($0, binding: self.nativeBinding) }, verifyRetiring: { try self.photos.requireCurrentRetiringPairInspection($0, binding: self.nativeBinding) },
            verifyOriginal: { try self.photos.currentHeldOriginalInspection($0, binding: self.nativeBinding) },
            requireOriginalAbsence: { try self.photos.requireNativeAbsence($0.file, retirement: $0.identity, binding: self.nativeBinding) },
            verifyPrefix: { try $0.verify(files: self.photos, binding: self.nativeBinding) },
            recoveryHeader: { try self.requireAppIdentity(profile: profile, epoch: epoch); return try self.appHeader() }, boundary: grant.metadataBoundary)
    }
    func appAcquisition(grant: SharedMediaNativeAppDispatchGrant, request: SharedMediaAcquisitionIntent?) async throws -> SharedMediaNativeAppAcquisitionOperations {
        try requireApp(grant)
        let authority = SharedMediaNativeAppAcquisitionAuthority(container: container, profile: grant.profile,
            binding: nativeBinding, writerEpoch: grant.writerEpoch) { try self.requireApp(grant); return try self.appHeader() }
        return try await .audited(container: container, authority: authority, io: originalIO, request: request,
            availableBytes: { try self.files.availableBytes() }, boundary: acquisitionBoundary)
    }
    func settleAppOriginal(_ grant: SharedMediaNativeAppSettlementGrant) throws -> SharedMediaAcquisitionResult? {
        try grant.validate(); try requireAppIdentity(profile: grant.ticket.profile, epoch: grant.writerEpoch)
        let authority = SharedMediaNativeAppAcquisitionAuthority(container: container, profile: grant.ticket.profile,
            binding: nativeBinding, writerEpoch: grant.writerEpoch, settlementRequest: grant.ticket.request) {
                try grant.validate(); try self.requireAppIdentity(profile: grant.ticket.profile, epoch: grant.writerEpoch)
                return try self.appHeader()
            }
        return try SharedMediaNativeAppAcquisitionOperations.settle(container: container, authority: authority,
            ticket: grant.ticket, loaderStarted: grant.loaderStarted, boundary: acquisitionBoundary, observe: { phase in
                #if DEBUG
                self.debug?.recordSettlement(phase)
                #endif
            })
    }
    /// Only an account-bound grant from the registered owner admits this repository.
    static func originalAdmission(container: ModelContainer, authorityRoot: URL, photoRoot: URL,
                                  inboxRoot: URL, inventoryID: UUID, grant: SharedMediaNativeDispatchGrant,
                                  pause: (@Sendable () async -> Void)?) throws -> SharedMediaNativeStorageRepository {
        try grant.validate()
        guard grant.profile == mode else { throw SharedMediaStorageFailure.closed }
        let value = try Self(container: container, authorityRoot: authorityRoot, photoRoot: photoRoot,
            inboxRoot: inboxRoot, inventoryID: inventoryID, fault: nil, originals: true,
            expectedOwnerID: grant.ownerID, originalWriterEpoch: grant.writerEpoch, pause: pause)
        #if DEBUG
        value.debug = grant.debug
        #endif
        try value.requireDispatch(grant)
        return value
    }

    func inspectOriginals(grant: SharedMediaNativeDispatchGrant) async throws -> SharedMediaNativeOriginalSnapshot {
        try requireDispatch(grant)
        let expected = try originalHeader(audit: true)
        guard let expectedOwnerID else { throw SharedMediaStorageFailure.closed }
        let authority = SharedMediaNativeInspectionAuthority(ownerID: expectedOwnerID) {
            try self.requireDispatch(grant); try self.requireOriginalHeader(expected)
        }
        let recovery = try await SharedMediaNativeOriginalInspection.run(reader: qualificationOperations(grant: grant).originalReadback(), io: originalIO, authority: authority)
        try authority.validate()
        guard try originalHeader(audit: true) == expected else { throw SharedMediaStorageFailure.conflict }
        return .init(inventory: expected, requiresRecovery: recovery)
    }

    func qualificationOperations(grant: SharedMediaNativeDispatchGrant) throws -> SharedMediaNativeQualificationOperations {
        try requireDispatch(grant)
        let value = try SharedMediaNativeQualificationOperations(container: container, inventoryID: inventoryID,
            authority: dispatchAuthority(grant), io: originalIO, checkDispatch: { try self.requireDispatch(grant) }, availableBytes: { try self.files.availableBytes() },
            verifyProof: { try self.photos.requireCurrentSharedInspection($0) },
            acquisitionBoundary: acquisitionBoundary, metadataBoundary: grant.metadataBoundary)
        #if DEBUG
        return value.withDebug(debug)
        #else
        return value
        #endif
    }
    /// A terminated writer may settle its exact saved receipt after Auth seals
    /// dispatch. This entry has no file operation or fresh reservation path.
    func settleOriginal(_ grant: SharedMediaNativeSettlementGrant) throws -> SharedMediaAcquisitionResult? {
        try requireSettlement(grant)
        let authority = try mutationAuthority { try self.requireSettlement(grant) }
        return try SharedMediaNativeQualificationPersistence.settle(container: container, inventoryID: inventoryID,
            grant: grant, authority: authority, boundary: acquisitionBoundary)
    }
    private func requireDispatch(_ grant: SharedMediaNativeDispatchGrant) throws {
        try grant.validate()
        guard openKind == .qualificationOriginal, originals, grant.ownerID == expectedOwnerID, grant.writerEpoch == originalWriterEpoch,
              grant.profile == Self.mode else { throw SharedMediaStorageFailure.closed }
    }
    private func requireSettlement(_ grant: SharedMediaNativeSettlementGrant) throws {
        try grant.validate()
        guard openKind == .qualificationOriginal, originals, grant.ownerID == expectedOwnerID, grant.writerEpoch == originalWriterEpoch,
              grant.profile == Self.mode else { throw SharedMediaStorageFailure.closed }
    }
    private func dispatchAuthority(_ grant: SharedMediaNativeDispatchGrant) throws -> SharedMediaNativeMutationAuthority {
        try requireDispatch(grant)
        return try mutationAuthority { try self.requireDispatch(grant) }
    }
    private func mutationAuthority(check: @escaping @MainActor () throws -> Void) throws -> SharedMediaNativeMutationAuthority {
        guard let expectedOwnerID, let originalWriterEpoch else { throw SharedMediaStorageFailure.closed }
        return .init(binding: nativeBinding, ownerID: expectedOwnerID, writerEpoch: originalWriterEpoch) { [self] in
            try check()
            _ = try originalHeader(audit: true)
        }
    }
    #if DEBUG
    func setAcquisitionEntryPause(_ pause: (@Sendable (SharedMediaNativeOriginalIOEntry) async -> Void)?, transferReadFault: (@Sendable (Int64) throws -> Void)?) async { await originalIO.setAcquisitionEntryPause(pause, transferReadFault: transferReadFault) }
    #endif
    private func acquisitionBoundary(_ boundary: SharedMediaNativeAcquisitionBoundary) throws {
        #if DEBUG
        try debug?.acquisitionFault?(boundary)
        #endif
    }

    private func requireOriginalHeader(_ expected: SharedMediaStorageSnapshot) throws {
        guard try originalHeader(audit: false) == expected else { throw SharedMediaStorageFailure.conflict }
    }

    private func originalHeader(audit: Bool) throws -> SharedMediaStorageSnapshot {
        guard openKind == .qualificationOriginal, originals, SharedMediaOpeningDiagnostics.cleanContext(container.mainContext.hasChanges) else { throw SharedMediaStorageFailure.conflict }
        try files.requireEmpty(); try files.bindStore(binding, initializing: false); try photos.checkIdentity()
        guard rootBinding == (try SharedMediaStorageLookup.binding(authority: files.identity, sources: sources)) else { throw SharedMediaStorageFailure.conflict }
        try inbox.validateInventory([])
        #if DEBUG
        if audit { debug?.inspectionAuditCount += 1 }
        #endif
        return try SharedMediaNativeEligibility.originalHeader(container: container, inventoryID: inventoryID,
            generation: generation, storeIdentity: storeIdentity, rootBinding: rootBinding, ownerID: expectedOwnerID, audit: audit)
    }
}

/// Only the fenced native constructor can mint this immutable binding. No
/// decoding or raw-data factory is exposed outside this owner file.
struct SharedMediaNativeBinding: Sendable {
    let bytes: Data
    let initializing: Bool
    let epoch: UUID
    fileprivate init(bytes: Data, initializing: Bool, epoch: UUID) {
        self.bytes = bytes; self.initializing = initializing; self.epoch = epoch
    }
}

/// Only this file's fenced repository can mint a synchronous save capability.
/// Retains the repository and checks account dispatch (or terminated-writer
/// settlement) plus fresh persistent root/store authority immediately before save.
@MainActor
struct SharedMediaNativeMutationAuthority {
    let binding: SharedMediaNativeBinding
    let ownerID: UUID
    let writerEpoch: UUID
    private let check: () throws -> Void
    fileprivate init(binding: SharedMediaNativeBinding, ownerID: UUID, writerEpoch: UUID, check: @escaping () throws -> Void) {
        self.binding = binding; self.ownerID = ownerID; self.writerEpoch = writerEpoch; self.check = check
    }
    func validate() throws { try check() }
}

/// A value-only page-read fence, minted solely by the enclosing inspection.
@MainActor
struct SharedMediaNativeInspectionAuthority {
    let ownerID: UUID
    private let check: () throws -> Void
    fileprivate init(ownerID: UUID, check: @escaping () throws -> Void) { self.ownerID = ownerID; self.check = check }
    func validate() throws { try check() }
}

/// Only the native repository can authorize filesystem bootstrap, after the
/// registered owner has acquired its real account-bound operation.
@MainActor
final class SharedMediaNativeBootstrapAuthority {
    let parent: URL, ownerID: UUID, inventoryID: UUID, storeIdentity: String
    private let container: ModelContainer
    private let grant: SharedMediaNativeAppGrant?
    private let existingGrant: SharedMediaNativeAppDispatchGrant?
    var existingOnly: Bool { existingGrant != nil }
    var writerEpoch: UUID { get throws {
        if let grant { return grant.writerEpoch }
        guard let existingGrant else { throw SharedMediaStorageFailure.closed }; return existingGrant.writerEpoch
    } }
    #if DEBUG
    var debug: SharedMediaNativeDebugHooks? { grant?.debug ?? existingGrant?.debug }
    #endif
    var containerIdentity: ObjectIdentifier { ObjectIdentifier(container) }
    fileprivate init(parent: URL, inventoryID: UUID, storeIdentity: String,
                     container: ModelContainer, grant: SharedMediaNativeAppGrant) {
        self.parent = parent; self.inventoryID = inventoryID; self.storeIdentity = storeIdentity
        ownerID = grant.ownerID; self.container = container; self.grant = grant; existingGrant = nil
    }
    fileprivate init(existingParent: URL, inventoryID: UUID, storeIdentity: String,
                     container: ModelContainer, grant: SharedMediaNativeAppDispatchGrant) {
        parent = existingParent; self.inventoryID = inventoryID; self.storeIdentity = storeIdentity
        ownerID = grant.ownerID; self.container = container; self.grant = nil; existingGrant = grant
    }
    var availableBytes: Int64? {
        #if DEBUG
        grant?.debug.bootstrapAvailableBytes
        #else
        nil
        #endif
    }
    func validate() throws {
        if let grant { try grant.validate() } else if let existingGrant { try existingGrant.validate() } else { throw SharedMediaStorageFailure.closed }
        guard SharedMediaOpeningDiagnostics.cleanContext(container.mainContext.hasChanges) else { throw SharedMediaStorageFailure.conflict }
    }
    func boundary(_ value: SharedMediaNativeBootstrapBoundary) throws {
        try validate()
        #if DEBUG
        try grant?.debug.bootstrapFault?(value)
        #endif
    }
    func captureBoundary(_ value: SharedMediaCaptureRootBoundary) throws {
        try validate()
        #if DEBUG
        try existingGrant?.debug.captureRootFault?(value)
        #endif
    }
    func isCommitted() throws -> Bool {
        try validateDatabase()
        if existingOnly { return true }
        let context = ModelContext(container); context.autosaveEnabled = false
        return try context.fetchCount(FetchDescriptor<SharedMediaInventoryRecord>()) == 1
    }
    func requireUnassociatedDatabase() throws {
        try validate(); guard !existingOnly else { throw SharedMediaStorageFailure.closed }
        try SharedMediaNativeBootstrapDatabase.requireUnassociated(container)
        try validate()
    }
    func validateDatabase(profile: SharedMediaNativeAppProfile? = nil) throws {
        try validate()
        try SharedMediaNativeBootstrapDatabase.validate(container, inventoryID: inventoryID,
            ownerID: ownerID, storeIdentity: storeIdentity, existingProfile: existingGrant?.profile,
            expectedProfile: profile)
        try validate()
    }
}

/// Repository-minted operation fence. It exposes only read validation, never a
/// save callback. A typed operation must audit before constructing its witness.
@MainActor
struct SharedMediaNativeAppOperationAuthority {
    let profile: SharedMediaNativeAppProfile, writerEpoch: UUID
    private let containerID: ObjectIdentifier
    private let check: () throws -> SharedMediaNativeAppEligibility.Header
    private let auditRead: (() throws -> SharedMediaNativeAppEligibility.Header)?
    fileprivate init(container: ModelContainer, profile: SharedMediaNativeAppProfile, writerEpoch: UUID,
                     auditRead: (() throws -> SharedMediaNativeAppEligibility.Header)? = nil,
                     check: @escaping () throws -> SharedMediaNativeAppEligibility.Header) {
        containerID = ObjectIdentifier(container); self.profile = profile; self.writerEpoch = writerEpoch
        self.auditRead = auditRead; self.check = check
    }
    /// Row checkpoint for a read-only audit that full `header` checks bracket.
    /// It keeps the live grant, held store identity and exact header. It never
    /// gates a write; an authority without a borrowed root stays fully checked.
    func auditHeader(_ container: ModelContainer) throws -> SharedMediaNativeAppEligibility.Header {
        guard let auditRead else { return try header(container) }
        guard ObjectIdentifier(container) == containerID else { throw SharedMediaStorageFailure.closed }
        try Task.checkCancellation(); return try auditRead()
    }
    func header(_ container: ModelContainer) throws -> SharedMediaNativeAppEligibility.Header {
        guard ObjectIdentifier(container) == containerID else { throw SharedMediaStorageFailure.closed }
        try Task.checkCancellation(); return try check()
    }
}

/// Repository-minted V2 acquisition fence, separate from the V1 mutation grant.
@MainActor
struct SharedMediaNativeAppAcquisitionAuthority {
    let profile: SharedMediaNativeAppProfile, binding: SharedMediaNativeBinding, writerEpoch: UUID
    let settlementRequest: SharedMediaAcquisitionIntent?
    private let containerID: ObjectIdentifier
    private let check: () throws -> SharedMediaNativeAppEligibility.Header
    fileprivate init(container: ModelContainer, profile: SharedMediaNativeAppProfile, binding: SharedMediaNativeBinding,
                     writerEpoch: UUID, settlementRequest: SharedMediaAcquisitionIntent? = nil,
                     check: @escaping () throws -> SharedMediaNativeAppEligibility.Header) {
        containerID = ObjectIdentifier(container); self.profile = profile; self.binding = binding
        self.writerEpoch = writerEpoch; self.settlementRequest = settlementRequest; self.check = check
    }
    func header(_ container: ModelContainer) throws -> SharedMediaNativeAppEligibility.Header {
        guard ObjectIdentifier(container) == containerID else { throw SharedMediaStorageFailure.closed }
        if settlementRequest == nil { try Task.checkCancellation() }; return try check()
    }
}
