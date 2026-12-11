import Foundation
import SwiftData

/// The accepted scan keeps its account lease until the request and its local
/// settlement have both terminated. No file descriptor or storage grant lives here.
@MainActor
final class SharedMediaCaptureNetworkWork {
    typealias Validation = @MainActor @Sendable () throws -> Void
    private(set) var activeScanID: UUID?
    private var active: UUID?
    private var cancel: (() -> Void)?
    private var join: (() async -> Void)?
    private var closed = false
    private(set) var stageRevision: SharedMediaCaptureStageRevision?

    var isActive: Bool { active != nil }

    func run<T: Sendable>(scanID: UUID, account: PhotoOriginalPreparationOwner.AccountAccess,
                          validateLease: @escaping @MainActor (AccountBoundWorkLease) throws -> Void,
                          _ body: @escaping @MainActor (@escaping Validation) async throws -> T) async throws -> T {
        try Task.checkCancellation()
        guard !closed else { throw SharedMediaStorageFailure.closed }
        guard active == nil else { throw SharedMediaStorageFailure.busy }
        let lease = try account.begin()
        let id = UUID()
        active = id
        activeScanID = scanID
        let validate: Validation = { [self] in
            guard !closed, active == id else { throw SharedMediaStorageFailure.closed }
            try validateLease(lease)
        }
        let task = Task { @MainActor in
            defer {
                account.finish(lease)
                active = nil
                activeScanID = nil
                cancel = nil
                join = nil
                stageRevision = nil
            }
            try validate()
            let result = try await body(validate)
            try validate()
            return result
        }
        cancel = { task.cancel() }
        join = { _ = await task.result }
        return try await withTaskCancellationHandler {
            try await task.value
        } onCancel: { task.cancel() }
    }

    func close() {
        closed = true
        cancel?()
    }

    func waitForTermination() async { await join?() }

    /// A separate witness is issued for each member upload. Only a successfully
    /// read-back foreground change under this same owner can advance its header.
    func beginStage(scanID: UUID, header: SharedMediaNativeAppEligibility.Header) throws -> SharedMediaCaptureStageRevision {
        guard activeScanID == scanID, !closed else { throw SharedMediaStorageFailure.closed }
        let witness = SharedMediaCaptureStageRevision(scanID: scanID, header: header)
        stageRevision = witness
        return witness
    }
}

@MainActor
final class SharedMediaCaptureStageRevision {
    typealias Header = SharedMediaNativeAppEligibility.Header
    let scanID: UUID
    private(set) var header: Header

    fileprivate init(scanID: UUID, header: Header) { self.scanID = scanID; self.header = header }

    /// Scoped by the native owner's scan persistence lock. Idempotent reads and
    /// replays do not call save. Every observed edge is one synchronous commit.
    struct LocalWriter {
        let scanID: UUID
        let network: SharedMediaCaptureNetworkWork
    }
    @TaskLocal static var localWriter: LocalWriter?

    static func save(_ context: ModelContext, scanID: UUID, authority: SharedMediaNativeAppOperationAuthority) throws {
        guard let writer = localWriter, writer.scanID == scanID, let revision = writer.network.stageRevision,
              revision.scanID != scanID else { try context.save(); return }
        let before = try authority.header(context.container)
        let successor = try SharedMediaNativeAppMetadataFacts.successor(before)
        let inventories = context.changedModelsArray.compactMap { $0 as? SharedMediaInventoryRecord }
        guard inventories.count == 1, inventories[0].revision == successor.inventory.revision else {
            throw SharedMediaStorageFailure.stale
        }
        try context.save()
        if revision.header == before, (try? authority.header(context.container)) == successor {
            revision.header = successor
        }
    }
}
