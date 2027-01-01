import Darwin
import Foundation
import SwiftData

/// Deletes one accepted Capture: an unfinished one, or a finished one together
/// with its library record and a request to delete the cloud copy. Every row
/// leaves in one save, together with a note naming the files still to unlink.
/// The file owner honours that note before each audit, so a crash cannot strand
/// a file. Drafts that were never accepted keep their own path.
@MainActor
enum SharedMediaCaptureRemoval {
    static let filesKey = "capture_removed_files_v1"
    static let libraryKey = "capture_removed_library_v1"
    static let pendingCode = "capture_files_removing"
    private static let maximumFiles = 512

    private struct Saved {
        let submission: SharedMediaCaptureSubmission
        var childIDs: [String] = []
        var libraryPaths: [String] = []
    }

    static func remove(scanID: UUID, finished: Bool, now: Date, container: ModelContainer,
                       authority: SharedMediaNativeAppOperationAuthority, files: SharedMediaCaptureArtifactFiles,
                       boundary: (SharedMediaCaptureReservationBoundary) throws -> Void = { _ in }) async throws -> [String] {
        let before = try authority.header(container)
        _ = try await SharedMediaCaptureBudget.evaluate(container, authority: authority, files: files, reuseUnchanged: true)
        try files.check()
        guard try authority.header(container) == before else { throw SharedMediaStorageFailure.stale }
        // A review or sync writer must not save this record back while it leaves.
        let saved = try ConfirmedSpeciesReviewPersistence.transaction {
            try save(scanID: scanID, finished: finished, now: now, before: before, container: container,
                authority: authority, files: files, boundary: boundary)
        }
        try boundary(.afterSave)
        await FileIOActor.shared.deleteFiles(at: saved.libraryPaths)
        try files.finishRemovals(container)
        SharedMediaCaptureLibraryMedia.discard(saved.submission); SharedMediaReceiptMemos.removeAll()
        try acknowledge(jobID: saved.submission.jobID, container: container)
        files.forgetAudit()
        _ = try await SharedMediaCaptureBudget.evaluate(container, authority: authority, files: files)
        return saved.childIDs
    }

    private static func save(scanID: UUID, finished: Bool, now: Date, before: SharedMediaNativeAppEligibility.Header,
                             container: ModelContainer, authority: SharedMediaNativeAppOperationAuthority,
                             files: SharedMediaCaptureArtifactFiles,
                             boundary: (SharedMediaCaptureReservationBoundary) throws -> Void) throws -> Saved {
        let context = ModelContext(container); context.autosaveEnabled = false
        let (saved, job) = try finished
            ? finishedCapture(scanID: scanID, context: context, authority: authority, files: files)
            : SharedMediaCaptureExecutionRecovery.unfinished(scanID: scanID, context: context, authority: authority, files: files)
        let submission = saved.submission, generation = submission.generation, key = scanID.uuidString.lowercased()
        let record: LocalScanRecord? = try finished ? one(context, FetchDescriptor<LocalScanRecord>(predicate: #Predicate { $0.id == key })) : nil
        guard record.map({ SharedMediaConsumerAuthority.isFinishedCapture(raw: $0.mediaAuthorityRaw, consumerID: $0.sharedMediaConsumerID) }) ?? true else {
            throw SharedMediaStorageFailure.conflict
        }
        let inventoryID = authority.profile.inventoryID
        let inventory = try one(context, FetchDescriptor<SharedMediaInventoryRecord>(predicate: #Predicate { $0.id == inventoryID }))
        let parent = try one(context, FetchDescriptor<SharedMediaOrdinarySubmissionRecord>(predicate: #Predicate { $0.id == generation }))
        let queue = try one(context, FetchDescriptor<OfflineQueuedScan>(predicate: #Predicate { $0.id == key }))
        // Includes the released rows of an earlier aborted preparation: they are
        // only meaningful beside the journal that leaves with them.
        let artifacts = try context.fetch(FetchDescriptor<SharedMediaOrdinaryArtifactRecord>(predicate: #Predicate {
            $0.recipientScanID == scanID
        }))
        let names = artifacts.flatMap { [$0.cursorKey, $0.cursorKey + ".partial"] }.sorted()
        guard names.count <= maximumFiles else { throw SharedMediaStorageFailure.capacity }
        let allocationIDs = artifacts.map(\.allocationID)
        let allocations = try context.fetch(FetchDescriptor<SharedMediaAllocationRecord>(predicate: #Predicate { allocationIDs.contains($0.id) }))
        let leases = try context.fetch(FetchDescriptor<SharedMediaLeaseRecord>(predicate: #Predicate { allocationIDs.contains($0.allocationID) }))
        let references = try context.fetch(FetchDescriptor<SharedMediaReferenceRecord>(predicate: #Predicate { allocationIDs.contains($0.allocationID) }))
        guard allocations.count == artifacts.count, leases.count == artifacts.count, references.count == artifacts.count else {
            throw SharedMediaStorageFailure.conflict
        }
        let journals = try context.fetch(FetchDescriptor<SharedMediaCaptureDraftJournalRecord>(predicate: #Predicate {
            $0.scanID == scanID || $0.id == generation
        }))
        // Another scan may still be waiting on this one's funding. Keep the same
        // cancelled job a legacy deletion keeps, without its capture identity.
        let funding = try SharedMediaCaptureFundingResolution.funding(job.metadataJSON ?? "", submission: submission)
        var fields = OfflineScanJobMetadataContract.object(from: OfflineScanJobMetadataContract.settingFunding(funding, in: nil))
        fields[filesKey] = names
        let libraryPaths = record?.capturedMediaSnapshot.localFilePaths ?? []
        let copies = libraryPaths.filter { SharedMediaCaptureLibraryMedia.isCopy($0, scanID: key) }
        guard copies.count <= maximumFiles else { throw SharedMediaStorageFailure.capacity }
        if !copies.isEmpty { fields[libraryKey] = copies }
        guard let metadata = OfflineScanJobMetadataContract.json(from: fields) else { throw SharedMediaStorageFailure.conflict }

        job.metadataJSON = metadata; job.status = .cancelled; job.nextRunAt = nil; job.updatedAt = now
        job.lastErrorCode = names.isEmpty && copies.isEmpty ? nil : pendingCode; job.lastErrorMessage = nil
        context.insert(OfflineQueueEvent(jobId: job.id, scanId: key, kind: .cancelled,
            message: finished ? "Scan was deleted locally." : "Queued scan was removed locally."))
        try context.deletePreferredGoalHint(scanId: key)
        var result = Saved(submission: submission, libraryPaths: libraryPaths)
        if let record {
            result.childIDs = try LocalScanErasure.stage(record, origin: .explicitUserDeletion,
                requestingAccountID: authority.profile.ownerID, context: context).childIDs
        }
        for row in references { context.delete(row) }
        for row in leases { context.delete(row) }
        for row in allocations { context.delete(row) }
        for row in artifacts { context.delete(row) }
        for row in journals { context.delete(row) }
        context.delete(parent); context.delete(queue)
        inventory.revision = try SharedMediaStoragePolicy.add(inventory.revision, 1)
        try boundary(.beforeSave); try Task.checkCancellation(); try files.check()
        guard try authority.header(container) == before else { throw SharedMediaStorageFailure.stale }
        files.forgetAudit()
        try SharedMediaCaptureStageRevision.save(context, scanID: scanID, authority: authority)
        return result
    }

    /// A finished scan, whether or not its originals were already released. One
    /// whose allowance is still being settled is busy: that receipt is its proof.
    private static func finishedCapture(scanID: UUID, context: ModelContext, authority: SharedMediaNativeAppOperationAuthority,
                                        files: SharedMediaCaptureArtifactFiles) throws -> (SharedMediaCaptureSubmissionReceipt.Snapshot, OfflineJobRecord) {
        let ownerID = authority.profile.ownerID
        guard let job = try context.fetchOfflineJob(id: OfflineQueueManager.scanIngestionJobId(scanId: scanID.uuidString.lowercased())),
              job.status == .complete, let raw = job.metadataJSON else { throw SharedMediaStorageFailure.closed }
        let initial = try OrdinaryInferenceCompletion.retainedInitialIdentity(metadata: raw, scanID: scanID, owner: ownerID)
        let saved = try SharedMediaCaptureAcceptedReleaseWriter.current(scanID: scanID, generation: initial.generation,
            container: context.container, authority: authority, files: files)
        guard try SharedMediaCaptureFundingReceipt.read(raw).delivered else { throw SharedMediaStorageFailure.busy }
        return (saved, job)
    }

    private static func unfinishedRemovals(_ context: ModelContext) throws -> [OfflineJobRecord] {
        let code = pendingCode, cancelled = OfflineJobStatus.cancelled.rawValue
        return try context.fetch(FetchDescriptor<OfflineJobRecord>(predicate: #Predicate {
            $0.lastErrorCode == code && $0.statusRaw == cancelled
        }))
    }

    /// Library copies named by an unfinished removal of a finished scan.
    static func removePendingCopies(in container: ModelContainer) throws {
        for job in try unfinishedRemovals(ModelContext(container)) {
            guard let scanID = job.subjectId,
                  let names = OfflineScanJobMetadataContract.object(from: job.metadataJSON)[libraryKey] as? [String] else { continue }
            SharedMediaCaptureLibraryMedia.remove(names.filter { SharedMediaCaptureLibraryMedia.isCopy($0, scanID: scanID) })
        }
    }

    /// Files named by an unfinished removal. A name is returned only while no
    /// ledger row owns it, so this can never select live media.
    static func pendingFiles(in container: ModelContainer) throws -> [String] {
        let context = ModelContext(container); context.autosaveEnabled = false
        var result: [String] = []
        for job in try unfinishedRemovals(context) {
            guard let names = OfflineScanJobMetadataContract.object(from: job.metadataJSON)[filesKey] as? [String],
                  names.count <= maximumFiles else { throw SharedMediaStorageFailure.conflict }
            let ids: [UUID] = try names.map { name in
                let token = name.hasSuffix(".partial") ? String(name.dropLast(8)) : name
                guard let id = UUID(uuidString: token), id.uuidString.lowercased() == token else { throw SharedMediaStorageFailure.conflict }
                return id
            }
            guard try context.fetchCount(FetchDescriptor<SharedMediaOrdinaryArtifactRecord>(predicate: #Predicate { ids.contains($0.id) })) == 0 else {
                throw SharedMediaStorageFailure.conflict
            }
            result.append(contentsOf: names)
        }
        return result
    }

    private static func acknowledge(jobID: String, container: ModelContainer) throws {
        let context = ModelContext(container); context.autosaveEnabled = false
        guard let job = try context.fetchOfflineJob(id: jobID), job.lastErrorCode == pendingCode else { return }
        var fields = OfflineScanJobMetadataContract.object(from: job.metadataJSON)
        fields.removeValue(forKey: filesKey); fields.removeValue(forKey: libraryKey)
        job.metadataJSON = OfflineScanJobMetadataContract.json(from: fields); job.lastErrorCode = nil
        try context.save()
    }

    private static func one<T: PersistentModel>(_ context: ModelContext, _ descriptor: FetchDescriptor<T>) throws -> T {
        var query = descriptor; query.fetchLimit = 2
        let rows = try context.fetch(query)
        guard rows.count == 1, let row = rows.first else { throw SharedMediaStorageFailure.conflict }
        return row
    }
}

extension SharedMediaCaptureArtifactFiles {
    /// Completes a saved removal whose rows are already gone. Without this, a
    /// crash between that save and the unlink would leave unowned files that
    /// every later audit must reject. Reads the store; never writes it.
    func finishRemovals(_ container: ModelContainer) throws {
        let names = try SharedMediaCaptureRemoval.pendingFiles(in: container)
        guard !names.isEmpty else { return }
        try SharedMediaCaptureRemoval.removePendingCopies(in: container)
        try check()
        var changed = false
        for name in names where try identity(name) != nil {
            guard unlinkat(child, name, 0) == 0 else { throw SharedMediaStorageFailure.unavailable }
            changed = true
        }
        guard changed else { return }
        forgetAudit()
        guard fsync(child) == 0 else { throw SharedMediaStorageFailure.unavailable }
        try check()
    }
}

extension SharedMediaStorageFileOwner {
    /// An interrupted removal of the only capture leaves no row that would lead
    /// the next open through a capture audit. Its files must go before the root
    /// can be proven empty, or every later open would reject them.
    func finishCaptureRemovals(_ container: ModelContainer, authority: SharedMediaNativeBootstrapAuthority) async throws {
        guard try !SharedMediaCaptureRemoval.pendingFiles(in: container).isEmpty else { return }
        try await withCaptureArtifactFiles(authority: authority) { try $0.finishRemovals(container) }
    }
}
