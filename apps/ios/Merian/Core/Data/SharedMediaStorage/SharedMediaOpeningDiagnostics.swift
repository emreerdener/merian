import Foundation

/// Local operational evidence only. Never serialize paths, account state,
/// media, arbitrary error descriptions or NSError userInfo into these logs.
enum SharedMediaOpeningDiagnostics {
    enum Stage: String {
        case draftWorkAdmission, draftProducerAdmission, storeFence, nativeDiscovery
        case nativeOwnerOpen, retainedDraftRestore, initialPhotoStage
        case retainedDraftOwner, retainedDraftDiscovery, retainedDraftSelection, retainedDraftOpen, retainedDraftReview
        case retainedDraftDiscard
        case initialVideoStage, initialVideoPresentation, retainedDraftRetry
        case photoDraftWork, photoDraftLoad, photoDraftCurrent, photoDraftFrozen, photoDraftSourcesPending, photoDraftFull
        case photoShutter, photoOriginalRetention, photoDraftNotes, photoTray
        case captureDraftOwnerAdmission, captureDraftJournalSave, captureDraftOriginalWrite
        case startupContainerUnavailable, startupAdmissionUnavailable, startupConfiguration, captureExecutionOpen
        case nativeIdentity, nativeRepository, nativeInspection, captureRootResume, mainContextClean
    }

    enum CaptureStage: String {
        case initialPhotoDraftLoad, initialPhotoShutter, initialPhotoPreview
        case initialPhotoRetention, initialPhotoCameraRoll, initialPhotoNotes
        case initialPhotoBudget, initialPhotoValidate, initialPhotoPendingJournal, initialPhotoOriginalWrite, initialPhotoReadyJournal
        case initialPhotoImportEntry, initialPhotoImportAdmission, initialPhotoImportDraftLoad
        case initialPhotoImportTransfer, initialPhotoImportRetention, initialPhotoImportPresentation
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
        echoPhotoTiming(stage, .started)
        do {
            let value = try await operation()
            let milliseconds = Int((ProcessInfo.processInfo.systemUptime - start) * 1_000)
            MerianLog.data.info("capture-handoff stage=\(stage.rawValue, privacy: .public) event=finished elapsed_ms=\(milliseconds, privacy: .public)")
            echoPhotoTiming(stage, .finished, milliseconds: milliseconds)
            return value
        } catch {
            let milliseconds = Int((ProcessInfo.processInfo.systemUptime - start) * 1_000), reason = category(error)
            MerianLog.data.error("capture-handoff stage=\(stage.rawValue, privacy: .public) event=failed elapsed_ms=\(milliseconds, privacy: .public) category=\(reason, privacy: .public)")
            echoPhotoTiming(stage, .failed, milliseconds: milliseconds, failureCategory: reason)
            throw error
        }
    }

    private static func echoPhotoTiming(
        _ stage: CaptureStage,
        _ event: CaptureEvent,
        milliseconds: Int? = nil,
        failureCategory: String? = nil
    ) {
        guard echoCaptureCheckpoints, stage.rawValue.hasPrefix("initialPhoto") else { return }
        var line = "CAPTURE_TIMING stage=\(stage.rawValue) event=\(event.rawValue)"
        if let milliseconds { line += " elapsed_ms=\(milliseconds)" }
        if let failureCategory { line += " category=\(failureCategory)" }
        print(line)
    }

    enum FileOperation: String { case directoryOpen }
    enum CaptureReadyFileOutcome: String { case missingFinal, lengthChanged, identityChanged, contentChanged, bytesVerifiedAfterTimestampChange }

    private static let echoCaptureCheckpoints = ProcessInfo.processInfo.environment["MERIAN_LOCAL_CAPTURE_CHECKPOINTS"] == "1"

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
        if echoCaptureCheckpoints { print("CAPTURE_CHECK stage=\(stage.rawValue) category=\(category)") }
    }

    static func captureCheckpointPassed(_ stage: Stage) {
        if echoCaptureCheckpoints { print("CAPTURE_CHECK stage=\(stage.rawValue) outcome=passed") }
    }

    static func initialStillFinished(started: TimeInterval, staged: Bool, nextShotAvailable: Bool) {
        let milliseconds = Int((ProcessInfo.processInfo.systemUptime - started) * 1_000)
        MerianLog.data.notice("camera-still staged=\(staged, privacy: .public) next_shot_available=\(nextShotAvailable, privacy: .public) elapsed_ms=\(milliseconds, privacy: .public)")
    }

    static func captureRootClosed(activeOperation: Bool) -> SharedMediaStorageFailure {
        let stage = activeOperation ? "captureRootActiveOperation" : "captureRootIneligible"
        MerianLog.data.error("media-opening stage=\(stage, privacy: .public) category=storageClosed")
        if echoCaptureCheckpoints { print("CAPTURE_CHECK stage=\(stage) category=storageClosed") }
        return .closed
    }

    static func filesystemFailure(_ operation: FileOperation, code: Int32) {
        MerianLog.data.error("media-filesystem operation=\(operation.rawValue, privacy: .public) errno=\(code, privacy: .public)")
    }

    static func captureReadyFile(_ outcome: CaptureReadyFileOutcome) {
        MerianLog.data.info("media-filesystem operation=captureReadyFile outcome=\(outcome.rawValue, privacy: .public)")
        if echoCaptureCheckpoints { print("CAPTURE_CHECK captureReadyFile=\(outcome.rawValue)") }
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
        do {
            let value = try await operation()
            if stage == .captureRootResume { captureCheckpointPassed(stage) }
            return value
        } catch {
            failure(error, at: stage)
            throw error
        }
    }

    /// Why an account change was refused: kinds of item and how many, never
    /// which ones. Only plain words reach the log, whatever a row holds.
    static func accountChangeHeld(by counts: [String: Int]) {
        let held = counts.sorted { $0.key < $1.key }.map { kind, count in
            "\(kind.filter { $0.isASCII && ($0.isLetter || $0.isNumber || $0 == ".") })=\(count)"
        }.joined(separator: " ")
        MerianLog.data.notice("account-change held \(held, privacy: .public)")
        if echoCaptureCheckpoints { print("CAPTURE_CHECK account-change held \(held)") }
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
