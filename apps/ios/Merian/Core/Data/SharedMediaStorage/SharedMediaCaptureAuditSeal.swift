import Foundation
import SQLite3
import SwiftData

/// SQLite changes this number whenever any other connection commits to the
/// store, in this process or another. This connection only ever reads it. An
/// unreadable store gives no number, and the caller then audits.
final class SharedMediaStoreVersionProbe {
    let url: URL
    private var database: OpaquePointer?
    private var statement: OpaquePointer?

    init?(url: URL) {
        self.url = url
        let flags = SQLITE_OPEN_READONLY | SQLITE_OPEN_FULLMUTEX
        guard sqlite3_open_v2(url.path, &database, flags, nil) == SQLITE_OK,
              sqlite3_prepare_v2(database, "PRAGMA data_version", -1, &statement, nil) == SQLITE_OK else {
            sqlite3_finalize(statement); sqlite3_close(database)
            return nil
        }
    }

    deinit { sqlite3_finalize(statement); sqlite3_close(database) }

    func value() -> Int64? {
        defer { sqlite3_reset(statement) }
        guard sqlite3_step(statement) == SQLITE_ROW else { return nil }
        return sqlite3_column_int64(statement, 0)
    }
}

/// One complete root qualification kept with the storage repository that ran
/// it. It lets the next step skip an identical audit, including after the root
/// lock was released, only while the store has had no commit at all and the
/// published controls, exact header and every file's exact identity still
/// match. It grants nothing by itself: each caller first passes its own live
/// grant, account and root checks. Cleanup and erasure never use it.
@MainActor
final class SharedMediaCaptureAuditSeal {
    typealias Result = (snapshot: SharedMediaNativeScopedSnapshot, pending: Set<UUID>)
    private struct Saved {
        let profile: SharedMediaNativeAppProfile
        let rootBindingSHA256: String
        let version: Int64
        let audit: SharedMediaCaptureArtifactFiles.AuditReceipt
        let result: Result
    }
    #if DEBUG
    static var reusesForTesting = 0
    #endif
    private var saved: Saved?
    private var probe: SharedMediaStoreVersionProbe?

    func version(_ container: ModelContainer) -> Int64? {
        guard container.configurations.count == 1, let configuration = container.configurations.first,
              !configuration.isStoredInMemoryOnly else { return nil }
        if probe?.url != configuration.url { saved = nil; probe = .init(url: configuration.url) }
        return probe?.value()
    }

    /// The commit counter is read last, after every other fact.
    func current(_ container: ModelContainer, profile: SharedMediaNativeAppProfile, files: SharedMediaCaptureArtifactFiles,
                 header: () throws -> SharedMediaNativeAppEligibility.Header) throws -> Result? {
        guard let saved else { return nil }
        let current = try header()
        guard saved.profile == profile, saved.rootBindingSHA256 == files.rootBindingSHA256, saved.audit.header == current,
              try files.adoptAudit(saved.audit), version(container) == saved.version else {
            files.forgetAudit(); self.saved = nil
            return nil
        }
        #if DEBUG
        Self.reusesForTesting += 1
        #endif
        return saved.result
    }

    /// `before` was read ahead of the first row. An equal number now proves
    /// that nothing was committed while the audit ran.
    func remember(_ container: ModelContainer, profile: SharedMediaNativeAppProfile, files: SharedMediaCaptureArtifactFiles,
                  before: Int64?, header: SharedMediaNativeAppEligibility.Header, result: Result) throws {
        saved = nil
        guard let before, let audit = try files.unchangedAudit(header: header), version(container) == before else { return }
        saved = .init(profile: profile, rootBindingSHA256: files.rootBindingSHA256, version: before, audit: audit, result: result)
    }
}

private extension SharedMediaCaptureArtifactFiles {
    /// The seal proves the header and store are unchanged. This proves the
    /// controls and every retained file, exactly as inside one borrow.
    func adoptAudit(_ receipt: AuditReceipt) throws -> Bool {
        rememberAudit(header: receipt.header, totals: receipt.totals, graph: receipt.graph, before: receipt.physical)
        return try unchangedAudit(header: receipt.header) != nil
    }
}
