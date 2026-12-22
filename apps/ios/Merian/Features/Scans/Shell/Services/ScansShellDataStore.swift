import SwiftData

@MainActor
struct ScansShellDataStore {
    struct Dependencies {
        let eradicateScan: @MainActor (
            _ record: LocalScanRecord,
            _ modelContext: ModelContext
        ) -> Void

        @MainActor
        static var live: Self {
            let repository = AppDIContainer.shared.scanRepository
            return Self(
                eradicateScan: { record, modelContext in
                    repository.eradicateScan(
                        record: record,
                        modelContext: modelContext
                    )
                }
            )
        }
    }

    struct QueuedSnapshotResult {
        let snapshots: [QueuedScanSnapshot]
        let fetchedCount: Int
        let completedCount: Int
        let stateSummary: String
        let visibleIDSummary: String
    }

    private let dependencies: Dependencies

    init(dependencies: Dependencies? = nil) {
        self.dependencies = dependencies ?? .live
    }

    /// Reads the live queue through a fresh context and projects every row to a
    /// value snapshot before SwiftData can detach a deleted backing model.
    func queuedSnapshots(
        in modelContainer: ModelContainer,
        captures: CaptureLibraryDraftStore.Projection = .init()
    ) -> QueuedSnapshotResult {
        let readContext = ModelContext(modelContainer)
        let firstNonRunnableRaw = ScanQueueState.externalImport.rawValue
        let descriptor = FetchDescriptor<OfflineQueuedScan>(
            predicate: #Predicate<OfflineQueuedScan> {
                $0.scanStateRaw < firstNonRunnableRaw || $0.queueNeedsAttention
            },
            sortBy: [SortDescriptor(\.timestamp, order: .reverse)]
        )
        let fetched = (try? readContext.fetch(descriptor)) ?? []
        let queuedIDs = fetched.map(\.id)

        let drafts = captures.drafts.map { draft in
            var value = Self.snapshot(draft: draft)
            value.previewSource = captures.previewSources[value.id]
            return value
        }
        let candidateIDs = queuedIDs + drafts.map(\.id)

        let completedIDs: Set<String>
        if candidateIDs.isEmpty {
            completedIDs = []
        } else {
            let recordDescriptor = FetchDescriptor<LocalScanRecord>(
                predicate: #Predicate<LocalScanRecord> {
                    candidateIDs.contains($0.id)
                }
            )
            completedIDs = Set(
                ((try? readContext.fetch(recordDescriptor)) ?? []).map(\.id)
            )
        }

        let visibleQueuedScans = fetched.filter {
            ($0.permitsOrdinaryInference || $0.isNativeCapture)
                && !completedIDs.contains($0.id)
        }
        let queuedIDSet = Set(queuedIDs)
        let visibleDrafts = drafts.filter {
            !queuedIDSet.contains($0.id) && !completedIDs.contains($0.id)
        }
        let queuedSnapshots = visibleQueuedScans.map { scan in
            var value = Self.snapshot(from: scan)
            if scan.isNativeCapture {
                value.supportsQueueActions = false
                value.previewSource = captures.previewSources[scan.id.lowercased()]
            }
            return value
        }
        let snapshots = (queuedSnapshots + visibleDrafts).sorted {
            $0.timestamp > $1.timestamp
        }

        return QueuedSnapshotResult(
            snapshots: snapshots,
            fetchedCount: fetched.count,
            completedCount: completedIDs.count,
            stateSummary: Dictionary(grouping: fetched, by: \.scanStateRaw)
                .map { "\($0.key):\($0.value.count)" }
                .sorted()
                .joined(separator: ","),
            visibleIDSummary: snapshots.map(\.id).joined(separator: ",")
        )
    }

    func biologicalRecords(in modelContext: ModelContext) -> [LocalScanRecord] {
        let descriptor = FetchDescriptor<LocalScanRecord>(
            predicate: #Predicate<LocalScanRecord> {
                $0.isBiological == true
            },
            sortBy: [SortDescriptor(\.timestamp, order: .reverse)]
        )
        return (try? modelContext.fetch(descriptor)) ?? []
    }

    func selectedRecords(
        ids: Set<String>,
        limit: Int,
        in modelContext: ModelContext
    ) -> [LocalScanRecord] {
        let selectedIDs = Array(ids)
        guard !selectedIDs.isEmpty else { return [] }

        var descriptor = FetchDescriptor<LocalScanRecord>(
            predicate: #Predicate<LocalScanRecord> {
                selectedIDs.contains($0.id)
            },
            sortBy: [SortDescriptor(\.timestamp, order: .reverse)]
        )
        descriptor.fetchLimit = min(selectedIDs.count, limit)
        return (try? modelContext.fetch(descriptor)) ?? []
    }

    func delete(
        records: [LocalScanRecord],
        in modelContext: ModelContext
    ) {
        for record in records {
            dependencies.eradicateScan(record, modelContext)
        }
    }

    /// An Identify request is waiting for its turn. Anything else waits for the
    /// person, so it uses the tile's existing needs-attention state.
    private static func snapshot(
        draft: CaptureInitialDraftAccess.Entry
    ) -> QueuedScanSnapshot {
        let isRequested = draft.receipt?.value.identifyIntent != nil
        return QueuedScanSnapshot(
            id: draft.identity.scanID.uuidString.lowercased(),
            imagePath: nil,
            capturedMediaJSON: nil,
            queueState: .pending,
            timestamp: draft.date ?? .distantPast,
            queueNextRetryAt: nil,
            queueLastErrorMessage: nil,
            queueNeedsAttention: !isRequested,
            approximateQueuedBytes: 0,
            captureDraft: draft,
            previewSource: nil,
            supportsQueueActions: false
        )
    }

    private static func snapshot(
        from queuedScan: OfflineQueuedScan
    ) -> QueuedScanSnapshot {
        let capturedMediaItems = queuedScan.serializedCapturedMediaItems
        return QueuedScanSnapshot(
            id: queuedScan.id,
            imagePath: queuedScan.coverImagePath,
            capturedMediaJSON: CapturedMediaSnapshot(
                items: capturedMediaItems
            ).jsonString,
            queueState: queuedScan.queueState,
            timestamp: queuedScan.timestamp,
            queueNextRetryAt: queuedScan.queueNextRetryAt,
            queueLastErrorMessage: queuedScan.queueLastErrorMessage,
            queueNeedsAttention: queuedScan.queueNeedsAttention,
            approximateQueuedBytes: OfflineQueueStoragePolicy.queuedMediaBytes(
                mediaItems: capturedMediaItems,
                inferenceImagePaths: queuedScan.inferenceImagePaths
            )
        )
    }
}
