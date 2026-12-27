import CryptoKit
import Darwin
import Foundation
import SwiftData

/// Invocation-local accounting facts backed by a live, locked capture root.
/// This scope grants no byte reads, file creation, adoption, or retirement.
@MainActor
final class SharedMediaCaptureArtifactInspection {
    let profile: SharedMediaNativeAppProfile
    let inventory: SharedMediaCaptureArtifactFiles.Inventory
    private let files: SharedMediaCaptureArtifactFiles
    private let containerID: ObjectIdentifier
    private let checkpoint: () throws -> Void
    private var active = true
    private let cleanupTarget: UUID?
    private let initialErasure: Bool

    private init(container: ModelContainer, profile: SharedMediaNativeAppProfile,
                 files: SharedMediaCaptureArtifactFiles, inventory: SharedMediaCaptureArtifactFiles.Inventory, cleanupTarget: UUID?,
                 initialErasure: Bool, checkpoint: @escaping () throws -> Void) {
        containerID = ObjectIdentifier(container); self.profile = profile
        self.files = files; self.inventory = inventory; self.checkpoint = checkpoint; self.cleanupTarget = cleanupTarget
        self.initialErasure = initialErasure
    }

    static func withVerified<T>(container: ModelContainer, profile: SharedMediaNativeAppProfile,
                                files: SharedMediaCaptureArtifactFiles, cleanupTarget: UUID? = nil, checkpoint: @escaping () throws -> Void,
                                body: (SharedMediaCaptureArtifactInspection) async throws -> T) async throws -> T {
        try await withScope(container: container, profile: profile, files: files, cleanupTarget: cleanupTarget,
            initialErasure: false, checkpoint: checkpoint, body: body)
    }

    static func withVerifiedOrdinary<T>(container: ModelContainer, profile: SharedMediaNativeAppProfile,
                                        files: SharedMediaCaptureArtifactFiles, cleanupTarget: UUID? = nil,
                                        checkpoint: @escaping () throws -> Void,
                                        body: (SharedMediaOrdinaryInspection) async throws -> T) async throws -> T {
        try await withVerified(container: container, profile: profile, files: files,
            cleanupTarget: cleanupTarget, checkpoint: checkpoint) { capture in
                try await SharedMediaOrdinaryInspection.withVerifiedCapture(container: container, profile: profile,
                    capture: capture, checkpoint: checkpoint, body: body)
            }
    }

    /// Only the aggregate erasure audit may describe a ledger-bound empty
    /// partial without a saved writer receipt. The inspection cannot escape
    /// this fixed-result factory or grant normal admission or file mutation.
    static func auditInitialErasure(container: ModelContainer, profile: SharedMediaNativeAppProfile,
                                    files: SharedMediaCaptureArtifactFiles,
                                    header: @escaping () throws -> SharedMediaNativeAppEligibility.Header,
                                    betweenPages: @escaping () async throws -> Void) async throws -> SharedMediaNativeScopedSnapshot {
        let expected = try header()
        return try await withScope(container: container, profile: profile, files: files, cleanupTarget: nil,
            initialErasure: true, checkpoint: { guard try header() == expected else { throw SharedMediaStorageFailure.stale } }) { capture in
                try await SharedMediaOrdinaryInspection.auditInitialErasure(container: container, profile: profile,
                    capture: capture, header: header, betweenPages: betweenPages)
            }
    }

    private static func withScope<T>(container: ModelContainer, profile: SharedMediaNativeAppProfile,
                                     files: SharedMediaCaptureArtifactFiles, cleanupTarget: UUID?, initialErasure: Bool,
                                     checkpoint: @escaping () throws -> Void,
                                     body: (SharedMediaCaptureArtifactInspection) async throws -> T) async throws -> T {
        let context = ModelContext(container); context.autosaveEnabled = false
        // Erasure keeps two independent full audits. Every other reader opens
        // one bracket here and closes it below, before its result can leave.
        let opening = initialErasure ? nil : try await files.open(context: context, profile: profile, checkpoint: checkpoint)
        let inventory: SharedMediaCaptureArtifactFiles.Inventory
        if let opening { inventory = opening.inventory } else {
            inventory = try await files.verify(context: context, profile: profile,
                requireExactReadyIdentity: true, checkpoint: checkpoint)
        }
        if inventory.ambiguousEmptyPartials != 0, !initialErasure {
            guard inventory.ambiguousEmptyPartials == 1, let cleanupTarget else { throw SharedMediaStorageFailure.closed }
            let target = try SharedMediaCaptureArtifactLedger.read(id: cleanupTarget, profile: profile,
                rootBindingSHA256: files.rootBindingSHA256, context: context)
            if target.request.format == .v1 {
                guard !target.request.role.rawValue.hasPrefix("source_") else { throw SharedMediaStorageFailure.closed }
                try SharedMediaCapturePreparedAttempt.requireMember(target.request, context: context,
                    phases: [.preparing, .abortingPreparation])
            }
            guard try files.inspect(target).ambiguous else { throw SharedMediaStorageFailure.closed }
        }
        let scope = Self(container: container, profile: profile, files: files, inventory: inventory,
            cleanupTarget: cleanupTarget, initialErasure: initialErasure, checkpoint: checkpoint)
        defer { scope.active = false }
        try scope.requireCurrent(context)
        let result = try await body(scope)
        let fresh = ModelContext(container); fresh.autosaveEnabled = false
        try scope.requireCurrent(fresh)
        if let opening {
            try await files.close(opening, context: fresh, profile: profile, checkpoint: checkpoint)
        } else {
            guard try await files.verify(context: fresh, profile: profile,
                requireExactReadyIdentity: true, checkpoint: checkpoint) == inventory else {
                throw SharedMediaStorageFailure.stale
            }
        }
        try scope.requireCurrent(fresh)
        return result
    }

    /// The owner retains its store/account fence. Header and held-root checks
    /// keep page work linear; full control, ledger and physical audits bracket
    /// the entire invocation.
    func requireCurrent(_ context: ModelContext) throws {
        try Task.checkCancellation()
        guard active, ObjectIdentifier(context.container) == containerID,
              !context.hasChanges, !context.container.mainContext.hasChanges else { throw SharedMediaStorageFailure.closed }
        try checkpoint(); try files.checkAuditRead()
        let scope = SharedMediaNativeScopeIdentity(inventoryID: profile.inventoryID, generation: profile.generation,
            ownerID: profile.ownerID, storeIdentity: profile.storeIdentity, rootBinding: try profile.rootIdentity)
        guard try SharedMediaNativeAppEligibility.snapshot(context: context, scope: scope) == inventory.ledger.header else {
            throw SharedMediaStorageFailure.stale
        }
    }

    func allocation(_ id: UUID, context: ModelContext) throws {
        try requireCurrent(context)
        var query = FetchDescriptor<SharedMediaOrdinaryArtifactRecord>(predicate: #Predicate { $0.allocationID == id })
        query.fetchLimit = 2
        let rows = try context.fetch(query)
        guard rows.count == 1, let row = rows.first else { throw SharedMediaStorageFailure.conflict }
        let value = try SharedMediaCaptureArtifactLedger.auditRead(id: row.id, profile: profile,
            rootBindingSHA256: files.rootBindingSHA256, context: context)
        let observed = try files.inspectAuditRead(value, byteVerifiedReadyFile: inventory.byteVerifiedReadyFiles[value.request.id])
        guard !observed.ambiguous || value.request.id == cleanupTarget || initialErasure else { throw SharedMediaStorageFailure.closed }
        try requireCurrent(context)
    }

    func includeLiability(context: ModelContext, totals: inout SharedMediaStoragePolicy.Totals) throws {
        try requireCurrent(context)
        let value = inventory.ledger
        // Partial bytes remain covered by their full reservation. Charging them
        // again would double count an interrupted writer's physical liability.
        try totals.includePhotoPhysical(
            materialized: SharedMediaStoragePolicy.add(value.materializedBytes, value.metadataBytes),
            reserved: SharedMediaStoragePolicy.add(value.reservedBytes, value.futureMetadataReservationBytes))
        try requireCurrent(context)
    }
}

/// The descriptor is transferred once and never escapes this I/O actor.
actor SharedMediaCaptureArtifactByteReader {
    private let descriptor: Int32
    init(descriptor: Int32) { self.descriptor = descriptor }
    deinit { Darwin.close(descriptor) }

    func verify(expected: SharedMediaInboxFileIdentity, request: SharedMediaCaptureArtifactRequest) throws {
        _ = try read(expected: expected, request: request, collect: false)
    }

    func read(expected: SharedMediaInboxFileIdentity, request: SharedMediaCaptureArtifactRequest, collect: Bool) throws -> Data {
        func requireIdentity() throws {
            var info = stat()
            guard fstat(descriptor, &info) == 0, info.st_mode & S_IFMT == S_IFREG, info.st_nlink == 1,
                  "\(info.st_dev):\(info.st_ino):\(info.st_size):\(info.st_mtimespec.tv_sec):\(info.st_mtimespec.tv_nsec):\(info.st_ctimespec.tv_sec):\(info.st_ctimespec.tv_nsec)" == expected.exact else {
                throw SharedMediaStorageFailure.conflict
            }
        }
        try requireIdentity()
        var hash = SHA256(), count: Int64 = 0, buffer = [UInt8](repeating: 0, count: 65_536), bytes = Data()
        while true {
            try Task.checkCancellation()
            let amount = Darwin.read(descriptor, &buffer, buffer.count)
            if amount < 0 && errno == EINTR { continue }
            guard amount >= 0 else { throw SharedMediaStorageFailure.unavailable }
            if amount == 0 { break }
            count = try SharedMediaStoragePolicy.add(count, Int64(amount))
            guard count <= request.byteCount else { throw SharedMediaStorageFailure.conflict }
            hash.update(data: buffer.prefix(amount))
            if collect { bytes.append(contentsOf: buffer.prefix(amount)) }
        }
        try Task.checkCancellation(); try requireIdentity()
        guard count == request.byteCount, hash.finalize().map({ String(format: "%02x", $0) }).joined() == request.sha256 else {
            SharedMediaOpeningDiagnostics.captureReadyFile(.contentChanged)
            throw SharedMediaStorageFailure.conflict
        }
        return bytes
    }
}

/// Bounded I/O runs away from the main actor. A recorded partial may be
/// rewritten after interruption, but its descriptor must still name that inode.
actor SharedMediaCaptureArtifactByteWriter {
    private let descriptor: Int32
    #if DEBUG
    private var pause: (@Sendable (Int) async -> Void)?
    func configurePause(_ pause: (@Sendable (Int) async -> Void)?) { self.pause = pause }
    #endif
    init(descriptor: Int32) { self.descriptor = descriptor }
    deinit { Darwin.close(descriptor) }

    func write(_ bytes: Data, expected: SharedMediaInboxFileIdentity,
               request: SharedMediaCaptureArtifactRequest) async throws {
        try Task.checkCancellation()
        var info = stat()
        guard fstat(descriptor, &info) == 0, info.st_mode & S_IFMT == S_IFREG, info.st_nlink == 1,
              "\(info.st_dev):\(info.st_ino):\(info.st_size):\(info.st_mtimespec.tv_sec):\(info.st_mtimespec.tv_nsec):\(info.st_ctimespec.tv_sec):\(info.st_ctimespec.tv_nsec)" == expected.exact,
              bytes.count == request.byteCount, SharedMediaAcquisitionEncoding.digest(bytes) == request.sha256 else {
            throw SharedMediaStorageFailure.conflict
        }
        guard ftruncate(descriptor, 0) == 0 else { throw SharedMediaStorageFailure.unavailable }
        var offset = 0
        while offset < bytes.count {
            try Task.checkCancellation()
            let count = try bytes.withUnsafeBytes { buffer -> Int in
                guard let base = buffer.baseAddress else { throw SharedMediaStorageFailure.invalid }
                return Darwin.pwrite(descriptor, base.advanced(by: offset), min(65_536, buffer.count - offset), off_t(offset))
            }
            if count < 0 && errno == EINTR { continue }
            guard count > 0 else { throw SharedMediaStorageFailure.unavailable }
            offset += count
            #if DEBUG
            await pause?(offset)
            #endif
        }
        guard fsync(descriptor) == 0 else { throw SharedMediaStorageFailure.unavailable }
        try Task.checkCancellation()
    }
}
