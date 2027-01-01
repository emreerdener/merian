import Foundation
import SwiftData

/// Current physical liabilities and logical pending packages under a live root
/// and account fence. Both parent reservation and child writes use this audit.
@MainActor
enum SharedMediaCaptureBudget {
    /// `reuseUnchanged` belongs only on an audit that precedes a write. The
    /// borrow must already hold an audit of this exact header and these exact
    /// files. Every audit after a save stays fresh.
    static func evaluate(_ container: ModelContainer, authority: SharedMediaNativeAppOperationAuthority,
                         files: SharedMediaCaptureArtifactFiles, cleanupTarget: UUID? = nil,
                         verifyAdmissionGraph: Bool = false, reuseUnchanged: Bool = false,
                         readCheckpoint: (() throws -> SharedMediaNativeAppEligibility.Header)? = nil) async throws
        -> SharedMediaStoragePolicy.Totals {
        let header = try authority.header(container)
        if reuseUnchanged, cleanupTarget == nil, let saved = try files.unchangedAudit(header: header),
           let totals = saved.totals, saved.graph != nil || !verifyAdmissionGraph {
            return totals
        }
        files.forgetAudit()
        let physical = cleanupTarget == nil ? files.physicalStamp() : nil
        let read = readCheckpoint ?? { try authority.auditHeader(container) }
        func check() throws {
            guard try read() == header else { throw SharedMediaStorageFailure.stale }
        }
        var graph: SharedMediaNativeScopedSnapshot?
        let result = try await SharedMediaCaptureArtifactInspection.withVerifiedOrdinary(container: container, profile: authority.profile,
            files: files, cleanupTarget: cleanupTarget, checkpoint: check) { ordinary in
            if verifyAdmissionGraph {
                graph = try await SharedMediaNativeScopedAudit.verifyCaptureAdmission(container: container, profile: authority.profile,
                    header: { try authority.header(container) }, readCheckpoint: read, ordinary: ordinary)
            }
            return try totals(container, profile: authority.profile, files: files, ordinary: ordinary, check: check)
        }
        // Row checks above are read-only. This full check closes the bracket
        // before any caller can use the totals to admit a write.
        guard try authority.header(container) == header else { throw SharedMediaStorageFailure.stale }
        files.rememberAudit(header: header, totals: result, graph: graph, before: physical)
        return result
    }

    /// The complete native graph audit. It also derives the totals inside the
    /// same bracket, so a following budget need not audit the root again. Totals
    /// that cannot be derived stay absent; the budget then reports the reason.
    static func auditGraph(_ container: ModelContainer, authority: SharedMediaNativeAppOperationAuthority,
                           files: SharedMediaCaptureArtifactFiles, reuseUnchanged: Bool = false,
                           betweenPages: @escaping () async throws -> Void = { await Task.yield() },
                           configure: (inout SharedMediaNativeScopedAudit) -> Void = { _ in }) async throws -> SharedMediaNativeScopedSnapshot {
        try await auditGraph(container, profile: authority.profile, files: files, reuseUnchanged: reuseUnchanged,
            header: { try authority.header(container) }, readCheckpoint: { try authority.auditHeader(container) },
            betweenPages: betweenPages, configure: configure)
    }

    static func auditGraph(_ container: ModelContainer, profile: SharedMediaNativeAppProfile,
                           files: SharedMediaCaptureArtifactFiles, reuseUnchanged: Bool = false,
                           header current: @escaping () throws -> SharedMediaNativeAppEligibility.Header,
                           readCheckpoint read: @escaping () throws -> SharedMediaNativeAppEligibility.Header,
                           betweenPages: @escaping () async throws -> Void,
                           configure: (inout SharedMediaNativeScopedAudit) -> Void) async throws -> SharedMediaNativeScopedSnapshot {
        let header = try current()
        if reuseUnchanged, let graph = try files.unchangedAudit(header: header)?.graph { return graph }
        files.forgetAudit()
        let physical = files.physicalStamp()
        var budget: SharedMediaStoragePolicy.Totals?
        let result = try await SharedMediaNativeScopedAudit.runAppCapture(container: container, profile: profile,
            files: files, header: current, readCheckpoint: read, betweenPages: betweenPages,
            configure: configure, verified: { ordinary in
                budget = try? totals(container, profile: profile, files: files, ordinary: ordinary, check: {
                    guard try read() == header else { throw SharedMediaStorageFailure.stale }
                })
            })
        guard try current() == header else { throw SharedMediaStorageFailure.stale }
        files.rememberAudit(header: header, totals: budget, graph: result, before: physical)
        return result
    }

    private static func totals(_ container: ModelContainer, profile: SharedMediaNativeAppProfile,
                               files: SharedMediaCaptureArtifactFiles, ordinary: SharedMediaOrdinaryInspection,
                               check: () throws -> Void) throws -> SharedMediaStoragePolicy.Totals {
        let context = ModelContext(container); context.autosaveEnabled = false
        let inventory = try inventory(context, profile: profile)
        var totals = try SharedMediaNativeAcquisitionBudget.evaluateScoped(context: context, inventory: inventory,
            ownerID: profile.ownerID, format: .appV2, ordinary: ordinary, checkpoint: check).totals
        // The read audit charges physical liabilities once.
        // Admission additionally enforces per-observation and
        // pending-package limits, including prior artifacts.
        let journals = try SharedMediaCaptureDraftJournalReceipt.inventory(context: context, profile: profile,
            rootBindingSHA256: files.rootBindingSHA256, checkpoint: check, rowCheckpoint: check)
        var packages = journals.packages, offset = 0
        // Synchronous rows between two full page checks. See the capture audit.
        func rowCheck() throws {
            try Task.checkCancellation()
            guard !context.hasChanges, !container.mainContext.hasChanges else { throw SharedMediaStorageFailure.stale }
        }
        var query = FetchDescriptor<SharedMediaOrdinaryArtifactRecord>(sortBy: [SortDescriptor(\.cursorKey)])
        query.fetchLimit = SharedMediaStoragePolicy.pageSize
        while true {
            try check(); query.fetchOffset = offset
            let rows = try context.fetch(query)
            for row in rows {
                try rowCheck()
                let value = try SharedMediaCaptureArtifactLedger.auditReceipt(row), request = value.request
                if value.retirement != nil { continue }
                let generation = request.submissionGeneration, scan = request.scanID
                var parents = FetchDescriptor<SharedMediaOrdinarySubmissionRecord>(predicate: #Predicate {
                    $0.submissionGeneration == generation || $0.recipientScanID == scan
                })
                parents.fetchLimit = 2
                let found = try context.fetch(parents)
                if !found.isEmpty {
                    guard found.count == 1, found.first?.formatRaw == SharedMediaCaptureSubmission.Format.v1.rawValue else {
                        throw SharedMediaStorageFailure.conflict
                    }
                    // Reserved parent packages were already included by the
                    // scoped budget. Accepted retained cohorts are not pending.
                    continue
                }
                packages[request.scanID] = try SharedMediaStoragePolicy.add(packages[request.scanID, default: 0],
                    unboundPackageBytes(request))
                guard packages.count <= PhotoPreparationPolicy.maximumCaptures else { throw SharedMediaStorageFailure.capacity }
            }
            if rows.count < SharedMediaStoragePolicy.pageSize { break }
            offset += rows.count
        }
        for (id, bytes) in packages { try totals.includeCapturePackage(id: id, bytes: bytes) }
        return totals
    }

    nonisolated static func unboundPackageBytes(_ request: SharedMediaCaptureArtifactRequest) throws -> Int64 {
        let headroom = Int64(try request.encoded().count + 64 + SharedMediaCaptureArtifactRequest.maximumEnvelopeBytes + 64 + 160
            + SharedMediaCaptureRemoteStage.maximumBytes + 64)
        return try SharedMediaStoragePolicy.add(request.byteCount, headroom)
    }

    private static func inventory(_ context: ModelContext, profile: SharedMediaNativeAppProfile) throws -> SharedMediaInventoryRecord {
        let id = profile.inventoryID
        let result = try one(context, FetchDescriptor<SharedMediaInventoryRecord>(predicate: #Predicate { $0.id == id }))
        guard try SharedMediaNativeAppEligibility.profile(result) == profile else { throw SharedMediaStorageFailure.stale }
        return result
    }
    private static func one<T: PersistentModel>(_ context: ModelContext, _ descriptor: FetchDescriptor<T>) throws -> T {
        var query = descriptor; query.fetchLimit = 2
        let rows = try context.fetch(query)
        guard rows.count == 1, let row = rows.first else { throw SharedMediaStorageFailure.conflict }
        return row
    }
}
