# Camera and Hardware Orchestration

The optical and physical layer of the Merian application wraps Apple's
`AVFoundation` framework behind a thermal-aware orchestrator.

## Ownership Boundary

The root `CameraManager.swift` is the MainActor observable facade and the
frame/depth/photo delegate bridge. `CameraSessionController` owns the
lock-backed lazy `AVCaptureSession`, video/depth/photo outputs, device discovery
and configuration, torch/focus/zoom/frame-rate mutations, shared serial camera
queue, rotation state, and hardware still-photo execution. The manager injects
that controller's queue and a lazy controller-backed session provider into
`CameraVideoRecordingService`, which creates the movie output lazily and owns
rotation/stabilization configuration, recording operations, cleanup/logging, and
file-output delegate correlation. Constructing these owners resolves no
AVFoundation capture object; preview mounting or explicit camera lifecycle work
performs the first lazy access. `Camera/Models` owns value-only recording
identities, `Camera/Policies` owns session/zoom/frame-rate, microphone, and
generation-correlation decisions, and `Camera/Coordination` owns the
lock-contained still-photo and video request lifetimes plus target-FPS debounce
lifetime. Models, Policies, and Coordination do not access the capture session
or mutate AVFoundation state.

`Features/Capture/Scan` owns the visual-modality UI and actions around that
hardware. Its Models define platform-neutral preparation values; Services adapt
the injected camera, context, Photo Library, media, entitlement, and feedback
owners; ViewModels coordinate photo/video lifecycle with generation-fenced task
state; and Views/Components/Modifiers retain viewfinder interaction timing. Scan
views do not perform networking or resolve global services. The preview receives
the environment-injected `CameraManager` as its single camera facade for session
exposure, observable zoom, and lens-transition state.

Still, sampled-frame, playback-video, and companion-WAV work have separate
bounded service owners. Generic crop encoding is shared from `Core/Media`, while
the crop editor and presentation-only flash control live in `Core/UI`.
Capture-specific source/crop metadata stays in `Capture/Shared`, and Profile
owns its own avatar-crop presentation value. `Capture/Scan/README.md` is the
local ownership index.

## Inactive native camera-photo integration

The optional native Capture composition retains the original encoded shutter
bytes through the registered shared-media owner before derivative preparation.
Its camera recipe fixes composing-center framing before the hardware call;
AI/display outputs independently use bounded orientation-normalized original
decoding and the same square-crop rule. Reopening the editor preserves this
framing until explicit crop confirmation. Context enrichment completes within
the retained capture operation before staging and preserves shutter
date/location. Every suspension is account/generation-fenced; uncertain
acquisition never repeats the shutter automatically. The ordinary factory
remains nil. Capture capacity uses the same injected eligibility predicate as
preparation, preserving the live funding rules. October 27 focused local
qualification and the generic Simulator Release build passed; physical hardware
and complete native journeys remain unqualified. See the
[Capture Submission contract](../../apps/ios/Merian/Features/Capture/Submission/README.md#inactive-native-camera-photo-composition).

## The Core Pipeline

Camera startup and physical photo/audio capture do not wait for library Auth
recovery or scan-availability networking. Captures remain local drafts until
identification passes admission and durable queue ownership checks. Sign-in
recovery is presented inside Scans/Profile and other private routes, with a
return to the camera. Hardware permissions, thermal controls, local Pro-video
capability, and media capacity remain enforced. Gallery imports keep their
existing entry-admission checks. See the
[library transition contract](../backend-and-data/21-guest-library-transitions.md)
and
[draft ownership rules](./29-staged-capture-review.md#readiness-and-automatic-capture-attempts).

### `CameraManager` and `CameraSessionController`

`CameraManager` exposes app-facing state and delegates. The controller is the
lowest-level integration with the iPhone optics.

- `CameraSessionController` lazily owns the `AVCaptureSession` and uses
  `AVCaptureDevice.DiscoverySession` to select a device with the priority:
  `.builtInTripleCamera` → `.builtInLiDARDepthCamera` → `.builtInDualCamera` →
  `.builtInDualWideCamera` → `.builtInWideAngleCamera`. Triple camera is
  preferred on Pro models because it exposes the full optical zoom range across
  lenses (0.5×–15×) and still delivers LiDAR depth data via
  `AVCaptureDepthDataOutput` on LiDAR-equipped devices.
  `.builtInLiDARDepthCamera` is intentionally kept lower in the priority list —
  Apple locks its `videoZoomFactor` at 1.0 to prevent RGB/depth misalignment, so
  selecting it as the primary device would permanently disable zoom even on Pro
  hardware.
- The controller configures parallel buffers routing to
  `AVCaptureVideoDataOutput`, `AVCaptureDepthDataOutput`, and
  `AVCapturePhotoOutput`. Sets
  `videoOutput.videoSettings = [kCVPixelBufferPixelFormatTypeKey: kCVPixelFormatType_420YpCbCr8BiPlanarFullRange]`
  so that `ViewfinderIntelligence` can extract raw Luma brightness bounds from
  memory plane 0 without expensive CPU color-space conversions.
- The controller conditionally attaches the `AVCaptureDepthDataOutput` **only**
  if the device possesses a LiDAR sensor (detected by querying for
  `.builtInLiDARDepthCamera` availability). This hardware gate prevents a
  critical AVFoundation limitation on purely stereo-optic devices (e.g., iPhone
  12 mini's dual-wide camera), where requesting live depth data forces both
  lenses to remain at base calibration, permanently locking the
  `videoZoomFactor` to 1.0 and breaking the viewfinder zoom UI.
- The controller evaluates `photoOutput.isDepthDataDeliverySupported`
  exclusively alongside `hasLiDAR` during configuration, gating
  `.isDepthDataDeliveryEnabled` downstream into `AVCapturePhotoSettings`. This
  strict dual-validation is crucial: enabling stereoscopic photo depth delivery
  on non-LiDAR dual-camera devices actively locks the entire session's active
  format `videoMaxZoomFactor` to 1.0, permanently destroying optical and digital
  zoom capabilities in the UI. Gating by LiDAR ensures only hardware with
  dedicated infrared depth engines requests depth maps, preserving RGB zoom.
- The controller sets `photoOutput.isHighResolutionCaptureEnabled = true`,
  letting Apple's Image Signal Processor manage dynamic resolution, avoiding
  48MP RAW byte crashes.
- `CameraManager` tracks `@Observable var isFlashEnabled`; `toggleFlash()`
  delegates to the controller, which resolves the video `AVCaptureDeviceInput`
  inside the background camera queue and drives `device.torchMode` under
  `.lockForConfiguration()`. A MainActor callback then publishes
  `isFlashEnabled`. This keeps `AVCaptureSession.inputs` off the UI actor and
  prevents rapid hardware-locking commands from stalling SwiftUI.
  `isFlashEnabled` is reset to `false` by both stop APIs alongside
  `isSessionRunning`. `AppLifecycleManager.handleInactivePhase()` and the
  Capture workspace lifecycle request those stops when ownership is lost;
  AVFoundation kills the torch whenever the session stops, so both observable
  values must be synchronized to prevent the flash button from appearing active
  after restart. The controller always delivers the asynchronous stop
  completion, including when no session exists or it is already stopped.
- **Hardware Rotation Coordinator**: `CameraSessionController` owns
  `AVCaptureDevice.RotationCoordinator` and reads physical device orientation
  via `AVCaptureDevice.RotationCoordinator` (available in iOS 17+). This
  abstracts away software orientation locks (e.g., Control Center Portrait Lock)
  by directly monitoring accelerometer data. **Crucially, for photo captures
  (`AVCapturePhotoOutput`), this physical horizon angle is manually injected
  into `AVCaptureConnection.videoRotationAngle` just before shutter release.**
  By delegating the geometric rotation squarely to the hardware connection
  buffer prior to capturing rather than relying on standard EXIF logic, the
  final delivered image is always upright (EXIF Up) and correctly oriented even
  if the iOS device has a Portrait orientation lock enabled.
- **Strict Background Concurrency**: `AVCaptureSession.isRunning` is highly
  synchronous and can cause main-thread deadlocks if queried while the session
  transitions on a background thread. `CameraSessionController.startSession()`
  and `stopSession()` evaluate their guards entirely within `queue.async`.
  Furthermore, hardware configuration locks (`lockForConfiguration()`) are
  strictly forbidden during the `UIApplication.didEnterBackgroundNotification`
  or `.inactive` phase, as requesting a lens or hardware state change while the
  OS reclaims the camera triggers a permanent queue deadlock that cannot be
  recovered on app resume.
- Defers session configuration until `startSession()` dispatches onto the
  controller's background queue, avoiding permission work during manager
  initialization. All Image Signal Processor negotiations — target FPS, idle
  throttling, zoom, focus, and exposure — wrap `device.lockForConfiguration()`
  inside this queue. `CameraSessionPolicy` owns pure frame-duration clamping and
  safe min/max update ordering against
  `device.activeFormat.videoSupportedFrameRateRanges`. The controller applies
  those decisions while the MainActor remains free during lens shifting.
- Session configuration preflights the required video input, video output, and
  photo output before mutating the topology. If device discovery or input
  creation fails transiently, the controller releases its configuration
  reservation so a later `startSession()` retries. Optional LiDAR depth is
  attached only after the required photo output, and `onStarted` publishes only
  when `AVCaptureSession.isRunning` is true and the start still owns the current
  session-lifecycle generation. A queued callback from a start invalidated by
  stop cannot mark the camera running again. `CameraManager` also assigns a
  presentation generation when requested running/stopped intent changes,
  preventing an older MainActor completion from overwriting newer observable
  state while allowing duplicate starts or stops to share the converging
  callback.
- Cleanup and device-control requests inspect only an already-resolved capture
  session. Calling stop, target-FPS, idle-throttle, torch, zoom, focus, or
  exposure reset before preview/session startup is a true no-op and does not
  instantiate AVFoundation capture objects.
- Throttles the 60fps LiDAR depth data loop (`depthDataOutput`) to 3fps using an
  `OSAllocatedUnfairLock` throttler, reducing thermal pressure before any
  `@MainActor` context switch. In iOS, adding an `AVCaptureDepthDataOutput`
  under default `.photo` presets naturally streams hardware frames encoded as
  Parallax Disparity (1/distance) by default, rather than physical Cartesian
  Depth (meters), even when using precision LiDAR hardware. To extract accurate
  real-world distances without dropping frames or silently trapping the pipeline
  on unexpected 16-bit generic structures, Merian actively converts the incoming
  `AVDepthData` stream directly to `kCVPixelFormatType_DepthFloat32` natively
  via `.converting(toDepthDataType:)`. This guarantees that
  `subjectDistanceInMeters` is always mapped linearly and explicitly to floats
  before telemetry payload packaging, completely decoupling the metric from
  variable iOS sensor format configurations.
- **Latest-state FPS observation and debounce**: `trackFPS()` uses one-shot
  `withObservationTracking` to react to `HardwareOrchestrator.shared.targetFPS`.
  Its `onChange` path clears the `isFPSTrackingRegistered` guard and immediately
  re-arms observation before any suspension, so thermal or power changes remain
  observable throughout the 100 ms debounce window. `CameraTargetFPSDebouncer`
  cancels and replaces pending work, gives each scheduled application a UUID
  generation, and checks that generation before applying or clearing state
  because task cancellation is cooperative. The surviving task reads `targetFPS`
  only after its sleep rather than retaining the value that originally triggered
  it. The debouncer implementation lives in
  `Core/Hardware/Camera/Coordination/CameraTargetFPSDebouncer.swift`. Rapid
  changes therefore collapse into one controller-owned camera-queue
  reconfiguration using the newest target; a transition to 15/30 fps or a
  recovery to 60 fps cannot be permanently lost while an earlier debounce is
  sleeping.
- **Camera lock-ordering invariant**: `CameraManager`'s analysis lock guards
  frame/depth throttle timestamps and the inference-pause mirror.
  `CameraSessionController` separately locks lazy capture-object creation plus
  session-configuration/rotation state. `CameraPhotoCaptureCoordinator` and
  `CameraVideoRecordingCoordinator` each own their request state under private
  locks. These locks must **never be nested in any order**. Each owner releases
  its lock before accessing AVFoundation or observable state, converting
  delegate data, or resuming a continuation. Architecture tests reject a return
  of request dictionaries, active request values, or their locks to
  `CameraManager`.
- Guards `AVFoundation` shutter callbacks with a checked continuation whose
  lifecycle is registered in `CameraPhotoCaptureCoordinator` before
  `CameraManager` delegates hardware configuration and `capturePhoto` to
  `CameraSessionController`. The coordinator arbitrates timeout, cancellation,
  setup failure, and delegate completion without requiring callback delivery on
  `@MainActor`. `CaptureWorkspaceViewModel.executeCapture` uses its observable
  `isCapturing` gate to prevent rapid double taps and a separately owned
  still-capture generation to reject non-cooperative completion after lifecycle
  cancellation. Still settings prioritize speed and keep the configured photo
  dimensions. On the retained-original path, the camera uses the latest
  authorized location already available at shutter time and stages the saved
  original with a thumbnail. The next shot can start without opening Review or
  waiting for a Camera Roll export when the tray has room. Scene inactivity, a
  mode or presentation handoff, and workspace teardown also cancel video work
  that has not reached recording; an active video retains graceful
  stop-and-stage behavior. Explicit workspace/reset clearing cancels both
  pending and active visual work so cleared state cannot be repopulated. To
  prevent `.paywall` overrides from `AVCaptureEventInteraction` false positives
  during inference, `handleInferenceProcessingChange` defers `.insight`
  assignment into `DispatchQueue.main.async`, allowing the `UIWindow` to
  stabilize the hardware shutter button state.
- Reads the LiDAR depth vector `subjectDistanceInMeters` at the exact moment of
  shutter capture. Deferring this read to `handleCropCompletion` would return
  floor data or `nil` after the user pans away, so `capturedDistance` is
  extracted during shutter engagement. This depth metric is then asynchronously
  paired with the bounded inference image inside
  `Features/Capture/Submission/Services/SizeEstimator.swift`, which issues a
  `VNGenerateObjectnessBasedSaliencyImageRequest` via Apple Vision to isolate
  the primary foreground subject's bounding box. By multiplying the normalized
  subject bounding box against the physical plane width (derived from the LiDAR
  distance and the iPhone's 70º lens FOV), Merian calculates a real-world
  `estimated_size_cm` metric before ever making a cloud request.
- Throttles preview feeds between 15–60 FPS to conserve memory.
- **Native Hardware Interaction (`AVCaptureEventInteraction`)**: Uses the iOS
  17.2 hardware API to intercept native volume buttons, the Action button, and
  the iPhone 16 Camera Control. Bound on the `.began` event phase for
  zero-latency capture parity with the system Camera app. Grabs a live
  `CLLocation` snapshot at capture time. Disables itself when UI sheets or
  modals are open to prevent volume hijacking.
- **Tap-to-Focus & Tap-to-Expose**: Uses `.captureDevicePointConverted` in
  `CameraPreviewView` to translate UI touches into hardware coordinates.
  Offloads `lockForConfiguration` adjustments to the background queue for
  `.autoFocus` and `.autoExpose` tracking without deadlocking. Enables
  `isSubjectAreaChangeMonitoringEnabled` and registers
  `AVCaptureDevice.subjectAreaDidChangeNotification` to reset focus back to
  continuous tracking when the device is panned away.
- **Zoom (`zoomFactor`, `maxZoomFactor`, `opticalZoomStops`,
  `setZoom(factor:)`)**: `maxAvailableVideoZoomFactor` is read from the active
  video device inside `startSession()`, immediately after
  `session.startRunning()` — reading it before the session is live returns 1.0
  because the active format is not fully resolved until the session is running.
  The value is capped at 15× (`min(available, 15.0)`) before being stored;
  `maxAvailableVideoZoomFactor` can reach 189× on some hardware (pure digital
  pixel-stretch), and Apple's Camera app applies a similar soft cap.
  `opticalZoomStops` is derived simultaneously from
  `virtualDeviceSwitchOverVideoZoomFactors` — the exact zoom factors at which
  the hardware physically switches lenses — and is used by `ZoomSliderView` to
  render tappable dots and fire haptic detents at real optical transitions. Both
  values are shipped to `@MainActor` via `Task { @MainActor in }`.
  `isZoomSupported` is `true` when `maxZoomFactor >= 2.0`, hiding the slider
  entirely on single-lens hardware. `setZoom(factor:)` snapshots the requested
  factor and UI max zoom on `@MainActor`, then `applyZoom` resolves
  `session.inputs`, clamps against the active device, and applies the zoom on
  the background queue under `lockForConfiguration` using
  `device.cancelVideoZoomRamp()` +
  `device.ramp(toVideoZoomFactor:withRate:300)`. The resulting `zoomFactor` is
  published back to `@MainActor` after the queued hardware handoff. Using `ramp`
  instead of direct `videoZoomFactor` assignment lets the capture pipeline
  prepare for the upcoming physical lens switch (e.g. at 2×), which eliminates
  the brief preview jump visible when crossing an optical stop.
  `cancelVideoZoomRamp()` is called first so rapid gesture frames cancel the
  in-flight ramp and start a fresh one instead of queuing up a backlog. A rate
  of 300×/s means a 0.2× zoom change completes in under 1 ms — imperceptible as
  lag but smooth enough for the hardware to handle the lens transition
  gracefully. **Zoom reset**: `setZoom(factor: 1.0)` is called in two places to
  prevent zoom state desynchronisation: (1) in the `startSession()` Task block
  after `maxZoomFactor` is populated — this covers both
  foreground-from-background restarts and post-analysis session restarts (the
  `activeSheet` lifecycle stops and restarts the session after every scan). The
  Capture workspace also calls `resetZoom()` at capture/presentation ownership
  boundaries. That method records a reset for the next start and applies it
  immediately when a session already exists; before first session resolution,
  the queued hardware operation remains inert and the recorded reset is applied
  by the start callback. `session.inputs` persists through `stopSession()`
  (which only calls `stopRunning()`, never removes inputs), so a reset requested
  after configuration can still reach the device while the session is stopped.
  Device selection diagnostics (device name, `available`, `cap`, `formatMax`,
  `isVirtual`) are emitted at `debug` level on every session start.
- **Simulator no-preview camera**: In simulator builds,
  `CameraManager.startSession()` does not start `AVCaptureSession`. Recent iOS
  Simulator runtimes can surface `FigCaptureSourceSimulator` /
  `FormatDescription` failures and leave the preview layer permanently black.
  Merian instead marks the session as running with `maxZoomFactor = 1.0`, hides
  the zoom slider through the normal `isZoomSupported` gate, and renders a plain
  black `SimulatorCameraSurfaceView` with tap/drag affordances but no fake
  imagery. Hardware shutter capture is unavailable in simulator; use the
  photo-library picker for simulator scan testing. Physical devices still use
  the full AVFoundation pipeline.
- **Thread-Safe Capture Operations**: Resolves data races and array bounds
  exceptions (`SIGABRT`) from overlapping hardware capture timeouts.
  `CameraPhotoCaptureCoordinator` owns a thread-safe request dictionary keyed by
  `AVCapturePhotoSettings.uniqueID`, providing atomic O(1) reservation,
  registration, cancellation, and terminal removal through its state-owning
  `OSAllocatedUnfairLock`. Continuations and timeout tasks no longer live in the
  AVFoundation manager.

### `ZoomSliderView` (`Features/Capture/Scan/Components/ZoomSliderView.swift`)

Vertical zoom meter overlaid on the viewfinder. Supports direct drag interaction
as well as reflecting zoom changes from pinch and viewfinder swipe gestures.
Reads `CameraManager` from the environment. `MainOverlayView` supplies separate
optical-stop and regular-tick feedback actions from Scan's injected semantic
feedback boundary; the slider never resolves a haptic service.

- Renders only when
  `camera.isZoomSupported && camera.isSessionRunning && zoomSliderVisible`.
  `isZoomSupported` is `maxZoomFactor >= 2.0` (false on single-lens hardware).
  On devices, `isSessionRunning` becomes `true` only after the controller's
  queued `AVCaptureSession.startRunning()` returns and its `onStarted` handler
  reaches `MainActor`. This is the critical gate: `maxZoomFactor` is not reset
  to `1.0` when the session stops, so without `isSessionRunning` the slider
  would appear prematurely on session restart (e.g., returning from audio mode)
  while the camera is still spinning up. The Simulator's explicit no-preview
  path publishes its simulated running state directly. A 0.4s `easeOut`
  move-and-opacity transition applies when the combined condition becomes
  `true`, after the live viewfinder is already active.
- Hidden when `activeScanImages.count >= 2` (multi-capture staging mode) via the
  guard in `MainOverlayView`'s `.overlay`.
- **Side placement**: Sits flush against the trailing screen edge by default (no
  horizontal padding). `@AppStorage(UserDefaultsKeys.zoomSideLeft)` flips it to
  the leading edge; `MainOverlayView` switches the overlay alignment
  accordingly. The view mirrors horizontally via
  `.scaleEffect(x: zoomSideLeft ? -1 : 1, y: 1)`. Dot centers rest 8pt inside
  the selected viewport edge (a 6pt clear gap for 4pt dots) and move inward to
  an 18pt inset during zoom. The 52pt-wide touch area does not shrink.
- **Drag gesture**: `DragGesture(minimumDistance: 1)` on the slider lets users
  zoom by dragging directly on the ruler. Uses log-space delta —
  `newFactor = startFactor × exp((dy / trackHeight) × log(maxZoom))` — so the
  indicator tracks the finger pixel-perfectly on the logarithmic ruler. The
  indicator tracks vertical movement directly during drag and uses a 0.25s
  `easeOut` offset animation for other zoom changes. That animation is scoped to
  the offset so it does not override the shared activity animation. On drag end,
  `CameraManager.snapToNearestOpticalStop()` snaps the zoom to the nearest
  optical stop, mirroring the pinch and viewfinder swipe behaviour. Coexists
  with pinch and viewfinder swipe, all routing through
  `CameraManager.setZoom(factor:)`.
- **Tick-mark ruler**: A `Canvas`-drawn ruler of 32 evenly-spaced ticks across a
  220pt track (52pt wide component). At full activity, the base line length is
  10pt (`shortTickWidth = 14pt` minus `opticalTickInset = 4pt`), plus the moving
  Gaussian bulge described below. Optical-stop and endpoint lines use
  `white.opacity(0.8)`; standard lines use `white.opacity(0.45)`. The entire
  length scales with activity, and zero activity skips every line stroke.
  Minimum, maximum, and interior optical stops retain 4pt white dots. Their
  centers interpolate from an 8pt edge inset at rest to 18pt during zoom. The
  tick-to-zoom mapping uses **log-space**: `tickLog = (1 − t) × logMax`
  (default) or `t × logMax` (inverted), so ticks align with the indicator
  position and drag gesture.
- **Logarithmic position mapping**: Both the tick ruler and `fillFraction(for:)`
  use `log(factor) / log(maxZoomFactor)`. This ensures the indicator and
  optical-stop dots stay in perfect sync at all zoom levels — optical stops are
  detected in log-space (`abs(log(stop) − tickLog) < halfTickLog`) to match the
  ruler geometry. It also prevents the 1×–3× range from being compressed into
  the bottom few percent of the track on devices with a 15× cap.
- **Indicator alignment**: `indicatorY = indicatorTickOffset + f × trackHeight`,
  where `indicatorTickOffset = 5` compensates for the Canvas's 4pt internal
  y-start and the `rulerView`'s 11pt top padding, minus half the 20pt indicator
  frame height, ensuring the indicator center lands precisely on each tick line.
- **Current zoom indicator**: `ZoomActivityIndicator` interpolates the same
  activity progress as `TickRulerCanvas`. During zoom it displays a yellow
  (`rgb(255, 204, 0)`) capsule with a 10pt bold black numeric label and a 1.5pt
  white connector. As activity declines, the capsule scales and fades into a 4pt
  yellow dot, the connector retracts and fades completely, and the dot moves
  outward with the white dots. At rest only dots remain; the yellow dot's center
  shares their 8pt edge inset. The control starts in this settled state, with no
  introductory label.
- **Active zoom detection**: Each visible `.onChange(of: camera.zoomFactor)`
  sets `isActivelyZooming` and replaces a cancellable 0.8-second idle task. The
  previous task is cancelled on every zoom update. Hiding the control, stopping
  the camera session, or removing the view cancels pending work and resets
  presentation without animation. Hidden zoom updates do not expand it.
- **Expansion and settling**: `zoomActivityStrength` animates from 0 to 1 over
  0.12s with `easeOut`. After 0.8s without a zoom change, a synchronous
  `onChange(of: isActivelyZooming)` animates it back to 0 over 0.5s with
  `easeOut`. The same progress controls tick length, white/yellow dot inset,
  capsule visibility, and connector retraction. Renewed zoom reverses from the
  current presentation. The tick bulge retains Gaussian falloff with σ = 0.18
  and up to 8pt extra length at full activity; its center follows the current
  zoom fraction. No tick or connector remains visible after settling.
- **Visibility toggle**: Gated by
  `camera.isZoomSupported && camera.isSessionRunning && zoomSliderVisible`. The
  `zoomSliderVisible` flag (`@AppStorage(UserDefaultsKeys.zoomSliderVisible)`,
  default `true`) lets users hide the overlay entirely via Camera Settings
  without affecting the underlying zoom functionality. The `isSessionRunning`
  gate prevents the slider from appearing during the session startup window when
  `maxZoomFactor` already holds a non-zero value from the previous session.
- **Haptics**: Fire on every tick crossing, tracked via `lastHapticTick: Int`.
  On each `.onChange(of: camera.zoomFactor)`, the current factor is mapped to a
  tick index via `round(fillFraction × (tickCount − 1))`; if the index changed,
  a haptic fires. Regular ticks: `.light` at 0.4 intensity. Optical stop ticks:
  `.heavy` at 1.0 intensity. Optical stops are detected in tick-index space —
  both the current factor and each stop are mapped to their nearest tick index
  via `log(stop) / log(maxZoom)` before comparing — ensuring reliable detection
  on the logarithmic scale regardless of zoom speed.
- **Orientation-aware rendering**: When `invertZoomDirection` is `true`, the
  indicator formula, Canvas tick-to-zoom mapping all invert together so the
  visual ruler direction always matches the swipe direction.
- **Zoom as inference context**: `submitStagedCapture(...)` snapshots
  `CameraManager.zoomFactor` before the first `await` and stores it in
  `CaptureTelemetry.zoomFactor`. A zoom of exactly 1× is stored as `nil` — it
  carries no identification signal. The value is forwarded to the Edge function
  as `Zoom:3.0x` in the Gemini telemetry string (positioned adjacent to the
  `Depth:` cue), and is persisted to `LocalScanRecord.zoomFactor`
  (`MerianSchemaV13`) and `OfflineQueuedScan.zoomFactor` so it survives offline
  queuing and is shown in `ScanInformationCard`.

### `CameraPreviewView` — Viewfinder Gestures

Three `UIGestureRecognizer` instances are registered on the
`AVCaptureVideoPreviewLayer` backing view, all with
`cancelsTouchesInView = false` so SwiftUI overlay controls (shutter, flash,
etc.) continue to receive touches:

| Gesture          | Recognizer                                                       | Behaviour                                                                           |
| ---------------- | ---------------------------------------------------------------- | ----------------------------------------------------------------------------------- |
| Tap              | `UITapGestureRecognizer`                                         | Tap-to-focus & expose at the tapped point                                           |
| Vertical swipe   | `UIPanGestureRecognizer`                                         | Zoom in (up) / zoom out (down); direction inverted when `invertZoomDirection` is on |
| Pinch            | `UIPinchGestureRecognizer`                                       | Zoom in / zoom out                                                                  |
| Horizontal swipe | `UIPanGestureRecognizer` (same instance, direction undetermined) | Deferred to the outer paged `ScrollView` for capture-mode switching                 |

The `Coordinator` implements
`UIGestureRecognizerDelegate.gestureRecognizer(_:shouldRecognizeSimultaneouslyWith:)`
returning `true` when the other recognizer is a `UIPanGestureRecognizer`. This
lets the camera's pan recognizer fire alongside the outer `UIScrollView` pan, so
horizontal swipes on the viewfinder page the capture-mode `ScrollView` to
`AudioRecordingView` instead of being swallowed.

Direction is locked on the first `.changed` frame where
`abs(velocity.y) > abs(velocity.x)` (vertical) or vice versa, preventing
diagonal drift from triggering both actions. When the pan ends with a horizontal
direction and `velocity.x < -200 pt/s`, `parent.onSwipeLeft?()` fires — this
closure is currently `nil` because page navigation is handled by the
`ScrollView`'s native paging behaviour.

**Vertical zoom drag lock**: The moment `panDirection` confirms as `.vertical`,
`parent.onVerticalDragActiveChanged?(true)` fires. On `.ended` or `.cancelled`
(only when direction was vertical), `parent.onVerticalDragActiveChanged?(false)`
fires. `CaptureWorkspaceView` holds `@State private var isVerticalZooming: Bool`
and passes it to `.scrollDisabled(isVerticalZooming)` on the paging
`ScrollView`, preventing the user from accidentally paging to
`AudioRecordingView` mid-zoom-drag. The lock is released the instant the finger
lifts.

The zoom delta is `(sign * translation.y / 600) * range`, where `sign` is read
from `UserDefaults.standard.bool(forKey: UserDefaultsKeys.invertZoomDirection)`
on each gesture frame. Default (`false`): `sign = -1` so upward swipes (negative
Y) zoom in. Inverted (`true`): `sign = +1` so downward swipes zoom in. The 600pt
divisor targets ~43pt of swipe travel per 1× increment (e.g. 1× → 2×), giving
deliberate control between optical stops. On pan end,
`CameraManager.snapToNearestOpticalStop()` snaps the zoom to the nearest optical
stop.

Pinch zoom captures `pinchStartZoom` at `.began` and computes
`proposed = pinchStartZoom * sender.scale` on each `.changed` frame — `scale` is
relative to gesture start, so multiplying by the start factor gives the correct
absolute zoom without drift. On pinch end, `snapToNearestOpticalStop()` is
called.

**Lens-switch crossfade**: `Coordinator.startObservingZoom(in:)` starts a
recursive `withObservationTracking` chain on `CameraManager.zoomFactor`. When
`zoomFactor` crosses an optical stop, the coordinator snapshots the current
composited preview frame via `snapshotView(afterScreenUpdates: false)`, overlays
it on the preview view, holds for 100 ms (enough for the hardware to complete
the physical lens switch and stabilise), then fades the snapshot out over 150 ms
with `.curveEaseOut`. Any in-flight crossfade is cancelled and replaced if
another stop is crossed mid-transition. The chain self-terminates on coordinator
deallocation via `[weak self]`. The crossfade fires only when
`CameraManager.isSessionRunning` is true, so startup zoom resets do not flash.

### `HapticManager`

Centralizes semantic feedback without making feature views hardware owners.

- `HapticManager.swift` is the stable observable facade. It owns the
  `AppSettings.isHapticsEnabled` and expedition-mode gates, semantic sequence
  timing, deduplicated suppression diagnostics, and the latest attempt record.
  Its existing public trigger and initializer signatures remain stable.
- `Haptics/Services/HapticFeedbackController.swift` owns four impact, one
  selection, and two notification generator wrappers plus the lazy Core Haptics
  engine. Generator preparation begins after a 300-millisecond deferred warmup,
  not synchronously in facade initialization.
- Core Haptics stopped/reset callbacks carry an exact engine identity. A stale
  callback cannot clear a replacement. Impact and selection always emit their
  matching UIKit feedback and add the Core Haptics transient when it succeeds;
  unsupported or failed Core Haptics therefore preserves UIKit-only delivery.
- `Haptics/Services/HapticAudioSessionAdapter.swift` is the sole haptic owner
  that inspects the shared audio session. It enables best-effort feedback for
  recording categories; it does not replace the token-aware recording/playback
  ownership in `AudioSessionCoordinator`.
- `Haptics/Models` and `Haptics/Policies` hold platform-neutral diagnostics,
  events, profiles, gate decisions, and intensity clamping, allowing their
  behavior to be tested without UIKit or AVFoundation.
- Injected generator, engine, audio-session, and clock closures retain explicit
  `@MainActor` function types, so copying a dependency value cannot erase the
  hardware-thread contract.
- The app container routes `HapticManager` through narrow feature dependencies
  or environment injection. Scan shutter/zoom callbacks and shared crop/flash
  controls receive semantic actions rather than constructing generators.
- **Strict Requirement**: Never use `UIImpactFeedbackGenerator`,
  `UISelectionFeedbackGenerator`, `UINotificationFeedbackGenerator`,
  `CHHapticEngine`, or `.sensoryFeedback` directly in feature views. Route
  feedback through the injected manager or a semantic feature dependency so
  global settings remain authoritative.

### `ViewfinderHints` (`Features/Capture/Scan/Components/ViewfinderHints.swift`)

Glassmorphic hint capsule overlaid at the bottom of the camera viewfinder.
Bridges `ViewfinderIntelligence` output to the user without blocking the shutter
path.

- On the first visible, empty camera visit of each app process, shows "Tap to
  identify" for 3.5 seconds for everyone. Eligible Pro users then see "Hold to
  record video" for another 3.5 seconds; Free users proceed directly to
  dismissal. Each transition uses a 0.3-second opacity animation, disabled for
  Reduce Motion. There is no upgrade message.
- `ViewfinderHintLaunchState` is retained by `AppDIContainer` and exposed
  through `CaptureWorkspaceDependencies.claimViewfinderIntroduction`. Claiming
  occurs only when the foreground visual camera is uncovered and its draft is
  empty. Launch-time What's New and Explore do not consume it. Shell keeps
  presentation occupancy through the actual sheet-dismissal callback. Returning
  from sheets, results, other modes, or the background never replays a claimed
  introduction; remounting the view does not reset the claim.
- `ViewfinderHintPresentation` owns the identify, video, refinement, and
  finished phases, cancellable timing, and guidance handoff. Capture or leaving
  the camera cancels the sequence without resuming it. Video eligibility is
  evaluated at the transition; losing eligibility dismisses the video hint. A
  later upgrade does not restart a finished sequence.
- Refinement retains its independent "Add another" prompt for 3.5 seconds on
  entry. Recording countdown takes priority over all instructional or contextual
  hints. Neither requires a fresh launch-introduction claim.
- Contextual VUI guidance remains suppressed until 0.35 seconds after the final
  prompt starts fading, preventing instructional and guidance text overlap.
  Replacement and disappearance cancel pending tasks, and obsolete timer
  completions cannot overwrite a newer prompt. The hint surface disables hit
  testing so it never intercepts shutter or viewfinder gestures.
- Hint eligibility follows `shouldShowViewfinderHints`, which checks remaining
  staged-evidence capacity (including Free's single slot). Zoom eligibility uses
  its own visual-media count guard; the two are not a shared two-image limit.
- `ViewfinderHintPresentationTests` covers timing, eligibility changes, deferred
  startup, cancellation, refinement, and launch ownership.
  `ViewfinderHintUITests` covers launch-sheet dismissal, no replay after
  Explore, and visible expiry. The Debug-only `-keepViewfinderHintVisible`
  override freezes an eligible prompt for layout checks without bypassing
  visibility, cancellation, or launch claims.
- The camera page spans the physical screen while the shutter is positioned
  relative to the safe area. `MainOverlayView` uses the baseline 250 pt
  full-screen clearance plus the adaptive staging delta from
  `CaptureChromeLayout`, then applies the existing 16 pt visual spacing. Do not
  derive the value from the full-bleed pager's `GeometryProxy`; that proxy
  reports a zero bottom safe-area inset and places the badge over the shutter.
  `testCameraHintPreservesClearanceAboveShutter` launches the real workspace and
  asserts at least 8 pt between the rendered accessibility frames.

---

### `CaptureMode` & `MediaModeToggle`

**Locations**:

- `Features/Capture/Shared/Models/CaptureMode.swift`
- `Features/Capture/Shell/Components/ModeSelector/`

`CaptureMode` is a `String` `CaseIterable` enum defining the three capture
pages:

```swift
enum CaptureMode: String, CaseIterable {
    case visual   // Camera viewfinder (page 1)
    case audio    // Audio recording (page 2)
    case describe // Text + voice describe (page 3)
}
```

The page order is user-configurable via
`@AppStorage(UserDefaultsKeys.captureModeOrder)` (default
`"visual,audio,describe"`). `CaptureWorkspaceView` samples the first decoded
mode in its initializer, so the user's first item opens immediately on a fresh
launch; the same decoded order drives the pager `ForEach`. Unsupported stored
tokens are ignored and missing supported modes are appended; the Settings
reorder UI emits each supported mode once.

`MediaModeToggle` is one native `UISegmentedControl` rendered in
`CaptureWorkspaceView`'s fixed top overlay, outside the paged content. UIKit
therefore owns the iOS 26 Liquid Glass thumb, interaction, selected state, and
accessibility semantics instead of a custom drag-tracking capsule.

- **Icon-only segments**: Scan uses `viewfinder`, Record uses `waveform`, and
  Describe uses `text.bubble`. Each `UIAction` retains its text title and each
  symbol carries the matching accessibility label, so VoiceOver and UI
  automation continue to expose **Scan**, **Record**, and **Describe** even
  though no title is drawn.
- **Local selected tint**: Only this control receives the adaptive near-white
  selected tint: 82% opacity in dark appearance, 96% in light appearance, and
  full white under Increased Contrast. The selected symbol is solid black;
  inactive symbols are white in dark appearance and black in light appearance.
  Every action receives original-rendering normal and selected images before it
  is installed. The installed normal image is then refreshed through
  `setImage(_:forSegmentAt:)` from the actual selected index, preventing UIKit
  from showing the inactive white image on the light selected thumb. Actions
  returned by the control are immutable on iOS 18 and must not be mutated. No
  global `UISegmentedControl.appearance()` state is changed.
- **Full-track Liquid Glass**: On iOS 26, a regular interactive Liquid Glass
  capsule covers the selector's complete 200 by 56 pt track instead of the old
  opacity-reduced material layer. UIKit still owns the selected thumb and
  segment transitions. Earlier systems use an `ultraThinMaterial` capsule
  fallback, and Reduce Transparency remains governed by the platform.
- **Bounded stable layout and ordering**: The control has a direct 200 by 56 pt
  frame instead of an expanding maximum-width frame or presentation scaling. Its
  height uses compact tab-bar-like proportions, its equal segments keep the icon
  centers close, and its 24 pt symbols retain at least 21 pt of approximate
  horizontal padding. It keeps at least 24 pt side margins on supported phone
  widths, and all three equal segments remain above the 44 pt minimum touch
  width. Describe reserves an 82 pt top content band so its question navigation
  retains the required 8...32 pt rendered gap. The decoded user order supplies
  their sequence, and the control rebuilds its segments only when that sequence
  changes. Selection updates the native `selectedSegmentIndex` and the installed
  segment images without rebuilding actions. A coordinator snapshot limits image
  installation to mode-order, selected-index, or appearance changes, leaving the
  native control untouched during unrelated SwiftUI refreshes.
- **Two-way synchronization**: A segment selection updates `captureMode` with
  the existing spring, while pager changes update the selected segment. The
  bridge consumes both of UIKit's documented value-change and primary-action
  events so direct, assistive, and automated activation share one binding path;
  its binding guard collapses UIKit's normal dual emission to one action
  callback. Camera session ownership remains keyed to that shared mode state.
  Successful user-driven selector changes and settled pager swipes each call
  `HapticManager.shared.triggerSelectionPulse(...)` exactly once; programmatic
  page synchronization emits no feedback, and the shared manager preserves the
  Haptics and Expedition mode gates.
- **Visibility**: The workspace hides the selector when staging reaches
  capacity, except that refinement keeps it available so the user can complete
  the refinement flow.
- **Verification contract**: `MediaModeToggleTests` locks the exact titles,
  resolvable and unique symbols, bounded width, compact tab-style height, symbol
  size, minimum symbol padding, minimum per-segment touch width, installed
  selected-index image mapping, state-specific symbol palette, original
  rendering, mounted hit testing, value-change and primary-action binding,
  duplicate-event suppression, all configured permutations, and stored-order
  healing. `HapticManagerTests` locks the selector/pager sources and global
  suppression gates. The focused selector UI test locks a 196...204 pt rendered
  width, at least 24 pt side margins, a 52...60 pt rendered height, the three
  accessible segment names and current value, minimum Scan touch width, tap
  selection, and pager-to-selector synchronization on both the oldest supported
  runtime and iOS 26; this includes the iOS 18 immutable-action regression. The
  Audio-first and Description-first UI tests retain reordered-launch coverage.
  Before release, verify the full selector track and native iOS 26 thumb over
  bright and dark live camera content, plus light/dark appearance, VoiceOver,
  Reduced Motion, Reduced Transparency, and Increased Contrast. A physical
  device is required to accept the refraction/stretch behavior and tactile
  feedback.

The active Field Trip goal is separate fixed chrome beside or beneath the
selector according to its presentation state. Its compact 50-point artwork-only
glass circle uses 42-point artwork and shares the selector's vertical centerline
on the right while the 200-point selector remains centered on screen. It uses
the 32-point trailing workspace margin when space permits and preserves at least
8 points between the two controls on narrow phones. Artwork taps move and morph
the same surface into the full-width goal/title/progress row beneath the
selector, restoring a 56-point leading control with 36-point artwork; the
expanded non-artwork region opens the outing. Horizontal target swipes remain
scoped to the visible glass surface in either size, so the surrounding
full-width alignment frame cannot claim viewfinder or capture-pager gestures.
Leaving visual Scan resets the next presentation to compact, while root sheets,
foregrounding, and temporary Capture suppression preserve the current choice.
The canonical data, accessibility, haptics, and routing contract remains
[Field Trips](./25-field-trips.md#active-target-on-scan).

---

### `AudioRecordingView` (`Features/Capture/Record/Views/AudioRecordingView.swift`)

Full-screen content view for the audio capture mode. All persistent controls
(capture button, `MediaModeToggle`, tab bar) live in `CaptureWorkspaceView`'s
fixed overlay.

The Shell projects `AudioCaptureManager` into an immutable Record presentation;
only Record Services reference the concrete manager. Core Hardware's focused
recording controller retains the engine, input tap, WAV, DSP work, and recording
lease behind exact recording/operation fences, while the manager fences
countdown and presentation publication. Mode/background changes therefore cannot
let late activation publish into the next Capture state. The focused review
controller independently fences player progress, completion, and the playback
lease so stopped work cannot clear a replacement. The view shows three states:

- **Idle**: centered rotating animal artwork plus the persistent **Record nearby
  sounds** material badge.
- **Recording or paused**: shared countdown badge, raster-backed live
  spectrogram sized around the composing center, and non-interactive
  signal-quality guidance.
- **Review**: fit-to-data spectrogram with a scrub gesture, playhead, and a
  bottom-right **Boost audio** listening control. The optional Audio setting
  selects boost for new recordings and prepares only when Play is requested. AI
  analysis and storage retain the original WAV; the lower guidance slot is
  hidden.

See [Audio Listen Mode](./12-audio-listen-mode.md) for the full Record/Core
ownership, `SpectrogramActor`, `AudioCaptureManager`,
`AudioRecordingEngineController`, `AudioReviewPlaybackController`, and
`OfflineQueueManager+AudioQueue` pipeline documentation.

---

### `CaptureWorkspaceView` — Paged Capture Architecture

`CaptureWorkspaceView` hosts a horizontal paged `ScrollView` with three
user-orderable full-screen modes driven by `captureMode: CaptureMode`:

| `CaptureMode` ID | Content                                                                                                                                                                                                           |
| ---------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `.visual`        | `CameraPreviewView` on device or `SimulatorCameraSurfaceView` in simulator + focus indicator + flash overlay + `ThermalWarningView` + `CameraControlsLayer` (hints + zoom slider on zoom-capable device sessions) |
| `.audio`         | `AudioRecordingView` (idle artwork, shared raster spectrogram, signal guidance, countdown badge, and review scrubbing)                                                                                            |
| `.describe`      | `DescribeInputView` (text + tag strip + voice dictation)                                                                                                                                                          |

The root view is deliberately a composition surface. Deterministic layout, goal,
media, and presentation policy lives under `Capture/Shell/Models`; live
connection prewarm, remote refinement downloads, prepared-media loaders, durable
external imports, share/account lookups, keyboard platform actions, and feedback
adapters are injected from `Capture/Shell/Services`. Responsibility-specific
view-model extensions own routing, imports, staging, refinement, and lifecycle
behavior, while an encapsulated operation-state object keeps their task handles
and one-shot handoff state in private storage. The keyboard service owns raw
UIKit notification publishers, dismissal, and frame policy; the mounted
orchestration modifier delivers those signals on the main queue before binding
them to SwiftUI state. The view and its modifiers otherwise retain only
UI-sensitive pager, focus, scroll, expansion, presentation bindings, and exact
dismissal timing. The composing-center environment contract belongs to
`Capture/Shared/Utilities` because Record consumes the value supplied by Shell;
the cross-feature immutable image transport belongs to `Core/Media` because
Insights consumes it as well.

`Capture/Staging/Models` owns the ephemeral aggregate, typed modality wrappers,
image bundle, capacity policy, single chronological node sequence, and
deterministic toolbar projection. Staging Services own injected Photo Library,
keyboard, cancel-feedback, and tooltip-session effects; Staging Components own
`ActiveScanToolbar` and keep picker, tooltip, shimmer, and admission-task state
local. Shell mutates the aggregate and owns local-file cleanup. The toolbar
projection filters the canonical sequence for renderable video covers without
sorting it again. `Capture/Submission/Models` owns the submission timeline,
aligned projection, and exact `Identify*` request/replay descriptors. Staging
views issue no endpoint or persistence calls; crop presentation retains its
cancellable image-processing task and required-crop callback timing.

Describe's 350 ms tag-selection auto-advance is keyed to a lightweight request
identity with SwiftUI `.task(id:)`. A newer tag replaces it and page unmount
cancels it, so delayed navigation cannot advance a replacement prompt or retain
the hosted Describe graph.

**Lazy page construction**: The pager uses `LazyHStack`, so startup does not
unconditionally construct every off-screen mode. Describe's vertical content
uses a UIKit scroll-hosting boundary, while its lifecycle observer and sheet
host live outside the pager. This keeps Camera-, Audio-, and Description-first
launches free of nested SwiftUI scroll and presentation feedback cycles.

**Pager synchronization**: Optional `scrollPageMode` state backs
`.scrollPosition(id:)`. A settled swipe updates `captureMode`; a toggle change
animates `scrollPageMode` to the matching page. `ScrollViewReader` also
reanchors the selected mode when the user changes the stored page order.

**Full-bleed layout**: The outer `ZStack` respects safe areas — it only uses
`.background(Color.black.ignoresSafeArea())` for its visual full-screen black
background, but its own layout frame stays within the safe-area bounds (y=47 to
y=898 on a Pro). A `GeometryReader { proxy in }.ignoresSafeArea()` is placed
inside the ZStack; the `.ignoresSafeArea()` on the reader extends it beyond the
ZStack's safe-area frame to capture the true full-screen dimensions
(`proxy.size.height` = physical screen height including Dynamic Island / home
indicator area). Each page receives an explicit
`.frame(width: proxy.size.width, height: proxy.size.height)` instead of
`containerRelativeFrame`, eliminating any ambiguity about whether the reference
resolves to safe-area-bounds height or full screen height. `CameraPreviewView`
inside the camera page ZStack also carries `.ignoresSafeArea()` as a
belt-and-suspenders safeguard. Because the outer ZStack itself respects safe
areas, the fixed overlay `VStack`s inside it naturally position within the
device safe area without any manual padding — `MediaModeToggle` sits 16 pt below
the status bar, and `MainTabBar` sits 8 pt above the home indicator safe area
bottom.

**`ScrollBounceDisabler`**: A `UIViewRepresentable` probe that walks the UIKit
hierarchy from inside the `ScrollView`'s content to find the backing
`UIScrollView` and sets `bounces = false`. SwiftUI has no native API for
disabling pager bounce; neither edge rubber-bands as a result.

**Zoom drag lock**: `.scrollDisabled(isVerticalZooming)` is applied to the
`ScrollView`. `isVerticalZooming` is driven by `CameraPreviewView`'s
`onVerticalDragActiveChanged` callback — set to `true` the moment the pan
recognizer locks onto a vertical direction, cleared to `false` on gesture end.
This prevents the pager from advancing to `AudioRecordingView` during a zoom
drag.

**Fixed overlays**: Rendered in a `ZStack` above the `ScrollView` so they are
unaffected by page position:

- **Top** — `MediaModeToggle` (hidden when staging is at capacity, except during
  refinement).
- **Capture bar** (`PhotoLibraryButton` · `CapturePrimaryActionButton` ·
  `CaptureFlashButton`) is owned by `Capture/Shell/Components/CaptureControls`;
  it and the **toolbar** (`MainTabBar` / `ActiveScanToolbar`) live in **two
  independent `VStack` overlays**. `CaptureControlBarLayout` retains the
  baseline 80 pt primary control, 124 pt bottom inset, and 204 pt reservation.
  The Shell center-aligns primary and auxiliary controls. Only the staging tray
  reports its height; `CaptureChromeLayout` raises the control inset to that
  height plus 16 pt when needed. Camera/Audio add the same delta to their 250 pt
  full-screen baseline, and Describe adds it to its content reservation. Capture
  controls and Describe do not report heights back, keeping measurement one-way.
  See the [adaptive tray contract](29-staged-capture-review.md).
- `MainTabBar` lives under `Capture/Shell/Components/Navigation`, and its
  generation-fenced view model receives Explore badge loading, app-badge
  coordination, settings mutation, and route feedback from Shell Services.
  `ActiveScanToolbar` lives under `Capture/Staging/Components/Toolbar` and
  receives its platform effects from Staging Services. Neither component issues
  endpoint calls or resolves effect singletons.
- `PhotoLibraryButton` and `CaptureFlashButton` fade to opacity 0 when
  `captureMode == .audio` (camera-only controls), preserving their layout slot
  so the shutter button stays centred. During active visual video recording, the
  photo-library slot swaps to `CaptureVideoCancelButton`, matching the audio
  recording cancel affordance and calling `cancelVideoCapture()` so the
  in-progress clip is discarded without staging or submitting.
- The capture bar and audio/describe utility buttons share
  `.circularMaterialControl(...)` from
  `Core/UI/Modifiers/IconButtonModifiers.swift` for identical 50 pt circular
  material chrome. The modifier is presentation-only. Shell owns each semantic
  action and haptic request, `CaptureControlDependencies` delivers the live
  effect, and the button retains only icon, color, animation, accessibility, and
  gesture presentation.

**`CapturePrimaryActionButton`**: The shutter button transitions its inner
`Circle` fill between `.white` (visual), `.red` (audio), and `.primary`
(describe) in place via `.animation(.easeInOut(duration: 0.25))`. In visual
mode, a tap remains the photo-first path and still calls `executeCapture()`. Pro
users can hold the visual shutter for roughly 180 ms to start a short video
recording; a strong haptic fires when recording actually starts and again once
recording has finished, the circular progress ring switches into the 5-second
video duration, release does not stop the recording, and a follow-up tap stops
early before the cap auto-stops it. A non-Pro long-press presents the paywall
and release does not also take a photo. Mode changes, scene inactivity, control
suppression or disablement, and disappearance invalidate a pending press and
make its eventual release a no-op; this prevents a visual hold from starting a
video or dispatching an Audio/Describe action after the context changes. Pro
eligibility is read when the hold matures. In Audio, an idle tap runs admission,
requests microphone permission while the user action is visible, awaits camera
shutdown, and starts recording. A recording tap pauses or resumes; review
confirms the clip after admission. The flanking trash and checkmark controls own
cancel/discard and early completion. Permission and hardware errors surface via
`viewModel.offlineToastMessage`.

**Active video recording UI**: `ViewfinderHints` receives `isVideoRecording` and
`videoRecordingProgress` from `VisualCaptureView` / `MainOverlayView`. While
recording is active, it hides the normal VUI hint text and initial prompt, then
renders `RecordingCountdownBadge` in the same viewfinder pill position.
`Capture/Shared/Components` owns the badge because `AudioRecordingView` also
uses it, so both audio and video countdowns use monospaced semibold subheadline
digits, white text, ultra-thin material, dark color scheme, and capsule chrome.
Video uses `CaptureWorkspaceViewModel.videoMaxDuration` to count down from the
5-second cap while the shutter progress ring and stop icon continue to come from
`CapturePrimaryActionButton`. On completion, the countdown and stop chrome end
immediately; a busy shutter indicates media preparation while cancel remains
available. The recording generation stays active until staging or cancellation.

**Video capture preparation**: During `CameraSessionController`'s first session
configuration, it invokes the injected `CameraVideoRecordingService` preparation
hook inside the existing `beginConfiguration()` / `commitConfiguration()` scope.
The service attaches its `AVCaptureMovieFileOutput` to the controller-owned
session before the user starts holding the shutter. Before that explicit setup
path, the service's session provider and movie-output factory remain
unevaluated, preserving cold-launch and Onboarding permission priming behavior.
`CapturePrimaryActionButton` uses a single short hold threshold, then calls
`startVideoCapture()` directly; `CameraManager.recordVideo(...)` delegates
microphone/audio-input preparation to `CameraVideoAudioSession` on that start
path. Each authorized recording acquires a fresh `.videoRecording` lease from
`AudioSessionCoordinator` before attaching the microphone. AVFoundation
automatic audio-session configuration is disabled, so delayed playback cleanup
cannot deactivate the recording through an obsolete playback lease. The
microphone is detached before the lease is released on success, failure,
timeout, or cancellation. Silent recordings acquire no audio lease and never
request microphone permission. An OSStatus `insufficientPriority` error while
acquiring the microphone lease uses the same silent-video path after the audio
coordinator rolls back activation; a phone call can cause this denial even when
microphone permission is granted. Cancellation and other activation or camera
errors still fail normally. The next capture independently retries audio
admission. Overlapping requests are rejected before audio or movie configuration
changes; audio readiness is not cached across attempts. An empty
microphone-detach request must neither discover nor attach an input. Only an
explicit audio-enabled request may attach one after lease activation; cleanup
cannot introduce a new microphone input. A failure before a recording file
returns displays "Video couldn't be recorded. Please try again." Failures
preparing a returned file retain the staging-specific retry message. Empty
microphone removal and an already-attached movie output avoid redundant session
configuration transactions; connection settings still refresh on the serial
camera queue. This keeps entering the camera from showing an early audio prompt
while making the hold-to-record interaction feel nearly immediate. The
pre-attached movie output keeps recorded-video stabilization off until a video
is actually starting. The service asks AVFoundation for `.auto` stabilization
when the movie connection supports it, logs the requested and active
stabilization modes for device QA, and resets the connection to `.off` when
recording completes, fails, or is canceled so prepared video support does not
reduce still-photo dimensions or add capture latency.

Each recording owns a UUID generation and a UUID-derived temporary URL. The
value identities live in `Core/Hardware/Camera/Models`, and the pure matching
and scheduled-action policy lives in `Core/Hardware/Camera/Policies`.
`CameraVideoRecordingCoordinator` stores the continuation and all live recording
lifecycle data together as one lock-owned request. Timeouts and automatic stops
capture that generation plus a separate action UUID, because cancelling a Swift
task is cooperative and does not prove its already-enqueued work has stopped.
Terminal claiming removes the request before any scheduled task is canceled or
continuation is resumed. The returned completion shares an atomic one-shot box,
so copying that value cannot resume the checked continuation twice. AVFoundation
start/finish callbacks are accepted by `CameraVideoRecordingService` only from
its configured movie output and only when its canonical file URL matches the
current request. Canonicalization resolves the existing parent directory before
appending the filename, so sandbox aliases such as `/var` and `/private/var`
match even though the movie does not yet exist when the request is created. The
coordinator resolves aliases outside its lock, then revalidates the exact UUID
generation under the lock before claiming start or completion. A different
filename or directory remains rejected. Rejected callbacks emit bounded
state/error diagnostics, and watchdog failures report recording state, bytes,
and duration without exposing file paths. This keeps a late callback or delayed
task from recording A from stopping, failing, or completing recording B. All
movie-output and connection access stays in the service on the controller-owned
serial camera queue; only generation-checked presentation state returns to
`CameraManager` on `MainActor`.

**Session lifecycle**: The camera session is tightly coupled to the UI state to
conserve thermal budget and prevent hardware deadlocks.

- User-driven selector changes and settled pager swipes each fire one selection
  pulse as they commit `captureMode`. The subsequent capture-mode lifecycle
  handler stops the camera session when switching to `.audio` and restarts it on
  return to `.visual` (unless `activeSheet` is present).
- `stopSession()` remains the fire-and-forget lifecycle API. Audio recording
  uses `stopSessionAndWait()` as the stronger ownership-transfer API: it
  completes `AVCaptureSession.stopRunning()` on the camera queue before the
  microphone engine may activate. The pending audio-start task is canceled if
  the user reverses the mode switch, preventing the old Audio action from racing
  a newly restarted visual session.
- **Sheet Occlusion Guard**:
  `CaptureWorkspaceOrchestrationModifier.onChange(of: viewModel.activeSheet)`
  explicitly stops the `AVCaptureSession` whenever `activeSheet != nil` (e.g.,
  when the Scans Library or Insight sheet is open). When processing completes
  via `viewModel.handleInferenceProcessingChange()`, the system forces
  `activeSheet = .insight` _only_ for live scans (where `activeSheet` is `nil`
  or `.paywall`). For historical scans opened from the library, it preserves the
  existing parent sheet (`.scans` or `.profile`), relying on their local
  bindings (like `selectedScanForInsight`) to present the Insight view. This
  strict state retention prevents SwiftUI sheet transition collisions and
  ensures that the background camera remains cleanly paused while viewing
  historical data.

---

### `MerianAppIntents` (Siri Shortcuts)

Integrates with the iOS App Intents framework to expose voice and springboard
shortcuts outside the application.

- **Identify Nature (`IdentifyNatureIntent`)**: Exposes "Identify this with
  Merian" or "Open Merian camera" voice triggers to Siri, bringing the app to
  the foreground and executing `navigateTo("camera")` with a `HapticManager`
  focus callback.
- **Recall Last Find (`RecallLastFindIntent`)**: Handles "What was the last
  thing I scanned" queries, routing the OS to display the user's most recent
  `LocalScanRecord` with a sheet spring haptic.
- Registered via `AppShortcutsProvider`, presenting `.teal` action tiles in the
  iOS Shortcuts application.

### `HardwareOrchestrator`

Battery and thermal protection, monitoring device usage thresholds.

- An `@Observable` class that decouples rendering overhead from device thermals.
- Bridges `.thermalStateDidChangeNotification`, dropping graphic resolutions and
  Glassmorphism shaders on `.critical` or `.serious` states.
- Thermal and power-state notifications trigger constraint reevaluation.
  `isExpeditionModeActive` reads the saved app preference; an OS power-state
  notification does not enable that preference.
- **Expedition Mode Override**: All users can set
  `AppSettings.isExpeditionModeActive = true` via Settings. The Profile Shell
  injects a `SettingsPreferenceActions` value whose update persists that setting
  before asking the environment-owned `HardwareOrchestrator` to reevaluate
  constraints. The unchanged preference key remains default-off and retains
  saved choices. The orchestrator has no entitlement dependency, so Free,
  expired, unverified, and offline users receive the same 24fps cap and reduced
  visual effects. Haptics remain suppressed through the existing shared gate.
  `OfflineQueueManager` reads its injected `hardwareOrchestrator` before
  ordinary background upload dispatch. Disabling Expedition restores normal
  constraint evaluation and upload eligibility without bypassing consent,
  funding, or durable recovery. See the
  [Workspace contract](./29-staged-capture-review.md).
- **Animation Gate (`isAnimationEnabled`)**: A computed property that exposes
  the current UI motion budget to the view layer. Returns
  `isGlassmorphismEnabled`, which is already `false` under expedition mode and
  under `.serious`/`.critical` thermal states. Insight Content's live dependency
  adapter reads this property and supplies it to `InsightCardEntranceModifier`,
  which decides whether to run staggered entrance animations or render cards
  instantly. The modifier does not resolve the hardware singleton.
  `accessibilityReduceMotion` is evaluated separately within the modifier to
  respect the system accessibility setting independently of hardware
  constraints.

### `ViewfinderIntelligence` (VUI)

A heuristic layer that prevents wasted network calls on poor-quality frames.

- Rate-limits concurrent inference using an `NSLock` and
  `CFAbsoluteTimeGetCurrent()` thresholds on the background memory queue,
  reducing 60fps frame callbacks to 3fps before any `@MainActor` context switch.
  To avoid GPU thermal pressure, it does not instantiate any `CIContext` or
  CoreImage pipelines and performs no `CGAffineTransform` work. It locks the
  base Luma plane address (`CVPixelBufferGetBaseAddressOfPlane`) on the CPU,
  iterating byte indices over a 10-step subsample to evaluate scene brightness.
  When publishing analysis states (`currentHint` and `isOptimal`) back to the
  app, Swift equality checks intercept redundant property updates to avoid
  continuous 3fps UI thrashing in `CaptureWorkspaceView`.
- **Synchronous `@MainActor` execution**:
  `analyze(brightness:distance:lumaStdDev:)` and `updateHint(_:)` are both
  synchronous methods running directly on `@MainActor`. The previous
  architecture wrapped these in a `Task.detached(priority: .userInitiated)` +
  nested `defer { Task { @MainActor in isAnalyzing = false } }` pattern,
  allocating three Task heap objects per frame at 3 Hz solely for pure float
  comparisons. Because the caller already dispatches to `@MainActor` before
  calling `analyze`, no background task is needed. The `isAnalyzing` flag
  prevents re-entrant calls within a single `@MainActor` drain cycle. Similarly,
  `pauseAnalysis(for:)` calls `updateHint(.optimal)` directly rather than
  wrapping it in a `Task { await updateHint }` closure.
- **Legacy Viewfinder Toggle (`isLiveInferencePaused`)**: Users can disable this
  engine via the "Legacy Viewfinder" toggle in Settings, cutting off background
  thread processing and running as a standard camera. This defaults to **ON**
  for modern iPhones (iPhone 14+) via `UIDevice.current.isModernIPhone` to avoid
  aggressive ambient mapping under thermal pressure. `throttleToIdleState()`
  caches the user's preference in a private tracker before locking the module;
  `restoreFromIdleState()` restores it, preventing system thermal overrides from
  permanently overwriting the user setting.
- **Initialization Suppression**: `CameraManager` suspends VUI evaluation
  (`pauseAnalysis(for: 2.5)`) for the first 2.5 seconds after camera start or
  restoration from idle, preventing the ISP's low-light boot sequence from
  triggering false-positive alerts.
- Triggers `VUIHint` prompts across the viewfinder without any network calls.
  Evaluates `brightness`, `distance`, and `lumaStdDev` per frame. Hint priority
  (highest to lowest): **Move closer** (distance > 3.0m) → **Move back**
  (distance < 0.12m) → **Too dark** (brightness < 0.20) → **Move to shade**
  (brightness > 0.88) → **Hold still** (lumaStdDev < 20.0 — low luma variance
  indicating motion blur or featureless framing) → **Optimal**.
- Blocks inference from querying cloud services unless the internal brightness
  buffer passes its threshold.

### `PhotoLibraryManager`

A dedicated `PHPhotoLibrary` handler.

- Uses `.opportunistic` `PHImageRequestOptions` to fetch the most recently added
  asset asynchronously for the camera gallery icon. Mutations to
  `latestThumbnail` are dispatched via `Task { @MainActor in }` to avoid iCloud
  data-fetch thread panics. Implements
  `deinit { PHPhotoLibrary.shared().unregisterChangeObserver(self) }` to prevent
  dangling observer memory leaks from singleton `PHPhotoLibraryChangeObserver`
  registrations.
- **Camera Roll Opt-Out (`saveToCameraRoll`)**: Photo and video captures run
  through the injected `AppSettings.saveToCameraRoll` boundary. Defaults to
  `false`; if toggled off, captured media stays inside Naturebook and bypasses
  Apple's `.performChanges` path.
- **DRY Authorization State (`executePhotoLibraryWrite`)**: The
  `PHPhotoLibrary.authorizationStatus` fallback logic and
  `PHPhotoLibrary.shared().performChanges` transaction blocks are consolidated
  in one media-aware helper. Every photo/video write passes `.addOnly`;
  read/write access remains isolated to gallery import and latest-thumbnail
  behavior.
- Wraps `PHAssetCreationRequest.forAsset()` on a background task. Photos retain
  the existing metadata-scrub path, while videos use a file-backed `.video`
  resource. Automatic video save begins from the original recording and is
  joined before compression cleanup can delete that source; later manual
  downloads use the retained playback clip.
- The complete setting, permission, source-lifetime, manual-download, cleanup,
  and physical-device contract is documented in
  [Camera Roll and Captured-Media Export](./27-camera-roll-media-export.md).
- **Historical Data Extraction**: When a user selects a library photo in-app,
  the manager pulls the underlying `PHAsset` via its local identifier,
  extracting the original GPS coordinates and creation date to anchor AI context
  to the photo's actual capture timestamp. A photo shared through the Photos app
  has no `PhotosPickerItem` identifier, so `ImportedImageMetadataExtractor`
  reads the durable file's ImageIO EXIF dictionary instead. Even if a historical
  photo lacks GPS coordinates, the system preserves its creation date
  exclusively in `captureDate`; a complete GPS-only file likewise preserves
  coordinates without inventing a date. This allows the Scan Library and Insight
  UI to reflect the available historical context rather than defaulting missing
  values to current device sensors, while preserving the baseline `timestamp`
  for the precise analysis upload moment required by gamification and Heatmap
  analytics. Before `submitStagedCapture(...)` performs state cleanup, it caches
  this historical context from `StagedImage.original` so both import sources
  retain their true available origin metadata.
- **OOM Prevention & UI Decoupling**: Live 12MP hardware buffers, gallery
  `PhotosPickerItem` bytes, and files shared from Photos all run through two
  bounded ImageIO passes — one at
  `ImagePreparationPolicy.inferenceMaxDimension(isProActive:)` (1024 px for Pro,
  768 px for free/Flash) and one at `ImagePreparationPolicy.displayMaxDimension`
  (2048 px, written to disk for the insight sheet and scan library). For
  `PhotosPickerItem`, the system uses file-backed transfer to write bytes to a
  temporary sandboxed URL rather than `loadTransferable(type: Data.self)`,
  avoiding the uncompressed 48MP HEIC/ProRAW expansion that triggers iOS JetSam
  OOM crashes. A Photos share-sheet file is copied byte-for-byte into
  `ExternalImageImportStore` while security-scoped access is active, then the
  same `MediaPreparationActor` prepares it without constructing a
  full-resolution `UIImage`. Gallery, external-import, and refinement file URLs
  share the two `ImageDownsampler` passes, WebP/JPEG encoding, and
  `MediaPreparationMetrics` budget checks before returning staged media to
  `CaptureWorkspaceViewModel`. GPS stripping (`stripGPS(from:)`) via ImageIO
  runs in a `Task.detached` context to protect the 120Hz scroll rate during
  historical imports. The actual encoding format is auto-detected from the first
  image's magic bytes (`0xFF 0xD8 0xFF` → JPEG, otherwise WebP) inside
  `InferenceLiveRequestService`, which forwards the correct MIME type string
  (`"image/jpeg"` or `"image/webp"`) to the Edge Function so Gemini receives the
  right label. `InferenceLiveAttemptCoordinator` retains exact-attempt
  ownership, `InferenceLivePipelineCoordinator` retains result/failure
  sequencing, `InferenceLiveSubmissionCoordinator` owns media staging, and
  `InferencePresentationState` owns observable values behind the stable
  `InferenceEngine.analyze` entry point.
- **Photos Share-Sheet Import**: `Info.plist` registers the app as an alternate
  `public.image` viewer with in-place editing disabled. `MerianApp.onOpenURL`
  handles one incoming file after Google/Merian routing and before Supabase
  auth, then publishes a typed event only after the durable inbox copy succeeds.
  Capture recovers pending receipts after cold launch or onboarding, preserves
  embedded date/GPS before preparation, and retains quota- or capacity-blocked
  files for retry. The implementation is not a Share Extension and requests no
  new Photo Library permission. See
  [Photos Share Import](./26-photos-share-import.md).
- **Staged review and Auto-submit scans**: Review is the default for every
  account using the new `autoSubmitScans = false` preference. Legacy settings do
  not migrate into it. Free has one physical photo/audio slot plus one note; Pro
  has two physical slots plus one note. Auto-submit is minted at an empty
  draft's photo/audio/video/import entry and remains bound to that attempt
  through initial required cropping. Setting changes, new context, removal, and
  recropping cannot arm an existing composition. UI and direct submission block
  unresolved draft work. Failed enqueue retains source files for manual retry;
  accepted scans retry through their durable owner. See the
  [capture contract](./29-staged-capture-review.md).
- **Required Gallery Crop Cancellation**: The crop sheet's X button has
  source-aware behavior. During a required photo-library crop, X calls
  `cancelRequiredGalleryCrop(for:)`, removes that staged gallery image, clears
  crop state, and opens the next required gallery crop if one remains. During a
  normal/manual thumbnail crop, X only dismisses the editor and preserves the
  staged image. The delete action removes the image in both paths.
- **Mixed-Media AI Context Appending**: Ordinary Free scans have one photo/audio
  slot and one optional note; Pro scans have two media slots and one optional
  note. Video remains Pro-only. Reanalysis reserves one supplementary
  description independently of its two-physical-item budget, as detailed below.
  Standard combinations include a macro leaf photo plus a short text note, a
  short video, or two photos. `CaptureWorkspaceViewModel` handles
  `PhotosPickerItem` interactions via `handlePhotoPickerSelection`, constructing
  a `StagedImage` (compressed inference copy, 2048 px display copy, bounded
  `UIImage` thumbnail, and crop/metadata bundle) and appending it to
  `stagedCapture.images`, supporting mixed optical captures and library imports.
  Video capture records a high-quality temporary `.mp4` with
  `AVCaptureMovieFileOutput.maxRecordedFileSize` capped at the existing 12 MB
  hard upload limit, requests native AVFoundation `.auto` stabilization for the
  active recording when the connection supports it, samples five ordered
  inference frames, and exports the accompanying Int16 PCM WAV from that
  original. The playback `.mp4` staged in `StagedVideo.filePath` is normally a
  network-optimized 720p export with a roughly 3 MB client target, but
  compression is best-effort: if export is slow, cancelled, unavailable, larger
  than the source, or otherwise unusable, the original recording is staged only
  when it remains under the hard video upload cap. Video preparation logs
  original bytes, exported bytes, duration, source choice, compression ratio,
  and whether it fell back to the original so production clips can be tuned
  without changing the 12 MB hard cap. A submitted video capture requires this
  durable playback `.mp4`; upload failures throw and fall back to the
  already-queued retry path rather than silently creating a frame-only video
  scan. The original recording is deleted only after a separate compressed
  playback clip is staged. The video-audio export uses `AVAssetReader` plus
  `AVAssetWriter` with copied sample buffers, avoiding the fragile no-copy
  `AVAudioFile.write(from:)` path. Appended buffers are released through ARC,
  never invalidated while the writer may still consume them. Since the writer
  can emit WAVE_EXTENSIBLE even for Int16 PCM settings, `InferenceAudioPreparer`
  normalizes noncanonical exports to standard mono 44.1 kHz Int16 PCM WAV under
  the existing inference byte cap and validates the result before staging. This
  preserves the Edge parser's strict format contract without discarding valid
  video audio solely for its container variant. Companion WAV and
  compressed-playback outputs remain in temporary file leases until staging
  accepts them; cancellation, timeout, supersession, validation failure, or an
  unconsumed late result releases the lease and deletes the file. Once the
  prepared video is staged, the recording generation and cancel UI finish before
  the optional Camera Roll write is awaited. PhotoKit retains the original
  recording through that write, so this prevents post-commit cancellation
  without shortening source-file lifetime. Scan lists, widgets, sharing
  previews, and Explore compact surfaces use that poster thumbnail; the Insight
  carousel opens the video item itself. `CaptureSubmissionPayload` places that
  cover in its display-image collection and records the exact index on the video
  timeline item without creating a separate image timeline item. Core AI
  suppresses only that explicitly indexed cover from the carousel. A separately
  staged still immediately before the video is retained as its own page.
  Submission-owned `IdentifyVisualMediaItem` and `IdentifyAudioMediaItem`
  metadata travel with the sampled frames/audio so `/identify-multimodal` can
  label still photos, ordered video frames, and accompanying video audio
  accurately for AI. Offline queue persistence keeps sampled video frames in
  `inferenceImagePaths` and stores only the playback video item plus thumbnail
  in the captured-media timeline, so UI/share surfaces never treat inference
  frames as user-selected photos. `handlePhotoPickerSelection` skips any
  actor-prepared still image whose encoded payloads fail the byte or dimension
  budgets, rather than appending empty `Data()`, which would base64-encode to an
  empty string and cause Gemini to reject the request with an opaque AI
  processing error. `CaptureScanStillMediaPreparer` and
  `CaptureScanVideoMediaPreparer` apply the matching camera/video-frame guard.
  Confirmed discard, removal, and replacement delete draft-owned playback `.mp4`
  files and companion WAV files through `FileIOActor`. Queue rejection before
  durable acceptance preserves the draft and its source files for manual retry.
  After acceptance, submission clears draft references and may delete source
  files only after remapping the accepted timeline to queue-owned copies;
  durable recovery retains those copies. All per-image copies inside each
  `StagedImage` (compressed inference data, 2048 px display data, bounded
  `UIImage` thumbnail, and crop/metadata bundle) are released with the same
  value reset — index mismatches between parallel arrays are impossible because
  media stays co-located in typed staging models. `submitStagedCapture(...)`
  extracts `historicalContext` from `stagedCapture.images[0]` (via the
  `StagedImage.original` bundle) before accepted draft cleanup to preserve EXIF
  location data from library uploads.
- **Video Upload Signing Shape**: One video scan signs five `image/webp`
  inference frames, one `video/mp4` playback clip, and an optional companion
  WAV. The eight-file total cap also permits one standalone audio clip; the
  per-kind caps remain five images, two audio clips, and one playback video.
- **Staged Video Review**: `ActiveScanToolbar` renders staged video thumbnails
  with the same circular media slot as photos plus a small play badge. Tapping a
  staged video opens `StagedVideoPreviewModal` as a full-screen black preview
  through `fullScreenCover`, giving `VideoPlayer` the full display area so its
  native playback controls are not squeezed inside a sheet card. The top overlay
  toolbar owns dismissal and the destructive "Remove" action; removal calls
  `removeStagedVideo(at:)`, removes the staged timeline item, and deletes both
  the playback video and companion WAV file when present.
- **Staged Audio Review**: The staged waveform button routes its audio-array
  index into `CaptureWorkspaceView` and opens `StagedAudioPreviewModal` through
  `fullScreenCover`. The modal reuses the canonical spectrogram playback page,
  including local-file resolution, play/pause, seeking, and audio-session
  cleanup. Closing preserves the multi-scan item; **Remove** calls
  `removeStagedAudio(at:)` and deletes the temporary recording through the
  staged-media file owner. Audio review participates in the same
  feature-presentation occupancy fence as video review, crop, and description
  editing.
- **Off-Main Camera Image Preparation**: `executeCapture()` snapshots only
  lightweight state on `@MainActor` (cached location, composing-zone center,
  tier), then routes the 12MP ImageIO downsample/crop/encode sequence through
  `DetachedWork.value(category: .imagePreparation)`. The detached worker returns
  bounded inference/display `Data` and a `SendableCGImage` preview. A late photo
  delegate loses its coordinator claim before conversion. For the accepted
  delegate, `CameraManager` wraps `AVCapturePhoto.fileDataRepresentation()` in
  an `autoreleasepool` so transient AVFoundation buffers are released before the
  continuation resumes.
- **Analyzing Mode Phase Rotation**: `InferenceEngine.analyze()` delegates to
  `InferenceLiveSubmissionCoordinator`, which starts the exact visual session in
  `InferenceLocalAnalysisCoordinator` at the beginning of the inference
  pipeline. The local-analysis owner drives the foreground status pill through
  `AnalyzingContentView` and shared `ScanningExperienceView`. Phrases advance
  every 2.3 seconds. Queued server inference reuses the generic phrase deck in
  the same visible component. See
  [AI Engineering → On-Device Pre-Classification](../system-architecture/04-ai-engineering.md)
  for qualification, confidence, margin, identity, and phrase-ownership details.
- **Reanalysis / Refinement Scan (`startRefinementScan(from:)`)**: Tapping
  **Reanalyze species** from the toolbar, `CandidatesCard`, or the exhausted
  `CandidateSwipeModal` requests
  `AppRoute.refinement(scanId:initialDescription:entryPoint:)`.
  `CaptureWorkspaceViewModel` fetches the persisted record, closes the active
  presentation through the route state machine, selects Describe mode,
  establishes `RefinementScanContext`, and exposes the `.reanalysis(subjectId:)`
  prompt flow immediately. Historical media staging then selects the first
  usable item: remote images are downloaded to a temporary file, local images
  are resolved from their stored reference, and the legacy cover image, audio,
  or observation description provide ordered fallbacks. Images pass through
  `MediaPreparationActor` to regenerate tier-correct inference data and a
  bounded display payload before being committed on the main actor. If no image
  survives, `InferenceAudioPreparer` resolves the first usable standalone-audio
  reference, downloads credential-free HTTPS audio through a bounded ephemeral
  session when necessary, and transcodes it into a new Documents-owned mono 44.1
  kHz Int16 PCM WAV sidecar. The historical playback source is never moved or
  deleted. An unavailable audio source falls back to the first saved
  description; without either, the UI reports that the original audio is
  unavailable. Multi-image records are supported by staging the first usable
  image rather than suppressing reanalysis. `cancelRefinementStaging()` cancels
  pending image download or audio preparation, deletes an uncommitted audio
  sidecar, and clears the refinement context.
- **Reanalysis Description Capacity**: Reanalysis permits two physical items,
  preserves historical descriptions in their original order, and permits one
  current supplementary description independently of media capacity. Root
  Describe is the current supplement editor; Analyze submits the latest shared
  text after any mode switch. Historical descriptions alone use the separate
  staged sheet. Failed staging retains the editor and aborts submission.
  Historical edits retain the pending supplement. Submission and historical
  editor entry stop dictation; late transcripts are fenced by request and draft
  generation. Replacement refinement cancels prior preparation and clears its
  staging, picker selection, and environment lookup before loading the new
  original. The glass tray adapts into wrapped media above visible Discard and
  Analyze actions when the compact row cannot fit. No local supplement marker
  enters the queue or network payload. See the
  [Describe contract](11-describe-and-voice-dictation.md).
- **Pinned Connection + Auth Pre-warm (`CaptureWorkspaceDependencies`)**: The
  live Shell service adapter refreshes auth and calls
  `MerianNetworkClient.prewarmInferenceEndpoint()` before the user composes a
  shot. The latter sends `OPTIONS` to `/identify-multimodal` through the same
  certificate-pinned `URLSession` used by inference, warming the relevant
  DNS/TCP/TLS connection pool instead of assuming the Supabase auth SDK's
  separate session warms it. `CaptureWorkspaceViewModel` launches only the
  injected closure. Its existing initializer keeps prewarm enabled in production
  and exposes a test-only off switch so deterministic workspace tests avoid
  network side effects.
- **Accelerate Histogram Memory Isolation (`CameraManager.swift`)**: During
  60fps hardware execution, the histogram buffer is now allocated as a local
  variable (`var histogram = [vImagePixelCount](repeating: 0, count: 256)`)
  inside the `captureOutput(_:)` scope instead of a single global
  `nonisolated(unsafe)` instance. This gives each frame isolated memory without
  thermal cost and satisfies Swift 6 strict concurrency rules.

### `EnvironmentContext`

A plain data struct owned by
`apps/ios/Merian/Core/Hardware/EnvironmentContext/Models/EnvironmentContextModels.swift`.

Fields: `location: CLLocation?`, `locationName: String?`,
`weatherCondition: String?`, `weatherTemperature: Double?`,
`captureDate: Date?`.

### `EnvironmentContextManager`

The stable observable facade composes focused location, geocoding, and weather
owners while preserving the battery-bounded camera lifecycle.

- `EnvironmentLocationController` is the sole Core Location delegate and
  `CLLocationManager` owner. It starts coarse updates while the camera viewport
  is visible with `desiredAccuracy = kCLLocationAccuracyHundredMeters`, a 100 m
  distance filter, and automatic pausing enabled. It does not start heading
  updates; compass telemetry is not consumed by the active capture payload.
- On shutter press, `CaptureWorkspaceViewModel.executeCapture` starts a one-shot
  `requestCurrentLocation()` concurrently with `CameraManager.captureImage()`.
  That request temporarily raises accuracy to `kCLLocationAccuracyBest`, calls
  `requestLocation()`, then restores the coarse composing profile when pending
  location continuations resolve, including both hundred-meter accuracy and the
  100 m distance filter even when live tracking is idle. The resolved shutter
  location is passed into `PhotoLibraryManager` as the Photos asset location and
  into `fetchDeferredContext`; `lastKnownLocation` remains the fallback if GPS
  cannot settle before the timeout. Caller cancellation removes only its
  request; it cannot retire an overlapping shutter request.
- `EnvironmentGeocodingService` is the sole `CLGeocoder` owner and derives the
  city/administrative-area label and normalized ISO region from one placemark.
  Same-coordinate lookups coalesce and share a bounded in-memory cache at the
  established three-decimal coordinate precision. Failed and projection-empty
  lookups are not cached.
- `EnvironmentWeatherService` is the sole WeatherKit owner and adapts
  `WeatherService.shared` into current and historical condition/temperature
  readings. `fetchDeferredContext` starts current weather and geocoding
  concurrently, preserves the geocode result on weather failure, and returns an
  `EnvironmentContext` value; it does not publish context presentation. Scan
  stores the shutter-pinned lookup as `CaptureWorkspaceViewModel.preFetchTask`,
  hiding lookup latency behind crop or recording interaction. Submission
  consumes or cancels that task according to its foreground-owner fence.
- The environment snapshot feeds Gemini with regional context for identification
  and invasive species logic, and persists UI metrics in the offline Scans
  library. (Requires the `com.apple.developer.weatherkit` entitlement set to
  `true` in `project.yml`; without it, weather lookup is unavailable while the
  resolved location and name remain usable.)
- **Historical Weather & Location Backfilling**: `fetchHistoricalContext`
  queries WeatherKit using
  `.hourly(startDate: date, endDate: date.addingTimeInterval(3600))` and uses
  the shared geocoding service, allowing in-app gallery and Photos document
  imports with both GPS and capture date to reconstruct environment conditions
  without external servers. Date-only or coordinate-only imports bypass weather
  lookup and preserve only supplied values. If a scan was captured offline and
  lacks `weatherCondition`, Offline Sync calls `fetchHistoricalContext` using
  the stored coordinates and capture timestamp before inference.
- **GPS Accuracy Filter (0...30 m Horizontal)**: An accurate update resolves all
  overlapping one-shot requests immediately. Negative-accuracy updates are
  invalid and never enter either cache. Otherwise, one shared two-second timeout
  degrades to the accurate cache or latest coarse fallback without promoting
  that fallback into the accurate cache. The timeout carries an exact generation
  UUID in addition to checking task cancellation, so a cancelled non-cooperative
  timeout cannot resolve a later replacement request. Task cancellation and
  authorization revocation both retire the affected one-shot return path before
  it can expose a cached coordinate.
- **Cached-coordinate authorization**: the observable facade exposes
  `lastKnownLocation` only while the current authorization state permits
  location access. Revocation can leave internal cache state available for
  controller bookkeeping, but Capture, Explore, Map, and other facade consumers
  receive `nil` until access is authorized again. Deferred context assembly
  rechecks authorization after awaiting its one-shot location, preventing a
  mid-request revocation from falling back to the retained cache or starting
  geocoding and WeatherKit work.
- **Prompt policy**: eager and async authorization entry points use the same
  pure prompt policy. Passive location-name and region resolution never asks for
  permission; it returns `nil` unless Core Location is already authorized.

### Prepared history retained-clip producer

The uninstalled `ObservationRetainedVideoClipProducer` creates a separate
retained MP4 before future V4 frame/audio derivation. It accepts one local
regular file under the saved-video byte cap, one video track, at most one audio
track, 0.1–5 seconds and even coded dimensions from 2 through 2,048 pixels.
Asset reference restrictions forbid resolving other local or remote media from
that file. Preferred transforms are restricted to finite orthogonal
quarter-turn/reflection matrices and bounded translation. Unsupported input is
rejected without a fallback to the original or the independently exported legacy
playback file.

The writer uses H.264 Main, 4 Mbps, no frame reordering and a maximum keyframe
interval of 30; optional audio is mono 44.1 kHz AAC at 64 kbps. It writes an MP4
with a 600-Hz movie timescale, no copied metadata and network optimization.
Streaming append is bounded to 600 video and 1,024 audio buffers, one copied
buffer at a time, with cancellation, byte-cap and progress deadline checks.
Those settings do not freeze OS-specific container brands or all box layouts.
Synthetic topology evidence must be extended into an exact producer/server
compatibility contract before live upload admission.

Each transcode owns a unique directory. Failure/cancellation removes that
directory after canceling the writer, including any writer scratch files,
without touching sibling work. The temporary retained-file lease owns that
directory until explicitly accepted; acceptance transfers directory ownership
with the file. Output size checks use fresh filesystem attributes rather than
cached URL resource values. Input ownership remains with the caller. No ordinary
capture path uses this producer; complete-cohort durability, server byte
validation and device resource qualification remain required.

### Prepared retained-source frame derivation

The uninstalled `ObservationVideoFrameDeriver` consumes the retained MP4 lease,
never the legacy recording or playback export. It samples five interior times in
the fixed 600-Hz timebase and records the decoder-returned actual times
separately. One private decoder applies the preferred transform and 2,048-pixel
cap; each frame is square-cropped at the recorded center and encoded once at
quality 85 after an explicit resize to the requested 768/1,024 square
dimensions. The actual encoded WebP/JPEG MIME is retained. Five outputs are
required and total at most 5 MiB.

The result binds each artifact's ID, size and digest to the retained source ID;
the source hash is rechecked before returning. Generation owns a private output
directory, a 30-second cancellation watchdog and a joined worker. Drop/error
cleanup removes only that directory, while the result retains the source lease.
No partial result transfers into the queue. Whole-cohort persistence remains an
unfinished part of video integration.

An exclusive source-use token blocks clip transfer during derivation and while
the frame result is retained. Dropping the result synchronously releases that
use; an already-transferred clip cannot begin derivation. No source identity
becomes authoritative for server admission through this temporary token.

### Prepared retained-source companion WAV

`ObservationVideoAudioDeriver` consumes the exact retained clip through an
exclusive source-use token. It reads mono 44.1 kHz signed packed Int16 PCM,
checks each buffer's format and contiguous presentation timing, and copies at
most 220,500 samples into a compact WAV. This path does not use the legacy
Capture extractor, a second encoder, or a fabricated full-clip audio interval.
Only an absent track produces nil; malformed or failed audio throws.

The worker bounds buffer count to 1,024 and checks a 30-second processing
deadline around reads. These checks are cooperative: the SDK forbids concurrent
reader cancellation during a synchronous sample read. Cancellation joins that
read and cleanup before the producer reopens its slot; this is not a hard codec
timeout. The final sample count comes from the closed WAV inspector; the source
digest is rechecked before handing back a temporary directory-owning result.
Source transfer remains blocked until that result is dropped. Whole-cohort
durable staging, live integration and device resource qualification remain
outstanding; ordinary capture and the alternatives card are unchanged.

Timing belongs to the retained clip, not the original capture composition. The
reader can materialize a leading audio gap as PCM silence, including for an
untranscoded composition. Extraction preserves those decoded samples and records
their actual start, including zero; it does not claim the original pre-transcode
offset survived.

### Temporary complete video cohort

`ObservationVideoCohortPreparer` creates one temporary root for the retained
clip and all derivatives. It borrows source use once across sequential frame and
WAV work, then validates the complete manifest, saved request and file
sizes/digests. Source identity is fixed before injected phase revalidation. The
resulting owner keeps all leases together; dropping or canceling the cohort
removes the root and preserves the original caller-owned capture. There is no
partial transfer. The existing cooperative codec cancellation limits still
apply, and the worker is joined before its slot reopens.

This preparer is uninstalled. The held storage owner below supplies durable
staging, account/deletion fences and exact saved-media recovery. Server
validation and device resource qualification remain required. Ordinary capture
and alternatives layout are unchanged.

### Prepared held video storage

The protected video cohort permits one successful complete copy into the private
reanalysis FileStore, coordinated by ObservationVideoPreparationProducer and
Store. Exact source/frame/WAV bytes and the original request survive disk
reopen; incomplete recovery fails without resampling. Failed copies retain the
exact temporary cohort for explicit retry while its owner lives. Metadata owns
the child before copying, and current source/account/deletion checks surround
locked promotion. A thrown promotion save retains owned verified bytes for exact
recovery. This prepared boundary is not installed into ordinary Capture or queue
dispatch. The earlier temporary producers feed this owner; remaining integration
work is server source/profile/byte admission, V5 readers, execution and
device/hosted qualification. Alternatives-card design and layout are unchanged.

Held video preparation now has an explicit local discard boundary: exact
pending/ready work is removed atomically with a durable cleanup receipt,
followed by one awaited whole-child cleanup attempt. Incomplete files do not
prevent this local exit. Unknown or attempted execution cannot use it. This
remains an uninstalled capability; no ordinary Capture control or provider route
is enabled.
