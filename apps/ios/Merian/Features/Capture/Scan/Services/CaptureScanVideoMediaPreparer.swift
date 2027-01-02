import AVFoundation
import Foundation

private actor CaptureScanAssetExportSessionFinisher {
    private let session: AVAssetExportSession

    init(_ session: AVAssetExportSession) {
        self.session = session
    }

    func export(to outputURL: URL) async throws {
        if #available(iOS 18.0, *) {
            try await session.export(to: outputURL, as: .mp4)
        } else {
            try await exportLegacy()
        }
    }

    private func exportLegacy() async throws {
        try await withTaskCancellationHandler {
            try await withCheckedThrowingContinuation { (continuation: CheckedContinuation<Void, Error>) in
                session.exportAsynchronously { [weak self] in
                    guard let self else {
                        continuation.resume(
                            throwing: CancellationError()
                        )
                        return
                    }
                    Task {
                        await self.resolveExport(
                            continuation: continuation
                        )
                    }
                }
            }
        } onCancel: {
            Task {
                await self.cancel()
            }
        }
    }

    private func resolveExport(
        continuation: CheckedContinuation<Void, Error>
    ) {
        switch session.status {
        case .completed:
            continuation.resume()
        case .cancelled:
            continuation.resume(throwing: CancellationError())
        default:
            continuation.resume(throwing: session.error ?? NSError(
                domain: "CaptureWorkspaceViewModel",
                code: -27,
                userInfo: [
                    NSLocalizedDescriptionKey:
                        "Unable to export compressed video."
                ]
            ))
        }
    }

    private func cancel() {
        session.cancelExport()
    }
}

/// Keeps native generation cancellable while an asynchronous frame is pending.
actor CaptureScanVideoFrameGenerator {
    private let generator: AVAssetImageGenerator
    private var cancelled = false

    init(asset: AVAsset, composition: AVVideoComposition, maximumSize: CGSize) {
        generator = AVAssetImageGenerator(asset: asset)
        generator.videoComposition = composition
        generator.maximumSize = maximumSize
    }

    func image(at time: CMTime) async throws -> SendableCGImage {
        try Task.checkCancellation()
        guard !cancelled else { throw CancellationError() }
        let result = try await generator.image(at: time)
        try Task.checkCancellation()
        guard !cancelled else { throw CancellationError() }
        return SendableCGImage(image: result.image)
    }

    func cancel() {
        cancelled = true
        generator.cancelAllCGImageGeneration()
    }
}

enum CaptureScanVideoMediaPreparer {
    private static let inferenceFrameSampleCount = 5
    #if DEBUG
    // These unit fixtures verify decoded pixels and journal identity. On a
    // simulator, AVFoundation may need to start the software codecs first. That
    // has blocked the first export for over 100 seconds on a busy CI host.
    @TaskLocal static var preparingFixtureVideo = false
    private static var useFixtureDeadline: Bool {
        #if targetEnvironment(simulator)
        return preparingFixtureVideo && TestExecutionCoordinator.isRunningUnitTests &&
            TestExecutionCoordinator.isXCTestRuntimeLoaded
        #else
        return false
        #endif
    }
    private static var audioExtractionTimeout: TimeInterval { useFixtureDeadline ? 240 : 5 }
    static var framePreparationTimeout: TimeInterval { useFixtureDeadline ? 240 : 8 }
    static var playbackPreparationTimeout: TimeInterval { useFixtureDeadline ? 240 : 10 }
    #else
    private static let audioExtractionTimeout: TimeInterval = 5
    private static let framePreparationTimeout: TimeInterval = 8
    private static let playbackPreparationTimeout: TimeInterval = 10
    #endif

    struct PlaybackArtifact: Sendable {
        let playback: PreparedCaptureScanVideoPlayback
        var lease: CaptureScanTemporaryFileLease?
    }

    struct Dependencies: Sendable {
        var frames: @Sendable (CaptureScanVideoPreparationRequest) async throws -> [PreparedCaptureScanStill]
        var audio: @Sendable (URL) async -> CaptureScanTemporaryFileLease?
        var playback: @Sendable (CaptureScanVideoPreparationRequest) async throws -> PlaybackArtifact

        nonisolated static var live: Self {
            Self(
                frames: { try await prepareFrames($0) },
                audio: { await CaptureScanVideoAudioExtractor.extract(videoURL: $0) },
                playback: { try await preparePlaybackClip($0) }
            )
        }
    }

    nonisolated static func prepare(
        _ request: CaptureScanVideoPreparationRequest,
        dependencies: Dependencies = .live
    ) async throws -> PreparedCaptureScanVideo {
        guard await FileIOActor.shared.retryProducerCleanup() else { throw SharedMediaStorageFailure.unavailable }
        let preparationStart = CFAbsoluteTimeGetCurrent()
        let artifacts = try await prepareArtifacts(request, dependencies: dependencies)
        let audioLease = artifacts.audio, playbackArtifact = artifacts.playback
        var acceptedAudioURL: URL?
        do {
            try Task.checkCancellation()
            if let audioLease {
                acceptedAudioURL = try await audioLease.relinquishOwnership()
            }
            if let lease = playbackArtifact.lease {
                _ = try await lease.relinquishOwnership()
            }
            try Task.checkCancellation()
        } catch {
            for lease in [audioLease, playbackArtifact.lease].compactMap({ $0 }) {
                _ = await FileIOActor.shared.settleProducerCleanup(owner: lease) { try await lease.rollbackUnpublishedTransfer() }
            }
            throw error
        }
        MerianLog.hardware.debug(
            "Video preparation completed: totalSeconds=\(CFAbsoluteTimeGetCurrent() - preparationStart, privacy: .public)"
        )
        return PreparedCaptureScanVideo(
            sampledFrames: artifacts.frames,
            audioFilePath: acceptedAudioURL?.lastPathComponent,
            playback: playbackArtifact.playback
        )
    }

    private enum Stage: Sendable {
        case frames([PreparedCaptureScanStill])
        case audio(CaptureScanTemporaryFileLease?)
        case playback(PlaybackArtifact)

        func discard() async {
            switch self {
            case .frames: break
            case .audio(let lease): await lease?.discardReportingFailure()
            case .playback(let artifact): await artifact.lease?.discardReportingFailure()
            }
        }
    }

    private struct Artifacts: Sendable {
        let frames: [PreparedCaptureScanStill]
        let audio: CaptureScanTemporaryFileLease?
        let playback: PlaybackArtifact
    }

    /// Collect every successful result, including results delivered after
    /// cancellation. Returning/throwing is an explicit cleanup boundary, not ARC.
    nonisolated private static func prepareArtifacts(
        _ request: CaptureScanVideoPreparationRequest, dependencies: Dependencies
    ) async throws -> Artifacts {
        try await withThrowingTaskGroup(of: Stage.self) { group in
            group.addTask {
                let frames = try await withTimeout(seconds: framePreparationTimeout,
                    message: "Preparing video frames timed out.",
                    operation: { try await dependencies.frames(request) })
                guard !frames.isEmpty else {
                    throw NSError(domain: "CaptureWorkspaceViewModel", code: -20,
                        userInfo: [NSLocalizedDescriptionKey: "Unable to sample frames from the recorded video."])
                }
                return .frames(frames)
            }
            group.addTask { .audio(await optionalAudio(videoURL: request.videoURL, dependencies: dependencies)) }
            group.addTask { .playback(try await dependencies.playback(request)) }
            var results: [Stage] = []
            do {
                while let result = try await group.next() { results.append(result) }
                var frames: [PreparedCaptureScanStill]?, audio: CaptureScanTemporaryFileLease?, playback: PlaybackArtifact?
                for result in results {
                    switch result {
                    case .frames(let value): frames = value
                    case .audio(let value): audio = value
                    case .playback(let value): playback = value
                    }
                }
                try Task.checkCancellation()
                guard let frames, let playback else { throw CocoaError(.fileReadUnknown) }
                return Artifacts(frames: frames, audio: audio, playback: playback)
            } catch {
                group.cancelAll()
                // nextResult is nonthrowing, so one cancelled child cannot hide
                // a later successful child carrying a file that still needs us.
                while let late = await group.nextResult() {
                    if case .success(let result) = late { results.append(result) }
                }
                for result in results { await result.discard() }
                throw error
            }
        }
    }

    nonisolated private static func optionalAudio(
        videoURL: URL,
        dependencies: Dependencies
    ) async -> CaptureScanTemporaryFileLease? {
        try? await withTimeout(
            seconds: audioExtractionTimeout,
            message: "Extracting video audio timed out.",
            operation: { await dependencies.audio(videoURL) },
            discard: { await $0?.discardReportingFailure() }
        )
    }

    nonisolated private static func withTimeout<T: Sendable>(
        seconds: TimeInterval,
        message: String,
        operation: @Sendable @escaping () async throws -> T,
        discard: @Sendable @escaping (T) async -> Void = { _ in }
    ) async throws -> T {
        try await withThrowingTaskGroup(of: T.self) { group in
            try Task.checkCancellation()

            group.addTask {
                try await operation()
            }
            group.addTask {
                try await Task.sleep(
                    nanoseconds: UInt64(
                        max(seconds, 0.1) * 1_000_000_000
                    )
                )
                throw NSError(
                    domain: "CaptureWorkspaceViewModel",
                    code: -29,
                    userInfo: [NSLocalizedDescriptionKey: message]
                )
            }

            do {
                guard let result = try await group.next() else { throw CancellationError() }
                group.cancelAll()
                do { try Task.checkCancellation() } catch { await discard(result); throw error }
                return result
            } catch {
                group.cancelAll()
                // A timeout requests cancellation; it does not prove that the
                // worker stopped or that its late resource has been discarded.
                while let late = await group.nextResult() {
                    if case .success(let result) = late { await discard(result) }
                }
                throw error
            }
        }
    }

    #if DEBUG
    nonisolated static func qualifyLeaseTimeout(
        seconds: TimeInterval, operation: @Sendable @escaping () async throws -> CaptureScanTemporaryFileLease
    ) async throws -> CaptureScanTemporaryFileLease {
        try await withTimeout(seconds: seconds, message: "Qualification timeout", operation: operation,
            discard: { await $0.discardReportingFailure() })
    }
    #endif

    nonisolated private static func prepareFrames(
        _ request: CaptureScanVideoPreparationRequest
    ) async throws -> [PreparedCaptureScanStill] {
        let frameSampleCount = inferenceFrameSampleCount
        return try await DetachedWork.value(
            priority: .userInitiated,
            category: .imagePreparation
        ) {
            let asset = AVURLAsset(url: request.videoURL)
            let composition = try await canonicalSquareComposition(asset: asset,
                composingCenter: request.composingCenter, framing: request.framing)
            let generator = CaptureScanVideoFrameGenerator(asset: asset, composition: composition,
                maximumSize: CGSize(width: ImagePreparationPolicy.displayMaxDimension,
                                    height: ImagePreparationPolicy.displayMaxDimension))
            return try await withTaskCancellationHandler {
                do {
                    let frames = try await sampleFrames(request, generator: generator, sampleCount: frameSampleCount)
                    await generator.cancel()
                    return frames
                } catch {
                    await generator.cancel()
                    throw error
                }
            } onCancel: { Task { await generator.cancel() } }
        }
    }

    nonisolated private static func sampleFrames(
        _ request: CaptureScanVideoPreparationRequest, generator: CaptureScanVideoFrameGenerator, sampleCount: Int
    ) async throws -> [PreparedCaptureScanStill] {
        let times = CaptureScanVideoFrameSamplingPolicy.sampleOffsets(duration: request.duration, sampleCount: sampleCount)
            .map { CMTime(seconds: $0, preferredTimescale: 600) }
        let inferenceMaxSize = ImagePreparationPolicy.inferenceMaxDimension(isProActive: request.isProActive)
        var preparedFrames: [PreparedCaptureScanStill] = []
        preparedFrames.reserveCapacity(times.count)
        for time in times {
            try Task.checkCancellation()
            let frame: SendableCGImage
            do {
                frame = try await generator.image(at: time)
            } catch is CancellationError {
                throw CancellationError()
            } catch {
                try Task.checkCancellation()
                MerianLog.hardware.warning("Video frame sampling skipped frame at \(time.seconds, privacy: .public)s.")
                continue
            }
            try Task.checkCancellation()
            autoreleasepool {
                // The same canonical composition renders playback and all
                // sampled frames. Never crop the already-framed output again.
                let displayFrame = frame.image
                guard let displayData = ImageCropProcessor.encode(displayFrame), !displayData.isEmpty else {
                    MerianLog.hardware.warning("Video frame sampling skipped frame because display encoding failed.")
                    return
                }
                let inferenceFrame = ImageDownsampler.downsample(data: displayData, maxSize: inferenceMaxSize) ?? displayFrame
                guard let inferenceData = ImageCropProcessor.encode(inferenceFrame), !inferenceData.isEmpty else {
                    MerianLog.hardware.warning("Video frame sampling skipped frame because inference encoding failed.")
                    return
                }
                preparedFrames.append(PreparedCaptureScanStill(inferenceData: inferenceData,
                    displayData: displayData, previewCGImage: SendableCGImage(image: displayFrame)))
            }
        }
        try Task.checkCancellation()
        MerianLog.hardware.debug("Video frame sampling prepared \(preparedFrames.count, privacy: .public)/\(times.count, privacy: .public) frames.")
        return preparedFrames
    }

    nonisolated private static func preparePlaybackClip(
        _ request: CaptureScanVideoPreparationRequest
    ) async throws -> PlaybackArtifact {
        let originalSize = try fileSize(at: request.videoURL)
        let exportStart = CFAbsoluteTimeGetCurrent()
        let lease = try await withTimeout(
            seconds: playbackPreparationTimeout,
            message: "Preparing video playback timed out.",
            operation: { try await compressVideoForPlayback(request) },
            discard: { await $0.discardReportingFailure() }
        )
        do {
            try Task.checkCancellation()
            let size = try fileSize(at: lease.fileURL)
            guard size > 0, size <= ScanMediaPayloadPolicy.maxSavedVideoBytes else {
                throw NSError(domain: "CaptureWorkspaceViewModel", code: -26,
                    userInfo: [NSLocalizedDescriptionKey: "Prepared video exceeds the upload budget."])
            }
            return PlaybackArtifact(playback: .init(fileURL: lease.fileURL, isCompressed: true,
                originalBytes: originalSize, playbackBytes: size,
                preparationDuration: CFAbsoluteTimeGetCurrent() - exportStart), lease: lease)
        } catch {
            await lease.discardReportingFailure()
            // The unframed original cannot substitute for a failed square export.
            throw error
        }
    }

    /// One transform, including the source orientation, defines both playback
    /// and inference. Pixel alignment is resolved before either renderer runs.
    nonisolated static func canonicalSquareComposition(
        asset: AVAsset, composingCenter: CGFloat, framing: CaptureVideoFraming? = nil
    ) async throws -> AVVideoComposition {
        guard composingCenter.isFinite, (0...1).contains(composingCenter),
              let track = try await asset.loadTracks(withMediaType: .video).first else {
            throw CocoaError(.fileReadCorruptFile)
        }
        let naturalSize = try await track.load(.naturalSize)
        var preferred = try await track.load(.preferredTransform)
        if let framing {
            guard framing.scale.isFinite, framing.scale >= 1,
                  framing.displaySize.isFinite, framing.displaySize > 0,
                  framing.offset.width.isFinite, framing.offset.height.isFinite,
                  (0...3).contains(framing.quarterTurns) else { throw CocoaError(.fileReadCorruptFile) }
            let rotations: [CGAffineTransform] = [.identity,
                .init(a: 0, b: 1, c: -1, d: 0, tx: 0, ty: 0),
                .init(a: -1, b: 0, c: 0, d: -1, tx: 0, ty: 0),
                .init(a: 0, b: -1, c: 1, d: 0, tx: 0, ty: 0)]
            preferred = preferred.concatenating(rotations[framing.quarterTurns])
        }
        let bounds = CGRect(origin: .zero, size: naturalSize).applying(preferred).standardized
        let side = floor(min(bounds.width, bounds.height) / (framing?.scale ?? 1))
        guard side >= 2, side.isFinite else { throw CocoaError(.fileReadCorruptFile) }
        let cropX = floor(max(0, min((bounds.width - side) / 2 - (framing.map { $0.offset.width / $0.displaySize * side } ?? 0), bounds.width - side)))
        let proposedY = framing.map { (bounds.height - side) / 2 - $0.offset.height / $0.displaySize * side }
            ?? (bounds.height * composingCenter - side / 2)
        let cropY = floor(max(0, min(proposedY, bounds.height - side)))
        let outputSide = floor(min(side, CGFloat(ScanMediaPayloadPolicy.videoPlaybackLongEdgeMaxPixels)) / 2) * 2
        let factor = outputSide / side
        let transform = preferred
            .concatenating(CGAffineTransform(translationX: -bounds.minX - cropX, y: -bounds.minY - cropY))
            .concatenating(CGAffineTransform(scaleX: factor, y: factor))
        let layer = AVMutableVideoCompositionLayerInstruction(assetTrack: track)
        layer.setTransform(transform, at: .zero)
        let instruction = AVMutableVideoCompositionInstruction()
        instruction.timeRange = CMTimeRange(start: .zero, duration: try await asset.load(.duration))
        instruction.layerInstructions = [layer]
        let composition = AVMutableVideoComposition()
        composition.renderSize = CGSize(width: outputSide, height: outputSide)
        composition.frameDuration = CMTime(value: 1, timescale: 30)
        composition.instructions = [instruction]
        return composition
    }

    nonisolated private static func compressVideoForPlayback(
        _ request: CaptureScanVideoPreparationRequest
    ) async throws -> CaptureScanTemporaryFileLease {
        let asset = AVURLAsset(url: request.videoURL)
        guard try await !asset.loadTracks(withMediaType: .video).isEmpty else {
            throw NSError(
                domain: "CaptureWorkspaceViewModel",
                code: -27,
                userInfo: [
                    NSLocalizedDescriptionKey:
                        "Recorded video has no video track."
                ]
            )
        }

        let presetName = AVAssetExportPresetHighestQuality
        guard let exportSession = AVAssetExportSession(
            asset: asset,
            presetName: presetName
        ) else {
            throw NSError(
                domain: "CaptureWorkspaceViewModel",
                code: -28,
                userInfo: [
                    NSLocalizedDescriptionKey:
                        "Unable to prepare compressed video export."
                ]
            )
        }

        exportSession.videoComposition = try await canonicalSquareComposition(asset: asset, composingCenter: request.composingCenter, framing: request.framing)
        let producer = try MediaProducerOutput(fileExtension: "mp4")
        let outputURL = producer.outputURL
        exportSession.outputURL = outputURL
        exportSession.outputFileType = .mp4
        exportSession.shouldOptimizeForNetworkUse = true
        exportSession.fileLengthLimit = Int64(
            ScanMediaPayloadPolicy.videoPlaybackExpectedMaxBytes
        )

        do {
            try await CaptureScanAssetExportSessionFinisher(exportSession).export(to: outputURL)
            try Task.checkCancellation()
            let (url, receipt) = try await producer.publish(to: FileManager.default.temporaryDirectory,
                suffix: "video-playback.mp4", maximumBytes: ScanMediaPayloadPolicy.maxSavedVideoBytes)
            return CaptureScanTemporaryFileLease(fileURL: url, retirement: receipt)
        } catch {
            _ = await FileIOActor.shared.settleProducerCleanup(owner: producer) { try await producer.discardAfterExit() }
            throw error
        }
    }

    nonisolated private static func fileSize(at url: URL) throws -> Int {
        let attributes = try FileManager.default.attributesOfItem(
            atPath: url.path
        )
        return (attributes[.size] as? NSNumber)?.intValue ?? 0
    }
}
