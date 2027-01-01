import Foundation
import os
import SwiftData

/// Account erasure's local persistence and preference boundary. Repository
/// composition resets projections only after the complete erasure succeeds.
@MainActor
enum ScanLibraryPurgeService {
    static func deleteNamedFiles(_ paths: [String]) async {
        await FileIOActor.shared.deleteFiles(at: paths)
    }

    static func purge(
        modelContext: ModelContext,
        userDefaults: UserDefaults,
        resetRuntimeState: @MainActor () -> Void,
        sharedMedia: SharedMediaLibraryPurgeRequest? = nil,
        erasePhotoPreparation: (@MainActor () async throws -> Void)? = nil,
        validateAuthorization: @MainActor () -> Bool = { true },
        eraseMedia: @MainActor ([String]) async -> Void = deleteNamedFiles,
        eraseReanalysis: @MainActor () async throws -> Void = {
            try ObservationReanalysisFileStore(documents: .documentsDirectory).purgeNamespace()
        }
    ) async -> Bool {
        guard validateAuthorization() else { return false }
        let cleanup = OfflineQueueManager.shared.reanalysisErasureOwner
        var suspended = false
        defer { if suspended { cleanup.resumeAfterLibraryPurge() } }
        var completion: SharedMediaPurgeCompletion?
        do {
            if let sharedMedia {
                try sharedMedia.owner.validatePurgeTarget(in: modelContext)
                completion = try await sharedMedia.owner.purgeWholeLibrary(resetID: sharedMedia.resetID) {
                    await cleanup.suspendForLibraryPurge()
                    suspended = true
                }
                try completion?.validate(in: modelContext)
            } else {
                // Without the exact owner, fail before any unrelated callback.
                guard try !SharedMediaStorageRepository.hasLiabilities(in: modelContext),
                      try !SharedMediaStorageRepository.hasLiabilities(in: ModelContext(modelContext.container)) else { return false }
                await cleanup.suspendForLibraryPurge()
                suspended = true
            }
        } catch { return false }
        guard validateAuthorization() else { return false }
        do {
            let hasP1Namespace = FileManager.default.fileExists(atPath:
                URL.documentsDirectory.appendingPathComponent("PhotoPreparation").path)
            if let completion {
                guard !hasP1Namespace else { throw PhotoPreparationFailure.cleanupPending }
                try completion.validate(in: modelContext)
            } else if let erasePhotoPreparation {
                try await erasePhotoPreparation()
                guard try !PhotoPreparationRepository.hasLiabilities(in: ModelContext(modelContext.container)) else {
                    throw PhotoPreparationFailure.cleanupPending
                }
            } else if try PhotoPreparationRepository.hasLiabilities(in: modelContext) || hasP1Namespace {
                throw PhotoPreparationFailure.cleanupPending
            }
            guard validateAuthorization() else { return false }
            // The rows hold the only names of these files, so the files go
            // first. A retry after a crash reads the same rows and repeats.
            await eraseMedia(try mediaPaths(in: modelContext.container))
            guard validateAuthorization() else { return false }
            try modelContext.delete(model: CapturedMediaEntry.self)
            try modelContext.delete(model: LocalAnalysisStateRecord.self)
            try modelContext.delete(model: LocalAnalysisRecord.self)
            try modelContext.delete(model: LocalScanRecord.self)
            try modelContext.delete(model: ScanCollection.self)
            try modelContext.delete(model: OfflineQueuedScan.self)
            try modelContext.delete(model: ActiveOfflineQueuedScanGoalHint.self)
            try modelContext.delete(model: PendingCloudDeletionTask.self)
            try modelContext.delete(model: UserSpeciesPreference.self)
            try modelContext.delete(model: OfflineJobRecord.self)
            try modelContext.delete(model: OfflineQueueEvent.self)
            try modelContext.save()
        } catch {
            modelContext.rollback()
            AppDIContainer.shared.appEventPublisher.send(.scanLibraryChanged)
            MerianLog.data.error("🚨 Failed to erase local ModelContainer: \(error.localizedDescription, privacy: .private)")
            return false
        }

        guard validateAuthorization() else { return false }
        do {
            // Auth transition/recovery barriers remain held across this suspension.
            // Failure after the row commit keeps the durable cleanup marker for an idempotent retry.
            try await eraseReanalysis()
        } catch {
            AppDIContainer.shared.appEventPublisher.send(.scanLibraryChanged)
            MerianLog.data.error("Private reanalysis erasure remains pending; retaining account cleanup barrier.")
            return false
        }

        guard validateAuthorization(), AccountScopedPreferences.purgeAndVerify(
            userDefaults: userDefaults
        ) else {
            AppDIContainer.shared.appEventPublisher.send(.scanLibraryChanged)
            MerianLog.data.error(
                "Failed to verify account-scoped preference cleanup."
            )
            return false
        }

        LocalScanMediaRecoveryResolver.resetRegisteredRecoveryMappings()
        resetRuntimeState()
        AppDIContainer.shared.appEventPublisher.send(.scanLibraryChanged)
        MerianLog.data.debug(
            "✅ Successfully purged SwiftData, private reanalysis files and account-scoped preferences."
        )
        return true
    }

    /// Every file on this device that a saved or queued scan names.
    private static func mediaPaths(in container: ModelContainer) throws -> [String] {
        var paths: Set<String> = []
        try visit(container, sortBy: SortDescriptor(\LocalScanRecord.id)) { scan in
            paths.formUnion(scan.capturedMediaSnapshot.localFilePaths)
            if let cover = scan.coverImagePath { paths.formUnion(StoredMediaReference(legacyPath: cover).localFilePaths) }
        }
        try visit(container, sortBy: SortDescriptor(\OfflineQueuedScan.id)) { scan in
            paths.formUnion(scan.capturedMediaSnapshot.localFilePaths)
            for path in (scan.inferenceImagePaths ?? []) + [scan.coverImagePath].compactMap({ $0 }) {
                paths.formUnion(StoredMediaReference(legacyPath: path).localFilePaths)
            }
        }
        return paths.sorted()
    }

    /// A fresh context per page releases its decoded media before the next one.
    private static func visit<Row: PersistentModel>(_ container: ModelContainer, sortBy: SortDescriptor<Row>,
                                                    body: (Row) -> Void) throws {
        var query = FetchDescriptor<Row>(sortBy: [sortBy])
        query.fetchLimit = 100
        var offset = 0
        while true {
            query.fetchOffset = offset
            let context = ModelContext(container)
            let rows = try context.fetch(query)
            rows.forEach(body)
            guard rows.count == 100 else { return }
            offset += rows.count
        }
    }
}

/// Explicit reset request. Live composition remains absent until all producer
/// registrations and the outer Auth transition barrier are integrated.
@MainActor
struct SharedMediaLibraryPurgeRequest {
    let owner: SharedMediaInboxOwner
    let resetID: UUID
}
