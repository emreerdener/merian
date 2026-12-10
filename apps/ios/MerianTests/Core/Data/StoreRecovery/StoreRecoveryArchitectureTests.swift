import Foundation
@testable import Merian
import XCTest

final class StoreRecoveryArchitectureTests: XCTestCase {
    func testRecoveryCoordinatorDoesNotReferenceAuthOrSessionManagers() throws {
        let forbiddenTokens = [
            "KeychainManager",
            "SupabaseManager",
            "PostHogManager.shared.reset",
            "signOut(",
            "initializeGhostSession",
            "currentUser"
        ]
        let sources = try productionSwiftSources()

        let violations = try sources.flatMap { sourceURL in
            let source = try String(contentsOf: sourceURL, encoding: .utf8)
            return forbiddenTokens.compactMap { token in
                source.contains(token)
                    ? "\(sourceURL.lastPathComponent):\(token)"
                    : nil
            }
        }

        XCTAssertTrue(
            violations.isEmpty,
            "Store recovery must remain isolated from auth/session state. " +
                "Violations: \(violations.joined(separator: ", "))"
        )
    }

    func testStoreRecoveryDeclarationsHaveFocusedOwners() throws {
        let expectedOwners = [
            ("enum ModelStoreRecoveryCoordinator {", "ModelStoreRecoveryCoordinator.swift"),
            ("enum ModelContainerFactory {", "ModelContainerFactory.swift"),
            ("struct Persistent {", "ModelContainerFactory+Persistent.swift"),
            ("final class PersistentStoreBootstrapSession {", "PersistentStoreBootstrapSession.swift"),
            ("struct NativeReleaseStartupAdmission {", "PersistentStoreBootstrapSession.swift"),
            ("enum ModelContainerBootstrapper {", "ModelContainerBootstrapper.swift"),
            ("enum RecentSourceSchema:", "StoreMigrationModels.swift"),
            ("struct StoreMigrationDecision:", "StoreMigrationModels.swift"),
            ("enum StartupStoreState:", "StartupStoreBootstrapModels.swift"),
            ("struct StartupRecoveryNotice:", "StartupStoreBootstrapModels.swift"),
            ("struct ModelContainerBootstrapOutcome {", "StartupStoreBootstrapModels.swift"),
            ("struct StartupStoreDiagnostic:", "StartupStoreDiagnostic.swift"),
            ("enum StoreRecoveryJSONCoding {", "StoreRecoveryJSONCoding.swift"),
            ("struct ModelStoreRecoveryManifest:", "StoreRecoveryManifest.swift"),
            ("enum StoreRecoveryErrorPolicy {", "ModelStoreRecoveryPolicy.swift"),
            ("enum StoreRecoveryPrivacyPolicy {", "StoreRecoveryPrivacyPolicy.swift"),
            ("enum StoreRecoveryMetadataService {", "StoreRecoveryMetadataService.swift"),
            ("enum StoreRecoveryArtifactArchiver {", "StoreRecoveryArtifactArchiver.swift")
        ]
        let sources = try productionSwiftSources()

        for (declarationMarker, expectedFilename) in expectedOwners {
            let owners = try sources.filter { sourceURL in
                try String(contentsOf: sourceURL, encoding: .utf8)
                    .contains(declarationMarker)
            }
            XCTAssertEqual(
                owners.map(\.lastPathComponent),
                [expectedFilename],
                "\(declarationMarker) must remain solely in \(expectedFilename)."
            )
        }
    }

    func testStoreRecoveryProductionFilesStayWithinReviewGuard() throws {
        let root = try DatabaseActorTestSupport.repositoryRoot()
        let policy = try IOSSourceSizePolicy.load(root: root)
        let productionRoot = root.appendingPathComponent(policy.productionRoot)
        try assertFilesStayWithinReviewGuard(productionSwiftSources()) { source in
            policy.productionRule(for: try source.testSourcePath(relativeTo: productionRoot))
        }
    }

    func testStoreRecoveryTestFilesStayWithinReviewGuard() throws {
        try assertFilesStayWithinReviewGuard(swiftSources(under: testSourceRoot)) { _ in
            .init(counter: .segments, ceiling: 600)
        }
    }

    func testPureStoreRecoveryLayersDoNotOwnEffects() throws {
        let pureDirectories = ["Models", "Policies"]
        let forbiddenImports = [
            "import SwiftUI",
            "import Supabase",
            "import RevenueCat"
        ]

        for directory in pureDirectories {
            let directoryURL = storeRecoverySourceRoot
                .appendingPathComponent(directory, isDirectory: true)
            for sourceURL in try swiftSources(under: directoryURL) {
                let source = try String(
                    contentsOf: sourceURL,
                    encoding: .utf8
                )
                let violations = forbiddenImports.filter { source.contains($0) }
                XCTAssertTrue(
                    violations.isEmpty,
                    "\(sourceURL.lastPathComponent) has effect imports: " +
                        violations.joined(separator: ", ")
                )
            }
        }
    }

    func testStoreRecoveryTestsUseMirroredOwnership() throws {
        let legacyTestURL = iosRoot
            .appendingPathComponent("MerianTests")
            .appendingPathComponent("App")
            .appendingPathComponent("ModelStoreRecoveryCoordinatorTests.swift")
        let expectedTestFiles = [
            "ModelContainerBootstrapperTests.swift",
            "ModelStoreRecoveryCoordinatorTests.swift",
            "PersistentStoreBootstrapSessionTests.swift",
            "StartupStoreDiagnosticTests.swift",
            "StartupStoreFenceTests.swift",
            "StoreRecoveryArchitectureTests.swift",
            "StoreRecoveryArtifactArchiverTests.swift",
            "StoreRecoveryTestSupport.swift"
        ]
        let testFiles = try swiftSources(under: testSourceRoot)
            .map(\.lastPathComponent)

        XCTAssertFalse(FileManager.default.fileExists(atPath: legacyTestURL.path))
        XCTAssertEqual(testFiles, expectedTestFiles)
    }

    func testUsableContainerRecoveryNoticeIsConfinedToProfile() throws {
        let appRoot = iosRoot.appendingPathComponent("Merian")
        let source = try String(
            contentsOf: appRoot.appendingPathComponent("App/MerianApp.swift"),
            encoding: .utf8
        )
        let sceneStart = try XCTUnwrap(source.range(of: "// MARK: - Scene Hierarchy"))
        let workspaceStart = try XCTUnwrap(
            source.range(of: "if let container {", range: sceneStart.upperBound..<source.endIndex)
        )
        let workspaceEnd = try XCTUnwrap(
            source.range(of: "                } else {", range: workspaceStart.upperBound..<source.endIndex)
        )
        let workspace = String(source[workspaceStart.lowerBound..<workspaceEnd.lowerBound])
        let profile = try String(
            contentsOf: appRoot.appendingPathComponent("Features/Profile/UserProfile/Views/ProfileTabView.swift"),
            encoding: .utf8
        )

        XCTAssertFalse(workspace.contains("StartupRecoveryNoticeView("))
        XCTAssertTrue(workspace.contains(".environment(\\.startupRecoveryNotice, startupRecoveryNotice)"))
        XCTAssertTrue(profile.contains("DisclosureGroup(\"Local library status\")"))
        XCTAssertTrue(profile.contains("StartupRecoveryNoticeView(notice: startupRecoveryNotice)"))
        XCTAssertTrue(source.contains("title: \"Startup Blocked\""))
    }

    func testAppRootDelegatesContainerConstructionToStoreRecovery() throws {
        let appRoot = iosRoot.appendingPathComponent("Merian")
        let source = try String(
            contentsOf: appRoot.appendingPathComponent("App/MerianApp.swift"),
            encoding: .utf8
        )

        XCTAssertTrue(source.contains("ModelContainerBootstrapper.bootstrap()"))
        XCTAssertFalse(source.contains("ModelContainer("))
        XCTAssertFalse(source.contains("SchemaMigrationPlan"))
        XCTAssertFalse(source.contains("quarantineStoreArtifacts"))
        XCTAssertFalse(
            source.contains("rescueStoreArtifactsAfterMigrationFailure")
        )
    }

    func testSafeModeInMemoryContainerDoesNotValidateMigrationPlan() throws {
        let source = try String(
            contentsOf: storeRecoverySourceRoot
                .appendingPathComponent("Services")
                .appendingPathComponent("ModelContainerFactory.swift"),
            encoding: .utf8
        )
        let start = try XCTUnwrap(
            source.range(of: "private static func makeInMemoryContainerUnchecked()")
        )
        let end = try XCTUnwrap(
            source.range(
                of: "static func makeContainerCatchingObjectiveCExceptions(",
                range: start.upperBound..<source.endIndex
            )
        )
        let function = source[start.lowerBound..<end.lowerBound]

        XCTAssertTrue(
            function.contains("Schema(versionedSchema: CurrentSchema.self)")
        )
        XCTAssertTrue(function.contains("isStoredInMemoryOnly: true"))
        XCTAssertTrue(function.contains("ModelContainer("))
        XCTAssertFalse(function.contains("migrationPlan:"))
        XCTAssertFalse(function.contains("MerianMigrationPlan.self"))
    }

    private var iosRoot: URL {
        var url = URL(fileURLWithPath: #filePath)
        for _ in 0..<5 {
            url.deleteLastPathComponent()
        }
        return url
    }

    private var storeRecoverySourceRoot: URL {
        iosRoot
            .appendingPathComponent("Merian")
            .appendingPathComponent("Core")
            .appendingPathComponent("Data")
            .appendingPathComponent("StoreRecovery", isDirectory: true)
    }

    private var testSourceRoot: URL {
        iosRoot
            .appendingPathComponent("MerianTests")
            .appendingPathComponent("Core")
            .appendingPathComponent("Data")
            .appendingPathComponent("StoreRecovery", isDirectory: true)
    }

    private func productionSwiftSources() throws -> [URL] {
        try swiftSources(under: storeRecoverySourceRoot)
    }

    private func assertFilesStayWithinReviewGuard(
        _ sourceURLs: [URL], ruleFor: (URL) throws -> IOSSourceSizePolicy.Rule
    ) throws {
        for sourceURL in sourceURLs {
            let source = try String(contentsOf: sourceURL, encoding: .utf8)
            let rule = try ruleFor(sourceURL)
            let lineCount = rule.count(source)

            XCTAssertLessThanOrEqual(
                lineCount,
                rule.ceiling,
                "\(sourceURL.lastPathComponent) has \(lineCount) lines."
            )
        }
    }

    private func swiftSources(under root: URL) throws -> [URL] {
        let resourceKeys: Set<URLResourceKey> = [.isRegularFileKey]
        guard let enumerator = FileManager.default.enumerator(
            at: root,
            includingPropertiesForKeys: Array(resourceKeys),
            options: [.skipsHiddenFiles]
        ) else {
            XCTFail("Unable to enumerate \(root.path)")
            return []
        }

        return try enumerator.compactMap { item in
            guard let url = item as? URL,
                  url.pathExtension == "swift",
                  try url.resourceValues(forKeys: resourceKeys).isRegularFile == true else {
                return nil
            }
            return url
        }
        .sorted { $0.path < $1.path }
    }
}
