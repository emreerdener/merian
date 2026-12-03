import Foundation

/// Local operational evidence only. Never serialize paths, account state,
/// media, arbitrary error descriptions or NSError userInfo into these logs.
enum SharedMediaOpeningDiagnostics {
    enum Stage: String {
        case draftWorkAdmission, draftProducerAdmission, storeFence, nativeDiscovery
        case nativeOwnerOpen, retainedDraftRestore, initialPhotoStage
        case initialVideoStage, initialVideoPresentation, retainedDraftRetry
        case startupContainerUnavailable, startupAdmissionUnavailable, startupConfiguration, captureExecutionOpen
        case nativeIdentity, nativeRepository, nativeInspection, captureRootResume, mainContextClean
    }

    enum CaptureStage: String {
        case sourceRecovery, evidencePreparation, acceptance, presentationRelease
        case fundingDrain, executionDrain, historyDrain, executionPage, executionClaim, executionDispatch, executionRecovery
    }
    enum CaptureEvent: String { case started, finished, failed, callbackUnavailable, wakeRequested, admissionDeferred, queueEmpty, ownerDeferred }

    static func captureEvent(_ stage: CaptureStage, _ event: CaptureEvent) {
        MerianLog.data.info("capture-handoff stage=\(stage.rawValue, privacy: .public) event=\(event.rawValue, privacy: .public)")
    }

    /// Monotonic stage durations, never identifiers, media details or error descriptions.
    @MainActor
    static func captureOperation<Value>(_ stage: CaptureStage, operation: () async throws -> Value) async rethrows -> Value {
        let start = ProcessInfo.processInfo.systemUptime
        captureEvent(stage, .started)
        do {
            let value = try await operation()
            let milliseconds = Int((ProcessInfo.processInfo.systemUptime - start) * 1_000)
            MerianLog.data.info("capture-handoff stage=\(stage.rawValue, privacy: .public) event=finished elapsed_ms=\(milliseconds, privacy: .public)")
            return value
        } catch {
            let milliseconds = Int((ProcessInfo.processInfo.systemUptime - start) * 1_000), reason = category(error)
            MerianLog.data.error("capture-handoff stage=\(stage.rawValue, privacy: .public) event=failed elapsed_ms=\(milliseconds, privacy: .public) category=\(reason, privacy: .public)")
            throw error
        }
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

    @MainActor
    static func observeAsync<Value>(_ stage: Stage, operation: () async throws -> Value) async rethrows -> Value {
        do { return try await operation() } catch {
            failure(error, at: stage)
            throw error
        }
    }

    static func inspectionFailure(_ error: Error, component: SharedMediaNativeInspectionComponent) {
        let category = category(error)
        MerianLog.data.error("media-inspection component=\(component.rawValue, privacy: .public) category=\(category, privacy: .public)")
    }

    /// Observe an existing guard in place, preserving short-circuit order and
    /// its refusal category. Never save or roll back the caller's context.
    static func cleanContext(_ hasChanges: Bool, failure: SharedMediaStorageFailure = .conflict) -> Bool {
        if hasChanges {
            Self.failure(failure, at: .mainContextClean)
        }
        return !hasChanges
    }
}
