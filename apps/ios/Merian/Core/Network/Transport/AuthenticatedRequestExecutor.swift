import Foundation

/// Executes one logical authenticated request across its bounded transport,
/// route, and Auth-recovery attempts. The network client injects the
/// authenticated dispatcher backed by the single pinned-session owner; this
/// executor constructs no session or client singleton of its own.
struct AuthenticatedRequestExecutor {
    enum ContentType: String {
        case json = "application/json"
        case octetStream = "application/octet-stream"
    }

    /// Compose the existing dispatcher once; endpoint bridges cannot acquire raw Auth state.
    static func live(using dispatcher: AuthenticatedTransportDispatcher) -> Self {
        Self(dependencies: .live(
            requestPayloadAuthUserID: { try await dispatcher.requestPayloadAuthUserID() },
            performTransport: { try await dispatcher.perform($0) },
            refreshOrdinarySession: { await dispatcher.refreshActiveSessionForRetry() }
        ))
    }

    struct TransportResult {
        let data: Data
        let response: URLResponse
        /// Completes this transport attempt's upload notification. A logical
        /// request can make more than one attempt, so the callback supplied by
        /// `Request` remains intentionally idempotent across invocations.
        let notifyRequestBodySentIfNeeded: (@Sendable () -> Void)?
        let authCompletedAt: CFAbsoluteTime
    }

    struct Request {
        let url: URL
        let method: String
        let body: Data?
        let timeoutInterval: TimeInterval
        let idempotencyKey: String?
        let allowsTransientTransportRetry: Bool
        let allowsUnauthorizedSessionRecovery: Bool
        let onRequestBodySent: (@Sendable () -> Void)?
        let authTransitionOwner: AuthTransitionToken?
        let expectedAuthUserID: UUID?
        var allowsRouteUnavailableRetry: Bool = true
        var contentType: ContentType = .json
        var measurementContext: IdentificationMeasurementContext?
        var identificationAuthorization: IdentificationDispatchAuthorization?
        var validateAttempt: (@MainActor @Sendable () throws -> Void)?
    }

    struct TransportAttempt {
        let request: URLRequest
        let body: Data?
        let onRequestBodySent: (@Sendable () -> Void)?
        let authTransitionOwner: AuthTransitionToken?
        let expectedAuthUserID: UUID?
        var identificationAuthorization: IdentificationDispatchAuthorization?
        var validateAttempt: (@MainActor @Sendable () async throws -> Void)?
    }

    struct UnauthorizedRecoveryState {
        let hasAuthenticatedOAuth: Bool
        let isGuestUser: Bool
        let purchaseIdentityHandoffPending: Bool
    }

    struct Dependencies {
        let requestPayloadAuthUserID: () async throws -> UUID
        let performTransport: (
            TransportAttempt
        ) async throws -> TransportResult
        let refreshSession: (
            AuthenticatedRequestRetryPolicy.UnauthorizedRefreshTarget
        ) async -> Bool
        let unauthorizedRecoveryState: () async -> UnauthorizedRecoveryState
        let resetGhostSession: () async -> Bool
        let hasPendingPurchaseIdentityHandoff: () async -> Bool
        let clearLocalSessionAfterAuthFailure: () async -> Void
        let handlePaymentRequired: () async -> Void
        let handleAIConsentRequired: () async -> Void
        let sleep: (UInt64) async throws -> Void

        static func live(
            requestPayloadAuthUserID: @escaping () async throws -> UUID,
            performTransport: @escaping (
                TransportAttempt
            ) async throws -> TransportResult,
            refreshOrdinarySession: @escaping () async -> Bool
        ) -> Self {
            Self(
                requestPayloadAuthUserID: requestPayloadAuthUserID,
                performTransport: performTransport,
                refreshSession: { target in
                    switch target {
                    case .ordinary:
                        return await refreshOrdinarySession()
                    case let .transitionOwned(owner):
                        return await SupabaseManager.shared
                            .refreshExpectedSessionForAuthenticatedRequest(
                                ownedBy: owner
                            )
                    }
                },
                unauthorizedRecoveryState: {
                    let hasAuthenticatedOAuth = KeychainManager.shared.bool(
                        forKey: KeychainKeys.hasAuthenticatedOAuth
                    )
                    let isGuest = await SupabaseManager.shared.isGuestUser
                    let handoffPending = await SupabaseManager.shared
                        .hasPendingPurchaseIdentityHandoffFailClosed()
                    return UnauthorizedRecoveryState(
                        hasAuthenticatedOAuth: hasAuthenticatedOAuth,
                        isGuestUser: isGuest,
                        purchaseIdentityHandoffPending: handoffPending
                    )
                },
                resetGhostSession: {
                    await SupabaseManager.shared.resetGhostSessionForRetry()
                },
                hasPendingPurchaseIdentityHandoff: {
                    await SupabaseManager.shared
                        .hasPendingPurchaseIdentityHandoffFailClosed()
                },
                clearLocalSessionAfterAuthFailure: {
                    await SupabaseManager.shared
                        .clearLocalSessionAfterAuthFailure()
                },
                handlePaymentRequired: {
                    await MainActor.run {
                        EntitlementManager.shared
                            .invalidateComplimentaryProofAfterPaymentRequired()
                    }
                    await EntitlementManager.shared.refreshCurrentSession()
                },
                handleAIConsentRequired: {
                    await MainActor.run {
                        do {
                            try ConsentManager.shared
                                .requireCurrentConsentReapprovalAfterServerRejection()
                        } catch {
                            MerianLog.auth.error(
                                "Server-required consent reapproval could not be persisted; the in-memory gate remains closed; kind=\(MerianLog.errorKind(error), privacy: .public)."
                            )
                        }
                    }
                },
                sleep: { delay in
                    try await Task.sleep(nanoseconds: delay)
                }
            )
        }
    }

    private struct AttemptState {
        let isRetry: Bool
        let functionRouteRetryAttempt: Int
        let expectedAuthUserID: UUID?
    }

    private let dependencies: Dependencies
    private let recordIdentificationMeasurement: (String) -> Void

    init(
        dependencies: Dependencies,
        recordIdentificationMeasurement: @escaping (String) -> Void = { record in
            MerianLog.network.debug(
                "[⏱ BENCH] Identification measurement \(record, privacy: .public)"
            )
        }
    ) {
        self.dependencies = dependencies
        self.recordIdentificationMeasurement = recordIdentificationMeasurement
    }

    func execute(_ request: Request) async throws
        -> (Data, HTTPURLResponse) {
        try await execute(
            request,
            state: AttemptState(
                isRetry: false,
                functionRouteRetryAttempt: 0,
                expectedAuthUserID: request.expectedAuthUserID
            )
        )
    }

    private func execute(
        _ request: Request,
        state: AttemptState
    ) async throws -> (Data, HTTPURLResponse) {
        try Task.checkCancellation()

        // Bind every recursive attempt to the initiating account. Re-resolving
        // the current account before each attempt preserves the existing fail-
        // closed behavior when Auth rotates during a retry delay.
        let retryChainAuthUserID: UUID?
        if request.authTransitionOwner == nil {
            let initiatingUserID = try await dependencies
                .requestPayloadAuthUserID()
            retryChainAuthUserID = AuthenticatedRequestRetryPolicy.boundUserID(
                explicitUserID: state.expectedAuthUserID,
                initiatingUserID: initiatingUserID
            )
        } else {
            retryChainAuthUserID = state.expectedAuthUserID
        }

        let requestStart = CFAbsoluteTimeGetCurrent()
        var urlRequest = URLRequest(
            url: request.url,
            cachePolicy: .reloadIgnoringLocalCacheData,
            timeoutInterval: request.timeoutInterval
        )
        urlRequest.httpMethod = request.method
        urlRequest.setValue(
            request.contentType.rawValue,
            forHTTPHeaderField: "Content-Type"
        )
        urlRequest.setValue(
            "3",
            forHTTPHeaderField: "X-Merian-Entitlement-Protocol"
        )
        if let idempotencyKey = request.idempotencyKey {
            urlRequest.setValue(
                idempotencyKey,
                forHTTPHeaderField: "Idempotency-Key"
            )
        }
        if let authorization = request.identificationAuthorization {
            urlRequest.setValue(String(authorization.identificationProtocol),
                                forHTTPHeaderField: IdentificationDispatchAuthorization.protocolHeader)
            urlRequest.setValue(authorization.recipient.rawValue,
                                forHTTPHeaderField: IdentificationRecipientExpectation.header)
        }
        urlRequest.httpBody = request.body

        let transport: TransportResult
        do {
            transport = try await dependencies.performTransport(
                TransportAttempt(
                    request: urlRequest,
                    body: request.body,
                    onRequestBodySent: request.onRequestBodySent,
                    authTransitionOwner: request.authTransitionOwner,
                    expectedAuthUserID: retryChainAuthUserID,
                    identificationAuthorization: request.identificationAuthorization,
                    validateAttempt: request.validateAttempt
                )
            )
        } catch let urlError as URLError {
            // A failed inline request can no longer exclusively own its uplink.
            // The callback is idempotent if upload progress already fired.
            request.onRequestBodySent?()
            // Normalize transport cancellation only when this task owns it.
            try Task.checkCancellation()

            let transientCodes: Set<URLError.Code> = [
                .timedOut,
                .networkConnectionLost,
                .cannotConnectToHost,
                .dnsLookupFailed,
                .notConnectedToInternet
            ]
            if request.allowsTransientTransportRetry,
               transientCodes.contains(urlError.code),
               !state.isRetry,
               AuthenticatedRequestRetryPolicy.canReplayAfterAmbiguousFailure(
                   url: request.url,
                   method: request.method,
                   idempotencyKey: request.idempotencyKey
               ) {
                MerianLog.network.debug(
                    "Transient network error \(urlError.code.rawValue, privacy: .public) — retrying in 2s."
                )
                try await dependencies.sleep(2_000_000_000)
                return try await execute(
                    request,
                    state: AttemptState(
                        isRetry: true,
                        functionRouteRetryAttempt:
                            state.functionRouteRetryAttempt,
                        expectedAuthUserID: retryChainAuthUserID
                    )
                )
            }
            throw urlError
        }

        // A response proves the body finished sending even when a custom
        // URLProtocol did not report upload progress.
        transport.notifyRequestBodySentIfNeeded?()
        try Task.checkCancellation()

        guard let httpResponse = transport.response as? HTTPURLResponse else {
            throw MerianError.invalidResponse
        }

        if !(200..<300).contains(httpResponse.statusCode) {
            if request.url.lastPathComponent == "identify-multimodal" {
                await logTiming(
                    request: request,
                    response: httpResponse,
                    responseData: transport.data,
                    requestStart: requestStart,
                    authCompletedAt: transport.authCompletedAt,
                    isInitialAttempt: !state.isRetry && state.functionRouteRetryAttempt == 0
                )
            }
            return try await handleFailure(
                request,
                state: state,
                retryChainAuthUserID: retryChainAuthUserID,
                data: transport.data,
                response: httpResponse
            )
        }

        await logTiming(
            request: request,
            response: httpResponse,
            responseData: transport.data,
            requestStart: requestStart,
            authCompletedAt: transport.authCompletedAt,
            isInitialAttempt: !state.isRetry && state.functionRouteRetryAttempt == 0
        )
        return (transport.data, httpResponse)
    }

    private func handleFailure(
        _ request: Request,
        state: AttemptState,
        retryChainAuthUserID: UUID?,
        data: Data,
        response: HTTPURLResponse
    ) async throws -> (Data, HTTPURLResponse) {
        let errorMessage = String(data: data, encoding: .utf8) ?? "Unknown"
        let safeCode = EdgeFunctionErrorPolicy.stableCode(responseData: data)
            ?? "unclassified"
        MerianLog.network.debug(
            "Edge function failed; route=\(request.url.lastPathComponent, privacy: .public) status=\(response.statusCode, privacy: .public) code=\(safeCode, privacy: .public)."
        )

        // PostgREST shares gateway headers but has no Edge execution ID. Its
        // missing-row response must reach the RPC caller without route replay.
        if EdgeFunctionRoutePolicy.isFunctionURL(request.url), EdgeFunctionRoutePolicy.isUnavailable(
            evidence: EdgeFunctionRouteResponseEvidence(response: response),
            responseData: data
        ) {
            guard request.allowsRouteUnavailableRetry else { throw MerianError.edgeFunctionUnavailable }
            guard let delay = EdgeFunctionRoutePolicy.unavailableRetryDelay(
                forAttempt: state.functionRouteRetryAttempt
            ) else {
                throw MerianError.edgeFunctionUnavailable
            }
            let delaySeconds = delay / 1_000_000_000
            MerianLog.network.debug(
                "Supabase route metadata unavailable for \(request.url.lastPathComponent, privacy: .public) — retrying in \(delaySeconds, privacy: .public)s (attempt \(state.functionRouteRetryAttempt + 1, privacy: .public)/\(EdgeFunctionRoutePolicy.unavailableRetryLimit, privacy: .public))."
            )
            try await dependencies.sleep(delay)
            return try await execute(
                request,
                state: AttemptState(
                    isRetry: state.isRetry,
                    functionRouteRetryAttempt:
                        state.functionRouteRetryAttempt + 1,
                    expectedAuthUserID: retryChainAuthUserID
                )
            )
        }

        if response.statusCode == 402 {
            await dependencies.handlePaymentRequired()
        }

        if response.statusCode == 403,
           EdgeFunctionErrorPolicy.stableCode(responseData: data)
            == "ai_openai_consent_required" {
            // The app's recipient assignment is authoritative. This denial
            // neither opens Gemini onboarding nor grants another permission.
            throw MerianError.openAIConsentRequired
        }
        if response.statusCode == 403,
           EdgeFunctionErrorPolicy.stableCode(responseData: data)
            == "ai_consent_required" {
            await dependencies.handleAIConsentRequired()
            throw MerianError.aiConsentRequired
        }

        // Durable operations that participate in Auth quiescence must surface
        // this failure to their own retry owner instead of starting a recovery
        // transition that would recursively await the same task.
        if response.statusCode == 401,
           request.allowsUnauthorizedSessionRecovery,
           !state.isRetry {
            return try await handleUnauthorized(
                request,
                state: state,
                retryChainAuthUserID: retryChainAuthUserID,
                data: data,
                errorMessage: errorMessage
            )
        }

        // A transport failure or 5xx can occur after a mutation committed.
        // Replay only reads and server-idempotency-aware calls.
        if response.statusCode >= 500,
           !state.isRetry,
           AuthenticatedRequestRetryPolicy.canReplayAfterAmbiguousFailure(
               url: request.url,
               method: request.method,
               idempotencyKey: request.idempotencyKey
           ) {
            MerianLog.network.debug(
                "Server error \(response.statusCode, privacy: .public) — retrying in 2s."
            )
            try await dependencies.sleep(2_000_000_000)
            return try await execute(
                request,
                state: AttemptState(
                    isRetry: true,
                    functionRouteRetryAttempt:
                        state.functionRouteRetryAttempt,
                    expectedAuthUserID: retryChainAuthUserID
                )
            )
        }

        throw MerianError.httpError(
            statusCode: response.statusCode,
            message: errorMessage
        )
    }

    private func handleUnauthorized(
        _ request: Request,
        state: AttemptState,
        retryChainAuthUserID: UUID?,
        data: Data,
        errorMessage: String
    ) async throws -> (Data, HTTPURLResponse) {
        guard EdgeFunctionErrorPolicy.isRefreshableAuthSessionError(
            responseData: data,
            fallbackMessage: errorMessage
        ) else {
            MerianLog.network.debug(
                "Unclassified unauthorized response preserved the active Supabase identity."
            )
            throw MerianError.invalidResponse
        }

        let refreshTarget = AuthenticatedRequestRetryPolicy
            .unauthorizedRefreshTarget(
                authTransitionOwner: request.authTransitionOwner
            )
        let didRefresh = await dependencies.refreshSession(refreshTarget)
        try Task.checkCancellation()
        if didRefresh {
            return try await execute(
                request,
                state: AttemptState(
                    isRetry: true,
                    functionRouteRetryAttempt:
                        state.functionRouteRetryAttempt,
                    expectedAuthUserID: retryChainAuthUserID
                )
            )
        }

        let recoveryState = await dependencies.unauthorizedRecoveryState()
        try Task.checkCancellation()
        if AuthenticatedRequestRetryPolicy
            .shouldRegenerateSessionAfterUnauthorized(
                responseProvesMissingSession: true,
                hasAuthenticatedOAuth:
                    recoveryState.hasAuthenticatedOAuth,
                isGuestUser: recoveryState.isGuestUser,
                purchaseIdentityHandoffPending:
                    recoveryState.purchaseIdentityHandoffPending
            ) {
            MerianLog.network.debug(
                "Missing anonymous auth session detected — regenerating anonymous session."
            )
            let didResetSession = await dependencies.resetGhostSession()
            try Task.checkCancellation()
            if didResetSession {
                try await dependencies.sleep(1_500_000_000)
                return try await execute(
                    request,
                    state: AttemptState(
                        isRetry: true,
                        functionRouteRetryAttempt:
                            state.functionRouteRetryAttempt,
                        expectedAuthUserID: retryChainAuthUserID
                    )
                )
            }

            // A handoff may become durable between policy evaluation and the
            // attempted reset. Never clear that exact session.
            let handoffIsPending = await dependencies
                .hasPendingPurchaseIdentityHandoff()
            try Task.checkCancellation()
            if !handoffIsPending {
                await dependencies.clearLocalSessionAfterAuthFailure()
                try Task.checkCancellation()
            }
        } else {
            MerianLog.network.debug(
                "Auth session recovery failed for authenticated user; preserving local session."
            )
        }

        throw MerianError.invalidResponse
    }

    private func logTiming(
        request: Request,
        response: HTTPURLResponse,
        responseData: Data,
        requestStart: CFAbsoluteTime,
        authCompletedAt: CFAbsoluteTime,
        isInitialAttempt: Bool
    ) async {
        let responseCompletedAt = CFAbsoluteTimeGetCurrent()
        MerianLog.network.debug(
            "[⏱ BENCH] HTTP \(request.url.lastPathComponent, privacy: .public) auth=\(String(format: "%.3f", authCompletedAt - requestStart), privacy: .public)s transfer+server=\(String(format: "%.3f", responseCompletedAt - authCompletedAt), privacy: .public)s status=\(response.statusCode, privacy: .public) requestBytes=\(request.body?.count ?? 0, privacy: .public) responseBytes=\(responseData.count, privacy: .public)"
        )
        if request.url.lastPathComponent == "identify-multimodal" {
            let current = isInitialAttempt
                ? await request.measurementContext?.isCurrent() == true : false
            if let record = IdentificationBenchmarkRecord.make(
                response: response,
                appInfo: Bundle.main.infoDictionary ?? [:],
                fixedAudioContext: current && !Task.isCancelled
            ) {
                recordIdentificationMeasurement(record)
                await request.measurementContext?.recordComparisonResponse(
                    response: response, measurement: record,
                    isInitialAttempt: isInitialAttempt
                )
            }
        } else if let serverTiming = response.value(
            forHTTPHeaderField: "Server-Timing"
        ) {
            MerianLog.network.debug(
                "[⏱ BENCH] Server-Timing \(serverTiming, privacy: .public) region=\(response.value(forHTTPHeaderField: "X-Merian-Edge-Region") ?? "unknown", privacy: .public)"
            )
        }
    }
}
