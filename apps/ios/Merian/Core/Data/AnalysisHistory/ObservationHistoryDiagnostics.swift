import Foundation
#if MERIAN_HISTORY_LOCAL_DIAGNOSTICS
import OSLog
#endif

/// Local HistoryTesting only. Neither payloads nor arbitrary error descriptions
/// can enter this reporter; Release retains the same admission behavior.
@MainActor
enum ObservationHistoryDiagnostics {
    enum WorkspaceStage: String {
        case opening, composition, video, audio, retainedPhotos, photoSelection
        case ready, unavailable, cancelled
    }

    static func workspace(_ stage: WorkspaceStage) {
#if MERIAN_HISTORY_LOCAL_DIAGNOSTICS
        Logger(subsystem: "app.merian.Merian", category: "HistoryLocalDiagnostics")
            .notice("history-workspace stage=\(stage.rawValue, privacy: .public)")
#endif
    }

    enum Stage: String {
        case enrollmentIntent, enrollmentRequest, enrollmentReceipt
        case enrollmentStateRead, enrollmentStateDecode, enrollmentSelectionRead
        case enrollmentBaselineProof, enrollmentLocalBaseline, enrollmentAuthority
        case enrollmentInitialDisplay, enrollmentSavedDisplay, enrollmentCache
        case enrollmentSelectedAuthority, enrollmentAcknowledge, enrollmentSave
        case reanalysisResolve, reanalysisTarget, historyOpen, historyContext
        case historyPage, historyPreview, historyCommand
    }

    enum Category: String {
        case cancelled, invalidPage, invalidSnapshot, unavailable, accountChanged
        case deleted, resultConflict, pendingWork, reconciliationRequired
        case localStateChanged, other, staleRevision, conflictingRevision, pendingReview
        case selectionProjectionRequired, authorityStorageRequired, refreshRequired
        case invalidIntent, pendingSelection, staleUndo
    }

    static func category(_ error: Error) -> Category {
        if error is CancellationError { return .cancelled }
        if let error = error as? ObservationHistoryError {
            switch error {
            case .invalidPage: return .invalidPage
            case .invalidSnapshot: return .invalidSnapshot
            case .unavailable: return .unavailable
            case .accountChanged: return .accountChanged
            case .deleted: return .deleted
            case .resultConflict: return .resultConflict
            }
        }
        if let error = error as? ObservationHistoryEnrollmentService.AdmissionError {
            switch error {
            case .pendingWork: return .pendingWork
            case .reconciliationRequired: return .reconciliationRequired
            case .localStateChanged: return .localStateChanged
            }
        }
        if let error = error as? ObservationHistoryStateSyncService.AdmissionError {
            switch error {
            case .staleRevision: return .staleRevision
            case .conflictingRevision: return .conflictingRevision
            case .pendingReview: return .pendingReview
            case .selectionProjectionRequired: return .selectionProjectionRequired
            case .authorityStorageRequired: return .authorityStorageRequired
            }
        }
        if let error = error as? ObservationHistoryPreviewService.AdmissionError {
            switch error {
            case .staleRevision: return .staleRevision
            case .conflictingRevision: return .conflictingRevision
            case .refreshRequired: return .refreshRequired
            }
        }
        if let error = error as? ObservationHistorySelectionIntent.Failure {
            switch error {
            case .invalidIntent: return .invalidIntent
            case .pendingSelection: return .pendingSelection
            case .staleUndo: return .staleUndo
            }
        }
        return .other
    }

    static func failure(_ error: Error, at stage: Stage) {
        emit(stage, category: category(error))
    }

    /// No compared values, identifiers, payload bytes or error descriptions.
    static func savedDisplayMismatch(_ fields: [SavedIdentificationDisplayBaseline.Mismatch], hasOrdinaryProof: Bool,
                                     legacyPrimary: SavedIdentificationDisplayBaseline.LegacyPrimaryBinding,
                                     legacyImport: SavedIdentificationDisplayBaseline.LegacyImportEvaluation) {
#if MERIAN_HISTORY_LOCAL_DIAGNOSTICS
        let fieldNames = fields.isEmpty ? "localDisplayEncoding" : fields.map(\.rawValue).joined(separator: ",")
        let proof = hasOrdinaryProof ? "present" : "absent"
        Logger(subsystem: "app.merian.Merian", category: "HistoryLocalDiagnostics")
            .notice("""
                history-saved-display fields=\(fieldNames, privacy: .public) ordinaryProof=\(proof, privacy: .public) \
                legacyPrimary=\(legacyPrimary.rawValue, privacy: .public) legacyImport=\(legacyImport.status.rawValue, privacy: .public) \
                provenance=\(legacyImport.provenance.rawValue, privacy: .public) candidateMapping=\(legacyImport.candidates.rawValue, privacy: .public)
                """)
#endif
    }

    private static func emit(_ stage: Stage, category: Category) {
#if MERIAN_HISTORY_LOCAL_DIAGNOSTICS
        Logger(subsystem: "app.merian.Merian", category: "HistoryLocalDiagnostics")
            .notice("history-failure stage=\(stage.rawValue, privacy: .public) category=\(category.rawValue, privacy: .public)")
#endif
    }
}
