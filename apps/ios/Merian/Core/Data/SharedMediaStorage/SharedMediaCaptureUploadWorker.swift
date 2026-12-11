import Foundation
import SwiftData

/// Each member moves between short storage operations. Only immutable request
/// bytes and the expected target cross the network wait.
@MainActor
enum SharedMediaCaptureUploadWorker {
    typealias Snapshot = SharedMediaCaptureSubmissionReceipt.Snapshot
    typealias Header = SharedMediaNativeAppEligibility.Header

    struct Target: Equatable, Sendable {
        let snapshot: Snapshot
        let claim: SharedMediaCaptureExecutionRecovery.Candidate
        let metadata: String
    }
    struct Member: Sendable {
        let target: Target
        let header: Header
        let artifactID: UUID
        let wire: CaptureStageWireRequest
        let previous: CaptureStageReceipt?
    }
    enum Step: Sendable { case upload(Member), complete(Snapshot) }

    static func next(scanID: UUID, generation: UUID, claim: SharedMediaCaptureExecutionRecovery.Candidate?,
                     expected: Target?, container: ModelContainer,
                     authority: SharedMediaNativeAppOperationAuthority, files: SharedMediaCaptureArtifactFiles) async throws -> Step {
        let header = try authority.header(container)
        let target = try read(scanID: scanID, generation: generation, container: container, authority: authority, files: files)
        let saved = target.snapshot
        guard claim == nil || target.claim == claim, expected == nil || expected == target else { throw SharedMediaStorageFailure.stale }
        let plan = try saved.submission.plan()
        for member in saved.submission.members {
            guard let artifact = saved.artifacts.first(where: { $0.request.id == member.artifactID }) else { throw SharedMediaStorageFailure.conflict }
            if artifact.remoteStage != nil { continue }
            let bytes = try await files.readReady(artifact, container: container, authority: authority)
            let wire = try CaptureStageWireRequest(plan: plan, mediaID: member.mediaID, bytes: bytes)
            let previous = try saved.artifacts.first(where: { $0.remoteStage != nil }).map { acknowledged -> CaptureStageReceipt in
                guard let remote = acknowledged.remoteStage, let stage = acknowledged.stage else { throw SharedMediaStorageFailure.conflict }
                return try .init(saved: remote, plan: plan, request: acknowledged.request, stage: stage)
            }
            let result = Member(target: target, header: header, artifactID: member.artifactID, wire: wire, previous: previous)
            try validate(result, header: header, container: container, authority: authority, files: files)
            return .upload(result)
        }
        _ = try SharedMediaCaptureUploadReadiness.require(saved)
        return .complete(saved)
    }

    static func validate(_ member: Member, header: Header, container: ModelContainer,
                         authority: SharedMediaNativeAppOperationAuthority, files: SharedMediaCaptureArtifactFiles) throws {
        let plan = member.wire.plan
        guard try authority.header(container) == header,
              try read(scanID: plan.scanID, generation: plan.generation, container: container, authority: authority, files: files) == member.target else {
            throw SharedMediaStorageFailure.stale
        }
    }

    private static func read(scanID: UUID, generation: UUID, container: ModelContainer,
                             authority: SharedMediaNativeAppOperationAuthority, files: SharedMediaCaptureArtifactFiles) throws -> Target {
        _ = try authority.header(container); try files.check()
        let context = ModelContext(container); context.autosaveEnabled = false
        guard let saved = try SharedMediaCaptureSubmissionReceipt.matching(scanID: scanID, generation: generation, in: context),
              case .accepted = saved.state, saved.submission.profile == authority.profile,
              saved.submission.scanID == scanID, saved.submission.generation == generation,
              saved.submission.rootBindingSHA256 == files.rootBindingSHA256 else { throw SharedMediaStorageFailure.conflict }
        try SharedMediaCaptureQueueIdentity.require(saved.submission, in: context)
        let job = try SharedMediaCaptureCompletionReadback.job(saved.submission, context: context)
        guard let metadata = job.metadataJSON,
              try SharedMediaCaptureFundingResolution.funding(metadata, submission: saved.submission).allowsDispatch else {
            throw SharedMediaStorageFailure.closed
        }
        return try .init(snapshot: saved, claim: SharedMediaCaptureExecutionRecovery.uploadClaim(saved, job: job, context: context),
            metadata: SharedMediaAcquisitionEncoding.digest(Data(metadata.utf8)))
    }
}
