import Foundation
import os

/// Remembers successful results of pure receipt checks. The complete input is
/// compared on every use, so a changed byte, digest or joined value always runs
/// the full check again. Failures are never remembered. A remembered value is
/// not evidence about the database, a file, an account or permission to write.
final class SharedMediaReceiptMemo<Input: Equatable & Sendable, Output: Sendable>: Sendable {
    private struct Entry: Sendable { let input: Input, output: Output }
    private let limit: Int
    private let entries = OSAllocatedUnfairLock(initialState: [String: Entry]())

    init(limit: Int = 256) { self.limit = limit }

    func value(_ key: String, _ input: Input, check: () throws -> Output) rethrows -> Output {
        if let saved = entries.withLock({ $0[key] }), saved.input == input { return saved.output }
        let output = try check()
        entries.withLock {
            if $0.count >= limit, $0[key] == nil { $0.removeAll() }
            $0[key] = Entry(input: input, output: output)
        }
        return output
    }

    func removeAll() { entries.withLock { $0.removeAll() } }
}

/// Process-local and bounded. The native owner clears these when its account
/// closes, so no account's receipts outlive its storage access.
enum SharedMediaReceiptMemos {
    struct Joined<First: Equatable & Sendable, Second: Equatable & Sendable>: Equatable, Sendable {
        let first: First, second: Second
        init(_ first: First, _ second: Second) { self.first = first; self.second = second }
    }
    struct Encoded: Sendable { let bytes: Data, sha256: String }
    struct Inventory: Equatable, Sendable { let id: UUID, generation: UUID, storeIdentity: String, rootIdentity: String }

    typealias Request = SharedMediaCaptureArtifactRequest
    typealias Stage = SharedMediaCaptureArtifactStage
    typealias Submission = SharedMediaCaptureSubmission
    typealias Acceptance = SharedMediaCaptureSubmissionAcceptance
    typealias Artifacts = [SharedMediaCaptureArtifactLedger.Snapshot]

    static let profiles = SharedMediaReceiptMemo<Inventory, SharedMediaNativeAppProfile>()
    static let bindings = SharedMediaReceiptMemo<SharedMediaNativeAppProfile, Data>()
    static let journals = SharedMediaReceiptMemo<Data, SharedMediaCaptureDraftJournal>()
    static let requests = SharedMediaReceiptMemo<Data, Request>()
    static let requestChecks = SharedMediaReceiptMemo<Request, Bool>()
    static let requestBytes = SharedMediaReceiptMemo<Request, Encoded>()
    static let stages = SharedMediaReceiptMemo<Joined<Data, Request>, Stage>()
    static let stageChecks = SharedMediaReceiptMemo<Joined<Stage, Request>, Bool>()
    static let stageBytes = SharedMediaReceiptMemo<Joined<Stage, Request>, Data>()
    static let remotes = SharedMediaReceiptMemo<Joined<Data, Joined<Request, Stage>>, SharedMediaCaptureRemoteStage>()
    static let retirements = SharedMediaReceiptMemo<Joined<Data, Joined<Request, Stage?>>, SharedMediaCaptureArtifactRetirement>()
    static let memberReleases = SharedMediaReceiptMemo<Joined<Joined<Data, Request>, Joined<Stage, SharedMediaCaptureRemoteStage>>, SharedMediaCaptureMemberRelease>()
    static let submissions = SharedMediaReceiptMemo<Data, Submission>(limit: 64)
    static let submissionChecks = SharedMediaReceiptMemo<Submission, Bool>(limit: 64)
    static let submissionBytes = SharedMediaReceiptMemo<Submission, Data>(limit: 64)
    static let plans = SharedMediaReceiptMemo<Joined<UUID, SharedMediaNativePreparationBlob>, CaptureInitialEvidencePlan>(limit: 64)
    static let acceptances = SharedMediaReceiptMemo<Joined<Data, Joined<Submission, Artifacts>>, Acceptance>(limit: 64)
    static let acceptedReleases = SharedMediaReceiptMemo<Joined<Joined<Data, Acceptance>, Joined<Submission, Artifacts>>, SharedMediaCaptureAcceptedRelease>(limit: 64)

    static func removeAll() {
        profiles.removeAll(); bindings.removeAll(); journals.removeAll()
        requests.removeAll(); requestChecks.removeAll(); requestBytes.removeAll()
        stages.removeAll(); stageChecks.removeAll(); stageBytes.removeAll()
        remotes.removeAll(); retirements.removeAll(); memberReleases.removeAll()
        submissions.removeAll(); submissionChecks.removeAll(); submissionBytes.removeAll()
        plans.removeAll(); acceptances.removeAll(); acceptedReleases.removeAll()
    }
}

extension SharedMediaReceiptMemos.Joined: Hashable where First: Hashable, Second: Hashable {}
