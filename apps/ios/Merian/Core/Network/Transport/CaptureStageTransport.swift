import Foundation

/// One pinned, account-bound attempt. The durable media owner supplies bytes,
/// dispatch/settlement fences and any preceding receipt. No automatic retry.
struct CaptureStageTransport {
    #if DEBUG
    // The foreground-ordering fixture keeps an intercepted reply open while
    // SwiftData finishes a second observation. Scope all three transport timers
    // to that upload task, including the joined data task's independent timer.
    @TaskLocal static var holdingFixtureReply = false
    static var requestSeconds: TimeInterval {
        #if targetEnvironment(simulator)
        if holdingFixtureReply && TestExecutionCoordinator.isRunningUnitTests &&
            TestExecutionCoordinator.isXCTestRuntimeLoaded { return 300 }
        #endif
        return 130
    }
    #else
    static let requestSeconds: TimeInterval = 130
    #endif
    private let baseURL: String
    private let dispatcher: AuthenticatedTransportDispatcher
    private let authorizeSend: @MainActor @Sendable () throws -> Void

    init(baseURL: String, dispatcher: AuthenticatedTransportDispatcher,
         authorizeSend: @escaping @MainActor @Sendable () throws -> Void = {}) {
        self.authorizeSend = authorizeSend
        self.baseURL = baseURL; self.dispatcher = dispatcher
    }

    func upload(_ wire: CaptureStageWireRequest, previous: CaptureStageReceipt? = nil,
                validateAttempt: @escaping @MainActor @Sendable () async throws -> Void,
                validateResponse: @escaping @MainActor @Sendable () throws -> Void) async throws -> CaptureStageReceipt {
        try Task.checkCancellation()
        try previous?.requirePlan(wire.plan)
        let url = try EdgeFunctionRoutePolicy.endpointURL(baseURL: baseURL, function: "upload-capture-stage")
        var request = URLRequest(url: url, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: Self.requestSeconds)
        request.httpMethod = "POST"; request.httpBody = wire.body
        request.setValue("application/octet-stream", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        let result = try await dispatcher.performCaptureStageUpload(.init(request: request, body: wire.body,
            onRequestBodySent: nil, authTransitionOwner: nil, expectedAuthUserID: wire.plan.ownerID, validateAttempt: {
                try await validateAttempt()
                try authorizeSend()
            }))
        guard let response = result.response as? HTTPURLResponse else { throw MerianError.invalidResponse }
        guard response.statusCode == 200 else {
            throw MerianError.httpError(statusCode: response.statusCode, message: "analysis_history_unavailable")
        }
        guard response.mimeType?.lowercased() == "application/json" else { throw MerianError.invalidResponse }
        let receipt = try CaptureStageReceipt(data: result.data, wire: wire, previous: previous)
        try await validateResponse()
        return receipt
    }
}
