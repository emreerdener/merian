import Foundation

/// A saved dispatch intent authorizes recovery only. Identify may be called
/// again only after `reopening`: repeated recovery found no result, or the
/// person asked to retry. The same scan identity makes that call idempotent.
@MainActor
enum SharedMediaCaptureExecutionIntent {
    struct Dispatch: Codable, Equatable, Sendable {
        let version: Int
        let id: UUID
        let scanID: UUID
        let generation: UUID
        let attemptCount: Int
        var fundingResolutionSHA256: String?
    }
    static let key = "capture_dispatch_intent_v1"
    /// Recovery attempts allowed after one dispatch before it is sent again.
    static let recoveryAttemptsBeforeResend = 3

    static func read(_ raw: String?, submission: SharedMediaCaptureSubmission) throws -> Dispatch? {
        guard let raw, raw.utf8.count <= OrdinaryInferenceCompletion.maximumBytes else { throw SharedMediaStorageFailure.conflict }
        var fields = OfflineScanJobMetadataContract.object(from: raw)
        let value = fields.removeValue(forKey: key)
        let resolution = try SharedMediaCaptureFundingResolution.read(raw, submission: submission)
        fields.removeValue(forKey: SharedMediaCaptureFundingResolution.key)
        guard OfflineScanJobMetadataContract.json(from: fields)
                == (try SharedMediaCaptureFundingResolution.baseMetadata(raw, submission: submission)) else {
            throw SharedMediaStorageFailure.conflict
        }
        guard let value else { return nil }
        let data = try JSONSerialization.data(withJSONObject: value, options: [.sortedKeys])
        let dispatch = try JSONDecoder().decode(Dispatch.self, from: data)
        let encoder = JSONEncoder(); encoder.outputFormatting = [.sortedKeys]
        guard try encoder.encode(dispatch) == data, dispatch.version == 1,
              dispatch.scanID == submission.scanID, dispatch.generation == submission.generation,
              dispatch.fundingResolutionSHA256 == (try resolution?.digest),
              dispatch.attemptCount > 0,
              dispatch.attemptCount <= OfflineQueueRetryPolicy.maximumAutomaticRetryAttempts else {
            throw SharedMediaStorageFailure.conflict
        }
        return dispatch
    }

    static func reserving(submission: SharedMediaCaptureSubmission, attemptCount: Int,
                          metadata: String? = nil) throws -> String {
        let metadata = metadata ?? submission.context.jobMetadataJSON
        guard try read(metadata, submission: submission) == nil else { throw SharedMediaStorageFailure.conflict }
        let dispatch = Dispatch(version: 1, id: UUID(), scanID: submission.scanID,
            generation: submission.generation, attemptCount: attemptCount,
            fundingResolutionSHA256: try SharedMediaCaptureFundingResolution.read(metadata, submission: submission)?.digest)
        var fields = OfflineScanJobMetadataContract.object(from: metadata)
        fields[key] = try JSONSerialization.jsonObject(with: JSONEncoder().encode(dispatch))
        guard let raw = OfflineScanJobMetadataContract.json(from: fields),
              try read(raw, submission: submission) == dispatch else { throw SharedMediaStorageFailure.conflict }
        return raw
    }

    /// Drops only the dispatch marker. Scan, generation, funding and media
    /// identity are unchanged, so the server settles the original request.
    static func reopening(_ raw: String?, submission: SharedMediaCaptureSubmission) throws -> String {
        guard let raw else { throw SharedMediaStorageFailure.conflict }
        guard try read(raw, submission: submission) != nil else { return raw }
        var fields = OfflineScanJobMetadataContract.object(from: raw)
        fields.removeValue(forKey: key)
        guard let reopened = OfflineScanJobMetadataContract.json(from: fields),
              try read(reopened, submission: submission) == nil else { throw SharedMediaStorageFailure.conflict }
        return reopened
    }
}
