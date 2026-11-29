import Foundation

/// Available even when the persistent boundary cannot admit metadata reads.
/// Path categories describe only the system prefix, never container identities.
struct StartupStoreBoundaryDiagnostic: Codable, Sendable {
    enum Stage: String, Codable, Sendable {
        case appGroupConfiguration, appGroupContainer, fenceAcquisition
        case configuration, ownership, indeterminateConstruction, unknownBoundary
    }

    let stage: Stage
    let appVersion: String
    let buildNumber: String
    let sourceRevision: String?
    let timestamp: String
    let errorSummaries: [StartupStoreDiagnosticError]
    let storePathCategory: String?
    let anchorPathCategory: String?
    let storeParentLexicallyInsideAnchor: Bool?

    init(stage: Stage, error: Error? = nil, storeURL: URL? = nil, anchor: URL? = nil) {
        self.stage = stage
        appVersion = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "unknown"
        buildNumber = Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String ?? "unknown"
        sourceRevision = Bundle.main.object(forInfoDictionaryKey: "MERIAN_SOURCE_REVISION") as? String
        timestamp = ISO8601DateFormatter().string(from: Date())
        errorSummaries = error.map(ModelStoreRecoveryCoordinator.diagnosticErrorSummaries(for:)) ?? []
        storePathCategory = storeURL.map(Self.pathCategory)
        anchorPathCategory = anchor.map(Self.pathCategory)
        if let storeURL, let anchor {
            storeParentLexicallyInsideAnchor = storeURL.deletingLastPathComponent()
                .standardizedFileURL.pathComponents.starts(with: anchor.standardizedFileURL.pathComponents)
        } else {
            storeParentLexicallyInsideAnchor = nil
        }
    }

    static func text(for error: Error) -> String? {
        let diagnostic: Self
        switch error {
        case StoreBootstrapBoundaryFailure.diagnosed(let value): diagnostic = value
        case StoreBootstrapBoundaryFailure.configuration: diagnostic = .init(stage: .configuration)
        case StoreBootstrapBoundaryFailure.ownership: diagnostic = .init(stage: .ownership)
        case StoreBootstrapBoundaryFailure.indeterminateConstruction:
            diagnostic = .init(stage: .indeterminateConstruction)
        default: diagnostic = .init(stage: .unknownBoundary, error: error)
        }
        return (try? StoreRecoveryJSONCoding.encode(diagnostic)).flatMap { String(data: $0, encoding: .utf8) }
    }

    /// Boundary summaries contain no store contents and remain available without
    /// an App Store receipt. Re-encoding excludes any unrelated payload fields.
    static func shareableText(from text: String) -> String? {
        guard let diagnostic = try? JSONDecoder().decode(Self.self, from: Data(text.utf8)),
              let data = try? StoreRecoveryJSONCoding.encode(diagnostic) else { return nil }
        return String(data: data, encoding: .utf8)
    }

    private static func pathCategory(_ url: URL) -> String {
        if url.pathComponents.starts(with: ["/", "private", "var"]) { return "private_var" }
        if url.pathComponents.starts(with: ["/", "var"]) { return "var_alias" }
        return "other"
    }
}

struct StartupStoreDiagnostic: Codable, Equatable {
    let schemaVersion: Int
    let timestamp: String
    let appVersion: String
    let buildNumber: String
    let osVersion: String
    let currentSchemaMajor: Int
    let migrationSchemas: String
    let migrationStages: String
    let selectedStrategy: String
    let store: StartupStoreDiagnosticStore
    private(set) var attempts: [StartupStoreDiagnosticAttempt]
    private(set) var finalOutcome: String?
    private(set) var finalReason: String?
    private(set) var quarantineAttempted: Bool
    private(set) var quarantinePerformed: Bool
    private(set) var rescueAttempted: Bool
    private(set) var rescuePerformed: Bool

    init(
        schemaVersion: Int = 2,
        timestamp: String,
        appVersion: String,
        buildNumber: String,
        osVersion: String,
        currentSchemaMajor: Int,
        migrationSchemas: String,
        migrationStages: String,
        selectedStrategy: String,
        store: StartupStoreDiagnosticStore,
        attempts: [StartupStoreDiagnosticAttempt] = [],
        finalOutcome: String? = nil,
        finalReason: String? = nil,
        quarantineAttempted: Bool = false,
        quarantinePerformed: Bool = false,
        rescueAttempted: Bool = false,
        rescuePerformed: Bool = false
    ) {
        self.schemaVersion = schemaVersion
        self.timestamp = timestamp
        self.appVersion = appVersion
        self.buildNumber = buildNumber
        self.osVersion = osVersion
        self.currentSchemaMajor = currentSchemaMajor
        self.migrationSchemas = migrationSchemas
        self.migrationStages = migrationStages
        self.selectedStrategy = selectedStrategy
        self.store = store
        self.attempts = attempts
        self.finalOutcome = finalOutcome
        self.finalReason = finalReason
        self.quarantineAttempted = quarantineAttempted
        self.quarantinePerformed = quarantinePerformed
        self.rescueAttempted = rescueAttempted
        self.rescuePerformed = rescuePerformed
    }

    mutating func recordAttempt(name: String, outcome: String, error: Error? = nil) {
        attempts.append(
            StartupStoreDiagnosticAttempt(
                name: name,
                outcome: outcome,
                errorSummaries: error.map(ModelStoreRecoveryCoordinator.diagnosticErrorSummaries(for:)) ?? []
            )
        )
    }

    mutating func recordFinalOutcome(
        _ outcome: String,
        reason: String?,
        quarantineAttempted: Bool? = nil,
        quarantinePerformed: Bool? = nil,
        rescueAttempted: Bool? = nil,
        rescuePerformed: Bool? = nil
    ) {
        finalOutcome = outcome
        finalReason = reason
        if let quarantineAttempted {
            self.quarantineAttempted = quarantineAttempted
        }
        if let quarantinePerformed {
            self.quarantinePerformed = quarantinePerformed
        }
        if let rescueAttempted {
            self.rescueAttempted = rescueAttempted
        }
        if let rescuePerformed {
            self.rescuePerformed = rescuePerformed
        }
    }

    var telemetryProperties: [String: String] {
        var properties: [String: String] = [
            "diagnostic_schema": String(schemaVersion),
            "app_version": appVersion,
            "build_number": buildNumber,
            "current_schema_major": String(currentSchemaMajor),
            "migration_schemas": migrationSchemas,
            "migration_stages": migrationStages,
            "selected_strategy": selectedStrategy,
            "store_has_artifacts": String(store.hasArtifacts),
            "store_artifact_count": String(store.artifacts.count),
            "stored_schema_major": store.storedSchemaMajorVersion.map(String.init) ?? "none",
            "model_version_identifiers": limited(store.modelVersionIdentifiers.joined(separator: ",")),
            "attempt_count": String(attempts.count),
            "attempts": limited(attempts.map { "\($0.name):\($0.outcome)" }.joined(separator: ",")),
            "final_outcome": finalOutcome ?? "unknown",
            "final_reason": finalReason ?? "none",
            "quarantine_attempted": String(quarantineAttempted),
            "quarantine_performed": String(quarantinePerformed),
            "rescue_attempted": String(rescueAttempted),
            "rescue_performed": String(rescuePerformed)
        ]

        if !store.artifacts.isEmpty {
            properties["store_artifacts"] = limited(
                store.artifacts
                    .map { "\($0.name):\($0.sizeBytes.map(String.init) ?? "unknown")" }
                    .joined(separator: ",")
            )
        }

        if !store.metadataFingerprints.isEmpty {
            properties["metadata_fingerprints"] = limited(
                store.metadataFingerprints
                    .keys
                    .sorted()
                    .map { "\($0)=\(store.metadataFingerprints[$0] ?? "")" }
                    .joined(separator: ",")
            )
        }

        if let metadataReadError = store.metadataReadError {
            properties["metadata_error"] = metadataReadError.telemetrySummary
        }

        if let firstError = attempts.lazy.flatMap(\.errorSummaries).first {
            properties["first_error"] = firstError.telemetrySummary
        }

        return properties
    }

    private func limited(_ value: String, maxLength: Int = 512) -> String {
        guard value.count > maxLength else { return value }
        return String(value.prefix(maxLength))
    }
}

struct StartupStoreDiagnosticAttempt: Codable, Equatable {
    let name: String
    let outcome: String
    let errorSummaries: [StartupStoreDiagnosticError]
}

struct StartupStoreDiagnosticStore: Codable, Equatable {
    let hasArtifacts: Bool
    let artifacts: [StartupStoreDiagnosticArtifact]
    let storedSchemaMajorVersion: Int?
    let modelVersionIdentifiers: [String]
    let metadataFingerprints: [String: String]
    let metadataReadError: StartupStoreDiagnosticError?
}

struct StartupStoreDiagnosticArtifact: Codable, Equatable {
    let name: String
    let sizeBytes: Int64?
}

struct StartupStoreDiagnosticError: Codable, Equatable, Sendable {
    let domain: String
    let code: Int
    let descriptionFingerprint: String?
    let failureReasonFingerprint: String?
    let debugDescriptionFingerprint: String?

    var telemetrySummary: String {
        [
            domain,
            String(code),
            descriptionFingerprint.map { "d:\($0)" },
            failureReasonFingerprint.map { "f:\($0)" },
            debugDescriptionFingerprint.map { "x:\($0)" }
        ]
        .compactMap { $0 }
        .joined(separator: "|")
    }
}
