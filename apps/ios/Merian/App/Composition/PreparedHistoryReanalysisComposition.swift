import Foundation
import SwiftData

/// Live History assembly for validated normal-OAuth Release/test builds and scoped qualification builds.
@MainActor
struct PreparedHistoryReanalysisComposition {
    // Build capability is separate from OAuth storage and provider admission.
    #if MERIAN_HISTORY_NORMAL_OAUTH
    static let isAppInstallationQualified = MerianEnvironment.historyNormalOAuthConfigurationIsValid
    #elseif MERIAN_HISTORY_QUALIFICATION
    static let isAppInstallationQualified = MerianEnvironment.isHistoryQualificationBuild
        && MerianEnvironment.historyQualificationScope != nil
    #else
    static let isAppInstallationQualified = false
    #endif

    static func appInstallation(make: () -> Self) -> Self? {
        guard isAppInstallationQualified else { return nil }
        return make()
    }

    let history: IdentificationHistoryAccess
    let status: ReanalysisStatusAccess
    let audioHostOwner: CaptureAudioReanalysisHostOwner?
    let audioCapture: CaptureAudioReanalysisAccess?
    let audioSourceCapture: CaptureAudioSourceReanalysisAccess?
    let audioStatus: CaptureAudioStatusAccess?
    let audioSourceStatus: CaptureAudioSourceStatusAccess?
    let videoCapture: CaptureVideoReanalysisAccess?
    let videoResume: CaptureVideoResumeAccess?
    let videoStatus: CaptureVideoStatusAccess?
    let capture: CaptureReanalysisAccess
    let reanalyze: SavedIdentificationReanalysisAccess
    let protectedChat: ProtectedInsightChatAccess
    let selectedReview: SelectedAnalysisReviewAccess

    var insightAccesses: InsightHistoryReanalysisAccesses {
        // The server keeps immutable chat closed, so installing `protectedChat`
        // would only remove working chat. Install it here before that cutover.
        .init(history: history, status: status, reanalyze: reanalyze, selectedReview: selectedReview)
    }

    init(routes: any AppRouteRequesting, cloud: ObservationHistoryCloudClient,
         currentOwner: @escaping @MainActor @Sendable () -> UUID?, generation: @escaping @MainActor @Sendable () -> UInt64,
         sessionIsCurrent: @escaping @MainActor @Sendable (AuthTransitionSession) -> Bool,
         preparationOwner: ObservationReanalysisPreparationOwner,
         enrollmentOwner: ObservationHistoryEnrollmentOwner, containerIsCurrent: @escaping @MainActor @Sendable (ModelContainer) -> Bool,
         submitted: @escaping @MainActor (UUID) -> Void, cleanup: @escaping @MainActor () -> Void,
         reviewWake: (() -> Void)? = nil, reviewGeneration: @escaping () -> UInt64 = { 0 },
         confirmationUndo: IdentificationHistoryReviewAccess.ConfirmationUndoConfiguration? = nil,
         rejectionUndo: IdentificationHistoryReviewAccess.RejectionUndoConfiguration? = nil,
         publication: IdentificationHistoryPublicationAccess.Configuration? = nil,
         protectedChat: ProtectedInsightChatAccess.Configuration? = nil,
         retirement: ReanalysisStatusAccess.RetirementConfiguration? = nil,
         audio: CaptureAudioReanalysisAccess.Configuration? = nil,
         audioStatusOwner: ObservationAudioStatusOwner? = nil,
         audioHostOwner: CaptureAudioReanalysisHostOwner? = nil,
         audioSource: CaptureAudioSourceReanalysisAccess.Configuration? = nil,
         video: CaptureVideoResumeAccess.Configuration? = nil,
         freshVideo: CaptureVideoReanalysisAccess.Configuration? = nil,
         compositionStart: CaptureReanalysisAccess.CompositionStart? = nil,
         compositionContinuation: ReanalysisStatusAccess.CompositionContinuation? = nil,
         retainedPhotoOwner: (@MainActor () async throws -> SharedMediaNativeOriginalOwner)? = nil,
         historyMedia: ObservationHistoryMediaLoader? = nil,
         documents: @escaping @MainActor () throws -> URL = {
             try FileManager.default.url(for: .documentDirectory, in: .userDomainMask, appropriateFor: nil, create: false)
         },
         downloadPhoto: @escaping @Sendable (ObservationHistoryPhotoTicket) async throws -> Data = { ticket in
             try await PrivateHistoryPhotoTransport.download(ticket)
         }) {
        self.audioHostOwner = audio != nil || audioSource != nil || freshVideo != nil ? (audioHostOwner ?? CaptureAudioReanalysisHostOwner()) : nil
        let photos = ObservationHistoryPhotoLoader(account: cloud, resolve: cloud.resolvePhoto, download: downloadPhoto)
        let session: (String, ModelContainer) throws -> IdentificationHistorySession = { id, container in
            try IdentificationHistorySession(observation: id, container: container, cloud: cloud, photos: photos, media: historyMedia,
                reviewWake: reviewWake, reviewGeneration: reviewGeneration, publication: publication, confirmationUndo: confirmationUndo, rejectionUndo: rejectionUndo, currentGeneration: generation, sessionIsCurrent: { currentOwner() == $0.userID && sessionIsCurrent($0) && containerIsCurrent(container) })
        }
        var history = IdentificationHistoryAccess.prepared(cloud: cloud, session: session)
            .importingSaved(cloud: cloud, enrollment: enrollmentOwner, currentOwner: currentOwner,
                generation: generation, sessionIsCurrent: sessionIsCurrent, containerIsCurrent: containerIsCurrent)
        history.requestReanalysis = { routes.request(.historicalReanalysis($0), source: .internalUserAction) }
        self.history = history
        self.protectedChat = .prepared(cloud: cloud, configuration: protectedChat, session: session)
        selectedReview = .prepared(cloud: cloud, session: session)
        var statusConfiguration = retirement
        statusConfiguration?.documents = documents
        status = .prepared(session: session, retirement: statusConfiguration, composition: compositionContinuation)
        reanalyze = .prepared(cloud: cloud, enrollment: enrollmentOwner, currentOwner: currentOwner,
            generation: generation, sessionIsCurrent: sessionIsCurrent, containerIsCurrent: containerIsCurrent,
            dispatch: { routes.request(.historicalReanalysis($0), source: .internalUserAction) })
        audioStatus = audioStatusOwner.map { owner in
            .prepared(account: cloud, owner: owner, reader: .init(), currentOwner: currentOwner,
                generation: generation, sessionIsCurrent: sessionIsCurrent, containerIsCurrent: containerIsCurrent)
        }
        audioSourceStatus = audioSource == nil ? nil : audioStatusOwner.map { owner in
            .prepared(account: cloud, owner: owner, reader: .init(), currentOwner: currentOwner,
                generation: generation, sessionIsCurrent: sessionIsCurrent, containerIsCurrent: containerIsCurrent)
        }
        audioCapture = audio.map { configuration in
            .prepared(account: cloud, ownership: preparationOwner, configuration: configuration,
                currentOwner: currentOwner, generation: generation, sessionIsCurrent: sessionIsCurrent,
                containerIsCurrent: containerIsCurrent, documents: documents)
        }
        audioSourceCapture = audioSource.map { configuration in
            .prepared(account: cloud, ownership: preparationOwner, configuration: configuration,
                currentOwner: currentOwner, generation: generation, sessionIsCurrent: sessionIsCurrent,
                containerIsCurrent: containerIsCurrent, documents: documents)
        }
        videoStatus = video == nil ? nil : audioStatusOwner.map { owner in
            .prepared(account: cloud, owner: owner, reader: .init(), currentOwner: currentOwner,
                generation: generation, sessionIsCurrent: sessionIsCurrent, containerIsCurrent: containerIsCurrent)
        }
        videoCapture = freshVideo.map { configuration in
            .prepared(account: cloud, ownership: preparationOwner, configuration: configuration,
                currentOwner: currentOwner, generation: generation, sessionIsCurrent: sessionIsCurrent,
                containerIsCurrent: containerIsCurrent, documents: documents)
        }
        let workspaceVideoAccess: CaptureVideoReanalysisAccess? = freshVideo.map { configuration in
            .prepared(account: cloud, ownership: preparationOwner, configuration: configuration, workspace: true,
                currentOwner: currentOwner, generation: generation, sessionIsCurrent: sessionIsCurrent,
                containerIsCurrent: containerIsCurrent, documents: documents)
        }
        videoResume = video.map { configuration in
            .prepared(account: cloud, ownership: preparationOwner, configuration: configuration,
                currentOwner: currentOwner, generation: generation, sessionIsCurrent: sessionIsCurrent,
                containerIsCurrent: containerIsCurrent, documents: documents)
        }
        let sourceAccess = audioSourceCapture, hostOwner = self.audioHostOwner
        let workspaceAudioHost: CaptureWorkspaceAudioReanalysis.HostFactory? = sourceAccess.flatMap { access in
            hostOwner.map { owner in
                { target, container in
                    try owner.open(target: target, container: container, route: .source) {
                        try CaptureAudioReanalysisHost(source: access.open(target, container, UUID()))
                    }
                }
            }
        }
        let workspaceVideoHost: CaptureWorkspaceVideoReanalysis.HostFactory? = workspaceVideoAccess.flatMap { access in
            hostOwner.map { owner in
                { target, container in
                    try owner.openVideo(target: target, container: container) {
                        try CaptureVideoReanalysisHost(opened: access.open(target, container, UUID()))
                    }
                }
            }
        }
        capture = .prepared(ownership: preparationOwner, account: cloud, photos: photos, retainedOwner: retainedPhotoOwner,
            audioHost: workspaceAudioHost, videoHost: workspaceVideoHost, compositionStart: compositionStart, documents: documents,
            isCurrentOwner: currentOwner, generation: generation, sessionIsCurrent: sessionIsCurrent, requestSubmitted: submitted, requestCleanup: cleanup)
    }

    /// Uses the supplied AppDI owners, including private photo resolution. No work starts here.
    static func prepared(in dependencies: AppDIContainer) -> Self {
        let manager = dependencies.supabaseManager
        let queue = dependencies.offlineQueueManager
        let cloud = ObservationHistoryCloudClient.live(manager: manager)
        return Self(routes: dependencies.appRouteCoordinator, cloud: cloud,
            currentOwner: { manager.currentUser?.id }, generation: { manager.authSessionGeneration },
            sessionIsCurrent: { session in
                manager.allowsUnownedAccountBoundWork
                    && manager.currentUser?.id == session.userID
                    && manager.currentUser?.isAnonymous == session.isAnonymous
                    && manager.client.auth.currentSession?.user.id == session.userID
                    && manager.client.auth.currentSession?.user.isAnonymous == session.isAnonymous
            }, preparationOwner: queue.reanalysisPreparationOwner,
            enrollmentOwner: queue.historyEnrollmentOwner, containerIsCurrent: { queue.modelContext?.container === $0 },
            submitted: { queue.requestReanalysisAdmissionRecovery(.submitted($0)) },
            cleanup: { queue.requestReanalysisErasureRecovery() },
            reviewWake: { queue.requestAnalysisReviewRecovery() }, reviewGeneration: { queue.analysisReviewDeliveryGeneration },
            confirmationUndo: .init(owner: queue.confirmationUndoOwner, fetch: { lookup, owner, validateAttempt in
                try await MerianNetworkClient.shared.observationConfirmationUndo(lookup, ownerID: owner, validateAttempt: validateAttempt)
            }),
            rejectionUndo: .init(owner: queue.rejectionUndoOwner, fetch: { lookup, owner, validateAttempt in
                try await MerianNetworkClient.shared.observationRejectionUndo(lookup, ownerID: owner, validateAttempt: validateAttempt)
            }),
            publication: .init(owner: queue.publicationConsentPreparationOwner,
                recoveryOwner: queue.publicationTargetRecoveryOwner, fetchTarget: { request, owner in
                    try await MerianNetworkClient.shared.observationPublicationTarget(request, ownerID: owner)
                }, fetch: { request, owner in
                try await MerianNetworkClient.shared.prepareObservationPublicationConsent(request, ownerID: owner)
            }, wake: { OfflineJobScheduler.shared.scheduleNextPersistedWake(using: queue) },
                generation: { queue.publicationDeliveryGeneration }),
            protectedChat: .init(deliver: { intent, admission, container in
                guard queue.modelContext?.container === container else { return false }
                return queue.requestProtectedChatDelivery(intent, admission: admission,
                    service: .live(cloud: .live(manager: manager), client: MerianNetworkClient.shared),
                    currentOwnerID: { manager.currentUser?.id })
            }, generation: { queue.protectedChatDeliveryGeneration }, refreshOwner: queue.protectedChatRefreshOwner),
            retirement: .init(ownership: queue.reanalysisPreparationOwner, fetch: { request, owner, validate in
                try await MerianNetworkClient.shared.reanalysisStatusTransport().read(request, ownerID: owner, validateAttempt: validate)
            }, wake: { queue.requestReanalysisExecutionRecovery() }, generation: { queue.reanalysisExecutionGeneration },
                recover: { intent, validate in
                    try await MerianNetworkClient.shared.recoverObservationAnalysis(intent.request,
                        expectedAuthUserID: intent.ownerID, validateAttempt: validate)
                }, completionAttempted: {
                    queue.requestReanalysisErasureRecovery()
                    dependencies.appEventPublisher.send(.scanLibraryChanged)
                }), audio: audioConfiguration(in: dependencies, cloud: cloud, client: MerianNetworkClient.shared),
                audioStatusOwner: queue.audioStatusOwner,
                audioHostOwner: dependencies.nativeMediaLifecycle.preparedReanalysisHostOwner,
                audioSource: audioSourceConfiguration(in: dependencies, cloud: cloud, client: MerianNetworkClient.shared),
                video: videoConfiguration(in: dependencies, cloud: cloud, client: MerianNetworkClient.shared),
                freshVideo: freshVideoConfiguration(in: dependencies, cloud: cloud, client: MerianNetworkClient.shared),
                compositionStart: compositionConfiguration(in: dependencies, cloud: cloud, client: MerianNetworkClient.shared),
                compositionContinuation: compositionContinuation(in: dependencies, cloud: cloud, client: MerianNetworkClient.shared),
                retainedPhotoOwner: { try await dependencies.nativeMediaLifecycle.nativeMediaOwnerForFeature() },
                historyMedia: ObservationHistoryMediaLoader(account: cloud))
    }
}
