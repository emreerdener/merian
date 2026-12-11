import Foundation
@testable import Merian
import SwiftData
import Testing

@MainActor
@Suite(.serialized)
struct SavedIdentificationDisplayBaselineTests {
    let support = ObservationHistoryStateSyncTests()

    func container(url: URL? = nil) throws -> ModelContainer {
        let container = try support.container(url: url)
        try support.update(container) { scan, _ in
            scan.speciesId = ""
            scan.confidenceScore = 0.75
            scan.aiReasoning = "Synthetic saved identification."
            scan.inferenceTier = "flash"
            scan.candidatesData = Data("{}".utf8)
            scan.wikipediaOverview = "Locally saved overview"
        }
        return container
    }

    @Test(arguments: ["speciesIdentifier", "confidence", "biological", "reasoning", "tier", "primary", "provenance", "candidates", "pet"])
    func closedDiagnosticsUseTheSameStrictComparisonAsCapture(_ field: String) throws {
        let store = try container()
        let request = ObservationHistoryStateRequest(observation_id: support.support.observation, analysis_id: nil)
        let state = try ObservationHistoryState.decode(support.fixture(), request: request, ownerID: support.support.owner)
        let context = ModelContext(store), scan = try #require(context.fetch(FetchDescriptor<LocalScanRecord>()).first)
        let before = AnalysisDisplaySnapshot(analysisID: state.result.analysisID, record: scan)
        #expect(try SavedIdentificationDisplayBaseline.mismatches(before, matching: state.result).isEmpty)
        #expect(try SavedIdentificationDisplayBaseline.capture(before, matching: state.result) != nil)
        switch field {
        case "speciesIdentifier": scan.speciesId = "99999999-9999-4999-8999-999999999999"
        case "confidence": scan.confidenceScore = 0.5
        case "biological": scan.isBiological.toggle()
        case "reasoning": scan.aiReasoning = "Different synthetic result"
        case "tier": scan.inferenceTier = "different"
        case "primary": scan.primaryIdentificationData = Data("{}".utf8)
        case "provenance": scan.identificationProvenanceData = Data("{}".utf8)
        case "candidates": scan.candidatesData = Data("[]".utf8)
        default: scan.petIdentificationData = Data("{}".utf8)
        }
        let changed = AnalysisDisplaySnapshot(analysisID: state.result.analysisID, record: scan)
        #expect(try SavedIdentificationDisplayBaseline.mismatches(changed, matching: state.result).map(\.rawValue) == [field])
        #expect(try SavedIdentificationDisplayBaseline.capture(changed, matching: state.result) == nil)
        #expect(AnalysisDisplaySnapshot(analysisID: state.result.analysisID, record: scan) == changed)
    }

    @Test func legacyTaxonomyAndGroupingMismatchCannotManufactureOriginalDisplay() throws {
        let store = try container()
        let request = ObservationHistoryStateRequest(observation_id: support.support.observation, analysis_id: nil)
        var response = try JSONSerialization.jsonObject(with: support.fixture()) as! [String: Any]
        var analysis = response["analysis"] as! [String: Any]
        var envelope = try JSONSerialization.jsonObject(with: Data((analysis["snapshot"] as! String).utf8)) as! [String: Any]
        var saved = envelope["result"] as! [String: Any]
        saved["species_id"] = "88888888-8888-4888-8888-888888888888"
        envelope["result"] = saved
        analysis["snapshot"] = try #require(String(data: try JSONSerialization.data(withJSONObject: envelope, options: [.sortedKeys]), encoding: .utf8))
        response["analysis"] = analysis
        let state = try ObservationHistoryState.decode(JSONSerialization.data(withJSONObject: response), request: request, ownerID: support.support.owner)
        let scan = try #require(ModelContext(store).fetch(FetchDescriptor<LocalScanRecord>()).first)
        scan.speciesId = "99999999-9999-4999-8999-999999999999"
        let display = AnalysisDisplaySnapshot(analysisID: state.result.analysisID, record: scan)
        #expect(try SavedIdentificationDisplayBaseline.mismatches(display, matching: state.result) == [.speciesIdentifier])
        #expect(try SavedIdentificationDisplayBaseline.capture(display, matching: state.result) == nil)
        scan.confidenceScore = 0.4
        scan.aiReasoning = "Newer synthetic local identification"
        let newer = AnalysisDisplaySnapshot(analysisID: state.result.analysisID, record: scan)
        #expect(try SavedIdentificationDisplayBaseline.mismatches(newer, matching: state.result) == [.confidence, .reasoning, .speciesIdentifier])
        #expect(try SavedIdentificationDisplayBaseline.capture(newer, matching: state.result) == nil)
    }

    @Test func diagnosticsPreserveMalformedSourceErrorsAndDistinguishEncodingFailure() throws {
        let store = try container()
        let state = try ObservationHistoryState.decode(support.fixture(),
            request: .init(observation_id: support.support.observation, analysis_id: nil), ownerID: support.support.owner)
        let scan = try #require(ModelContext(store).fetch(FetchDescriptor<LocalScanRecord>()).first)
        let display = AnalysisDisplaySnapshot(analysisID: state.result.analysisID, record: scan)
        let malformed = ObservationHistoryPage.Result(version: 3, photos: [], audio: nil, video: nil,
            analysisID: state.result.analysisID, completedAt: nil, importedAt: nil, bytes: Data("not-json".utf8))
        #expect(throws: (any Error).self) { try SavedIdentificationDisplayBaseline.mismatches(display, matching: malformed) }
        #expect(throws: (any Error).self) { try SavedIdentificationDisplayBaseline.capture(display, matching: malformed) }
        let wrongID = AnalysisDisplaySnapshot(analysisID: UUID(), record: scan)
        #expect(try SavedIdentificationDisplayBaseline.mismatches(wrongID, matching: malformed) == [.sourceIdentity])
        #expect(try SavedIdentificationDisplayBaseline.capture(wrongID, matching: malformed) == nil)
        scan.wikipediaOverview = String(repeating: "x", count: LocalAnalysisRecord.maximumSnapshotBytes)
        let oversized = AnalysisDisplaySnapshot(analysisID: state.result.analysisID, record: scan)
        #expect(try SavedIdentificationDisplayBaseline.mismatches(oversized, matching: state.result).isEmpty)
        #expect(try SavedIdentificationDisplayBaseline.capture(oversized, matching: state.result) == nil)
    }

    func legacyPrimaryFixture(ordinary: Bool = true, primaryPresent: Bool = true) throws -> (ModelContainer, Data) {
        let enrollment = ObservationHistoryEnrollmentTests(), store = try enrollment.container()
        let primary = try PrimaryIdentification(snapshot: .init(resolution: .species,
            scientificName: "Examplea testus", commonName: "Fixture species")).data
        let provenance: [String: Any] = ["version": 2, "provider": "openai", "binding": "synthetic_primary_v1",
            "model": "gpt-6-sol", "variant": "multimodal", "operation": "scan_identification", "policy_version": 1,
            "prompt": "synthetic_primary_v1", "schema": "merian_identify_primary_v1", "confidence": "openai_unqualified_v1",
            "diagnostic_trigger": NSNull(), "prompt_diagnostic_trigger": NSNull(), "safety": "openai_photo_moderation_v1",
            "timeout_ms": 90_000, "generation": ["max_output_tokens": 8_192, "reasoning_effort": "low", "image_detail": "high"]]
        let candidates: [[String: Any]] = [
            ["scientific_name": "Examplea alternativa", "common_name": "First, Second", "confidence_score": 0.2,
             "distinguishing_feature": "Synthetic feature", "taxon_rank": "species"],
            ["scientific_name": "Examplea other", "common_name": NSNull(), "confidence_score": 0.1,
             "distinguishing_feature": NSNull(), "taxon_rank": "species"]]
        try support.update(store) { scan, _ in
            scan.speciesId = "99999999-9999-4999-8999-999999999999"
            scan.scientificName = "Examplea testus"; scan.commonName = "Fixture species"
            scan.primaryIdentificationData = primaryPresent ? primary : nil
            scan.identificationProvenanceData = primaryPresent ? try JSONSerialization.data(withJSONObject: provenance, options: [.sortedKeys]) : nil
            scan.candidatesData = try JSONEncoder().encode([
                IdentificationCandidate(scientificName: "Examplea alternativa", commonName: ordinary ? "First" : "First, Second",
                    confidenceScore: 0.2, distinguishingFeature: "Synthetic feature"),
                IdentificationCandidate(scientificName: "Examplea other", commonName: nil, confidenceScore: 0.1, distinguishingFeature: nil)])
        }
        var response = try JSONSerialization.jsonObject(with: support.fixture(revision: 10)) as! [String: Any]
        var item = response["analysis"] as! [String: Any]
        var envelope = try JSONSerialization.jsonObject(with: Data((item["snapshot"] as! String).utf8)) as! [String: Any]
        var saved = envelope["result"] as! [String: Any]
        saved["species_id"] = "88888888-8888-4888-8888-888888888888"
        saved["primary_identification"] = primaryPresent ? try JSONSerialization.jsonObject(with: primary) : NSNull()
        saved["identification_provenance"] = primaryPresent ? provenance : NSNull(); saved["candidates"] = candidates
        envelope["result"] = saved
        item["snapshot"] = try #require(String(data: try JSONSerialization.data(withJSONObject: envelope, options: [.sortedKeys]), encoding: .utf8))
        response["analysis"] = item
        return (store, try JSONSerialization.data(withJSONObject: response))
    }

    @Test(arguments: [false, true]) func automaticImportPreservesAbsentPrimaryWithExplicitLocalOrigin(_ ordinary: Bool) async throws {
        let (store, response) = try legacyPrimaryFixture(ordinary: ordinary, primaryPresent: false)
        let enrollment = ObservationHistoryEnrollmentTests()
        let state = try ObservationHistoryState.decode(response,
            request: .init(observation_id: support.support.observation, analysis_id: nil), ownerID: support.support.owner)
        let before = AnalysisDisplaySnapshot(analysisID: state.result.analysisID,
            record: try #require(ModelContext(store).fetch(FetchDescriptor<LocalScanRecord>()).first))
        _ = try await enrollment.run(enrollment.service(state: response), store)
        let fresh = try #require(ModelContext(store).fetch(FetchDescriptor<LocalScanRecord>()).first)
        let cached = try #require(fresh.analysisRecords?.first?.state?.displaySnapshotData)
        var row = try JSONSerialization.jsonObject(with: cached) as! [String: Any]
        #expect(row["schema_version"] as? Int == 4)
        #expect(row["origin"] as? String == "imported_saved_identification")
        #expect(row["original_completion_sha256"] == nil)
        #expect(try ObservationHistoryDisplayProjection.restore(cached, matching: state.result) == before)
        #expect(fresh.primaryIdentificationData == nil && fresh.identificationProvenanceData == nil)
        #expect(fresh.fieldNotes == "Preserved private note" && fresh.customTags == ["Preserved tag"])
        #expect(fresh.analysisRecords?.first?.resultSnapshotData == state.result.bytes)
        row["source_result_sha256"] = String(repeating: "0", count: 64)
        #expect(throws: (any Error).self) {
            try ObservationHistoryDisplayProjection.restore(JSONSerialization.data(withJSONObject: row), matching: state.result)
        }
    }

    @Test(arguments: ["malformed", "unknown", "primary"])
    func automaticImportRejectsPresentProvenanceEvenWhenBothCopiesMatch(_ kind: String) throws {
        let (store, response) = try legacyPrimaryFixture(primaryPresent: false)
        let provenance: [String: Any] = kind == "malformed" ? [:] : ["schema": kind == "primary" ? "merian_identify_primary_v1" : "unknown_future_schema"]
        var root = try JSONSerialization.jsonObject(with: response) as! [String: Any]
        var item = root["analysis"] as! [String: Any]
        var envelope = try JSONSerialization.jsonObject(with: Data((item["snapshot"] as! String).utf8)) as! [String: Any]
        var saved = envelope["result"] as! [String: Any]
        saved["identification_provenance"] = provenance; envelope["result"] = saved
        item["snapshot"] = String(data: try JSONSerialization.data(withJSONObject: envelope), encoding: .utf8)!
        root["analysis"] = item
        #expect(throws: (any Error).self) {
            try ObservationHistoryState.decode(JSONSerialization.data(withJSONObject: root),
                request: .init(observation_id: support.support.observation, analysis_id: nil), ownerID: support.support.owner)
        }
        let valid = try ObservationHistoryState.decode(response,
            request: .init(observation_id: support.support.observation, analysis_id: nil), ownerID: support.support.owner).result
        // Exercise the adapter defensively as well as the wire decoder above.
        let result = ObservationHistoryPage.Result(version: valid.version, photos: valid.photos, audio: valid.audio,
            video: valid.video, analysisID: valid.analysisID, completedAt: valid.completedAt, importedAt: valid.importedAt,
            bytes: try JSONSerialization.data(withJSONObject: envelope))
        let scan = try #require(ModelContext(store).fetch(FetchDescriptor<LocalScanRecord>()).first)
        scan.identificationProvenanceData = try JSONSerialization.data(withJSONObject: provenance)
        let display = AnalysisDisplaySnapshot(analysisID: result.analysisID, record: scan)
        #expect(try SavedIdentificationDisplayBaseline.mismatches(display, matching: result) == [.speciesIdentifier, .candidates])
        #expect(try SavedIdentificationDisplayBaseline.captureLegacyImport(display, matching: result) == nil)
    }

    func prePrimaryFixture(schema: String = "merian_identify_v1", version: Int? = nil, variant: String? = nil) throws -> (ModelContainer, Data) {
        let (store, response) = try legacyPrimaryFixture(primaryPresent: false)
        let openAI = schema == "merian_openai_identify_v1"
        var provenance: [String: Any] = ["version": version ?? (openAI ? 2 : 1), "provider": openAI ? "openai" : "gemini",
            "binding": "synthetic_legacy_v1", "model": "synthetic-model",
            "variant": variant ?? (schema == "merian_describe_v1" ? "description_compat" : "multimodal"),
            "operation": variant == "audio_compat" ? "scan_audio_identification" : "scan_identification", "policy_version": 1, "prompt": "synthetic_legacy_v1",
            "schema": schema, "confidence": "synthetic_unqualified_v1", "diagnostic_trigger": NSNull(),
            "prompt_diagnostic_trigger": NSNull(), "safety": NSNull(), "timeout_ms": 90_000,
            "generation": openAI ? ["max_output_tokens": 8192, "reasoning_effort": "low", "image_detail": "high"] :
                ["temperature": 0.1, "seed": NSNull(), "top_k": NSNull(), "max_output_tokens": 8192, "thinking_budget": NSNull()]]
        if version == 3 {
            provenance["binding"] = "gemini_generation3_v1"
            provenance["model"] = "gemini-3.8-flash"
            provenance["generation"] = ["max_output_tokens": 8192, "thinking_level": "medium"]
            provenance["returned_model"] = NSNull()
        }
        try support.update(store) { scan, _ in
            scan.identificationProvenanceData = try JSONSerialization.data(withJSONObject: provenance, options: [.sortedKeys])
        }
        var root = try JSONSerialization.jsonObject(with: response) as! [String: Any]
        var item = root["analysis"] as! [String: Any]
        var envelope = try JSONSerialization.jsonObject(with: Data((item["snapshot"] as! String).utf8)) as! [String: Any]
        var saved = envelope["result"] as! [String: Any]
        saved["identification_provenance"] = provenance
        saved["candidates"] = (saved["candidates"] as! [[String: Any]]).map { row in
            row.filter { $0.key != "taxon_rank" }
        }
        envelope["result"] = saved
        item["snapshot"] = String(data: try JSONSerialization.data(withJSONObject: envelope, options: [.sortedKeys]), encoding: .utf8)!
        root["analysis"] = item
        return (store, try JSONSerialization.data(withJSONObject: root))
    }

    @Test(arguments: ["merian_identify_v1", "merian_audio_v2", "merian_describe_v1", "merian_openai_identify_v1", "gemini3"])
    func automaticImportPreservesKnownPrePrimaryProvenance(_ schema: String) async throws {
        let (store, response) = try prePrimaryFixture(schema: schema == "gemini3" ? "merian_identify_v1" : schema,
            version: schema == "gemini3" ? 3 : nil)
        let state = try ObservationHistoryState.decode(response,
            request: .init(observation_id: support.support.observation, analysis_id: nil), ownerID: support.support.owner)
        let scan = try #require(ModelContext(store).fetch(FetchDescriptor<LocalScanRecord>()).first)
        let before = AnalysisDisplaySnapshot(analysisID: state.result.analysisID, record: scan)
        #expect(try SavedIdentificationDisplayBaseline.mismatches(before, matching: state.result) == [.speciesIdentifier, .candidates])
        #expect(SavedIdentificationDisplayBaseline.legacyPrimaryBinding(before) == .absent)
        let captured = try #require(try SavedIdentificationDisplayBaseline.captureLegacyImport(before, matching: state.result))
        #expect(try ObservationHistoryDisplayProjection.restore(captured, matching: state.result) == before)
        let enrollment = ObservationHistoryEnrollmentTests()
        _ = try await enrollment.run(enrollment.service(state: response), store)
        let fresh = try #require(ModelContext(store).fetch(FetchDescriptor<LocalScanRecord>()).first)
        #expect(AnalysisDisplaySnapshot(analysisID: state.result.analysisID, record: fresh) == before)
        #expect(fresh.analysisRecords?.first?.resultSnapshotData == state.result.bytes)
        #expect(fresh.fieldNotes == "Preserved private note" && fresh.customTags == ["Preserved tag"])
    }

    @Test(arguments: [1, 3], ["audio_compat", "vision_compat", "description_compat"])
    func automaticImportPreservesCompatibilityRouteMetadata(_ version: Int, _ variant: String) throws {
        let schema = variant == "audio_compat" ? "merian_audio_v2" : variant == "description_compat" ? "merian_describe_v1" : "merian_identify_v1"
        let (store, response) = try prePrimaryFixture(schema: schema, version: version, variant: variant)
        let state = try ObservationHistoryState.decode(response,
            request: .init(observation_id: support.support.observation, analysis_id: nil), ownerID: support.support.owner)
        let scan = try #require(ModelContext(store).fetch(FetchDescriptor<LocalScanRecord>()).first)
        let display = AnalysisDisplaySnapshot(analysisID: state.result.analysisID, record: scan)
        let data = try #require(try SavedIdentificationDisplayBaseline.captureLegacyImport(display, matching: state.result))
        #expect(try ObservationHistoryDisplayProjection.restore(data, matching: state.result) == display)
    }

    @Test(arguments: [1, 3], ["audio_compat", "multimodal"])
    func automaticImportRejectsCrossedAudioOperation(_ version: Int, _ variant: String) throws {
        let (store, _) = try prePrimaryFixture(schema: "merian_audio_v2", version: version, variant: variant)
        let scan = try #require(ModelContext(store).fetch(FetchDescriptor<LocalScanRecord>()).first)
        var value = try JSONSerialization.jsonObject(with: #require(scan.identificationProvenanceData)) as! [String: Any]
        value["operation"] = variant == "audio_compat" ? "scan_identification" : "scan_audio_identification"
        #expect(SavedIdentificationDisplayBaseline.legacyProvenanceBinding(
            try JSONSerialization.data(withJSONObject: value)) == .unsupported)
    }

    @Test(arguments: ["provider", "operation", "variant", "schema", "malformed", "oversized", "primary", "changedLocal"])
    func automaticImportDiagnosticsRejectUnsupportedMetadata(_ change: String) throws {
        let (store, response) = try prePrimaryFixture()
        let scan = try #require(ModelContext(store).fetch(FetchDescriptor<LocalScanRecord>()).first)
        var value = try JSONSerialization.jsonObject(with: #require(scan.identificationProvenanceData)) as! [String: Any]
        value[change == "changedLocal" ? "model" : change] = "unsupported"
        if change == "primary" { value["schema"] = "merian_identify_primary_v1"; value.removeValue(forKey: change) }
        if change == "malformed" { value = [:] }
        if change == "oversized" { value["model"] = String(repeating: "x", count: 2049) }
        let bytes = try JSONSerialization.data(withJSONObject: value)
        let binding = SavedIdentificationDisplayBaseline.legacyProvenanceBinding(bytes)
        switch change {
        case "malformed", "oversized": #expect(binding == .malformed)
        case "primary": #expect(binding == .primaryRequired)
        case "changedLocal": #expect(binding == .supportedPrePrimary)
        default: #expect(binding == .unsupported)
        }
        scan.identificationProvenanceData = bytes
        let state = try ObservationHistoryState.decode(response,
            request: .init(observation_id: support.support.observation, analysis_id: nil), ownerID: support.support.owner)
        let decision = try SavedIdentificationDisplayBaseline.evaluateLegacyImport(
            AnalysisDisplaySnapshot(analysisID: state.result.analysisID, record: scan), matching: state.result)
        #expect(decision.status == .sourceConflict && decision.data == nil)
    }

    @Test func automaticImportRejectsWellFormedUnknownProvenance() throws {
        let (store, response) = try prePrimaryFixture(schema: "unknown_future_schema")
        let state = try ObservationHistoryState.decode(response,
            request: .init(observation_id: support.support.observation, analysis_id: nil), ownerID: support.support.owner)
        let scan = try #require(ModelContext(store).fetch(FetchDescriptor<LocalScanRecord>()).first)
        let display = AnalysisDisplaySnapshot(analysisID: state.result.analysisID, record: scan)
        let decision = try SavedIdentificationDisplayBaseline.evaluateLegacyImport(display, matching: state.result)
        #expect(decision.status == .provenanceUnsupported && decision.provenance == .unsupported && decision.data == nil)
    }

    @Test(arguments: [false, true]) func automaticImportPreservesEmptyCandidateRepresentations(_ localEmptyArray: Bool) async throws {
        let (store, response) = try legacyPrimaryFixture(primaryPresent: false)
        try support.update(store) { scan, _ in scan.candidatesData = localEmptyArray ? Data("[]".utf8) : nil }
        var root = try JSONSerialization.jsonObject(with: response) as! [String: Any]
        var item = root["analysis"] as! [String: Any]
        var envelope = try JSONSerialization.jsonObject(with: Data((item["snapshot"] as! String).utf8)) as! [String: Any]
        var saved = envelope["result"] as! [String: Any]
        saved["candidates"] = localEmptyArray ? NSNull() : [] as [Any]; envelope["result"] = saved
        item["snapshot"] = String(data: try JSONSerialization.data(withJSONObject: envelope, options: [.sortedKeys]), encoding: .utf8)!
        root["analysis"] = item
        let bytes = try JSONSerialization.data(withJSONObject: root)
        let state = try ObservationHistoryState.decode(bytes,
            request: .init(observation_id: support.support.observation, analysis_id: nil), ownerID: support.support.owner)
        let before = try #require(ModelContext(store).fetch(FetchDescriptor<LocalScanRecord>()).first)
        let display = AnalysisDisplaySnapshot(analysisID: state.result.analysisID, record: before)
        let decision = try SavedIdentificationDisplayBaseline.evaluateLegacyImport(display, matching: state.result)
        #expect(decision.status == .eligible && decision.candidates == .emptyEquivalent)
        let captured = try #require(decision.data)
        #expect(try ObservationHistoryDisplayProjection.restore(captured, matching: state.result) == display)
        let enrollment = ObservationHistoryEnrollmentTests()
        _ = try await enrollment.run(enrollment.service(state: bytes), store)
        let fresh = try #require(ModelContext(store).fetch(FetchDescriptor<LocalScanRecord>()).first)
        #expect(fresh.candidatesData == display.candidatesData)
        #expect(fresh.analysisRecords?.first?.resultSnapshotData == state.result.bytes)
    }

    @Test(arguments: ["reasoning", "confidence", "candidate", "identifier", "primary"])
    func automaticImportRejectsNonRepresentationConflicts(_ change: String) throws {
        let (store, response) = try legacyPrimaryFixture(primaryPresent: false)
        let state = try ObservationHistoryState.decode(response,
            request: .init(observation_id: support.support.observation, analysis_id: nil), ownerID: support.support.owner)
        let scan = try #require(ModelContext(store).fetch(FetchDescriptor<LocalScanRecord>()).first)
        switch change {
        case "reasoning": scan.aiReasoning = "Different saved result"
        case "confidence": scan.confidenceScore = 0.31
        case "candidate": scan.candidatesData = Data("[]".utf8)
        case "identifier": scan.speciesId = "invalid"
        default: scan.primaryIdentificationData = Data("{}".utf8)
        }
        #expect(try SavedIdentificationDisplayBaseline.captureLegacyImport(
            AnalysisDisplaySnapshot(analysisID: state.result.analysisID, record: scan), matching: state.result) == nil)
    }

    @Test(arguments: [false, true]) func legacyPrimaryNormalizesOnlyKnownMappingsAndRetainsRestorableDisplay(_ ordinary: Bool) async throws {
        let (store, response) = try legacyPrimaryFixture(ordinary: ordinary)
        let enrollment = ObservationHistoryEnrollmentTests()
        let state = try ObservationHistoryState.decode(response,
            request: .init(observation_id: support.support.observation, analysis_id: nil), ownerID: support.support.owner)
        let scan = try #require(ModelContext(store).fetch(FetchDescriptor<LocalScanRecord>()).first)
        let before = AnalysisDisplaySnapshot(analysisID: state.result.analysisID, record: scan)
        #expect(try SavedIdentificationDisplayBaseline.mismatches(before, matching: state.result) == [.speciesIdentifier, .candidates])
        #expect(try OrdinaryInferenceCompletion.retained(for: scan, owner: support.support.owner, context: ModelContext(store)) == nil)
        #expect(try await enrollment.run(enrollment.service(state: response), store) == state.result.analysisID)
        let context = ModelContext(store), fresh = try #require(context.fetch(FetchDescriptor<LocalScanRecord>()).first)
        let cached = try #require(fresh.analysisRecords?.first?.state?.displaySnapshotData)
        let envelope = try JSONSerialization.jsonObject(with: cached) as! [String: Any]
        #expect(envelope["origin"] as? String == "legacy_primary_local_projection")
        #expect(envelope["original_completion_sha256"] == nil)
        #expect(try ObservationHistoryDisplayProjection.restore(cached, matching: state.result) == before)
        #expect(try ObservationHistorySelectionProjection.retained(state.result.analysisID, scan: fresh, context: context).display == before)
        #expect(fresh.fieldNotes == "Preserved private note" && fresh.customTags == ["Preserved tag"])
        #expect(AnalysisDisplaySnapshot(analysisID: state.result.analysisID, record: fresh) == before)
        var changed = envelope
        changed["source_result_sha256"] = String(repeating: "0", count: 64)
        #expect(throws: (any Error).self) {
            try ObservationHistoryDisplayProjection.restore(JSONSerialization.data(withJSONObject: changed), matching: state.result)
        }
    }

    @Test(arguments: ["absent", "invalid", "name", "common", "candidate", "order", "identifier", "reasoning", "provenance"])
    func legacyPrimaryCannotNormalizeChangedOrUnboundIdentity(_ mode: String) throws {
        let (store, response) = try legacyPrimaryFixture()
        let state = try ObservationHistoryState.decode(response,
            request: .init(observation_id: support.support.observation, analysis_id: nil), ownerID: support.support.owner)
        let scan = try #require(ModelContext(store).fetch(FetchDescriptor<LocalScanRecord>()).first)
        switch mode {
        case "absent": scan.primaryIdentificationData = nil; scan.identificationProvenanceData = nil
        case "invalid": scan.primaryIdentificationData = Data("{}".utf8)
        case "name": scan.scientificName = "Examplea different"
        case "common": scan.commonName = "Different saved name"
        case "candidate": scan.candidatesData = try JSONEncoder().encode([IdentificationCandidate(scientificName: "Examplea different",
            commonName: "First", confidenceScore: 0.2, distinguishingFeature: "Synthetic feature")])
        case "order":
            let candidates = try JSONDecoder().decode([IdentificationCandidate].self, from: #require(scan.candidatesData))
            scan.candidatesData = try JSONEncoder().encode(Array(candidates.reversed()))
        case "identifier": scan.speciesId = "not-a-uuid"
        case "reasoning": scan.aiReasoning = "Newer result"
        default: scan.identificationProvenanceData = nil
        }
        let display = AnalysisDisplaySnapshot(analysisID: state.result.analysisID, record: scan)
        #expect(try SavedIdentificationDisplayBaseline.captureLegacyPrimary(display, matching: state.result) == nil)
    }

    @Test(arguments: ["missingPrimary", "candidateRank", "unknownCandidateField", "biological"])
    func legacyPrimaryRejectsUnboundServerNormalization(_ change: String) throws {
        let (store, response) = try legacyPrimaryFixture()
        var root = try JSONSerialization.jsonObject(with: response) as! [String: Any]
        var item = root["analysis"] as! [String: Any]
        var envelope = try JSONSerialization.jsonObject(with: Data((item["snapshot"] as! String).utf8)) as! [String: Any]
        var saved = envelope["result"] as! [String: Any]
        let scan = try #require(ModelContext(store).fetch(FetchDescriptor<LocalScanRecord>()).first)
        if change == "missingPrimary" {
            saved["primary_identification"] = NSNull(); saved["identification_provenance"] = NSNull()
            scan.primaryIdentificationData = nil; scan.identificationProvenanceData = nil
        } else if change == "biological" { saved["is_biological_subject"] = NSNull() } else {
            var candidates = saved["candidates"] as! [[String: Any]]
            candidates[0][change == "candidateRank" ? "taxon_rank" : "unknown"] = change == "candidateRank" ? "genus" : "unmapped"
            saved["candidates"] = candidates
        }
        envelope["result"] = saved
        item["snapshot"] = try #require(String(data: try JSONSerialization.data(withJSONObject: envelope), encoding: .utf8))
        root["analysis"] = item
        let state = try ObservationHistoryState.decode(JSONSerialization.data(withJSONObject: root),
            request: .init(observation_id: support.support.observation, analysis_id: nil), ownerID: support.support.owner)
        let display = AnalysisDisplaySnapshot(analysisID: state.result.analysisID, record: scan)
        #expect(try SavedIdentificationDisplayBaseline.captureLegacyPrimary(display, matching: state.result) == nil)
    }

    @Test func acknowledgedSelectedImportRetainsLocalDisplayWithExplicitProvenance() async throws {
        let container = try container()
        _ = try await support.service(data: support.fixture(revision: 10)).syncSelected(observationID: support.support.observation, container: container)
        let context = ModelContext(container)
        let cache = try #require(context.fetch(FetchDescriptor<LocalAnalysisStateRecord>()).first)
        let data = try #require(cache.displaySnapshotData)
        let object = try JSONSerialization.jsonObject(with: data) as! [String: Any]
        #expect(object["origin"] as? String == "saved_local_projection")
        #expect(object["source_result_version"] as? Int == 3)
        let target = UUID(uuidString: support.analysisID)!
        let display = try SavedIdentificationDisplayBaseline.restore(data, analysisID: target)
        #expect(display.scientificName == "Preserved correction" && display.wikipediaOverview == "Locally saved overview")
        #expect(!String(decoding: data, as: UTF8.self).contains("Preserved private note"))
        let result = try #require(context.fetch(FetchDescriptor<LocalAnalysisRecord>()).first)
        #expect(result.completedAt == nil && result.snapshotVersion == 3)
        try support.update(container) { scan, _ in scan.wikipediaOverview = "New mutable enrichment" }
        _ = try await support.service(data: support.fixture(revision: 10)).syncSelected(observationID: support.support.observation, container: container)
        #expect(try ModelContext(container).fetch(FetchDescriptor<LocalAnalysisStateRecord>()).first?.displaySnapshotData == data)
        var cloud = support.support.client(fetch: { _ in Data() })
        cloud.fetchState = { _ in try support.fixture(revision: 10) }
        let preview = try await ObservationHistoryPreviewService(cloud: cloud).preview(observationID: support.support.observation,
            analysisID: target, container: container)
        #expect(preview.displayOrigin == .savedLocalProjection && preview.isSelected)
        #expect(preview.display?.wikipediaOverview == "Locally saved overview")
    }

    @Test func evidenceMismatchAndRemoteReviewChangeCannotCreateLocalBaseline() async throws {
        for changeReview in [false, true] {
            let container = try container()
            if !changeReview { try support.update(container) { scan, _ in scan.confidenceScore = 0.5 } }
            _ = try await support.service(data: support.fixture(rejected: changeReview)).syncSelected(observationID: support.support.observation, container: container)
            #expect(try ModelContext(container).fetch(FetchDescriptor<LocalAnalysisStateRecord>()).first?.displaySnapshotData == nil)
        }
    }

    @Test func displayChangeWhileFetchingPreventsCaptureAndEveryOtherWrite() async throws {
        let container = try container()
        let service = support.service(data: try support.fixture(), duringFetch: {
            try support.update(container) { scan, _ in scan.commonName = "A newer local display" }
        })
        await #expect(throws: ObservationHistoryStateSyncService.AdmissionError.conflictingRevision) {
            try await service.syncSelected(observationID: support.support.observation, container: container)
        }
        #expect(try support.support.count(container) == 0)
        #expect(try ModelContext(container).fetchCount(FetchDescriptor<LocalAnalysisStateRecord>()) == 0)
    }

    @Test func oversizedOptionalEnvelopeDoesNotBlockResultAndAuthorityAdmission() async throws {
        for extraByte in [0, 1] {
            let container = try container()
            let target = UUID(uuidString: support.analysisID)!
            try support.update(container) { scan, _ in
                scan.wikipediaOverview = ""
                let overhead = try AnalysisDisplaySnapshot(analysisID: target, record: scan).storedData().count
                scan.wikipediaOverview = String(repeating: "x", count: LocalAnalysisRecord.maximumSnapshotBytes - overhead + extraByte)
                let display = AnalysisDisplaySnapshot(analysisID: target, record: scan)
                if extraByte == 0 {
                    #expect(try display.storedData().count == LocalAnalysisRecord.maximumSnapshotBytes)
                } else {
                    #expect(throws: (any Error).self) { try display.storedData() }
                }
            }
            #expect(try await support.service(data: support.fixture()).syncSelected(observationID: support.support.observation, container: container) == 11)
            let context = ModelContext(container)
            #expect(try context.fetchCount(FetchDescriptor<LocalAnalysisRecord>()) == 1)
            let cache = try #require(context.fetch(FetchDescriptor<LocalAnalysisStateRecord>()).first)
            #expect(cache.displaySnapshotData == nil)
            #expect(try context.fetch(FetchDescriptor<LocalScanRecord>()).first?.observationStateRevision == 11)
        }
    }

    @Test func baselineCodecRejectsUnknownOriginsWrongIdentityAndIncompleteDisplay() async throws {
        let container = try container()
        _ = try await support.service(data: support.fixture(revision: 10)).syncSelected(observationID: support.support.observation, container: container)
        let context = ModelContext(container)
        let cache = try #require(context.fetch(FetchDescriptor<LocalAnalysisStateRecord>()).first)
        let data = try #require(cache.displaySnapshotData)
        let target = UUID(uuidString: support.analysisID)!
        let original = try JSONSerialization.jsonObject(with: data) as! [String: Any]
        for key in ["origin", "source_result_version", "schema_version", "private_notes"] {
            var changed = original
            changed[key] = "invalid"
            #expect(throws: (any Error).self) {
                try SavedIdentificationDisplayBaseline.restore(JSONSerialization.data(withJSONObject: changed), analysisID: target)
            }
        }
        var changed = original, display = original["display"] as! [String: Any]
        display.removeValue(forKey: "wikipediaOverview")
        changed["display"] = display
        #expect(throws: (any Error).self) {
            try SavedIdentificationDisplayBaseline.restore(JSONSerialization.data(withJSONObject: changed), analysisID: target)
        }
        #expect(throws: (any Error).self) { try SavedIdentificationDisplayBaseline.restore(data, analysisID: support.support.owner) }
    }
}
