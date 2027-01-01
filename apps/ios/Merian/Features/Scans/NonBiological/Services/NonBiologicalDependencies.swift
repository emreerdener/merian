import SwiftData

@MainActor
struct NonBiologicalDependencies {
    let purgeExpired: @MainActor (_ modelContainer: ModelContainer) async -> Void
    let deleteRecords: @MainActor (
        _ snapshots: [NonBiologicalScanErasureSnapshot],
        _ modelContainer: ModelContainer
    ) async throws -> [String]
    let deleteFiles: @MainActor (_ paths: [String]) async -> Void
    let sendLibraryChanged: @MainActor () -> Void
    let enqueueDeletionSync: @MainActor () -> Void
    let requestRoute: @MainActor (_ route: AppRoute) -> Void
    let triggerSelectionFeedback: @MainActor () -> Void
    let triggerSuccessFeedback: @MainActor () -> Void
    let triggerErrorFeedback: @MainActor () -> Void

    init(
        purgeExpired: @escaping @MainActor (
            _ modelContainer: ModelContainer
        ) async -> Void = { _ in },
        deleteRecords: @escaping @MainActor (
            _ snapshots: [NonBiologicalScanErasureSnapshot],
            _ modelContainer: ModelContainer
        ) async throws -> [String] = { _, _ in [] },
        deleteFiles: @escaping @MainActor (_ paths: [String]) async -> Void = { _ in },
        sendLibraryChanged: @escaping @MainActor () -> Void = {},
        enqueueDeletionSync: @escaping @MainActor () -> Void = {},
        requestRoute: @escaping @MainActor (_ route: AppRoute) -> Void = { _ in },
        triggerSelectionFeedback: @escaping @MainActor () -> Void = {},
        triggerSuccessFeedback: @escaping @MainActor () -> Void = {},
        triggerErrorFeedback: @escaping @MainActor () -> Void = {}
    ) {
        self.purgeExpired = purgeExpired
        self.deleteRecords = deleteRecords
        self.deleteFiles = deleteFiles
        self.sendLibraryChanged = sendLibraryChanged
        self.enqueueDeletionSync = enqueueDeletionSync
        self.requestRoute = requestRoute
        self.triggerSelectionFeedback = triggerSelectionFeedback
        self.triggerSuccessFeedback = triggerSuccessFeedback
        self.triggerErrorFeedback = triggerErrorFeedback
    }

    static var live: Self {
        let container = AppDIContainer.shared

        return Self(
            purgeExpired: { modelContainer in
                await container.scanRepository
                    .purgeExpiredNonBiologicalScans(
                        modelContainer: modelContainer
                    )
            },
            deleteRecords: { snapshots, modelContainer in
                let account = CloudDeletionAccountWork.live
                let lease = try? account.begin()
                defer { if let lease { account.finish(lease) } }
                let actor = BackgroundDatabaseActor(
                    modelContainer: modelContainer
                )
                let payloads = snapshots.map {
                    BackgroundDatabaseActor.ScanErasurePayload(
                        id: $0.id,
                        mediaPaths: $0.mediaPaths
                    )
                }
                let result = try await actor.bulkDeleteNonBiologicalScansWithQueueCleanup(
                    payloads: payloads, requestingAccountID: lease?.session.userID
                )
                await container.offlineQueueManager.finishReanalysisErasure(result.childIDs, in: modelContainer)
                var kept = 0
                for capture in result.captureIDs {
                    let removed = await container.offlineQueueManager.finishedCaptureRemoval?(capture) ?? false
                    if !removed { kept += 1 }
                }
                guard kept == 0 else {
                    // The other scans are gone. Finish their files, then say that not all were.
                    await FileIOActor.shared.deleteFiles(at: result.localMediaPaths)
                    throw SharedMediaStorageFailure.busy
                }
                return result.localMediaPaths
            },
            deleteFiles: { paths in
                await FileIOActor.shared.deleteFiles(at: paths)
            },
            sendLibraryChanged: {
                container.appEventPublisher.send(.scanLibraryChanged)
            },
            enqueueDeletionSync: {
                Task {
                    await container.offlineQueueManager
                        .syncPendingDeletions()
                }
            },
            requestRoute: { route in
                container.appRouteCoordinator.request(
                    route,
                    source: .internalUserAction
                )
            },
            triggerSelectionFeedback: {
                container.hapticManager.triggerSelectionPulse()
            },
            triggerSuccessFeedback: {
                container.hapticManager.triggerSuccessPulse()
            },
            triggerErrorFeedback: {
                container.hapticManager.triggerErrorThump()
            }
        )
    }
}
