import Foundation
import Observation
import SwiftData
import UIKit

/// The complete authority Capture lends to Scans for unfinished captures.
@MainActor
struct CaptureLibraryDraftActions {
    typealias Entry = CaptureInitialDraftAccess.Entry
    typealias Source = SharedMediaCaptureDraftSourceInput

    let read: @MainActor (ModelContainer) -> CaptureLibraryDraftStore.Projection
    let open: @MainActor (Entry) -> Bool
    let discard: @MainActor (Entry) async -> Bool
    let preview: @MainActor (UUID) -> UIImage?
    let loadPreviews: @MainActor ([Source]) async -> Void
}

/// Lists journals without opening or auditing native media. These values are
/// presentation hints; opening or discarding an entry revalidates its receipt.
@Observable @MainActor
final class CaptureLibraryDraftStore {
    typealias Entry = CaptureInitialDraftAccess.Entry
    typealias Source = SharedMediaCaptureDraftSourceInput

    struct Projection {
        var drafts: [Entry] = []
        /// First ready photo for each retained capture, keyed by lowercase scan ID.
        var previewSources: [String: Source] = [:]
    }

    private struct Cached {
        let revision: Int64
        let receipt: SharedMediaCaptureDraftJournalReceipt.Snapshot
    }

    private(set) var previews: [UUID: UIImage] = [:]
    @ObservationIgnored private var cache: [UUID: Cached] = [:]
    @ObservationIgnored private var cachedOwner: UUID?
    @ObservationIgnored private var attempted: Set<UUID> = []
    @ObservationIgnored private var isLoading = false
    static let previewBatch = 8
    static let previewDimension: CGFloat = 600
    static let previewRetries = 5
    static let previewRetryDelay: Duration = .seconds(3)

    func projection(container: ModelContainer, ownerID: UUID, openGeneration: UUID?, parked: [Entry]) -> Projection {
        if cachedOwner != ownerID { reset(ownerID) }
        let context = ModelContext(container); context.autosaveEnabled = false
        var query = FetchDescriptor<SharedMediaCaptureDraftJournalRecord>(predicate: #Predicate { $0.ownerID == ownerID })
        // Refreshes repeat while work is queued. Load a journal body only when
        // its revision is new.
        query.propertiesToFetch = [\.id, \.revision]
        guard let rows = try? context.fetch(query) else { return .init() }
        var result = Projection(), current: [UUID: Cached] = [:], durable: Set<UUID> = []
        for row in rows {
            let receipt: SharedMediaCaptureDraftJournalReceipt.Snapshot
            if let cached = cache[row.id], cached.revision == row.revision {
                receipt = cached.receipt
            } else if let decoded = try? SharedMediaCaptureDraftJournalReceipt.decode(row) {
                receipt = decoded
            } else {
                SharedMediaOpeningDiagnostics.failure(SharedMediaStorageFailure.conflict, at: .retainedDraftOpen)
                continue
            }
            current[row.id] = .init(revision: row.revision, receipt: receipt)
            durable.insert(row.id)
            let value = receipt.value
            guard value.phase != .released else { continue }
            if let photo = Self.previewPhoto(value) { result.previewSources[value.scanID.uuidString.lowercased()] = photo.source }
            guard value.phase != .accepted, value.generation != openGeneration,
                  value.sources.contains(where: { !$0.state.isTerminal }) else { continue }
            result.drafts.append(.init(receipt: receipt))
        }
        cache = current
        let listed = Set(result.previewSources.values.map(\.id))
        if previews.keys.contains(where: { !listed.contains($0) }) { previews = previews.filter { listed.contains($0.key) } }
        result.drafts += parked.filter { !durable.contains($0.id) && $0.id != openGeneration }
        return result
    }

    /// The picture is already in memory when a request is accepted. Stored
    /// originals cannot be read back during the upload and identification that
    /// this tile waits for.
    func remember(_ capture: StagedCapture, journal: SharedMediaCaptureDraftJournal, ownerID: UUID) {
        guard let photo = Self.previewPhoto(journal),
              let image = capture.images.first(where: { $0.original.id == photo.itemID })?.uiImage else { return }
        if cachedOwner != ownerID { reset(ownerID) }
        previews[photo.source.id] = image
        attempted.insert(photo.source.id)
    }

    /// One bounded audit covers a batch. Contention retries a few times; an
    /// unreadable source keeps its placeholder.
    func loadPreviews(_ sources: [Source], owner: @MainActor () async throws -> SharedMediaNativeOriginalOwner) async {
        guard let account = cachedOwner else { return }
        do {
            // A replaced list cancels its predecessor, which may still be
            // returning the root.
            while isLoading { try await Task.sleep(for: .milliseconds(100)) }
            isLoading = true
            defer { isLoading = false }
            var remainingRetries = Self.previewRetries
            while cachedOwner == account {
                try Task.checkCancellation()
                let missing = Array(sources.filter { !attempted.contains($0.id) }.prefix(Self.previewBatch))
                guard !missing.isEmpty else { return }
                do {
                    let images = try await owner().readAppCapturePreviews(missing, maxDimension: Self.previewDimension)
                    guard cachedOwner == account else { return }
                    for (id, value) in images { previews[id] = UIImage(cgImage: value.cgImage) }
                    attempted.formUnion(missing.map(\.id))
                } catch where !Task.isCancelled && remainingRetries > 0 {
                    remainingRetries -= 1
                    try await Task.sleep(for: Self.previewRetryDelay)
                }
            }
        } catch {
            if !Task.isCancelled { SharedMediaOpeningDiagnostics.failure(error, at: .retainedDraftOpen) }
        }
    }

    private func reset(_ owner: UUID) {
        cachedOwner = owner
        cache = [:]; previews = [:]; attempted = []
    }

    private static func previewPhoto(_ value: SharedMediaCaptureDraftJournal) -> (itemID: UUID, source: Source)? {
        for case let .photo(itemID, sourceID, _) in value.items {
            if let source = value.sources.first(where: { $0.input.id == sourceID && $0.state == .ready }) { return (itemID, source.input) }
        }
        return nil
    }
}
