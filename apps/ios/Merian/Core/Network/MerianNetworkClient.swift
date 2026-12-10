import Foundation
import os

// MARK: - Merian Network Client

/// Authenticated HTTP client for all Supabase Edge Function and R2 storage calls.
final class MerianNetworkClient {
    // MARK: - Singleton Architecture
    static let shared = MerianNetworkClient()

    private let supabaseUrl = MerianEnvironment.supabaseUrl
    /// No caller can access this memo or insert a response outside the validated request boundary.
    private let speciesDictionaryResponses = SpeciesDictionaryResponseCache()
    private let transport: NetworkTransportAssembly
    var observationHistoryMutationTransport: ObservationHistoryMutationTransport { transport.history }
    func reanalysisStatusTransport() -> ObservationReanalysisStatusTransport { transport.reanalysisStatus() }
    func analysisRetirementTransport() -> ObservationAnalysisRetirementTransport { transport.retirement() }
    func videoEvidenceTransport() -> ObservationVideoEvidenceTransport { transport.videoEvidence() }
    func captureStageTransport(authorizeSend: @escaping @MainActor @Sendable () throws -> Void) -> CaptureStageTransport { transport.captureStage(authorizeSend: authorizeSend) }
    func capturePrimaryTransport() -> CapturePrimaryTransport { transport.capturePrimary() }
    func captureCompletionTransport() -> CaptureCompletionTransport { transport.captureCompletion() }
    func compositionEvidenceTransport() -> ObservationCompositionEvidenceTransport { transport.compositionEvidence() }
    func compositionAnalysisTransport() -> ObservationCompositionAnalysisTransport { transport.compositionAnalysis() }
    func videoAnalysisTransport() -> ObservationVideoAnalysisTransport { transport.videoAnalysis() }
    func audioAnalysisTransport() -> ObservationAudioAnalysisTransport { transport.audioAnalysis() }
    func audioOutcomeTransport() -> ObservationAudioOutcomeTransport { transport.audioOutcome() }
    func initialPhotoAllocationTransport() -> InitialPhotoAllocationTransport { transport.initialPhotoAllocation() }
    func nativeReceivedStatusTransport() -> NativeReceivedStatusTransport { transport.nativeReceivedStatus() }
    func sourceReservationTransport() -> ObservationSourceReservationTransport { transport.sourceReservation() }

    init() {
        MerianEnvironment.requireHistoryQualificationConfiguration()
        transport = NetworkTransportAssembly(baseURL: supabaseUrl, publishableKey: MerianEnvironment.supabaseAnonKey)
    }

    // MARK: - Test Transport Overrides

    #if DEBUG
    /// Allows test suites to inject ephemeral configurations (like MockURLProtocol).
    var overridingSession: URLSession? {
        get { transport.overridingSession }
        set {
            transport.overridingSession = newValue
            resetSpeciesDictionaryCacheForTesting()
        }
    }

    /// Keeps request-construction tests independent from Supabase while still
    /// allowing dedicated tests to prove that consent failures stop dispatch.
    var overridingInferenceConsentCheck: (@Sendable () async throws -> Void)?

    /// Explicit account identity for mocked requests whose injected transport
    /// intentionally has no live Supabase SDK session. Production never reads
    /// this seam.
    var overridingAuthUserID: UUID? {
        get { transport.overridingAuthUserID }
        set { transport.overridingAuthUserID = newValue }
    }

    /// Lets the 401 recovery regression exercise the real request replay branch
    /// without refreshing or replacing a developer's persisted simulator session.
    var overridingAuthSessionRefresh: (@Sendable () async -> Bool)? {
        get { transport.overridingAuthSessionRefresh }
        set {
            transport.overridingAuthSessionRefresh = newValue
        }
    }
    #endif

    // MARK: - URL Construction

    /// Builds a URL for the given Edge Function path segment.
    /// Throws `MerianError.invalidURL` rather than crashing if `supabaseUrl` is misconfigured.
    private func endpointURL(_ function: String) throws -> URL {
        guard MerianEnvironment.isSupabaseConfigured else {
            MerianLog.network.error("Network request blocked because Supabase environment configuration is incomplete.")
            throw MerianError.invalidURL
        }
        return try EdgeFunctionRoutePolicy.endpointURL(
            baseURL: supabaseUrl,
            function: function
        )
    }

    private func makeExploreDecoder() -> JSONDecoder {
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return decoder
    }

    #if DEBUG
    func resetSpeciesDictionaryCacheForTesting() {
        speciesDictionaryResponses.resetForTesting()
    }
    #endif

    // MARK: - Authenticated Request Core

    /// Narrow entry point for endpoint extensions using snake-case JSON envelopes.
    /// Session state, Auth leases, retry policy, and cancellation remain private
    /// to the existing authenticated transport; this helper adds no retry layer.
    /// A supplied failure replaces decoding errors only, never transport errors.
    func performAuthenticatedJSONPost<Response: Decodable>(
        function: String,
        payload: [String: Any],
        responseType: Response.Type,
        timeoutInterval: TimeInterval = 30.0,
        idempotencyKey: String? = nil,
        decodingFailure: MerianError? = nil,
        expectedAuthUserID: UUID? = nil
    ) async throws -> Response {
        let url = try endpointURL(function)
        let body = try JSONSerialization.data(withJSONObject: payload)
        let (data, _) = try await SpeciesDictionaryRequestCoordinator.performRequest(
            function: function, cache: speciesDictionaryResponses,
            expectedAuthUserID: expectedAuthUserID,
            currentViewerID: { [self] in try await transport.requestPayloadAuthUserID() }
        ) { [self] viewerID in
            try await performAuthenticatedRequest(
                url: url, method: "POST", body: body,
                timeoutInterval: timeoutInterval, idempotencyKey: idempotencyKey,
                expectedAuthUserID: viewerID
            )
        }
        do {
            return try makeExploreDecoder().decode(responseType, from: data)
        } catch {
            if let decodingFailure { throw decodingFailure }
            throw error
        }
    }

    /// Sends a JSON POST whose caller intentionally ignores the successful body.
    /// Empty, non-JSON, and application-level fields in a 2xx body remain ignored;
    /// HTTP failures still use the existing authenticated transport policy.
    func performAuthenticatedJSONPost(
        function: String,
        payload: [String: Any],
        timeoutInterval: TimeInterval = 30.0
    ) async throws {
        let url = try endpointURL(function)
        let body = try JSONSerialization.data(withJSONObject: payload)
        _ = try await performAuthenticatedRequest(
            url: url,
            method: "POST",
            body: body,
            timeoutInterval: timeoutInterval
        )
    }

    /// Encodes a typed request body and returns bytes for domain-specific validation.
    /// URL construction, Auth, replay, and cancellation stay behind this boundary.
    /// Durable work that is itself drained by Auth transitions can defer
    /// classified-401 recovery to avoid recursively waiting for its own task.
    func performAuthenticatedEncodedJSONPost<Body: Encodable>(
        function: String,
        body: Body,
        timeoutInterval: TimeInterval,
        idempotencyKey: String? = nil,
        allowsUnauthorizedSessionRecovery: Bool = true
    ) async throws -> Data {
        let url = try endpointURL(function)
        let bodyData = try JSONEncoder().encode(body)
        let (data, _) = try await performAuthenticatedRequest(
            url: url,
            method: "POST",
            body: bodyData,
            timeoutInterval: timeoutInterval,
            idempotencyKey: idempotencyKey,
            allowsUnauthorizedSessionRecovery:
                allowsUnauthorizedSessionRecovery
        )
        return data
    }

    /// Builds an encoded body with the exact account later reacquired by transport.
    /// Configuration precedes account resolution and encoding; the body builder
    /// cannot escape or acquire mutable session state.
    func performAccountBoundEncodedJSONPost<Body: Encodable>(
        function: String,
        expectedAuthUserID: UUID? = nil,
        body: (UUID) -> Body
    ) async throws -> Data {
        let url = try endpointURL(function)
        let authUserID: UUID
        if let expectedAuthUserID {
            authUserID = expectedAuthUserID
        } else {
            authUserID = try await transport
                .requestPayloadAuthUserID()
        }
        let bodyData = try JSONEncoder().encode(body(authUserID))
        let (data, _) = try await performAuthenticatedRequest(
            url: url,
            method: "POST",
            body: bodyData,
            expectedAuthUserID: authUserID
        )
        return data
    }

    /// Value-only account boundary for owner-row reconstruction. Recovery may
    /// encode the UUID but cannot observe or retain Auth session/lease state;
    /// the status endpoint binds the encoded owner back to private transport.
    func authenticatedUserIDForOwnedScanRecovery() async throws -> UUID {
        try await transport.requestPayloadAuthUserID()
    }

    /// Value-only account boundary for inference payload construction. The
    /// endpoint can encode this UUID but cannot retain Auth session or lease state.
    func authenticatedUserIDForInferenceRequest() async throws -> UUID {
        try await transport.requestPayloadAuthUserID()
    }

    /// Fixed-route prewarm for the pinned inference connection pool. The
    /// endpoint owns best-effort error handling; session state remains private.
    func performInferenceTransportPrewarm() async throws {
        let url = try endpointURL("identify-multimodal")
        var request = URLRequest(
            url: url,
            cachePolicy: .reloadIgnoringLocalCacheData,
            timeoutInterval: 5
        )
        request.httpMethod = "OPTIONS"
        _ = try await transport.data(for: request)
    }

    /// Dispatches only the authenticated, non-reserving admission RPC over the
    /// shared pinned transport. The caller owns decoding and intentionally gets
    /// no Auth refresh, replay, or generic raw-request capability.
    func performPinnedScanAdmissionPreviewRequest(
        _ request: URLRequest,
        timeoutInterval: TimeInterval
    ) async throws -> (Data, URLResponse) {
        try AdmissionRPCRequestPolicy.validateAllowanceRequest(request, baseURL: supabaseUrl)
        return try await transport.data(
            for: request,
            timeoutInterval: timeoutInterval
        )
    }

    /// Fixed read-only RPC through the same account-bound, pinned dispatcher.
    func performOwnedIdentificationRead(
        body: Data,
        expectedAuthUserID: UUID,
        route: AdmissionRPCRequestPolicy.Route = .recipient
    ) async throws -> Data {
        guard route == .recipient || route == .reanalysisRecipient || route == .analysisState else { throw MerianError.invalidURL }
        let url = try AdmissionRPCRequestPolicy.url(baseURL: supabaseUrl, route: route)
        let (data, _) = try await performAuthenticatedRequest(
            url: url, method: "POST", body: body, timeoutInterval: 5,
            allowsTransientTransportRetry: false, allowsUnauthorizedSessionRecovery: false,
            expectedAuthUserID: expectedAuthUserID
        )
        return data
    }

    /// Builds one authenticated inference request without exposing endpoint URLs,
    /// Auth headers, or account-work leases to the endpoint extension.
    func makeAuthenticatedInferenceURLRequest(
        function: String,
        bodyData: Data,
        idempotencyKey: String,
        expectedAuthUserID: UUID,
        identificationAuthorization: IdentificationDispatchAuthorization
    ) async throws -> URLRequest {
        let url = try endpointURL(function)
        return try await transport.makeAuthenticatedJSONRequest(
            url: url,
            bodyData: bodyData,
            idempotencyKey: idempotencyKey,
            expectedAuthUserID: expectedAuthUserID,
            identificationAuthorization: identificationAuthorization
        )
    }

    /// Dispatches prepared Identify JSON through the existing private Auth,
    /// cancellation, refresh, and replay implementation.
    func performAuthenticatedInferenceJSONPost(
        function: String,
        body: Data,
        timeoutInterval: TimeInterval,
        idempotencyKey: String,
        expectedAuthUserID: UUID,
        identificationAuthorization: IdentificationDispatchAuthorization
    ) async throws -> Data {
        let url = try endpointURL(function)
        let (data, _) = try await performAuthenticatedRequest(
            url: url,
            method: "POST",
            body: body,
            timeoutInterval: timeoutInterval,
            idempotencyKey: idempotencyKey,
            expectedAuthUserID: expectedAuthUserID,
            identificationAuthorization: identificationAuthorization
        )
        return data
    }

    /// Dispatches a previously bound request while preserving its exact body,
    /// stable idempotency key, account, timeout, and queue-owned retry policy.
    func performAuthenticatedInferenceRequest(
        _ authenticatedRequest: AuthenticatedInferenceRequest,
        timeoutInterval: TimeInterval,
        allowsTransientTransportRetry: Bool,
        onRequestBodySent: (@Sendable () -> Void)?,
        measurementContext: IdentificationMeasurementContext? = nil,
        allowsUnauthorizedSessionRecovery: Bool = true
    ) async throws -> Data {
        let request = authenticatedRequest.request
        guard let url = request.url, let bodyData = request.httpBody else {
            throw MerianError.invalidURL
        }
        let (data, _) = try await performAuthenticatedRequest(
            url: url,
            method: "POST",
            body: bodyData,
            timeoutInterval: timeoutInterval,
            idempotencyKey: request.value(forHTTPHeaderField: "Idempotency-Key"),
            allowsTransientTransportRetry: allowsTransientTransportRetry,
            allowsUnauthorizedSessionRecovery: allowsUnauthorizedSessionRecovery,
            onRequestBodySent: onRequestBodySent,
            expectedAuthUserID: authenticatedRequest.expectedAuthUserID,
            measurementContext: measurementContext,
            identificationAuthorization: authenticatedRequest.identificationAuthorization
        )
        return data
    }

    /// Raw signed uploads reuse the pinned session without Edge authentication,
    /// response decoding, retry, or cancellation translation.
    func performPresignedUpload(request: URLRequest) async throws -> (Data, URLResponse) {
        try await transport.data(for: request)
    }

    func performPresignedUpload(request: URLRequest, fileURL: URL) async throws -> (Data, URLResponse) {
        try await transport.upload(for: request, fromFile: fileURL)
    }

    /// Returns JSON response bytes for endpoint-owned explicit-key decoding.
    /// Account binding, Auth leases, replay, and cancellation remain in the
    /// private transport. A durable caller with an outer quiescence-owned lease
    /// may return classified 401s to its own retry boundary.
    func performAuthenticatedJSONDataPost(
        function: String,
        payload: [String: Any],
        expectedAuthUserID: UUID? = nil,
        allowsUnauthorizedSessionRecovery: Bool = true
    ) async throws -> Data {
        let url = try endpointURL(function)
        let body = try JSONSerialization.data(withJSONObject: payload)
        let (data, _) = try await performAuthenticatedRequest(
            url: url,
            method: "POST",
            body: body,
            allowsUnauthorizedSessionRecovery:
                allowsUnauthorizedSessionRecovery,
            expectedAuthUserID: expectedAuthUserID
        )
        return data
    }

    /// Closed observation routes; the durable owner alone retries ambiguous outcomes.
    func performAuthenticatedObservationRequest(_ operation: ObservationOperation, body: Data, expectedAuthUserID: UUID) async throws -> Data {
        let url = try endpointURL(operation.function)
        let (data, _) = try await transport.execute(
            operation.request(url: url, body: body, ownerID: expectedAuthUserID))
        return data
    }

    /// Sends an already-serialized JSON body without changing its bytes.
    /// Endpoints with pre-dispatch validation first check configuration, then
    /// prepare the body and validate it before entering the private transport.
    func performAuthenticatedPreparedJSONPost(
        function: String,
        body: Data,
        timeoutInterval: TimeInterval = 30.0,
        idempotencyKey: String? = nil
    ) async throws -> Data {
        let url = try endpointURL(function)
        let (data, _) = try await performAuthenticatedRequest(
            url: url,
            method: "POST",
            body: body,
            timeoutInterval: timeoutInterval,
            idempotencyKey: idempotencyKey
        )
        return data
    }

    /// Fixed-route deletion bridge. Resolve configuration before the nonescaping
    /// body builder and forward the exact transition owner to private Auth transport.
    func performAccountDeletionJSONPost(
        ownedBy authTransitionOwner: AuthTransitionToken?,
        body: () throws -> Data?
    ) async throws -> (data: Data, statusCode: Int) {
        try MerianEnvironment.requireQualificationDeletionPermission()
        let url = try endpointURL("safe-delete")
        let bodyData = try body()
        let (data, response) = try await performAuthenticatedRequest(
            url: url,
            method: "POST",
            body: bodyData,
            authTransitionOwner: authTransitionOwner
        )
        return (data, response.statusCode)
    }

    /// Capability-only continuation deliberately bypasses user Auth. Its private
    /// transport retains the existing response bound, retry, and cancellation rules.
    func performAccountDeletionRecoveryJSONPost(
        body: () throws -> Data
    ) async throws -> (data: Data, statusCode: Int) {
        try MerianEnvironment.requireQualificationDeletionPermission()
        return try await transport.recovery.post(body: body)
    }

    /// Preserves endpoint-configuration failure precedence before validation or
    /// cache lookup. The URL builder and authenticated transport remain private.
    func validateEndpointConfiguration(_ function: String) throws {
        _ = try endpointURL(function)
    }

    /// Called by the composition root after a report or account transition.
    func invalidateSpeciesDictionaryVisibility() {
        speciesDictionaryResponses.invalidateDictionary()
    }

    /// Keeps memo access inside the client. Callers supply request values, never
    /// a cache entry or loader that could bypass authenticated response validation.
    func performCachedSpeciesDictionaryRequest(
        payload: [String: Any],
        requestedSpeciesId: String?,
        requestedScientificName: String?
    ) async throws -> SpeciesDictionaryEntry {
        try await SpeciesDictionaryRequestCoordinator.loadEntry(
            cache: speciesDictionaryResponses,
            requestedSpeciesId: requestedSpeciesId, requestedScientificName: requestedScientificName,
            currentViewerID: { [self] in try await transport.requestPayloadAuthUserID() },
            loadResponse: { [self] viewerID in
                try await performAuthenticatedJSONPost(
                    function: "species-dictionary-for-viewer", payload: payload,
                    responseType: SpeciesDictionaryResponse.self, expectedAuthUserID: viewerID
                )
            }
        )
    }

    /// A warm memo hit intentionally precedes transport cancellation and Auth.
    /// A miss can populate the memo only after the fixed stats validator accepts it.
    func performCachedSpeciesObservationStatsRequest(
        queryItems: [URLQueryItem],
        requestedSpeciesId: String,
        requestedScientificName: String
    ) async throws -> SpeciesObservationStatsEntry {
        if let cached = speciesDictionaryResponses.observationStatsEntry(
            speciesId: requestedSpeciesId,
            scientificName: requestedScientificName
        ) {
            return cached
        }

        let response = try await performAuthenticatedJSONGet(
            function: "species-observation-stats",
            queryItems: queryItems,
            responseType: SpeciesObservationStatsResponse.self,
            timeoutInterval: 20
        )
        let entry = try SpeciesDictionaryResponseValidator.observationStats(
            response,
            requestedSpeciesId: requestedSpeciesId,
            requestedScientificName: requestedScientificName
        )
        speciesDictionaryResponses.storeObservationStatsEntry(
            entry,
            requestedSpeciesId: requestedSpeciesId,
            requestedScientificName: requestedScientificName
        )
        return entry
    }

    /// Typed authenticated GET for endpoint-owned ordered query items. This uses
    /// the same header, Auth lease, retry, and cancellation path as JSON POST.
    private func performAuthenticatedJSONGet<Response: Decodable>(
        function: String,
        queryItems: [URLQueryItem],
        responseType: Response.Type,
        timeoutInterval: TimeInterval
    ) async throws -> Response {
        let url = try endpointURL(function)
        var components = URLComponents(url: url, resolvingAgainstBaseURL: false)
        components?.queryItems = queryItems
        guard let requestURL = components?.url else { throw MerianError.invalidURL }
        let (data, _) = try await performAuthenticatedRequest(
            url: requestURL,
            method: "GET",
            timeoutInterval: timeoutInterval
        )
        return try makeExploreDecoder().decode(responseType, from: data)
    }

    private func performAuthenticatedRequest(
        url: URL,
        method: String,
        body: Data? = nil,
        timeoutInterval: TimeInterval = 30.0,
        idempotencyKey: String? = nil,
        allowsTransientTransportRetry: Bool = true,
        allowsUnauthorizedSessionRecovery: Bool = true,
        onRequestBodySent: (@Sendable () -> Void)? = nil,
        authTransitionOwner: AuthTransitionToken? = nil,
        expectedAuthUserID: UUID? = nil,
        measurementContext: IdentificationMeasurementContext? = nil,
        identificationAuthorization: IdentificationDispatchAuthorization? = nil,
        contentType: AuthenticatedRequestExecutor.ContentType = .json
    ) async throws -> (Data, HTTPURLResponse) {
        return try await transport.execute(
            AuthenticatedRequestExecutor.Request(
                url: url,
                method: method,
                body: body,
                timeoutInterval: timeoutInterval,
                idempotencyKey: idempotencyKey,
                allowsTransientTransportRetry:
                    allowsTransientTransportRetry,
                allowsUnauthorizedSessionRecovery:
                    allowsUnauthorizedSessionRecovery,
                onRequestBodySent: onRequestBodySent,
                authTransitionOwner: authTransitionOwner,
                expectedAuthUserID: expectedAuthUserID,
                contentType: contentType,
                measurementContext: measurementContext,
                identificationAuthorization: identificationAuthorization
            )
        )
    }

}

/// One private pinned session and Auth dispatcher per client, shared by closed domain transports.
/// Ordinary request policy remains in the existing executor; this owner adds no routes or retries.
private final class NetworkTransportAssembly {
    private let baseURL: String
    private let sessionTransport: PinnedNetworkTransport
    private let authenticatedTransport: AuthenticatedTransportDispatcher
    let recovery: AccountDeletionRecoveryTransport
    let history: ObservationHistoryMutationTransport

    init(baseURL: String, publishableKey: String) {
        self.baseURL = baseURL
        let sessionTransport = PinnedNetworkTransport()
        self.sessionTransport = sessionTransport
        recovery = AccountDeletionRecoveryTransport(baseURL: baseURL, publishableKey: publishableKey, sessionTransport: sessionTransport)
        authenticatedTransport = AuthenticatedTransportDispatcher(sessionTransport: sessionTransport)
        history = ObservationHistoryMutationTransport(baseURL: baseURL, dispatcher: authenticatedTransport)
    }

    func reanalysisStatus() -> ObservationReanalysisStatusTransport { .init(baseURL: baseURL, dispatcher: authenticatedTransport) }
    func retirement() -> ObservationAnalysisRetirementTransport { .init(baseURL: baseURL, dispatcher: authenticatedTransport) }
    func videoEvidence() -> ObservationVideoEvidenceTransport { .init(baseURL: baseURL, dispatcher: authenticatedTransport) }
    func captureStage(authorizeSend: @escaping @MainActor @Sendable () throws -> Void) -> CaptureStageTransport { .init(baseURL: baseURL, dispatcher: authenticatedTransport, authorizeSend: authorizeSend) }
    func capturePrimary() -> CapturePrimaryTransport { .init(baseURL: baseURL, dispatcher: authenticatedTransport) }
    func captureCompletion() -> CaptureCompletionTransport { .init(baseURL: baseURL, dispatcher: authenticatedTransport) }
    func compositionEvidence() -> ObservationCompositionEvidenceTransport { .init(baseURL: baseURL, dispatcher: authenticatedTransport) }
    func compositionAnalysis() -> ObservationCompositionAnalysisTransport { .init(baseURL: baseURL, dispatcher: authenticatedTransport) }
    func videoAnalysis() -> ObservationVideoAnalysisTransport { .init(baseURL: baseURL, dispatcher: authenticatedTransport) }
    func audioAnalysis() -> ObservationAudioAnalysisTransport { .init(baseURL: baseURL, dispatcher: authenticatedTransport) }
    func audioOutcome() -> ObservationAudioOutcomeTransport { .init(baseURL: baseURL, dispatcher: authenticatedTransport) }
    func initialPhotoAllocation() -> InitialPhotoAllocationTransport { .init(baseURL: baseURL, dispatcher: authenticatedTransport) }
    func nativeReceivedStatus() -> NativeReceivedStatusTransport { .init(baseURL: baseURL, dispatcher: authenticatedTransport) }
    func sourceReservation() -> ObservationSourceReservationTransport { .init(baseURL: baseURL, dispatcher: authenticatedTransport) }

    func execute(_ request: AuthenticatedRequestExecutor.Request) async throws -> (Data, HTTPURLResponse) {
        try await AuthenticatedRequestExecutor.live(using: authenticatedTransport).execute(request)
    }
    func requestPayloadAuthUserID() async throws -> UUID { try await authenticatedTransport.requestPayloadAuthUserID() }
    func makeAuthenticatedJSONRequest(url: URL, bodyData: Data, idempotencyKey: String,
                                      expectedAuthUserID: UUID, identificationAuthorization: IdentificationDispatchAuthorization) async throws -> URLRequest {
        try await authenticatedTransport.makeAuthenticatedJSONRequest(url: url, bodyData: bodyData, idempotencyKey: idempotencyKey,
            expectedAuthUserID: expectedAuthUserID, identificationAuthorization: identificationAuthorization)
    }
    func data(for request: URLRequest) async throws -> (Data, URLResponse) { try await sessionTransport.data(for: request) }
    func data(for request: URLRequest, timeoutInterval: TimeInterval) async throws -> (Data, URLResponse) {
        try await sessionTransport.data(for: request, timeoutInterval: timeoutInterval)
    }
    func upload(for request: URLRequest, fromFile file: URL) async throws -> (Data, URLResponse) {
        try await sessionTransport.upload(for: request, fromFile: file)
    }

    #if DEBUG
    var overridingSession: URLSession? {
        get { sessionTransport.overridingSession }
        set { sessionTransport.overridingSession = newValue }
    }
    var overridingAuthUserID: UUID? {
        get { authenticatedTransport.overridingAuthUserID }
        set { authenticatedTransport.overridingAuthUserID = newValue }
    }
    var overridingAuthSessionRefresh: (@Sendable () async -> Bool)? {
        get { authenticatedTransport.overridingAuthSessionRefresh }
        set { authenticatedTransport.overridingAuthSessionRefresh = newValue }
    }
    #endif
}
