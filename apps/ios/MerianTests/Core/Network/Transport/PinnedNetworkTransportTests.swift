import Foundation
import Testing

@testable import Merian

@Suite("Pinned Network Transport")
struct PinnedNetworkTransportTests {
    @Test func productionConfigurationRetainsReviewedBounds() {
        let configuration = PinnedNetworkTransport.makeConfiguration()

        #expect(configuration.timeoutIntervalForRequest == 30)
        #expect(configuration.timeoutIntervalForResource == 90)
        #expect(configuration.httpMaximumConnectionsPerHost == 6)
        #expect(configuration.httpShouldSetCookies == false)
        #expect(configuration.waitsForConnectivity == false)
        #expect(configuration.urlCache == nil)
    }

    @Test(arguments: ["project.supabase.co", "SUPABASE.CO", "media.merian.app"])
    func serverTrustAlwaysUsesPlatformValidation(host: String) {
        let sender = UnusedChallengeSender()
        let challenge = URLAuthenticationChallenge(
            protectionSpace: URLProtectionSpace(
                host: host,
                port: 443,
                protocol: NSURLProtectionSpaceHTTPS,
                realm: nil,
                authenticationMethod: NSURLAuthenticationMethodServerTrust
            ),
            proposedCredential: nil,
            previousFailureCount: 0,
            failureResponse: nil,
            error: nil,
            sender: sender
        )
        var calls = 0
        PinnedNetworkTransport.handleServerTrustChallenge(
            URLSession.shared,
            challenge: challenge
        ) { disposition, credential in
            calls += 1
            #expect(disposition == .performDefaultHandling)
            #expect(credential == nil)
        }
        #expect(calls == 1)
    }

    @Test func concurrentFirstUseRetainsOneProductionSession() async {
        let transport = PinnedNetworkTransport()
        let identities = await withTaskGroup(
            of: ObjectIdentifier.self,
            returning: [ObjectIdentifier].self
        ) { group in
            for _ in 0..<32 {
                group.addTask {
                    transport.productionSessionIdentityForTesting
                }
            }
            var values: [ObjectIdentifier] = []
            for await identity in group {
                values.append(identity)
            }
            return values
        }

        #expect(Set(identities).count == 1)
    }

    @Test func injectedSessionOwnsTestDispatch() async throws {
        let mockTransport = ScopedMockTransport()
        let session = mockTransport.makeSession()
        defer { session.invalidateAndCancel() }
        mockTransport.register(path: "/transport-probe") { request in
            let url = try #require(request.url)
            let response = try #require(
                HTTPURLResponse(
                    url: url,
                    statusCode: 200,
                    httpVersion: nil,
                    headerFields: nil
                )
            )
            return (response, Data("transport-ok".utf8))
        }

        let transport = PinnedNetworkTransport()
        transport.overridingSession = session
        let url = try #require(
            URL(string: "https://example.supabase.co/transport-probe")
        )
        let (data, response) = try await transport.data(
            for: URLRequest(url: url)
        )

        #expect(data == Data("transport-ok".utf8))
        #expect((response as? HTTPURLResponse)?.statusCode == 200)
    }

    @Test func boundedDispatchUsesThePinnedSessionWithoutCaching() async throws {
        let mockTransport = ScopedMockTransport()
        let session = mockTransport.makeSession()
        defer { session.invalidateAndCancel() }
        mockTransport.register(path: "/bounded-transport-probe") { request in
            #expect(request.timeoutInterval == 2)
            #expect(request.cachePolicy == .reloadIgnoringLocalCacheData)
            let url = try #require(request.url)
            let response = try #require(
                HTTPURLResponse(
                    url: url,
                    statusCode: 200,
                    httpVersion: nil,
                    headerFields: nil
                )
            )
            return (response, Data("bounded-ok".utf8))
        }

        let transport = PinnedNetworkTransport()
        transport.overridingSession = session
        let url = try #require(
            URL(
                string:
                    "https://example.supabase.co/bounded-transport-probe"
            )
        )
        let (data, response) = try await transport.data(
            for: URLRequest(url: url),
            timeoutInterval: 2
        )

        #expect(data == Data("bounded-ok".utf8))
        #expect((response as? HTTPURLResponse)?.statusCode == 200)
    }

    @Test func boundedDispatchCancelsANonCompletingRequestAtItsDeadline() async throws {
        let configuration = URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [NonCompletingPinnedURLProtocol.self]
        let session = URLSession(configuration: configuration)
        defer { session.invalidateAndCancel() }

        let transport = PinnedNetworkTransport()
        transport.overridingSession = session
        let url = try #require(
            URL(string: "https://example.supabase.co/non-completing-probe")
        )
        let startedAt = ContinuousClock.now

        do {
            _ = try await transport.data(
                for: URLRequest(url: url),
                timeoutInterval: 0.05
            )
            Issue.record("A non-completing request escaped its deadline")
        } catch let error as URLError {
            #expect(error.code == .timedOut)
        }

        #expect(startedAt.duration(to: .now) < .seconds(1))
    }
}

private final class NonCompletingPinnedURLProtocol: URLProtocol {
    override static func canInit(with _: URLRequest) -> Bool {
        true
    }

    override static func canonicalRequest(for request: URLRequest) -> URLRequest {
        request
    }

    override func startLoading() {}

    override func stopLoading() {}
}

private final class UnusedChallengeSender: NSObject, URLAuthenticationChallengeSender {
    func use(_ credential: URLCredential, for challenge: URLAuthenticationChallenge) {}
    func continueWithoutCredential(for challenge: URLAuthenticationChallenge) {}
    func cancel(_ challenge: URLAuthenticationChallenge) {}
}
