import CryptoKit
import Foundation
import SwiftData

/// A device's acknowledged saved display, never reconstructed provider output.
/// This envelope is local-only and cannot supply missing evidence on another device.
enum SavedIdentificationDisplayBaseline {
    /// Closed field names only: callers must never report the compared values.
    enum Mismatch: String {
        case sourceIdentity, malformedResult, confidence, biological, reasoning, tier
        case speciesIdentifier, primary, provenance, candidates, pet
    }

    private struct JSONField {
        let key: String
        let bytes: Data?
        let mismatch: Mismatch
    }

    static func mismatches(_ display: AnalysisDisplaySnapshot, matching result: ObservationHistoryPage.Result) throws -> [Mismatch] {
        guard result.version == 3, result.analysisID == display.analysisID else { return [.sourceIdentity] }
        guard let envelope = try JSONSerialization.jsonObject(with: result.bytes) as? [String: Any],
              let saved = envelope["result"] as? [String: Any] else { return [.malformedResult] }
        var failures: [Mismatch] = []
        if let confidence = saved["ai_confidence_score"] as? Double {
            if confidence != display.confidenceScore { failures.append(.confidence) }
        } else { failures.append(.confidence) }
        if (saved["is_biological_subject"] as? Bool) != display.isBiological { failures.append(.biological) }
        if (saved["ai_reasoning"] as? String) != display.aiReasoning { failures.append(.reasoning) }
        if (saved["inference_tier"] as? String) != display.inferenceTier { failures.append(.tier) }
        if saved["species_id"] is NSNull {
            if !display.speciesId.isEmpty { failures.append(.speciesIdentifier) }
        } else if let identifier = saved["species_id"] as? String, let expected = UUID(uuidString: identifier) {
            if UUID(uuidString: display.speciesId) != expected { failures.append(.speciesIdentifier) }
        } else { failures.append(.speciesIdentifier) }
        let fields: [JSONField] = [
            .init(key: "primary_identification", bytes: display.primaryIdentificationData, mismatch: .primary),
            .init(key: "identification_provenance", bytes: display.identificationProvenanceData, mismatch: .provenance),
            .init(key: "candidates", bytes: display.candidatesData, mismatch: .candidates),
            .init(key: "pet_identification", bytes: display.petIdentificationData, mismatch: .pet)
        ]
        for field in fields {
            if let expected = saved[field.key], matchesJSON(field.bytes, expected) { continue }
            failures.append(field.mismatch)
        }
        return failures
    }

    static func capture(_ display: AnalysisDisplaySnapshot, matching result: ObservationHistoryPage.Result) throws -> Data? {
        guard try mismatches(display, matching: result).isEmpty else { return nil }
        // A local display may itself exceed the limit or contain non-JSON
        // values. Neither can establish a baseline or block authority sync.
        guard let displayData = try? display.storedData() else { return nil }
        let object: [String: Any] = ["schema_version": 1, "origin": "saved_local_projection", "source_result_version": 3,
            "display": try JSONSerialization.jsonObject(with: displayData)]
        let data = try JSONSerialization.data(withJSONObject: object, options: [.sortedKeys])
        // Optional display must not prevent durable result/authority admission.
        guard data.count <= LocalAnalysisRecord.maximumSnapshotBytes else { return nil }
        return data
    }

    /// First enrollment only: the caller revalidates the retained same-owner
    /// completion proof inside its final account/deletion-fenced transaction.
    /// Local dictionary UUIDs are not server taxonomy IDs. Keep both identities
    /// and the immutable server bytes. The original completion hash is retained
    /// provenance, not a signature or a revalidation after the job is removed.
    static func captureOrdinary(_ display: AnalysisDisplaySnapshot, matching result: ObservationHistoryPage.Result,
                                proof: OrdinaryInferenceCompletion.Proof, owner: UUID) throws -> Data? {
        guard proof.version == 1, proof.ownerID == owner, proof.speciesID == display.speciesId,
              try OrdinaryInferenceCompletion.Projection(display) == proof.projection,
              let envelope = try JSONSerialization.jsonObject(with: result.bytes) as? [String: Any],
              envelope["observation_id"] as? String == proof.scanID.uuidString.lowercased(),
              matchesOrdinaryDisplay(display, result: result) else { return nil }
        let object: [String: Any] = ["schema_version": 2, "origin": "ordinary_completion_local_projection",
            "source_result_version": 3, "source_result_sha256": digest(result.bytes),
            "original_completion_sha256": proof.resultSHA256,
            "display": try JSONSerialization.jsonObject(with: display.storedData())]
        let data = try JSONSerialization.data(withJSONObject: object, options: [.sortedKeys])
        return data.count <= LocalAnalysisRecord.maximumSnapshotBytes ? data : nil
    }

    /// Legacy enrollment without a completion proof may use the immutable primary
    /// identity already in the imported result. This is a local saved projection,
    /// not reconstructed provider output or a substitute completion proof.
    static func captureLegacyPrimary(_ display: AnalysisDisplaySnapshot, matching result: ObservationHistoryPage.Result) throws -> Data? {
        let differences = try mismatches(display, matching: result)
        guard differences.allSatisfy({ $0 == .speciesIdentifier || $0 == .candidates }),
              legacyPrimaryBinding(display) == .matched,
              let envelope = try JSONSerialization.jsonObject(with: result.bytes) as? [String: Any],
              let saved = envelope["result"] as? [String: Any],
              let serverID = saved["species_id"] as? String, UUID(uuidString: serverID) != nil,
              UUID(uuidString: display.speciesId) != nil,
              matchesLegacyCandidates(display.candidatesData, expected: saved["candidates"]),
              let displayData = try? display.storedData() else { return nil }
        let object: [String: Any] = ["schema_version": 3, "origin": "legacy_primary_local_projection",
            "source_result_version": 3, "source_result_sha256": digest(result.bytes),
            "display": try JSONSerialization.jsonObject(with: displayData)]
        let data = try JSONSerialization.data(withJSONObject: object, options: [.sortedKeys])
        return data.count <= LocalAnalysisRecord.maximumSnapshotBytes ? data : nil
    }

    /// Cutover import of an older saved identification. The local names are
    /// preserved as saved, not asserted to be an original provider identity.
    /// Only enrollment's unchanged, account-bound baseline may admit this cache.
    enum LegacyImportStatus: String {
        case eligible, sourceConflict, primaryPresent, provenanceUnsupported, candidateMapping
        case invalidIdentifier, displayEncoding, displayTooLarge
    }

    enum LegacyProvenanceBinding: String {
        case absent, supportedPrePrimary, malformed, primaryRequired, unsupported
    }

    enum LegacyCandidateBinding: String {
        case exact, emptyEquivalent, ordinary, historical, missingLocal, missingServer
        case unsupportedShape, unsupportedKeys, unsupportedRank, malformed, differentValues
        var matches: Bool { [.exact, .emptyEquivalent, .ordinary, .historical].contains(self) }
    }

    struct LegacyImportEvaluation {
        var status: LegacyImportStatus
        let provenance: LegacyProvenanceBinding
        let candidates: LegacyCandidateBinding
        var data: Data?
    }

    static func captureLegacyImport(_ display: AnalysisDisplaySnapshot, matching result: ObservationHistoryPage.Result) throws -> Data? {
        try evaluateLegacyImport(display, matching: result).data
    }

    /// The same closed decision drives capture and diagnostics; never logs compared values.
    static func evaluateLegacyImport(_ display: AnalysisDisplaySnapshot, matching result: ObservationHistoryPage.Result) throws -> LegacyImportEvaluation {
        let differences = try mismatches(display, matching: result)
        let envelope = try JSONSerialization.jsonObject(with: result.bytes) as? [String: Any]
        let saved = envelope?["result"] as? [String: Any]
        let provenance = legacyProvenanceBinding(display.identificationProvenanceData)
        let candidates = legacyCandidateBinding(display.candidatesData, expected: saved?["candidates"], allowEmpty: true)
        var evaluation = LegacyImportEvaluation(status: .sourceConflict, provenance: provenance, candidates: candidates)
        guard differences.allSatisfy({ $0 == .speciesIdentifier || $0 == .candidates }),
              let observation = envelope?["observation_id"] as? String, UUID(uuidString: observation) != nil,
              let saved else { return evaluation }
        evaluation.status = .primaryPresent
        guard display.primaryIdentificationData == nil else { return evaluation }
        evaluation.status = .provenanceUnsupported
        guard provenance == .absent || provenance == .supportedPrePrimary else { return evaluation }
        evaluation.status = .candidateMapping
        guard candidates.matches else { return evaluation }
        evaluation.status = .invalidIdentifier
        if differences.contains(.speciesIdentifier) {
            guard let serverID = saved["species_id"] as? String, UUID(uuidString: serverID) != nil,
                  UUID(uuidString: display.speciesId) != nil else { return evaluation }
        }
        evaluation.status = .displayEncoding
        guard let displayData = try? display.storedData() else { return evaluation }
        let object: [String: Any] = ["schema_version": 4, "origin": "imported_saved_identification",
            "source_result_version": 3, "source_result_sha256": digest(result.bytes),
            "observation_id": observation, "display": try JSONSerialization.jsonObject(with: displayData)]
        let data = try JSONSerialization.data(withJSONObject: object, options: [.sortedKeys])
        evaluation.status = .displayTooLarge
        guard data.count <= LocalAnalysisRecord.maximumSnapshotBytes else { return evaluation }
        evaluation.status = .eligible; evaluation.data = data
        return evaluation
    }

    static func legacyProvenanceBinding(_ bytes: Data?) -> LegacyProvenanceBinding {
        guard let bytes else { return .absent }
        guard bytes.count <= 2_048,
              let decoded = try? JSONDecoder().decode(IdentificationProvenanceDTO.self, from: bytes) else { return .malformed }
        if PrimaryIdentificationProvenancePolicy.requiresSnapshot(decoded) { return .primaryRequired }
        let schema: String, provider: String, variant: String, operation: String
        let openAI: Bool
        switch decoded {
        case .v1(let value):
            schema = value.schema; provider = value.provider; variant = value.variant; operation = value.operation; openAI = false
        case .v2(let value):
            schema = value.schema; provider = value.provider; variant = value.variant; operation = value.operation; openAI = true
        case .v3(let value):
            schema = value.schema; provider = value.provider; variant = value.variant; operation = value.operation; openAI = false
        }
        // Saved representation only; model/confidence qualification stays with its existing policy.
        let tuple = [schema, variant, operation].joined(separator: ":")
        let known: Set<String> = openAI ? ["merian_openai_identify_v1:multimodal:scan_identification"] : [
            "merian_identify_v1:multimodal:scan_identification",
            "merian_identify_v1:vision_compat:scan_identification",
            "merian_audio_v2:multimodal:scan_identification",
            "merian_audio_v2:audio_compat:scan_audio_identification",
            "merian_describe_v1:description_compat:scan_identification"
        ]
        return provider == (openAI ? "openai" : "gemini") && known.contains(tuple) ? .supportedPrePrimary : .unsupported
    }

    struct LegacyAcknowledgement {
        let ownerID: UUID
        let observationID: UUID
        let analysisID: UUID
        let display: AnalysisDisplaySnapshot
        fileprivate init(ownerID: UUID, observationID: UUID, analysisID: UUID, display: AnalysisDisplaySnapshot) {
            self.ownerID = ownerID; self.observationID = observationID; self.analysisID = analysisID; self.display = display
        }
    }

    /// Re-read only a committed, source-bound schema3/4 cache. Never constructs an
    /// ordinary completion proof or treats an uncommitted display as authority.
    @MainActor
    static func legacyAcknowledgement(observation: UUID, owner: UUID, container: ModelContainer) throws -> LegacyAcknowledgement? {
        try ConfirmedSpeciesReviewPersistence.transaction {
            let context = ModelContext(container)
            let scan = try ObservationHistorySyncService.enrolledScan(observation.uuidString, context: context)
            guard scan.analysisOwnerAccountID == owner.uuidString.lowercased(),
                  let analysis = scan.selectedAnalysisID.flatMap(UUID.init(uuidString:)),
                  let child = scan.analysisRecords?.first(where: { $0.id == analysis.uuidString.lowercased() }),
                  let data = child.state?.displaySnapshotData,
                  let envelope = try JSONSerialization.jsonObject(with: data) as? [String: Any],
                  [3, 4].contains(envelope["schema_version"] as? Int ?? 0) else { return nil }
            let retained = try ObservationHistorySelectionProjection.retained(analysis, scan: scan, context: context)
            guard retained.snapshotVersion == 3,
                  retained.display == AnalysisDisplaySnapshot(analysisID: analysis, record: scan),
                  retained.reviewRevision == 0, retained.authority.identityRevision == 0,
                  retained.authority.aiReview == nil, retained.authority.speciesReview == nil,
                  retained.authority.confirmed == false, retained.authority.state == .unreviewed,
                  retained.observationRevision == scan.observationStateRevision,
                  scan.confirmedSpeciesIdentityData == (try ObservationHistoryStateSyncService.pristineClear().storedData()),
                  ObservationHistoryStateSyncService.matches(retained.authority, scan: scan) else { return nil }
            return LegacyAcknowledgement(ownerID: owner, observationID: observation, analysisID: analysis,
                display: AnalysisDisplaySnapshot(analysisID: observation, record: scan))
        }
    }

    enum LegacyPrimaryBinding: String { case absent, invalid, nonSpecies, nameMismatch, matched }

    static func legacyPrimaryBinding(_ display: AnalysisDisplaySnapshot) -> LegacyPrimaryBinding {
        guard let bytes = display.primaryIdentificationData else { return .absent }
        guard let provenance = display.identificationProvenanceData,
              IdentificationResultProvenance(storedData: provenance).requiresPrimaryIdentification,
              let primary = PrimaryIdentification(storedData: bytes).value else { return .invalid }
        guard primary.resolution == .species else { return .nonSpecies }
        guard let scientific = primary.scientificName, display.scientificName == scientific,
              display.commonName == (primary.commonName ?? scientific) else { return .nameMismatch }
        return .matched
    }

    private static func matchesLegacyCandidates(_ local: Data?, expected: Any?) -> Bool {
        legacyCandidateBinding(local, expected: expected, allowEmpty: false).matches
    }

    private static func legacyCandidateBinding(_ local: Data?, expected: Any?, allowEmpty: Bool) -> LegacyCandidateBinding {
        guard let expected else { return .unsupportedShape }
        if matchesJSON(local, expected) { return .exact }
        if allowEmpty {
            let localEmpty = matchesJSON(local, NSNull()) || matchesJSON(local, [Any]())
            let serverEmpty = expected is NSNull || (expected as? [Any])?.isEmpty == true
            if localEmpty && serverEmpty { return .emptyEquivalent }
        }
        guard let local else { return .missingLocal }
        if expected is NSNull { return .missingServer }
        guard let rows = expected as? [[String: Any]] else { return .unsupportedShape }
        let allowed: Set<String> = ["scientific_name", "common_name", "confidence_score", "distinguishing_feature", "taxon_rank"]
        guard rows.allSatisfy({ Set($0.keys).isSubset(of: allowed) }) else { return .unsupportedKeys }
        do {
            let wire = try JSONDecoder().decode([EdgeResponse.IdentificationCandidate].self,
                from: JSONSerialization.data(withJSONObject: rows))
            guard wire.allSatisfy({ $0.taxon_rank == nil || $0.taxon_rank == "species" }) else { return .unsupportedRank }
            // Compare whole ordered arrays through the two existing persistence mappings.
            for ordinary in [true, false] {
                let mapped = wire.map { candidate in
                    IdentificationCandidate(scientificName: candidate.scientific_name,
                        commonName: ordinary ? candidate.common_name?.components(separatedBy: ",").first?.trimmingCharacters(in: .whitespacesAndNewlines) : candidate.common_name,
                        confidenceScore: candidate.confidence_score, distinguishingFeature: candidate.distinguishing_feature)
                }
                if matchesJSON(local, try JSONSerialization.jsonObject(with: JSONEncoder().encode(mapped))) {
                    return ordinary ? .ordinary : .historical
                }
            }
        } catch { return .malformed }
        return .differentValues
    }

    static func restoreMatching(_ data: Data, result: ObservationHistoryPage.Result) throws -> AnalysisDisplaySnapshot {
        guard data.count <= LocalAnalysisRecord.maximumSnapshotBytes,
              let object = try JSONSerialization.jsonObject(with: data) as? [String: Any] else {
            throw ObservationHistoryError.invalidSnapshot
        }
        if object["schema_version"] as? Int == 1 {
            let display = try restore(data, analysisID: result.analysisID)
            guard try capture(display, matching: result) == data else { throw ObservationHistoryError.resultConflict }
            return display
        }
        if object["schema_version"] as? Int == 4 {
            let row = try ObservationHistoryPage.object(object, keys: ["schema_version", "origin", "source_result_version",
                "source_result_sha256", "observation_id", "display"])
            guard let value = row["display"] as? [String: Any] else { throw ObservationHistoryError.resultConflict }
            let display = try AnalysisDisplaySnapshot.restore(JSONSerialization.data(withJSONObject: value), analysisID: result.analysisID)
            guard try captureLegacyImport(display, matching: result) == data else { throw ObservationHistoryError.resultConflict }
            return display
        }
        if object["schema_version"] as? Int == 3 {
            let row = try ObservationHistoryPage.object(object, keys: ["schema_version", "origin", "source_result_version",
                "source_result_sha256", "display"])
            guard let value = row["display"] as? [String: Any] else { throw ObservationHistoryError.resultConflict }
            let display = try AnalysisDisplaySnapshot.restore(JSONSerialization.data(withJSONObject: value), analysisID: result.analysisID)
            guard try captureLegacyPrimary(display, matching: result) == data else { throw ObservationHistoryError.resultConflict }
            return display
        }
        let row = try ObservationHistoryPage.object(object, keys: ["schema_version", "origin", "source_result_version",
            "source_result_sha256", "original_completion_sha256", "display"])
        guard try ObservationHistoryPage.integer(row["schema_version"]) == 2,
              try ObservationHistoryPage.integer(row["source_result_version"]) == 3,
              row["origin"] as? String == "ordinary_completion_local_projection",
              row["source_result_sha256"] as? String == digest(result.bytes),
              let original = row["original_completion_sha256"] as? String, original.count == 64,
              original.utf8.allSatisfy({ (48...57).contains($0) || (97...102).contains($0) }),
              let value = row["display"] as? [String: Any] else { throw ObservationHistoryError.resultConflict }
        let display = try AnalysisDisplaySnapshot.restore(JSONSerialization.data(withJSONObject: value), analysisID: result.analysisID)
        guard matchesOrdinaryDisplay(display, result: result) else { throw ObservationHistoryError.resultConflict }
        return display
    }

    private static func matchesOrdinaryDisplay(_ display: AnalysisDisplaySnapshot, result: ObservationHistoryPage.Result) -> Bool {
        guard result.version == 3, result.analysisID == display.analysisID,
              let envelope = try? JSONSerialization.jsonObject(with: result.bytes) as? [String: Any],
              let saved = envelope["result"] as? [String: Any],
              saved["ai_confidence_score"] as? Double == display.confidenceScore,
              saved["is_biological_subject"] as? Bool == display.isBiological,
              saved["ai_reasoning"] as? String == display.aiReasoning,
              saved["inference_tier"] as? String == display.inferenceTier else { return false }
        if saved["species_id"] is NSNull {
            guard display.speciesId.isEmpty else { return false }
        } else {
            guard let serverID = saved["species_id"] as? String,
                  UUID(uuidString: serverID) != nil, UUID(uuidString: display.speciesId) != nil else { return false }
        }
        for (key, bytes) in [("primary_identification", display.primaryIdentificationData),
                             ("identification_provenance", display.identificationProvenanceData),
                             ("pet_identification", display.petIdentificationData)] {
            guard let expected = saved[key], matchesJSON(bytes, expected) else { return false }
        }
        if saved["candidates"] is NSNull { return display.candidatesData == nil }
        guard let candidates = saved["candidates"], let local = display.candidatesData else { return false }
        do {
            // Same ordered, explicit wire-to-domain mapping as ordinary inference.
            let wire = try JSONDecoder().decode([EdgeResponse.IdentificationCandidate].self,
                from: JSONSerialization.data(withJSONObject: candidates))
            let mapped = wire.map { IdentificationCandidate(scientificName: $0.scientific_name,
                commonName: $0.common_name?.components(separatedBy: ",").first?.trimmingCharacters(in: .whitespacesAndNewlines),
                confidenceScore: $0.confidence_score, distinguishingFeature: $0.distinguishing_feature) }
            return matchesJSON(local, try JSONSerialization.jsonObject(with: JSONEncoder().encode(mapped)))
        } catch { return false }
    }

    private static func digest(_ data: Data) -> String {
        SHA256.hash(data: data).map { String(format: "%02x", $0) }.joined()
    }

    static func restore(_ data: Data, analysisID: UUID) throws -> AnalysisDisplaySnapshot {
        guard data.count <= LocalAnalysisRecord.maximumSnapshotBytes else { throw ObservationHistoryError.invalidSnapshot }
        let row = try ObservationHistoryPage.object(JSONSerialization.jsonObject(with: data),
            keys: ["schema_version", "origin", "source_result_version", "display"])
        guard try ObservationHistoryPage.integer(row["schema_version"]) == 1,
              try ObservationHistoryPage.integer(row["source_result_version"]) == 3,
              row["origin"] as? String == "saved_local_projection" else { throw ObservationHistoryError.invalidSnapshot }
        guard let object = row["display"] as? [String: Any] else { throw ObservationHistoryError.invalidSnapshot }
        let display = try JSONSerialization.data(withJSONObject: object)
        return try AnalysisDisplaySnapshot.restore(display, analysisID: analysisID)
    }

    private static func matchesJSON(_ bytes: Data?, _ expected: Any) -> Bool {
        do {
            let value: Any = try bytes.map { try JSONSerialization.jsonObject(with: $0, options: [.fragmentsAllowed]) } ?? NSNull()
            let options: JSONSerialization.WritingOptions = [.fragmentsAllowed, .sortedKeys]
            return try JSONSerialization.data(withJSONObject: value, options: options) ==
                JSONSerialization.data(withJSONObject: expected, options: options)
        } catch {
            // Malformed legacy local bytes cannot establish a display baseline.
            return false
        }
    }
}
