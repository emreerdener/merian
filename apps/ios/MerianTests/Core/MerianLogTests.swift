import Foundation
@testable import Merian
import Testing

@Suite("Identity-safe logging")
struct MerianLogTests {
    @Test("Media-opening diagnostics never include arbitrary error payloads")
    func mediaOpeningDiagnosticsOmitPayloads() {
        let error = NSError(domain: "synthetic-private-domain", code: 42,
                            userInfo: [NSLocalizedDescriptionKey: "synthetic-private-description",
                                       NSFilePathErrorKey: "/synthetic/private/path"])
        #expect(SharedMediaOpeningDiagnostics.category(error) == "other")
        #expect(SharedMediaOpeningDiagnostics.category(IdentityBearingError()) == "other")
        #expect(SharedMediaOpeningDiagnostics.category(SharedMediaStorageFailure.busy) == "storageBusy")
        #expect(SharedMediaOpeningDiagnostics.category(SharedMediaStorageFailure.conflict) == "storageConflict")
        #expect(SharedMediaOpeningDiagnostics.category(PhotoPreparationFailure.inconsistentOwnership) == "inconsistentOwnership")
        #expect(SharedMediaOpeningDiagnostics.category(CancellationError()) == "cancelled")
    }

    @Test("Media-opening observation preserves errors, results and execution count")
    @MainActor
    func mediaOpeningObservationDoesNotRetryOrWrap() throws {
        let error = NSError(domain: "synthetic", code: 7)
        var attempts = 0
        do {
            try SharedMediaOpeningDiagnostics.observe(.nativeDiscovery) {
                attempts += 1
                throw error
            }
            Issue.record("Expected the original error")
        } catch let caught as NSError {
            #expect(caught === error)
        }
        #expect(attempts == 1)
        let value = SharedMediaOpeningDiagnostics.observe(.storeFence) { attempts += 1; return 42 }
        #expect(value == 42)
        #expect(attempts == 2)
    }

    private struct IdentityBearingError: Error, CustomStringConvertible {
        let description = "customer=550e8400-e29b-41d4-a716-446655440000"
    }

    @Test("Error diagnostics retain type only")
    func errorKindOmitsInstanceDescription() {
        let kind = MerianLog.errorKind(IdentityBearingError())

        #expect(kind.contains("IdentityBearingError"))
        #expect(!kind.contains("550e8400"))
        #expect(!kind.contains("customer"))
        #expect(kind.count <= 80)
    }

    @Test("Authentication and purchase logs do not interpolate identity-bearing values")
    func identitySourcesUseBoundedDiagnostics() throws {
        var repositoryRoot = URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent()
        for _ in 0..<4 {
            repositoryRoot.deleteLastPathComponent()
        }
        let relativePaths = [
            "apps/ios/Merian/Core/Network/SupabaseManager.swift",
            "apps/ios/Merian/Core/Security/RevenueCatManager.swift",
            "apps/ios/Merian/Core/Security/ConsentManager.swift",
            "apps/ios/Merian/Core/Network/KeychainManager.swift",
            "apps/ios/Merian/Core/Network/MerianNetworkClient.swift",
            "apps/ios/Merian/Core/Analytics/PostHogManager.swift",
            "apps/ios/Merian/Core/Security/SocialGuardManager.swift"
        ]
        let sources = try relativePaths.map {
            try String(
                contentsOf: repositoryRoot.appendingPathComponent($0),
                encoding: .utf8
            )
        }

        let identitySources = sources.joined()
        for forbidden in [
            "authResponse.user.id, privacy:",
            "pending.ghostUserId, privacy:",
            "appUserID, privacy:",
            "finalUserId, privacy:",
            "identifiedUserId, privacy:",
            "targetUserId, privacy:",
            "error.localizedDescription, privacy:",
            "error, privacy:",
            "Auth event:",
            "authenticated: \\("
        ] {
            #expect(!identitySources.contains(forbidden))
        }
        #expect(!(sources.last ?? "").contains("errString, privacy:"))
    }
}
