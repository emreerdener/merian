import Foundation
import SwiftData

/// Database facts only. Does not assert files exist or authorize their use.
struct SharedMediaNativeScopedSnapshot: Equatable, Sendable {
    let inventory: SharedMediaStorageSnapshot
    let pendingPackages: Int
    let consumers: Int64
    let receipts: Int64
    let allocations: Int64
}

/// Audits only inventory-anchored native records. Completely unanchored rows
/// cannot be distinguished from ordinary app data and are not adopted or repaired.
/// Contexts/models never survive a page await. Retained-library size is uncapped.
@MainActor
struct SharedMediaNativeScopedAudit {
    private typealias ProjectionMemo = SharedMediaNativeReleaseSurvivorProjection.Memo
    let container: ModelContainer
    private let appHeader: SharedMediaNativeAppEligibility.Header?
    private var ordinary: SharedMediaOrdinaryInspection?
    private var initialErasure = false
    private let format: SharedMediaNativeScopedFormat
    let scope: SharedMediaNativeScopeIdentity
    let expected: SharedMediaStorageSnapshot
    let check: () throws -> Void
    let betweenPages: () async throws -> Void
    private let fullBoundaryCheck: (() throws -> Void)?
    #if DEBUG
    var inspectionTrace: SharedMediaNativeDebugHooks.InspectionTrace?
    var inspectionReadFault: (() throws -> Void)?
    var inspectionPageFault: (() async throws -> Void)?
    #endif

    init(container: ModelContainer, scope: SharedMediaNativeScopeIdentity, expected: SharedMediaStorageSnapshot,
         check: @escaping () throws -> Void, betweenPages: @escaping () async throws -> Void) {
        self.init(container: container, scope: scope, expected: expected, format: .existingV1, check: check, betweenPages: betweenPages)
    }
    init(app container: ModelContainer, profile: SharedMediaNativeAppProfile, expected: SharedMediaStorageSnapshot,
         check: @escaping () throws -> Void, betweenPages: @escaping () async throws -> Void,
         fullBoundaryCheck: (() throws -> Void)? = nil) throws {
        let scope = SharedMediaNativeScopeIdentity(inventoryID: profile.inventoryID, generation: profile.generation,
            ownerID: profile.ownerID, storeIdentity: profile.storeIdentity, rootBinding: try profile.rootIdentity)
        let context = ModelContext(container); context.autosaveEnabled = false
        let header = try SharedMediaNativeAppEligibility.snapshot(context: context, scope: scope)
        guard header.inventory == expected else { throw SharedMediaStorageFailure.conflict }
        self.init(container: container, scope: scope, expected: expected, format: .appV2,
            appHeader: header, check: check, betweenPages: betweenPages, fullBoundaryCheck: fullBoundaryCheck)
    }

    private init(container: ModelContainer, scope: SharedMediaNativeScopeIdentity, expected: SharedMediaStorageSnapshot,
                 format: SharedMediaNativeScopedFormat, appHeader: SharedMediaNativeAppEligibility.Header? = nil, check: @escaping () throws -> Void, betweenPages: @escaping () async throws -> Void, fullBoundaryCheck: (() throws -> Void)? = nil) {
        self.container = container; self.scope = scope; self.expected = expected; self.format = format; self.appHeader = appHeader
        self.check = check; self.betweenPages = betweenPages; self.fullBoundaryCheck = fullBoundaryCheck
    }

    /// V1 uses the same read-fence discipline as the app audit. The caller
    /// retains capability/physical validation; this owner checks header stability.
    static func runExisting(container: ModelContainer, scope: SharedMediaNativeScopeIdentity,
                            header: @escaping () throws -> SharedMediaStorageSnapshot,
                            betweenPages: @escaping () async throws -> Void) async throws -> SharedMediaNativeScopedSnapshot {
        let expected = try header()
        let audit = Self(container: container, scope: scope, expected: expected, check: {
            guard try header() == expected else { throw SharedMediaStorageFailure.conflict }
        }, betweenPages: betweenPages)
        let result = try await audit.run()
        guard try header() == expected else { throw SharedMediaStorageFailure.conflict }
        return result
    }

    /// The audit owns header stability and diagnostic timing; the repository
    /// supplies only read validation and retains every grant and file fence.
    static func runApp(container: ModelContainer, profile: () throws -> SharedMediaNativeAppProfile,
                       header: @escaping () throws -> SharedMediaNativeAppEligibility.Header,
                       readCheckpoint: (() throws -> SharedMediaNativeAppEligibility.Header)? = nil,
                       betweenPages: @escaping () async throws -> Void,
                       configure: (inout Self) -> Void) async throws -> SharedMediaNativeScopedSnapshot {
        try await runAppRead(container: container, profile: profile, header: header,
            readCheckpoint: readCheckpoint, betweenPages: betweenPages, configure: configure, ordinary: nil)
    }

    /// Dedicated read-only app route. Mutation and recovery owners continue to
    /// enter runApp without ordinary scope and retain their strict barriers.
    static func runAppAcceptedOrdinary(container: ModelContainer, profile: () throws -> SharedMediaNativeAppProfile,
                                       header: @escaping () throws -> SharedMediaNativeAppEligibility.Header,
                                       readCheckpoint: (() throws -> SharedMediaNativeAppEligibility.Header)? = nil,
                                       betweenPages: @escaping () async throws -> Void,
                                       configure: (inout Self) -> Void) async throws -> SharedMediaNativeScopedSnapshot {
        let expected = try header(), value = try profile()
        return try await SharedMediaOrdinaryInspection.withVerified(container: container, profile: value, checkpoint: {
            guard try header() == expected else { throw SharedMediaStorageFailure.stale }
        }) { ordinary in
            try await runAppRead(container: container, profile: { value }, header: header,
                readCheckpoint: readCheckpoint, betweenPages: betweenPages, configure: configure, ordinary: ordinary)
        }
    }

    /// Capture accounting is opt-in and remains nested inside both physical
    /// and ordinary whole-store audits. It does not authorize a writer.
    static func runAppCapture(container: ModelContainer, profile: SharedMediaNativeAppProfile,
                              files: SharedMediaCaptureArtifactFiles, cleanupTarget: UUID? = nil,
                              header: @escaping () throws -> SharedMediaNativeAppEligibility.Header,
                              readCheckpoint: (() throws -> SharedMediaNativeAppEligibility.Header)? = nil,
                              betweenPages: @escaping () async throws -> Void,
                              configure: (inout Self) -> Void,
                              verified: (SharedMediaOrdinaryInspection) -> Void = { _ in }) async throws -> SharedMediaNativeScopedSnapshot {
        let expected = try header(), read = readCheckpoint ?? header
        let result = try await SharedMediaCaptureArtifactInspection.withVerifiedOrdinary(container: container, profile: profile,
            files: files, cleanupTarget: cleanupTarget, checkpoint: {
                guard try read() == expected else { throw SharedMediaStorageFailure.stale }
            }) { ordinary in
                let snapshot = try await runAppRead(container: container, profile: { profile }, header: header,
                    readCheckpoint: readCheckpoint, betweenPages: betweenPages, configure: configure, ordinary: ordinary)
                verified(ordinary)
                return snapshot
            }
        guard try header() == expected else { throw SharedMediaStorageFailure.stale }
        return result
    }

    static func verifyCaptureAdmission(container: ModelContainer, profile: SharedMediaNativeAppProfile,
                                       header: @escaping () throws -> SharedMediaNativeAppEligibility.Header,
                                       readCheckpoint: (() throws -> SharedMediaNativeAppEligibility.Header)? = nil,
                                       ordinary: SharedMediaOrdinaryInspection) async throws -> SharedMediaNativeScopedSnapshot {
        try await runAppRead(container: container, profile: { profile }, header: header,
            readCheckpoint: readCheckpoint, betweenPages: { await Task.yield() }, configure: { _ in }, ordinary: ordinary)
    }

    private static func runAppRead(container: ModelContainer, profile: () throws -> SharedMediaNativeAppProfile,
                                   header: @escaping () throws -> SharedMediaNativeAppEligibility.Header,
                                   readCheckpoint: (() throws -> SharedMediaNativeAppEligibility.Header)? = nil,
                                   betweenPages: @escaping () async throws -> Void,
                                   configure: (inout Self) -> Void, ordinary: SharedMediaOrdinaryInspection?,
                                   initialErasure: Bool = false) async throws -> SharedMediaNativeScopedSnapshot {
        let expected = try header(), profile = try profile()
        let read = readCheckpoint ?? header
        let boundary: (() throws -> Void)? = readCheckpoint.map { _ in
            { guard try header() == expected else { throw SharedMediaStorageFailure.conflict } }
        }
        #if DEBUG
        var trace: SharedMediaNativeDebugHooks.InspectionTrace?
        var readFault: (() throws -> Void)?
        var pageFault: (() async throws -> Void)?
        #endif
        var audit = try Self(app: container, profile: profile, expected: expected.inventory, check: {
            #if DEBUG
            try readFault?()
            let started = trace == nil ? nil : ContinuousClock.now
            defer { if let started { trace?.checkpoint(started.duration(to: .now)) } }
            #endif
            try Task.checkCancellation()
            guard try read() == expected else { throw SharedMediaStorageFailure.conflict }
        }, betweenPages: {
            #if DEBUG
            try await pageFault?()
            #endif
            try await betweenPages()
        }, fullBoundaryCheck: boundary)
        audit.ordinary = ordinary
        audit.initialErasure = initialErasure
        configure(&audit)
        #if DEBUG
        trace = audit.inspectionTrace; readFault = audit.inspectionReadFault; pageFault = audit.inspectionPageFault
        #endif
        let result = try await audit.run()
        guard try header() == expected else { throw SharedMediaStorageFailure.conflict }
        return result
    }

    /// The complete ready-only semantic audit precedes the erasure journal.
    /// Neither this route nor its internal inspection yields a mutation grant.
    static func runAppErasureInitial(container: ModelContainer, profile: SharedMediaNativeAppProfile,
                                     files: SharedMediaCaptureArtifactFiles?,
                                     header: @escaping () throws -> SharedMediaNativeAppEligibility.Header,
                                     betweenPages: @escaping () async throws -> Void) async throws -> SharedMediaNativeScopedSnapshot {
        if let files {
            return try await SharedMediaCaptureArtifactInspection.auditInitialErasure(container: container, profile: profile,
                files: files, header: header, betweenPages: betweenPages)
        }
        return try await SharedMediaOrdinaryInspection.auditInitialErasure(container: container, profile: profile,
            capture: nil, header: header, betweenPages: betweenPages)
    }

    /// Sibling implementation entry; the inspection's special purpose cannot
    /// escape its private factory. All page walkers and budgets remain shared.
    static func runInitialErasureRead(container: ModelContainer, profile: SharedMediaNativeAppProfile,
                                      header: @escaping () throws -> SharedMediaNativeAppEligibility.Header,
                                      betweenPages: @escaping () async throws -> Void,
                                      ordinary: SharedMediaOrdinaryInspection) async throws -> SharedMediaNativeScopedSnapshot {
        try await runAppRead(container: container, profile: { profile }, header: header,
            betweenPages: betweenPages, configure: { _ in }, ordinary: ordinary, initialErasure: true)
    }

    /// Read-only construction for the allocation owner's retained operation.
    /// Grant creation and all writes remain in AppPhotoAllocationOperations.
    static func runAllocation(container: ModelContainer, authority: SharedMediaNativeAppOperationAuthority,
                              readCheckpoint: @escaping () throws -> SharedMediaNativeAppEligibility.Header,
                              configureAudit: (inout Self) -> Void) async throws -> SharedMediaNativeAppEligibility.Header {
        #if DEBUG
        var trace: SharedMediaNativeDebugHooks.InspectionTrace?
        var readFault: (() throws -> Void)?
        var pageFault: (() async throws -> Void)?
        #endif
        let expected = try authority.header(container)
        var audit = try SharedMediaNativeScopedAudit(app: container, profile: authority.profile, expected: expected.inventory,
            check: {
                #if DEBUG
                try readFault?()
                let started = trace == nil ? nil : ContinuousClock.now
                defer { if let started { trace?.checkpoint(started.duration(to: .now)) } }
                #endif
                try Task.checkCancellation()
                guard try readCheckpoint() == expected else { throw SharedMediaStorageFailure.stale }
            }, betweenPages: {
                #if DEBUG
                try await pageFault?()
                #endif
                await Task.yield()
            }, fullBoundaryCheck: {
                guard try authority.header(container) == expected else { throw SharedMediaStorageFailure.stale }
            })
        configureAudit(&audit)
        #if DEBUG
        trace = audit.inspectionTrace; readFault = audit.inspectionReadFault; pageFault = audit.inspectionPageFault
        defer { trace?.finish() }
        #endif
        _ = try await audit.run()
        guard try authority.header(container) == expected else { throw SharedMediaStorageFailure.stale }
        return expected
    }

    private func checkBoundary() throws { try (fullBoundaryCheck ?? check)() }

    func run() async throws -> SharedMediaNativeScopedSnapshot {
        try fullBoundaryCheck?()
        if initialErasure { try requireErasurePartition() }
        let transferContext = ModelContext(container); transferContext.autosaveEnabled = false
        if let ordinary { try ordinary.requireCurrent(transferContext) } else {
            try SharedMediaStorageLookup.requireNoUnqualifiedOrdinaryTransfers(transferContext)
        }
        #if DEBUG
        inspectionTrace?.enter(.pending)
        #endif
        let count = try pending()
        try fullBoundaryCheck?()
        let id = scope.inventoryID
        var futureReferences = Set<UUID>()
        #if DEBUG
        inspectionTrace?.enter(.receipts)
        #endif
        let receipts = try await page(FetchDescriptor<SharedMediaAcquisitionReceiptRecord>(
            predicate: #Predicate { $0.inventoryID == id }, sortBy: [SortDescriptor(\.id)])) { row, context, inventory, projectionMemo in
            guard row.ownerID == scope.ownerID, row.inventoryGeneration == scope.generation else { throw SharedMediaStorageFailure.conflict }
            switch try SharedMediaNativeAcquisitionGraph.scopedReceipt(row, inventory: inventory, context: context, format: format, ordinary: ordinary, checkpoint: check) {
            case .reserved(let request), .held(let request):
                _ = try package(request.packageID, context: context, inventory: inventory, projectionMemo: projectionMemo)
                guard futureReferences.insert(request.referenceID).inserted,
                      futureReferences.count <= PhotoPreparationPolicy.maximumPackages * 2 else { throw SharedMediaStorageFailure.conflict }
            case .completed: break // Current logical owners are reached through the physical allocation below.
            case .released: break // Stripped terminal rows do not prove any physical release.
            }
        }
        if format == .appV2 {
            try await receivingPages()
        }

        #if DEBUG
        inspectionTrace?.enter(.consumers)
        #endif
        let consumers = try await page(FetchDescriptor<SharedMediaConsumerRecord>(
            predicate: #Predicate { $0.inventoryID == id }, sortBy: [SortDescriptor(\.id)])) { row, context, inventory, projectionMemo in
            guard row.ownerID == scope.ownerID, row.inventoryGeneration == scope.generation else { throw SharedMediaStorageFailure.conflict }
            _ = try package(row.packageID, context: context, inventory: inventory, projectionMemo: projectionMemo)
            if let release = try release(row.packageID, context: context, inventory: inventory, projectionMemo: projectionMemo) {
                let origin = try SharedMediaNativeReleaseOrigin.read(release.release.progress.plan, in: context)
                guard origin.rows.consumer.persistentModelID == row.persistentModelID else {
                    throw SharedMediaStorageFailure.conflict
                }
            } else if row.kindRaw == "queue", let allocation = try allocating(row.packageID, context: context, inventory: inventory) {
                _ = try SharedMediaNativeConsumerGraph.validateAllocatedReceived(row, allocation: allocation,
                    context: context, checkpoint: check)
            } else if row.kindRaw == "queue", let staged = try staged(row.packageID, context: context, inventory: inventory, projectionMemo: projectionMemo) {
                _ = try SharedMediaNativeConsumerGraph.validateStagedReceived(row, origin: staged.origin,
                    context: context, checkpoint: check)
            } else if let applied = try applied(row.packageID, context: context, inventory: inventory) {
                try applied.requireConsumerLink(row, context: context)
            } else {
                _ = try SharedMediaNativeConsumerGraph.validateScoped(row, context: context, format: format, ordinary: ordinary, checkpoint: check)
            }
        }
        #if DEBUG
        inspectionTrace?.enter(.pairs)
        #endif
        _ = try await page(FetchDescriptor<SharedMediaDerivativePairRecord>(
            predicate: #Predicate { $0.inventoryID == id }, sortBy: [SortDescriptor(\.id)])) { row, context, inventory, projectionMemo in
            try pair(row, context: context, inventory: inventory, projectionMemo: projectionMemo)
        }
        #if DEBUG
        inspectionTrace?.enter(.allocations)
        #endif
        let allocations = try await page(FetchDescriptor<SharedMediaAllocationRecord>(
            predicate: #Predicate { $0.inventoryID == id }, sortBy: [SortDescriptor(\.id)])) { row, context, inventory, projectionMemo in
            if row.namespaceRaw == SharedMediaCaptureRootJournal.namespace {
                guard format == .appV2, row.accountID == scope.ownerID, let ordinary else {
                    throw SharedMediaStorageFailure.closed
                }
                try ordinary.captureAllocation(row.id, context: context)
                return
            }
            guard row.accountID == scope.ownerID, row.namespaceRaw == SharedMediaPhotoLedger.namespace else { throw SharedMediaStorageFailure.conflict }
            try asset(row.id, context: context, inventory: inventory, projectionMemo: projectionMemo)
        }
        #if DEBUG
        inspectionTrace?.enter(.references)
        #endif
        _ = try await page(FetchDescriptor<SharedMediaAssetReferenceCountRecord>(
            predicate: #Predicate { $0.inventoryID == id }, sortBy: [SortDescriptor(\.id)])) { row, context, inventory, projectionMemo in
            guard row.ownerID == scope.ownerID, row.inventoryGeneration == scope.generation else { throw SharedMediaStorageFailure.conflict }
            try asset(row.id, context: context, inventory: inventory, projectionMemo: projectionMemo)
        }
        // Accountless inbox admission is not part of this exact native profile.
        #if DEBUG
        inspectionTrace?.enter(.inbox)
        #endif
        _ = try await page(FetchDescriptor<SharedMediaInboxSourceRecord>(
            predicate: #Predicate { $0.inventoryID == id }, sortBy: [SortDescriptor(\.id)])) { _, _, _, _ in
            throw SharedMediaStorageFailure.closed
        }
        if initialErasure { try await auditErasureReverseRows() }
        #if DEBUG
        inspectionTrace?.enter(.finalHeader)
        #endif
        try checkBoundary(); _ = try header(freshContext())
        return .init(inventory: expected, pendingPackages: count, consumers: consumers,
            receipts: receipts, allocations: allocations)
    }

    /// Whole-library deletion cannot inherit the normal reader's deliberate
    /// tolerance for unrelated, unanchored rows. Every source table must join
    /// this one inventory before it can enter the immutable erasure manifest.
    private func requireErasurePartition() throws {
        guard format == .appV2, ordinary != nil else { throw SharedMediaStorageFailure.conflict }
        try SharedMediaNativeErasureReverseAudit.requirePartition(container: container, scope: scope)
    }

    private func auditErasureReverseRows() async throws {
        let reverse = SharedMediaNativeErasureReverseAudit(scope: scope, ordinary: ordinary,
            package: { try package($0, context: $1, inventory: $2, projectionMemo: $3) },
            asset: { try asset($0, context: $1, inventory: $2, projectionMemo: $3) },
            pair: { try pair($0, context: $1, inventory: $2, projectionMemo: $3) })
        _ = try await page(FetchDescriptor<PhotoPreparationRecord>(sortBy: [SortDescriptor(\.id)]), body: reverse.audit)
        _ = try await page(FetchDescriptor<PhotoPreparationAsset>(sortBy: [SortDescriptor(\.id)]), body: reverse.audit)
        _ = try await page(FetchDescriptor<PhotoPreparationLease>(sortBy: [SortDescriptor(\.id)]), body: reverse.audit)
        _ = try await page(FetchDescriptor<PhotoPreparationReference>(sortBy: [SortDescriptor(\.id)]), body: reverse.audit)
        _ = try await page(FetchDescriptor<SharedMediaDerivativeWorkRecord>(sortBy: [SortDescriptor(\.id)]), body: reverse.audit)
        _ = try await page(FetchDescriptor<SharedMediaLeaseRecord>(sortBy: [SortDescriptor(\.id)]), body: reverse.audit)
        _ = try await page(FetchDescriptor<SharedMediaReferenceRecord>(sortBy: [SortDescriptor(\.id)]), body: reverse.audit)
        try requireErasurePartition()
    }

    private func receivingPages() async throws {
        var reverse = SharedMediaNativeReceivingReverseAudit(container: container, appHeader: appHeader,
            check: check, betweenPages: betweenPages, fullBoundaryCheck: fullBoundaryCheck,
            header: { try header($0, projectionMemo: $1) })
        #if DEBUG
        reverse.inspectionTrace = inspectionTrace
        #endif
        try await reverse.run()
    }

    private func pending() throws -> Int {
        try check()
        let projectionMemo = ProjectionMemo()
        let context = freshContext(), inventory = try header(context, projectionMemo: projectionMemo)
        let graph = try SharedMediaPendingGraph.deriveScoped(in: context, inventory: inventory, ownerID: scope.ownerID, format: format)
        guard graph.sources.isEmpty, graph.handoffs.isEmpty else { throw SharedMediaStorageFailure.closed }
        var active = 0, releasePairs = Set<UUID>()
        for row in graph.packages {
            try Task.checkCancellation(); try check()
            _ = try package(row.id, context: context, inventory: inventory, projectionMemo: projectionMemo)
            let envelope = try SharedMediaNativeDraftEnvelope.decode(row.supportingContextData)
            if let release = try release(row.id, context: context, inventory: inventory, projectionMemo: projectionMemo) {
                guard envelope.attempt == nil else { throw SharedMediaStorageFailure.conflict }
                for pair in release.pairs {
                    guard releasePairs.insert(try pair.intent().pairID).inserted else { throw SharedMediaStorageFailure.conflict }
                }
            }
            active += envelope.attempt == nil ? 0 : 1
        }
        active += graph.pairs.filter { $0.phaseRaw != "ready" && !releasePairs.contains($0.id) }.count
        guard active <= 1 else { throw SharedMediaStorageFailure.conflict }
        _ = try SharedMediaNativeAcquisitionBudget.evaluateScoped(context: context, inventory: inventory, ownerID: scope.ownerID, format: format, ordinary: ordinary, projectionMemo: projectionMemo, checkpoint: check)
        try check(); _ = try header(context, projectionMemo: projectionMemo)
        return graph.packages.count
    }

    private func package(_ id: UUID, context: ModelContext, inventory: SharedMediaInventoryRecord, projectionMemo: ProjectionMemo) throws -> PhotoPreparationRecord {
        let row = try one(context, FetchDescriptor<PhotoPreparationRecord>(predicate: #Predicate { $0.id == id }))
        guard row.ownerID == scope.ownerID else { throw SharedMediaStorageFailure.conflict }
        if let release = try release(id, context: context, inventory: inventory, projectionMemo: projectionMemo) {
            guard SharedMediaNativeAppMetadataFacts.Package(row) == release.release.state.package else {
                throw SharedMediaStorageFailure.stale
            }
            return row
        }
        if row.accountingTierRaw == "pending", let allocation = try allocating(id, context: context, inventory: inventory) {
            try allocation.requireCurrent(context: context)
            return row // Exact frozen member, consumer and quartet validated by allocation reader.
        }
        if row.accountingTierRaw == "pending", let staged = try staged(id, context: context, inventory: inventory, projectionMemo: projectionMemo) {
            guard SharedMediaNativeAppMetadataFacts.Package(row) == staged.components.package else {
                throw SharedMediaStorageFailure.stale
            }
            return row // Typed origin already validates the frozen member and quartet.
        }
        let consumer = try SharedMediaConsumerLookup.one(context, packageID: id)
        if row.accountingTierRaw == "pending" {
            let member = try one(context, FetchDescriptor<SharedMediaPendingMembershipRecord>(predicate: #Predicate { $0.id == id }))
            guard member.inventoryID == scope.inventoryID, member.inventoryGeneration == scope.generation,
                  member.ownerID == row.ownerID, member.draftGeneration == row.draftGeneration else { throw SharedMediaStorageFailure.conflict }
            try SharedMediaNativeAcquisitionGraph.scopedPendingPackage(row, inventory: inventory, context: context, format: format)
            if case .preparation(let envelope) = try SharedMediaNativeDraftEnvelope.decode(row.supportingContextData) {
                try SharedMediaNativePairPlanGraph.validate(envelope, package: row, inventory: inventory, context: context)
            }
            if let consumer {
                guard consumer.kindRaw == "queue" else { throw SharedMediaStorageFailure.conflict }
                _ = try SharedMediaNativeConsumerGraph.validateScoped(consumer, context: context, format: format, ordinary: ordinary, checkpoint: check)
            }
        } else {
            guard row.accountingTierRaw == "retained", let consumer, consumer.kindRaw != "queue" else { throw SharedMediaStorageFailure.conflict }
            if let applied = try applied(id, context: context, inventory: inventory) {
                try applied.requireConsumerLink(consumer, context: context)
            } else {
                _ = try SharedMediaNativeConsumerGraph.validateScoped(consumer, context: context, format: format, ordinary: ordinary, checkpoint: check)
            }
        }
        if let consumer {
            guard consumer.inventoryID == inventory.id, consumer.inventoryGeneration == inventory.generation,
                  consumer.ownerID == scope.ownerID else { throw SharedMediaStorageFailure.conflict }
        }
        return row
    }

    private func pair(_ row: SharedMediaDerivativePairRecord, context: ModelContext, inventory: SharedMediaInventoryRecord, projectionMemo: ProjectionMemo) throws {
        guard row.inventoryID == scope.inventoryID, row.inventoryGeneration == scope.generation,
              row.ownerID == scope.ownerID else { throw SharedMediaStorageFailure.conflict }
        let owner = try package(row.packageID, context: context, inventory: inventory, projectionMemo: projectionMemo)
        if let release = try release(row.packageID, context: context, inventory: inventory, projectionMemo: projectionMemo) {
            let ids = try release.pairs.map { try $0.intent().pairID }
            guard ids.contains(row.id) else { throw SharedMediaStorageFailure.conflict }
            // The clean live audit fetched and validated this exact row in this
            // context, including its work, reference, lease and closure joins.
            let id = row.id
            let saved = try one(context, FetchDescriptor<SharedMediaDerivativePairRecord>(predicate: #Predicate { $0.id == id }))
            guard saved.persistentModelID == row.persistentModelID else { throw SharedMediaStorageFailure.stale }
            return
        }
        guard case .preparation(let envelope) = try SharedMediaNativeDraftEnvelope.decode(owner.supportingContextData),
              try SharedMediaNativePairPlanGraph.select(envelope, pairID: row.id) != nil else { throw SharedMediaStorageFailure.conflict }
        if initialErasure, let applied = try applied(row.packageID, context: context, inventory: inventory) {
            // Applied packages have no pending membership. Validate the saved
            // historical membership and every current output/work/lease join.
            _ = try SharedMediaNativePairFileGraph.retainedState(applied, pairID: row.id,
                context: context, inventory: inventory, package: owner)
        }
    }

    private func asset(_ id: UUID, context: ModelContext, inventory: SharedMediaInventoryRecord, projectionMemo: ProjectionMemo) throws {
        if let work = try SharedMediaNativePairFileGraph.nativeWork(assetID: id, context: context) {
            let pairID = work.pairID
            let row = try one(context, FetchDescriptor<SharedMediaDerivativePairRecord>(predicate: #Predicate { $0.id == pairID }))
            try pair(row, context: context, inventory: inventory, projectionMemo: projectionMemo)
            return
        }
        let receipt = try one(context, FetchDescriptor<SharedMediaAcquisitionReceiptRecord>(predicate: #Predicate { $0.assetID == id }))
        guard receipt.inventoryID == scope.inventoryID, receipt.ownerID == scope.ownerID else { throw SharedMediaStorageFailure.conflict }
        let value = try SharedMediaNativeAcquisitionGraph.scopedReceipt(receipt, inventory: inventory, context: context, format: format, ordinary: ordinary, checkpoint: check)
        if case .completed = value {
            // The complete bidirectional audit validates every original edge.
            _ = try ordinary?.original(id, inventoryID: inventory.id, context: context, checkpoint: check)
                ?? SharedMediaNativeOriginalAccounting.audit(assetID: id, inventoryID: inventory.id, context: context, checkpoint: check)
            var query = FetchDescriptor<PhotoPreparationReference>(predicate: #Predicate { $0.assetID == id }, sortBy: [SortDescriptor(\.id)])
            query.fetchLimit = SharedMediaStoragePolicy.pageSize
            var offset = 0
            while true {
                try Task.checkCancellation(); try check(); query.fetchOffset = offset
                let refs = try context.fetch(query)
                for ref in refs {
                    try Task.checkCancellation(); try check()
                    _ = try package(ref.packageID, context: context, inventory: inventory, projectionMemo: projectionMemo)
                }
                if refs.count < SharedMediaStoragePolicy.pageSize { break }
                let (next, overflow) = offset.addingReportingOverflow(refs.count)
                guard !overflow else { throw SharedMediaStorageFailure.capacity }; offset = next
            }
        } else {
            switch value {
            case .reserved(let request), .held(let request): _ = try package(request.packageID, context: context, inventory: inventory, projectionMemo: projectionMemo)
            default: throw SharedMediaStorageFailure.conflict
            }
        }
    }

    /// Fresh-context classification, never a cached package-ID exemption.
    /// The complete live audit validates exact persisted rows before routing.
    private func release(_ packageID: UUID, context: ModelContext,
                         inventory: SharedMediaInventoryRecord, projectionMemo: ProjectionMemo) throws -> SharedMediaNativeReleaseMetadataSnapshot.Snapshot? {
        guard format == .appV2,
              let row = try SharedMediaNativeReceivingPhaseGraph.row(packageID, in: context),
              row.phaseRaw == "releasing" else { return nil }
        guard case .releasing(let snapshot) = try SharedMediaNativeReceivingCleanGraph.validate(
            .init(row), context: context, inventory: inventory, projectionMemo: projectionMemo, checkpoint: check) else {
            throw SharedMediaStorageFailure.conflict
        }
        return snapshot
    }

    private func applied(_ packageID: UUID, context: ModelContext,
                         inventory: SharedMediaInventoryRecord) throws -> SharedMediaNativePhotoAllocationSnapshot.Applied? {
        guard format == .appV2, let consumer = try SharedMediaConsumerLookup.one(context, packageID: packageID),
              SharedMediaNativeConsumerCohort.AppliedInitialFormat(rawValue: consumer.contractVersion) != nil else { return nil }
        guard let row = try SharedMediaNativeReceivingPhaseGraph.row(packageID, in: context) else {
            throw SharedMediaStorageFailure.conflict
        }
        return try .read(row, inventory: inventory, context: context, checkpoint: check)
    }

    private func allocating(_ packageID: UUID, context: ModelContext,
                            inventory: SharedMediaInventoryRecord) throws -> SharedMediaNativePhotoAllocationSnapshot? {
        guard format == .appV2,
              let row = try SharedMediaNativeReceivingPhaseGraph.row(packageID, in: context),
              row.allocationData != nil || row.allocationSHA256 != nil else { return nil }
        let hasInitial = row.initialAdmissionData != nil || row.initialAdmissionSHA256 != nil
            || row.initialCompletionData != nil || row.initialCompletionSHA256 != nil
        return try hasInitial
            ? SharedMediaNativePhotoAllocationSnapshot.readInitial(.init(row), inventory: inventory, context: context, checkpoint: check)
            : SharedMediaNativePhotoAllocationSnapshot.read(.init(row), inventory: inventory, context: context, checkpoint: check)
    }

    private func staged(_ packageID: UUID, context: ModelContext,
                        inventory: SharedMediaInventoryRecord, projectionMemo: ProjectionMemo) throws -> SharedMediaNativeReceivedReleaseSnapshot.StagedSnapshot? {
        guard format == .appV2,
              let row = try SharedMediaNativeReceivingPhaseGraph.row(packageID, in: context),
              row.releaseStartData != nil || row.releaseStartSHA256 != nil else { return nil }
        guard case .staged(let snapshot) = try SharedMediaNativeReceivingCleanGraph.validate(
            .init(row), context: context, inventory: inventory, projectionMemo: projectionMemo, checkpoint: check) else {
            throw SharedMediaStorageFailure.conflict
        }
        return snapshot
    }

    private func freshContext() -> ModelContext {
        let context = ModelContext(container); context.autosaveEnabled = false; return context
    }
    private func header(_ context: ModelContext, projectionMemo: ProjectionMemo? = nil) throws -> SharedMediaInventoryRecord {
        guard SharedMediaOpeningDiagnostics.cleanContext(container.mainContext.hasChanges) else { throw SharedMediaStorageFailure.conflict }
        try ordinary?.requireCurrent(context)
        let row = try format.header(context: context, scope: scope)
        // Bounded pending slots at every boundary; all raw slots receive a
        // separate paged reverse audit in run(). No retained-library count cap.
        if format == .appV2 {
            _ = try SharedMediaNativeReceivingCleanGraph.pending(context, inventory: row, projectionMemo: projectionMemo, checkpoint: check)
        } else {
            guard try context.fetchCount(FetchDescriptor<SharedMediaReceivingIntentRecord>()) == 0 else {
                throw SharedMediaStorageFailure.closed
            }
        }
        if let appHeader {
            guard try SharedMediaNativeAppEligibility.snapshot(context: context, scope: scope) == appHeader else { throw SharedMediaStorageFailure.conflict }
        }
        guard SharedMediaStorageSnapshot(generation: row.generation, revision: row.revision,
            phase: row.phaseRaw, cursor: row.cursor) == expected else { throw SharedMediaStorageFailure.conflict }
        return row
    }
    private func page<T: PersistentModel>(_ descriptor: FetchDescriptor<T>,
                                          body: (T, ModelContext, SharedMediaInventoryRecord, ProjectionMemo) throws -> Void) async throws -> Int64 {
        var offset = 0, total: Int64 = 0
        while true {
            try Task.checkCancellation(); try checkBoundary()
            let count = try readPage(descriptor, offset: offset, body: body)
            total = try SharedMediaStoragePolicy.add(total, Int64(count))
            // readPage's context/models are released before this suspension.
            try fullBoundaryCheck?()
            try await betweenPages(); try Task.checkCancellation(); try checkBoundary()
            _ = try header(freshContext())
            if count < SharedMediaStoragePolicy.pageSize { return total }
            let (next, overflow) = offset.addingReportingOverflow(count)
            guard !overflow else { throw SharedMediaStorageFailure.capacity }; offset = next
        }
    }
    private func readPage<T: PersistentModel>(_ descriptor: FetchDescriptor<T>, offset: Int,
                                              body: (T, ModelContext, SharedMediaInventoryRecord, ProjectionMemo) throws -> Void) throws -> Int {
        let projectionMemo = ProjectionMemo()
        let context = freshContext(), inventory = try header(context, projectionMemo: projectionMemo)
        var query = descriptor; query.fetchLimit = SharedMediaStoragePolicy.pageSize; query.fetchOffset = offset
        let rows = try context.fetch(query)
        for row in rows { try Task.checkCancellation(); try check(); try body(row, context, inventory, projectionMemo) }
        try check(); _ = try header(context, projectionMemo: projectionMemo)
        return rows.count
    }
    private func one<T: PersistentModel>(_ context: ModelContext, _ query: FetchDescriptor<T>) throws -> T {
        try SharedMediaNativePairPlanGraph.one(context, query)
    }
}
