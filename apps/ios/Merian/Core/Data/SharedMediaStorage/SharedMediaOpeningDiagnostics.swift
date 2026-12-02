import Foundation

/// Local operational evidence only. Never serialize paths, account state,
/// media, arbitrary error descriptions or NSError userInfo into these logs.
enum SharedMediaOpeningDiagnostics {
    enum Stage: String {
        case draftWorkAdmission, draftProducerAdmission, storeFence, nativeDiscovery
        case nativeOwnerOpen, retainedDraftRestore, initialPhotoStage
        case initialVideoStage, initialVideoPresentation, retainedDraftRetry
        case startupContainerUnavailable, startupAdmissionUnavailable
    }

    enum FileOperation: String { case directoryOpen }

    static func category(_ error: Error) -> String {
        if error is CancellationError { return "cancelled" }
        if let failure = error as? SharedMediaStorageFailure {
            switch failure {
            case .unavailable: return "storageUnavailable"
            case .busy: return "storageBusy"
            case .invalid: return "storageInvalid"
            case .conflict: return "storageConflict"
            case .stale: return "storageStale"
            case .closed: return "storageClosed"
            case .capacity: return "storageCapacity"
            case .inUse: return "storageInUse"
            }
        }
        if let failure = error as? PhotoPreparationFailure {
            switch failure {
            case .busy: return "photoBusy"
            case .unavailable: return "photoUnavailable"
            case .invalidMedia: return "invalidMedia"
            case .sizeLimit: return "sizeLimit"
            case .storageLimit: return "storageLimit"
            case .missingMedia: return "missingMedia"
            case .inconsistentOwnership: return "inconsistentOwnership"
            case .staleGeneration: return "staleGeneration"
            case .immutablePackage: return "immutablePackage"
            case .cleanupPending: return "cleanupPending"
            case .unsupportedComposition: return "unsupportedComposition"
            case .accountChanged: return "accountChanged"
            }
        }
        if error is StoreBootstrapBoundaryFailure { return "startupBoundary" }
        return "other"
    }

    static func failure(_ error: Error, at stage: Stage) {
        let category = category(error)
        MerianLog.data.error("media-opening stage=\(stage.rawValue, privacy: .public) category=\(category, privacy: .public)")
    }

    static func filesystemFailure(_ operation: FileOperation, code: Int32) {
        MerianLog.data.error("media-filesystem operation=\(operation.rawValue, privacy: .public) errno=\(code, privacy: .public)")
    }

    /// Observe a refusal without wrapping the error or changing retry semantics.
    @MainActor
    static func observe<Value>(_ stage: Stage, operation: () throws -> Value) rethrows -> Value {
        do { return try operation() } catch {
            failure(error, at: stage)
            throw error
        }
    }
}
