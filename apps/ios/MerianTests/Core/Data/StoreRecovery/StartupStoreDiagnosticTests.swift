import CoreData
import Foundation
@testable import Merian
import XCTest

final class StartupStoreDiagnosticTests: XCTestCase {
    func testBoundarySharingExcludesUnknownFieldsAndRejectsOtherDiagnostics() throws {
        let text = try XCTUnwrap(StartupStoreBoundaryDiagnostic.text(
            for: StoreBootstrapBoundaryFailure.configuration
        ))
        var payload = try XCTUnwrap(JSONSerialization.jsonObject(with: Data(text.utf8)) as? [String: Any])
        payload["privateNote"] = "do not export this"
        let extended = try XCTUnwrap(String(data: JSONSerialization.data(withJSONObject: payload), encoding: .utf8))
        let shared = try XCTUnwrap(StartupStoreBoundaryDiagnostic.shareableText(from: extended))
        XCTAssertFalse(shared.contains("privateNote"))
        XCTAssertFalse(shared.contains("do not export this"))
        XCTAssertEqual(try JSONDecoder().decode(StartupStoreBoundaryDiagnostic.self,
                                               from: Data(shared.utf8)).stage, .configuration)
        XCTAssertNil(StartupStoreBoundaryDiagnostic.shareableText(from: "{}"))
        XCTAssertNil(StartupStoreBoundaryDiagnostic.shareableText(from: "not JSON"))
    }

    func testBoundaryDiagnosticRedactsPathsAndUnderlyingError() throws {
        let diagnostic = StartupStoreBoundaryDiagnostic(
            stage: .fenceAcquisition,
            error: NSError(domain: "private.person@example.invalid", code: 13,
                           userInfo: [NSLocalizedDescriptionKey: "private scan contents"]),
            storeURL: URL(fileURLWithPath: "/var/mobile/secret-container/Library/default.store"),
            anchor: URL(fileURLWithPath: "/private/var/mobile/secret-container")
        )
        let text = try XCTUnwrap(StartupStoreBoundaryDiagnostic.text(
            for: StoreBootstrapBoundaryFailure.diagnosed(diagnostic)
        ))
        let decoded = try JSONDecoder().decode(StartupStoreBoundaryDiagnostic.self, from: Data(text.utf8))
        XCTAssertEqual(decoded.stage, .fenceAcquisition)
        XCTAssertEqual(decoded.storePathCategory, "var_alias")
        XCTAssertEqual(decoded.anchorPathCategory, "private_var")
        XCTAssertEqual(decoded.storeParentLexicallyInsideAnchor, false)
        XCTAssertEqual(decoded.errorSummaries.first?.code, 13)
        for privateText in ["secret-container", "person@example.invalid", "private scan contents", "/var/mobile"] {
            XCTAssertFalse(text.contains(privateText))
        }
    }

    func testFreshStoreDiagnosticDoesNotReportMetadataReadFailure() throws {
        let currentSchemaMajor = CurrentSchema.versionIdentifier.major
        let tempDirectory = try StoreRecoveryTestSupport.makeTempDirectory()
        defer { try? FileManager.default.removeItem(at: tempDirectory) }

        let storeURL = tempDirectory.appendingPathComponent("default.store")
        let decision = ModelStoreRecoveryCoordinator.StoreMigrationDecision(
            hasStoreArtifacts: false,
            storedSchemaMajorVersion: nil,
            hint: .currentStore
        )
        let diagnostic = ModelStoreRecoveryCoordinator.makeStartupDiagnostic(
            storeURL: storeURL,
            currentSchemaMajor: currentSchemaMajor,
            migrationSchemas: "50,51",
            migrationStages: "50>51:C",
            decision: decision
        )

        XCTAssertFalse(diagnostic.store.hasArtifacts)
        XCTAssertTrue(diagnostic.store.artifacts.isEmpty)
        XCTAssertNil(diagnostic.store.metadataReadError)
    }

    func testStartupDiagnosticCapturesAttemptsAndRedactsPrivateText() throws {
        let currentSchemaMajor = CurrentSchema.versionIdentifier.major
        let tempDirectory = try StoreRecoveryTestSupport.makeTempDirectory()
        defer { try? FileManager.default.removeItem(at: tempDirectory) }

        let storeURL = tempDirectory.appendingPathComponent("default.store")
        try StoreRecoveryTestSupport.writeStoreArtifact(
            at: storeURL,
            contents: "store"
        )

        let decision = ModelStoreRecoveryCoordinator.StoreMigrationDecision(
            hasStoreArtifacts: true,
            storedSchemaMajorVersion: 48,
            hint: .recentSource(.v48)
        )
        var diagnostic = ModelStoreRecoveryCoordinator.makeStartupDiagnostic(
            storeURL: storeURL,
            currentSchemaMajor: currentSchemaMajor,
            migrationSchemas: "43,47,48,49,50",
            migrationStages: "43>49:C,48>49:C,49>50:L",
            decision: decision,
            now: Date(timeIntervalSince1970: 1_788_271_200)
        )
        let privateErrorDomain = "private.error.person@example.invalid"
        let error = NSError(
            domain: privateErrorDomain,
            code: NSPersistentStoreIncompatibleVersionHashError,
            userInfo: [
                NSLocalizedDescriptionKey:
                    "/private/var/mobile/default.store could not open",
                NSLocalizedFailureReasonErrorKey:
                    "person@example.invalid failed migration",
                NSDebugDescriptionErrorKey:
                    "scan note text should stay private"
            ]
        )

        diagnostic.recordAttempt(
            name: "recent-v48-known-good",
            outcome: "failure",
            error: error
        )
        diagnostic.recordFinalOutcome(
            "safe_mode",
            reason: "persistent_store_migration_failed"
        )

        let text = try XCTUnwrap(
            ModelStoreRecoveryCoordinator.startupDiagnosticText(diagnostic)
        )
        XCTAssertTrue(
            text.contains("\"currentSchemaMajor\" : \(currentSchemaMajor)")
        )
        XCTAssertTrue(
            text.contains(#""selectedStrategy" : "recent-source-v48""#)
        )
        XCTAssertTrue(text.contains(#""descriptionFingerprint""#))
        XCTAssertTrue(text.contains(#""failureReasonFingerprint""#))
        XCTAssertTrue(text.contains(#""debugDescriptionFingerprint""#))
        XCTAssertFalse(text.contains(privateErrorDomain))
        XCTAssertFalse(text.contains("/private/var/mobile"))
        XCTAssertFalse(text.contains(tempDirectory.path))
        XCTAssertFalse(text.contains("person@example.invalid"))
        XCTAssertFalse(text.contains("scan note text should stay private"))
        let errorSummary = try XCTUnwrap(
            diagnostic.attempts.first?.errorSummaries.first
        )
        XCTAssertTrue(errorSummary.domain.hasPrefix("sha256:"))
        XCTAssertFalse(
            diagnostic.telemetryProperties["first_error"]?.contains(
                privateErrorDomain
            ) == true
        )
        XCTAssertEqual(
            diagnostic.telemetryProperties["selected_strategy"],
            "recent-source-v48"
        )
        XCTAssertEqual(
            diagnostic.telemetryProperties["attempts"],
            "recent-v48-known-good:failure"
        )
        XCTAssertEqual(
            diagnostic.telemetryProperties["final_outcome"],
            "safe_mode"
        )
    }

    func testStoreMetadataStringsAreFingerprintedBeforeDiagnosticsPersist() throws {
        let tempDirectory = try StoreRecoveryTestSupport.makeTempDirectory()
        defer { try? FileManager.default.removeItem(at: tempDirectory) }

        let storeURL = tempDirectory.appendingPathComponent("default.store")
        let privateIdentifier = "PrivateID"
        let model = NSManagedObjectModel()
        model.versionIdentifiers = ["V51", privateIdentifier]
        let coordinator = NSPersistentStoreCoordinator(
            managedObjectModel: model
        )
        let store = try coordinator.addPersistentStore(
            ofType: NSSQLiteStoreType,
            configurationName: nil,
            at: storeURL
        )
        try coordinator.remove(store)

        let decision = ModelStoreRecoveryCoordinator.migrationDecision(
            at: storeURL,
            currentSchemaMajor: 51
        )
        let diagnostic = ModelStoreRecoveryCoordinator.makeStartupDiagnostic(
            storeURL: storeURL,
            currentSchemaMajor: 51,
            migrationSchemas: "50,51",
            migrationStages: "50>51:C",
            decision: decision
        )
        let text = try XCTUnwrap(
            ModelStoreRecoveryCoordinator.startupDiagnosticText(diagnostic)
        )

        XCTAssertEqual(diagnostic.store.storedSchemaMajorVersion, 51)
        XCTAssertFalse(diagnostic.store.modelVersionIdentifiers.isEmpty)
        XCTAssertTrue(
            diagnostic.store.modelVersionIdentifiers.allSatisfy {
                $0.hasPrefix("sha256:")
            }
        )
        XCTAssertTrue(
            diagnostic.store.modelVersionIdentifiers.contains(
                StoreRecoveryPrivacyPolicy.sanitizedMetadataString(
                    privateIdentifier
                )
            )
        )
        XCTAssertTrue(
            diagnostic.store.metadataFingerprints.keys.allSatisfy {
                $0.hasPrefix("sha256:")
            }
        )
        XCTAssertFalse(text.contains(privateIdentifier))
        XCTAssertFalse(
            diagnostic.telemetryProperties.values.contains { value in
                value.contains(privateIdentifier)
            }
        )
    }

    func testStartupDiagnosticCapturesMigrationRescueState() throws {
        let currentSchemaMajor = CurrentSchema.versionIdentifier.major
        let tempDirectory = try StoreRecoveryTestSupport.makeTempDirectory()
        defer { try? FileManager.default.removeItem(at: tempDirectory) }

        let storeURL = tempDirectory.appendingPathComponent("default.store")
        try StoreRecoveryTestSupport.writeStoreArtifact(
            at: storeURL,
            contents: "store"
        )
        let decision = ModelStoreRecoveryCoordinator.StoreMigrationDecision(
            hasStoreArtifacts: true,
            storedSchemaMajorVersion: 42,
            hint: .recentSource(.v42)
        )
        var diagnostic = ModelStoreRecoveryCoordinator.makeStartupDiagnostic(
            storeURL: storeURL,
            currentSchemaMajor: currentSchemaMajor,
            migrationSchemas: "42,49,50",
            migrationStages: "42>49:C,49>50:L",
            decision: decision,
            now: Date(timeIntervalSince1970: 1_788_271_200)
        )

        diagnostic.recordFinalOutcome(
            "recovered",
            reason: "legacy_store_rescued",
            rescueAttempted: true,
            rescuePerformed: true
        )

        XCTAssertEqual(
            diagnostic.telemetryProperties["diagnostic_schema"],
            "2"
        )
        XCTAssertEqual(
            diagnostic.telemetryProperties["final_reason"],
            "legacy_store_rescued"
        )
        XCTAssertEqual(
            diagnostic.telemetryProperties["rescue_attempted"],
            "true"
        )
        XCTAssertEqual(
            diagnostic.telemetryProperties["rescue_performed"],
            "true"
        )
        let text = try XCTUnwrap(
            ModelStoreRecoveryCoordinator.startupDiagnosticText(diagnostic)
        )
        XCTAssertTrue(text.contains(#""rescueAttempted" : true"#))
        XCTAssertTrue(text.contains(#""rescuePerformed" : true"#))
    }
}
