import Foundation
import SwiftData
import UIKit

@MainActor
struct IdentificationHistoryAccess {
    let hasMultiple: (String, ModelContainer) -> Bool
    let open: (String, ModelContainer) throws -> IdentificationHistoryDependencies
    var openImportingSaved: ((String, ModelContainer) async throws -> IdentificationHistoryDependencies)?
    var requestReanalysis: ((HistoricalReanalysisTarget) -> Void)?

    /// Only the explicit History tap uses this creation-capable path. Session,
    /// listing, preview, menu availability and refresh remain read-only.
    func importingSaved(cloud: ObservationHistoryCloudClient, enrollment: ObservationHistoryEnrollmentOwner,
                        currentOwner: @escaping () -> UUID?, generation: @escaping () -> UInt64,
                        sessionIsCurrent: @escaping (AuthTransitionSession) -> Bool,
                        containerIsCurrent: @escaping (ModelContainer) -> Bool) -> Self {
        var result = self
        result.openImportingSaved = { id, container in
            try Task.checkCancellation()
            guard let owner = currentOwner(), containerIsCurrent(container) else { throw ObservationHistoryError.accountChanged }
            let expectedGeneration = generation(), lease = try cloud.begin(owner)
            let session = lease.session, leaseIsCurrent = cloud.isCurrent(lease)
            cloud.finish(lease)
            let current = {
                currentOwner() == owner && generation() == expectedGeneration
                    && sessionIsCurrent(session) && containerIsCurrent(container)
            }
            guard session.userID == owner, leaseIsCurrent, current() else { throw ObservationHistoryError.accountChanged }
            do { return try open(id, container) } catch ObservationHistoryError.unavailable {
                // eligibleScan rejects partial/foreign enrollment, pending work,
                // deletion and unsettled reviews; unavailable alone grants nothing.
                let observation = try ObservationHistoryPage.uuid(id)
                let baseline = try ObservationHistoryEnrollmentService.baseline(observation: observation, container: container)
                _ = try await enrollment.enroll(observation: observation, owner: owner, generation: expectedGeneration,
                    container: container, cloud: cloud, expectedBaseline: baseline, isCurrent: current)
                try Task.checkCancellation()
                guard current() else { throw ObservationHistoryError.accountChanged }
                return try open(id, container)
            }
        }
        return result
    }

    /// Prepared opt-in only. InsightShellDependencies.live supplies nil until the
    /// complete history activation contract is satisfied.
    static func prepared(routes: any AppRouteRequesting) -> Self {
        var access = prepared
        access.requestReanalysis = { target in
            routes.request(.historicalReanalysis(target), source: .internalUserAction)
        }
        return access
    }

    static var prepared: Self {
        prepared(cloud: .live, session: { try IdentificationHistorySession(observation: $0, container: $1, media: ObservationHistoryMediaLoader()) })
    }

    static func prepared(cloud: ObservationHistoryCloudClient,
                         session: @escaping (String, ModelContainer) throws -> IdentificationHistorySession) -> Self {
        Self(hasMultiple: { id, container in
            guard let current = try? session(id, container), current.isCurrent() else { return false }
            defer { current.close() }
            return (try? ObservationHistoryListingService(cloud: cloud).hasMultiple(observationID: id, container: container)) ?? false
        }, open: { id, container in try session(id, container).dependencies })
    }
}

@MainActor
struct IdentificationHistoryDependencies {
    var context: () throws -> ObservationHistoryListingService.Context
    var page: (Int?) async throws -> IdentificationHistoryPage
    var preview: (UUID) async throws -> IdentificationHistoryDetail
    var prepare: (UUID) throws -> Void
    var prepareUndo: (UUID) throws -> Void
    var sendPending: () async throws -> ObservationHistorySelectionOutcome
    var photo: (UUID, UUID) async throws -> UIImage
    var isCurrent: () -> Bool
    var close: () -> Void
    var review: IdentificationHistoryReviewAccess?
    var publicationConsent: IdentificationHistoryPublicationAccess?
    var pendingReview: () throws -> ObservationAnalysisReviewStatus? = { nil }
    var now: () -> Date = Date.init
    var reanalysis: ((UUID, ObservationHistoryListingService.Context) throws -> IdentificationHistoryReanalysisAction)?
    var thumbnail: ((UUID, UUID) async throws -> UIImage)?
}

/// Retains only account/session values for one sheet. Each Core operation owns
/// its short-lived work lease; idle or background UI cannot block Auth draining.
@MainActor
final class IdentificationHistorySession {
    let observation: String
    let container: ModelContainer
    let cloud: ObservationHistoryCloudClient
    private let photos: ObservationHistoryPhotoLoader
    private let media: ObservationHistoryMediaLoader?
    let session: AuthTransitionSession
    let generation: UInt64
    private let currentGeneration: @MainActor () -> UInt64
    private let sessionIsCurrent: @MainActor (AuthTransitionSession) -> Bool
    private var closed = false
    private let reviewWake: (() -> Void)?
    private let reviewGeneration: () -> UInt64
    let confirmationUndo: IdentificationHistoryReviewAccess.ConfirmationUndoConfiguration?
    let rejectionUndo: IdentificationHistoryReviewAccess.RejectionUndoConfiguration?
    private let publication: IdentificationHistoryPublicationAccess.Configuration?

    init(observation: String, container: ModelContainer,
         cloud: ObservationHistoryCloudClient? = nil,
         photos: ObservationHistoryPhotoLoader? = nil,
         media: ObservationHistoryMediaLoader? = nil,
         reviewWake: (() -> Void)? = nil, reviewGeneration: @escaping () -> UInt64 = { 0 },
         publication: IdentificationHistoryPublicationAccess.Configuration? = nil,
         confirmationUndo: IdentificationHistoryReviewAccess.ConfirmationUndoConfiguration? = nil,
         rejectionUndo: IdentificationHistoryReviewAccess.RejectionUndoConfiguration? = nil,
         currentGeneration: @escaping @MainActor () -> UInt64 = { SupabaseManager.shared.authSessionGeneration },
         sessionIsCurrent: @escaping @MainActor (AuthTransitionSession) -> Bool = { session in
             let manager = SupabaseManager.shared
             return manager.allowsUnownedAccountBoundWork
                 && manager.currentUser?.id == session.userID
                 && manager.currentUser?.isAnonymous == session.isAnonymous
                 && manager.client.auth.currentSession?.user.id == session.userID
                 && manager.client.auth.currentSession?.user.isAnonymous == session.isAnonymous
         }) throws {
        let cloud = cloud ?? .live
        self.observation = observation; self.container = container
        self.confirmationUndo = confirmationUndo
        self.rejectionUndo = rejectionUndo
        self.reviewWake = reviewWake; self.reviewGeneration = reviewGeneration; self.publication = publication
        self.photos = photos ?? ObservationHistoryPhotoLoader(account: cloud, resolve: cloud.resolvePhoto)
        self.media = media
        self.cloud = cloud; self.currentGeneration = currentGeneration; self.sessionIsCurrent = sessionIsCurrent
        let state = try ObservationHistoryListingService(cloud: cloud).context(observationID: observation, container: container)
        let lease = try cloud.begin(state.owner)
        defer { cloud.finish(lease) }
        guard lease.session.userID == state.owner, cloud.isCurrent(lease) else { throw ObservationHistoryError.accountChanged }
        session = lease.session; generation = currentGeneration()
        guard sessionIsCurrent(session) else { throw ObservationHistoryError.accountChanged }
    }
    func isCurrent() -> Bool {
        !closed && commonEnvironmentIsCurrent()
    }
    func commonEnvironmentIsCurrent() -> Bool {
        currentGeneration() == generation && sessionIsCurrent(session)
    }
    func check() throws {
        guard isCurrent() else { throw ObservationHistoryError.accountChanged }
        let state = try ObservationHistoryListingService(cloud: cloud).context(observationID: observation, container: container)
        guard state.owner == session.userID else { throw ObservationHistoryError.accountChanged }
    }
    func close() {
        guard !closed else { return }
        closed = true
    }
    var dependencies: IdentificationHistoryDependencies {
        let listing = ObservationHistoryListingService(cloud: cloud)
        let selection = ObservationHistorySelectionService(cloud: cloud)
        return IdentificationHistoryDependencies(context: { [self] in
            try check(); return try listing.context(observationID: observation, container: container)
        }, page: { [self] before in
            try check()
            if try listing.context(observationID: observation, container: container).pendingOperation == nil {
                _ = try await ObservationHistoryStateSyncService(cloud: cloud).syncSelected(observationID: observation, container: container)
            }
            let page = try await listing.page(observationID: observation, beforeOrdinal: before, container: container)
            try check()
            return IdentificationHistoryPage(rows: try page.entries.map(IdentificationHistoryPresentation.row), nextBeforeOrdinal: page.nextBeforeOrdinal, context: page.context)
        }, preview: { [self] analysis in
            try check()
            var cached = false
            do {
                _ = try await ObservationHistoryPreviewService(cloud: cloud).preview(observationID: observation, analysisID: analysis, container: container)
            } catch ObservationHistoryError.unavailable {
                cached = true
            } catch is URLError {
                cached = true
            }
            try check()
            let entry = try listing.cached(observationID: observation, analysisID: analysis, container: container)
            let context = try listing.context(observationID: observation, container: container)
            var detail = try IdentificationHistoryPresentation.detail(entry, context: context, cached: cached)
            detail.reviewTicket = try? ObservationAnalysisReviewTicket(entry: entry, context: context, observationID: ObservationHistoryPage.uuid(observation))
            return detail
        }, prepare: { [self] target in
            try check(); try requireNoPendingReview(); try selection.prepare(observationID: observation, analysisID: target, ownerID: session.userID, container: container)
        }, prepareUndo: { [self] operation in
            try check(); try requireNoPendingReview(); try selection.prepareUndo(observationID: observation, operationID: operation, ownerID: session.userID, container: container)
        }, sendPending: { [self] in
            try check(); let result = try await selection.sendPending(observationID: observation, container: container)
            try check(); return result
        }, photo: { [self] analysis, media in
            try check()
            let bytes = try await photos.load(observationID: observation, analysisID: analysis, mediaID: media, container: container)
            let image = await Self.downsample(bytes)
            try check()
            guard let image else { throw ObservationHistoryError.unavailable }
            return UIImage(cgImage: image.cgImage)
        }, isCurrent: { [self] in isCurrent() }, close: { [self] in close() },
           review: reviewWake.map { reviewAccess(wake: $0, generation: reviewGeneration) },
           publicationConsent: publication.map { publicationAccess($0) },
           pendingReview: { [self] in try pendingReview() },
           reanalysis: { [self] analysis, context in try reanalysisAction(analysis, context: context) },
           thumbnail: { [self] analysis, media in
               try check()
               let bytes = try await thumbnailBytes(analysis: analysis, mediaID: media)
               let image = await Self.downsample(bytes, maxSize: 192)
               try check()
               guard let image else { throw ObservationHistoryError.unavailable }
               return UIImage(cgImage: image.cgImage)
           })
    }
    /// Dated photo results keep their existing resolver. Every later format is
    /// read through its own digest-bound artifact, never the scan's cover.
    private func thumbnailBytes(analysis: UUID, mediaID: UUID) async throws -> Data {
        let source = try ObservationCompositionSource.capture(observationID: ObservationHistoryPage.uuid(observation),
            analysisID: analysis, ownerID: session.userID, container: container)
        let result = try ObservationHistoryPage.snapshot(source.snapshot, observationID: observation.lowercased(),
            ordinal: ObservationHistoryPage.integer((JSONSerialization.jsonObject(with: source.snapshot) as? [String: Any])?["ordinal"]))
        guard let cover = result.coverArtifact else {
            return try await photos.load(observationID: observation, analysisID: analysis, mediaID: mediaID, container: container)
        }
        guard let media, cover.mediaID == mediaID else { throw ObservationHistoryError.unavailable }
        return try await media.load(source: source, artifact: cover, container: container, isCurrent: { [self] in isCurrent() })
    }
    func reanalysisAction(_ analysis: UUID, context: ObservationHistoryListingService.Context) throws -> IdentificationHistoryReanalysisAction {
        try check(); try requireNoPendingReview()
        guard context.pendingOperation == nil, context.owner == session.userID,
              try ObservationHistoryListingService(cloud: cloud).context(observationID: observation, container: container) == context else {
            throw ObservationHistoryPreviewService.AdmissionError.refreshRequired
        }
        let source = try ObservationReanalysisSource.capture(observationID: ObservationHistoryPage.uuid(observation),
            analysisID: analysis, ownerID: context.owner, container: container)
        // A committed handoff may outlive the dismissed sheet, but never its account,
        // source or revision. It retains values and no long-lived account lease.
        let action = IdentificationHistoryReanalysisAction { [cloud, container, session, generation, currentGeneration, sessionIsCurrent, observation] in
            guard currentGeneration() == generation, sessionIsCurrent(session) else { throw ObservationHistoryError.accountChanged }
            guard try ObservationHistoryListingService(cloud: cloud).context(observationID: observation, container: container) == context else {
                throw ObservationHistoryPreviewService.AdmissionError.refreshRequired
            }
            guard try ObservationAnalysisReviewStatus.pending(ownerID: session.userID, observationID: source.observationID,
                container: container, isCurrent: { currentGeneration() == generation && sessionIsCurrent(session) }) == nil else {
                throw ObservationHistoryError.unavailable
            }
            try source.validate(container: container)
            return HistoricalReanalysisTarget(observationID: source.observationID, analysisID: source.analysisID, ownerID: source.ownerID)
        }
        _ = try action.resolve()
        return action
    }
    private func requireNoPendingReview() throws {
        guard try pendingReview() == nil else { throw ObservationHistoryError.unavailable }
    }
    nonisolated private static func downsample(_ data: Data, maxSize: CGFloat = 1_280) async -> ImageDownsampler.SendableImage? {
        ImageDownsampler.downsampledSendableImage(data: data, maxSize: maxSize)
    }
}
