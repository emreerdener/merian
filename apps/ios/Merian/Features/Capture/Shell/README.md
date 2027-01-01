## November 29 — visible reanalysis preparation

The shared workspace observes its reanalysis preload task and displays
“Preparing reanalysis…” with Cancel while media is loading. Cancel is limited to
preload: it invalidates presentation staging, preserves saved identifications
and durable requests, and fences late completion by editor identity. Loaded or
frozen requests retain their existing discard/retry behavior. HistoryTesting
emits closed preparation-stage names without scan identities or payloads. This
makes a pending load visible and escapable; it does not establish the cause of
the reported device delay.

## November 29 — camera restoration after deferred History routing

The orchestration modifier restores the camera when its guarded uncovered state
becomes true, including when a deferred reanalysis route finishes after the
Insight dismissal callback. Foreground, mode, presentation and route fences are
unchanged. This corrects a source-level restart gap; it does not establish the
cause of a phone freeze or resolve separate reanalysis-opening warnings. See the
[routing contract](../../../../../../docs/system-architecture/10-event-and-presentation-routing.md).

## November 21 — final UI qualification in progress

Root Field notes mounts as a sibling modal layer and owns the sole active draft
toolbar while occupied. Underlying toolbar controls are removed until dismissal;
inactive capture-side actions are also unmounted so native glass buttons cannot
share invisible touch or accessibility targets. The Field notes root header now
owns explicit 44-point prompt and dictation buttons instead of compact native
navigation-bar items. Prompts shares that header, replacing its controls with
Back and Reset and showing neutral rows with the current-question checkmark.
Toolbar media/plus selection dismisses notes before routing, fenced to the
originating session, draft generation and account. Capture auxiliary controls
use circular hit regions matching their 50-point visible surfaces; introduction
swipes are consumed without opening a goal or paging the workspace. Empty Scan
and Record restore an available goal at the leading side; drafts and active
recording hide the goal. The simulator camera surface preserves focus taps and
vertical-drag locking while allowing horizontal paging through UIKit gesture
arbitration. Physical camera behavior still needs device validation. Native79
passed 16 of 18 UI journeys, including recording completion. Native80 corrected
the remaining assertions but its full-target run was interrupted after finding a
registry-order defect and stale test expectations. Native81 applies the reviewed
corrections and a wrapping Field notes heading; 116 focused unit tests and all
18 UI journeys passed with unchanged source/fixture pins. Visual inspection
still found a clipped caret at accessibility XXXL. Field notes now uses a
private bounded scrolling editor sized to its available viewport, with
focus/keyboard changes revealing the complete input. Its bindings and autosave
session are unchanged. Native82 passed 15 unit tests and five affected UI
journeys; screenshot inspection confirmed final-line/caret visibility for long
multiline input at accessibility XXXL. Native83 passed all 1,563 XCTest methods,
then exposed video preparation/cleanup failures in Swift Testing; the
interrupted run is not a complete-target pass. Native84 passed all 34 focused
tests for the producer ownership correction and orientation-aware pixel
reference, with unchanged source/fixture pins. Under the user's updated
early-switch direction, native85 was gracefully interrupted with 7,184 passing
methods, 13 assertion failures, one interruption failure and eight declared
skips; all source/fixture/product pins matched after exit. The 607 unexecuted
methods were classified by dependency: 41 are required for Capture closeout and
566 remain open broader baseline evidence. Native86 applies the reviewed
test/policy corrections without changing production Swift and runs 58 targeted
methods/111 cases, including two missing video History UI flows. It passed 57 of
58 methods and all 69 parameter cases; one video Boost timing regression was
found. The follow-up restores asset-timed audio gaps with a bounded PCM writer.
Native87 passed that regression and both video History UI journeys: 30 of 31
methods/42 of 43 expanded cases passed. Its one new fixture failed before
production. Native88 corrected only the fixture and passed all three timeline
methods. Source/fixture pins and matching simulator/configuration identities
were reconciled; local implementation and targeted validation are ready for
manual-device review. Installed selection gestures and physical capture remain
unqualified. There is no automatic full-target rerun; the complete-target
release gate remains open and the interrupted result remains failed. Close,
rotation and selection controls now have 44-point actual button labels. See the
[Capture plan](../../../../../../docs/product/capture-review-plan.md) for
results.

## November 15 — two-mode workspace and Field notes foundation

The authorized successor candidate exposes Scan and Record. Legacy `.describe`
values remain decodable but are removed from selectable ordering. Field notes
opens from the shared draft toolbar only when physical media exists. Shell owns
one `CaptureFieldNotesSession`, tied to draft generation and account, with its
own prompt snapshot and `DescribeInputViewModel`. The overlay and live adapter
use the same DI-owned SpeechManager.

Text and prompt changes autosave through the original draft mutation guards. The
separate occupancy guard blocks capture, mode changes, imports and competing
routes until the matching outer dismissal completes. Nested Prompts navigation
cannot release occupancy; closing notes reevaluates the underlying presentation
before restoring hardware. Removing the final physical item clears supplementary
notes and prompt progress, preserving protected historical context. Identify
awaits final dictation before freezing; errors retain the editable draft.

`CaptureMediaReviewSession` now owns one stable-ID outer photo/audio/video
review presentation. Its retained presentation ID blocks competing ingress until
matching dismissal, including pre-mount retirement and queued hardware events.
Review is an inline layer, not a full-screen cover: it crossfades between the
capture content and the one `CaptureObservationToolbar`, which never unmounts.
Nested notes have their own lifetime; closing them preserves the selected
review. Photo changes pass through the identity-fenced commit barrier before
navigation or submission. Retained frozen admission returns to its existing root
retry owner.

This is an in-progress source checkpoint, not complete native qualification or
release. Manual focus and matching square video preparation remain engine
integration work tracked in the
[implementation plan](../../../../../../docs/product/capture-review-plan.md).

## November 14 — shared-toolbar audio and video bridges

`CaptureReanalysisAccess` installs `CaptureWorkspaceAudioReanalysis` and
`CaptureWorkspaceVideoReanalysis` through the existing parent-retained source
hosts. The editor chooses the submission owner from the final staged media, not
the source identification's type. A single audio or video item uses its existing
durable owner; retry retains its child identity and frozen content. Video frames
and companion audio belong to one toolbar item.

Protected original media loads through `ObservationHistoryMediaLoader` using
immutable result membership, account/source revalidation and exact byte/hash
checks. Staged files are disposable workspace-owned copies. Cancellation or a
failed preload cleans only those copies. `FileIOActor` snapshots audio and binds
video input to its directory/file identity before durable copying.

Mixed-media reanalysis now connects the shared workspace to its retained
composition preparation, upload, execution and native result-delivery owners.
This local candidate still requires a coordinated backend release for live use.
A mixed toolbar must never fall through to photo submission or create several
children. Both History and legacy reanalysis use the existing refinement
controls; their shared toolbar capacity is unchanged. See the
[shared-workspace contract](../../../../../../docs/features-and-hardware/29-staged-capture-review.md#history-reanalysis-integration-status)
for runtime/deployment boundaries. Existing forms remain only for legacy
recovery paths; new reanalysis enters Capture.

## November 12 — capture overlay simplification

The Capture overlay no longer displays the Pending submissions shortcut below
the mode selector. This removes that visible entry only; the recovery sheet, its
routing/model seams, durable requests and account-transition safeguards remain
unchanged. The October 27 entry below records the earlier UI candidate.

## November 9 — saved-request recovery presentation

The audio/video saved-request sheets route consumed outcomes through the shared
`AnalysisRecoveryCheckingModel`. Its durable budget limits visible checking;
closing or backgrounding leaves accepted exact recovery with the existing
execution owner. Fresh parent/account validation precedes foreground feedback.
The sheets explain the connectivity requirement without promising background
completion. Verified saved-original viewing and UI/accessibility qualification
remain open; the
[integration guide](../../../../../../docs/development-guides/25-scan-to-history.md#current-integration-boundary)
owns current evidence and limits.

## November 4 — explicit saved-result route candidate

The208 inactive native initial-photo scan route carries the scan ID on its
existing `PresentedRoute` and mounts `LocalScanInsightLoader` before changing
the engine. That shared loader joins verified retained display bytes without
legacy paths; ordinary scan routing retains its current synchronous load. The
route value disappears with its presentation. Source review and focused
route/native display validation passed with independent verification. No Capture
visual redesign is included. See the
[canonical journey](../../../../../../docs/development-guides/25-scan-to-history.md#retained-initial-photo-display-candidate).

After native History acknowledgement, the recovery sheet offers a separate Open
result action through the existing scan route and normal dismissal barrier. It
does not navigate automatically or select the acknowledgement's baseline.
Account/session/container fences and the route coordinator's stale-envelope
policy remain in force. This203 composition remains inactive; focused203
discovery/routing checks and the corrected XCTest scan-route method passed
independent evidence review; the installation guard is unchanged. See the
[Submission contract](../Submission/README.md).

## October 27 — inactive local pending-submission route

The existing Capture sheet router now owns the dependency-gated Pending
submissions entry and CaptureNativeRecoverySheet. Presentation closes through
the existing dismissal barrier and account/lifetime invalidation hooks; it does
not cancel or delete durable work or shut down the native owner. Ordinary live
composition remains disabled. The [Submission contract](../Submission/README.md)
defines lazy admission, account/container fences, exact local identity selection
and the limits of this status-only view. Focused Debug checks passed on the
preserved candidate; generic Simulator Release passed after the separate Journal
rollback. Installed UI and complete RUX acceptance remain open.

# Capture Shell

The `Shell` directory acts as the root container for the entire Capture feature.

## Purpose

Following the Merian architecture guidelines, the `Shell` orchestrates the
transitions between the different capture modes (`Scan`, `Record`, `Describe`).
It acts as the routing layer, keeping the individual capture modes isolated and
focused entirely on their specific hardware/input logic.

The horizontal mode pager uses a `LazyHStack`, so startup does not
unconditionally construct every off-screen page. The configured first mode is
selected during workspace initialization, and camera-session startup remains
gated on visual mode. Keep page sizing and `scrollTargetLayout()` on the lazy
stack when changing pager behavior.

Audio recording start passes the device's **Boost recording previews** default
into the capture manager. Review remains playback-only: confirm and staging use
the original WAV. Leaving Audio, losing scene activity, or tearing down the
controls stops review playback and invalidates pending boost playback intent.
See
[Audio Listen Mode](../../../../../../docs/features-and-hardware/12-audio-listen-mode.md#recording-review-audio-boost).

## Staged media listening boost

`StagedAudioPreviewModal` supplies local boost state to the shared audio page.
`StagedPreviewAudioBoostSource` owns an uncached listening copy and releases it
only after playback retires. Closing, removing, or replacing the preview fences
late preparation and deletes the derivative; original staged files remain owned
by the draft. Preview selection resets when the preview closes; reopening starts
from the recording-start preference carried in
`StagedAudio.prefersBoostedPreview`.

`StagedVideoPreviewPlayback` owns the native video player, playback-session
lease, cancellable source swap, and boost state. For video with companion audio,
`StagedVideoPreviewComposition` combines the original picture track with the
boosted soundtrack without exporting or modifying the video. Switching captures
the current playhead and play/pause intent after preparation, waits for the new
item to become ready before seeking, and then resumes only for the still-mounted
request. Backgrounding cancels pending resumes; dismissal stops the player
before releasing its derivative. Silent video has no Boost audio control. These
preview services do not mutate staged media, provider inputs, or toolbar layout.

`StagedPreviewAudioBoostTests` awaits the retained source-switch task when
testing dismissal and background cancellation. Dismissal checks app-owned play
commands, item removal, and derivative cleanup. Background cancellation checks
the ordered play/pause commands and retained replacement-item identity after a
late seek completion. All owner pauses use the existing dependency boundary,
whose live implementation still calls `AVPlayer.pause()`. A player's transient
rate during item readiness or after detachment does not establish whether a
stale source-switch task requested playback.

## Launch announcement

`CaptureWorkspaceView` can initialize the existing root sheet router with
`.whatsNew`. Workspace remains mounted behind it and during dismissal. The
router reports the completed destination to the App-owned acknowledgement
callback. Explore-on-launch is a one-shot follow-up only when navigation,
another presentation, or an import crop does not take precedence. Camera modal
pause/resume rules remain intact, and initial environment permission/tracking
work waits until the announcement closes. The
[What’s New contract](../../../../../../docs/development-guides/12-in-app-changelog.md#whats-new-sheet)
owns eligibility, acknowledgement, and Settings replay.

## Camera introduction visibility

Shell passes foreground visual-camera visibility through the Scan view
hierarchy. Root and feature presentations remain occupied until their dismissal
callbacks, so the introductory badge does not run behind launch-time What's New
or Explore. The workspace dependency exposes the app-container-owned
introduction claim; view recreation, draft clearing, and sheet dismissal do not
reset it. Scan owns the prompt phases and timer cancellation. See the
[camera guide](../../../../../../docs/features-and-hardware/01-camera-and-hardware.md#viewfinderhints-featurescapturescancomponentsviewfinderhintsswift).

## Ownership

`CameraSheetRouter` wraps private Scans, Profile, Insight, reanalysis and
achievement destinations in `LibraryAccountAccessView`. Recovery does not
replace the camera; private deep links route to Scans recovery before reading
retained records. Photo/audio capture starts locally, with admission deferred to
identification. The workspace observes published and cached identity changes to
retire account-owned drafts and fence late capture completions. Fresh captures
made before any account resolves remain explicitly unowned until their first
account binding. Same-account token refresh preserves them.

The Shell is organized by responsibility rather than as a pair of aggregate
files:

- `Models/` owns value-only media, goal, navigation-badge, and presentation
  policy, including the capture-control visibility, capacity, staged-action,
  recording-chrome, and haptic projections. These declarations do not resolve
  live state or platform actions; share-state and account-seed lookups enter
  through injected closures.
- `Services/` is the only Shell owner that constructs live networking, remote
  media-download, connection-prewarm, share/account lookup, keyboard platform,
  and haptic adapters. `CaptureWorkspaceKeyboardService` owns the raw UIKit
  keyboard publishers, dismissal action, and software-keyboard visibility check.
  `CaptureControlDependencies` is the live boundary for the capture row's
  entitlement reads, keyboard dismissal, paywall telemetry, and semantic haptic
  delivery. `CaptureNavigationDependencies` owns Explore badge loading, app
  badge coordination, settings mutation, and navigation feedback. Views,
  Components, and Modifiers do not access `NotificationCenter.default` or those
  live owners. The root view model receives live dependencies through the narrow
  closure-based `CaptureWorkspaceDependencies` value; it does not construct a
  network client or URL session.
- `ViewModels/` owns capture state and orchestration. Responsibility-specific
  extensions cover routing, imports, staging, refinement, and lifecycle. The
  `CaptureWorkspaceOperationState` contains private mutable tasks, route
  handoffs, import coalescing, timeout fences, and ordered crop requests so the
  underlying storage is not widened to the module. Staged-media cleanup retains
  an ordered task chain; its awaitable completion joins every batch already
  submitted, without blocking synchronous draft/review transitions. File-removal
  tests await that completion instead of assuming unlink finishes within one
  second. Its external-import task owns the retry loop, keeping the final retry
  check and task-handle release in one MainActor turn so an overlapping request
  cannot be stranded at completion. A sheet deferral still stops that iteration
  until the exact dismissal callback; if dismissal wins the final handoff race,
  its resume request becomes the next iteration before the handle is released.
  `CaptureNavigationViewModel` owns the workspace badge state and fences
  overlapping refreshes so only the latest request may publish.
- `Modifiers/` composes root routing, lifecycle observation, presentation,
  binding adapters, and external-import retry triggers. The mounted
  orchestration modifier delivers the keyboard service's publishers on the main
  queue before consuming them through SwiftUI `.onReceive`, while presentation
  bindings retain keyboard animation timing. Modifiers may consume app-injected
  environment state, but they do not resolve endpoint, client, URL-session, or
  haptic singletons.
- `Views/` and `Components/` retain UI-only pager selection, scroll/focus state,
  goal expansion, presentation bindings, and exact dismissal timing. The grouped
  `Components/CaptureControls`, `Components/ModeSelector`, and
  `Components/Navigation` directories own the capture row, fixed mode selector,
  and workspace navigation chrome. The control row's recording-start and 180 ms
  visual-hold tasks remain view-owned. A pending primary press is invalidated
  when its mode changes, the scene becomes inactive, the control is suppressed
  or disabled, or the view disappears; the eventual release cannot dispatch an
  action for a different mode. Pro video eligibility is sampled when the hold
  matures rather than frozen at touch-down. Components send user intents through
  injected closures or the view model and contain no direct networking. The
  primary shutter shows activity during visual startup/preparation and accepts
  stop only during active recording. Video preparation retains cancel while
  disabling competing capture, library, and flash actions.

All secondary capture controls use the Capture Shared
`captureAuxiliaryControl(tint:)` modifier for their 50 pt circular surface.
Interactive Liquid Glass on iOS 26 and later uses red tint during dictation and
accent tint for the audio checkmark; other controls remain neutral. Earlier
systems use circular material with the same semantic fills. Neutral symbols
adapt to appearance, while destructive symbols remain red and enabled flash
remains yellow. Dictation retains its audio-level ring, and photo import retains
its thumbnail and admission-loading state. See the
[component contract](../../../../../../docs/features-and-hardware/09-components-guide.md#10-circular-control-chrome-circularmaterialcontrolmodifier).

Shell is the lifecycle authority for in-flight visual work. Scene inactivity,
leaving Scan, root or feature presentation takeover, workspace teardown, and
state reset invalidate Scan's still and pre-recording generations. A video that
has already started keeps the existing graceful-stop behavior so its partial
clip can finish staging; pending video hardware startup is cancelled. This
prevents a late shutter or recording result from repopulating cleared state or
auto-submitting behind another presentation.

`CaptureWorkspaceViewModel.handleRootSheetDismissed` owns the post-result
notification opt-in handoff for Close, swipe, and binding-driven dismissal. It
requires a completed non-error Insight, enabled Discovery alerts, missing system
authorization, no previous prompt, and a free presentation slot after pending
navigation is handled. Discovery alerts default on; saved opt-outs are preserved
and suppress the automatic prompt. `CaptureWorkspaceNotificationPromptTests`
covers that shared boundary, single presentation, declined/disabled preferences,
existing system authorization, incomplete/error results, and local/global
navigation priority. The
[Insight notification contract](../../../../../../docs/features-and-hardware/05-insight-sheet.md#push-notification-delivery)
owns the full behavior.

## Reanalysis draft ownership

`StagedCapturePolicy` defines two physical slots plus historical descriptions
and one current supplement for refinement; `availableStagedCaptureSlots` reports
physical capacity and `canUseCaptureControls(in:)` keeps Describe available to
add or update its supplement even when physical-media slots are full.
Camera/video completion, imports, audio admission/completion, and picker counts
share that policy. Ordinary Free scans allow one physical photo/audio item plus
one note; Pro allows two media items plus one note.

The top media-mode selector stays visible at full capacity in both ordinary
capture and reanalysis. Capacity hides physical capture controls, with the
shutter progress indicator staying visible during an initial still capture that
fills the final slot. Scan, Record, and Describe navigation remains available
for shared-note editing when staging completes.

`submitActiveStagedCapture` synchronizes shared text through Submission's
`prepareActiveStagedSubmission(descriptionDraft:)`. Rejection retains text,
presents the existing error toast, and prevents dispatch. Ordinary typing and
reanalysis supplements use root Describe; only historical text uses the staged
sheet. Clearing the shared editor removes the current note without changing
historical descriptions.

Starting refinement cancels previous preparation and clears the prior draft,
picker selection, and environment lookup. Submission, historical-editor entry,
and capture-mode changes stop dictation; request and draft-generation checks
reject late transcripts. Staging supplies adaptive media rows while Discard and
Identify/Analyze remain visible. Removing all ordinary content returns Describe
to its initial unstaged entry state.

## Verification

Tests mirror this boundary under `apps/ios/MerianTests/Features/Capture/Shell/`.
The architecture suite enforces the live-service and deterministic Models
boundaries, Capture ownership of the control surface, required ownership
directories, effective confinement of cross-file leaf controls to the
`CaptureControls` group, the primary press's mode/scene/interaction lifecycle
fences, and a 600-line ceiling for every production Swift file in this folder.
`CaptureControlBarPresentationTests` locks control visibility, capacity,
staging, mode-specific progress, and latent-audio isolation.
`CaptureNavigationViewModelTests` locks badge projection, unavailable-count
preservation, latest-refresh ownership, teardown invalidation, and injected
feedback. `MainTabBar` keys refreshes by account, account-work readiness, and
its foreground/dismissal trigger. Pending authentication admits no badge read;
readiness reopening restarts it, and readiness closure fences suspended results.
Account replacement or readiness closure clears both Explore badge sources;
unavailable unread counts preserve prior state only within the same ready
account. The feature-owned `MediaModeToggleTests` locks selector geometry,
symbols, accessibility, native value-change and primary-action routing,
duplicate-event suppression, hit testing, and configured-order healing. The
dependencies suite locks the row's injected entitlement, keyboard, paywall, and
haptic seams alongside feedback/prewarm and account lookup behavior.
Operation-state and other presentation-policy suites exercise the remaining
extracted deterministic behavior, and the existing
`CaptureWorkspaceViewModelRefinementTests` selector remains stable across the
responsibility-specific test files. `CaptureWorkspaceRefinementDescriptionTests`
covers draft inclusion, both media insertion orders, plus/update deduplication,
tray-edit/removal precedence, historical text, empty/rejected input, and actual
replacement-session entry. Submission's `CaptureRefinementReplayTests` extends
that same selector with three-item queue projection and HTTP request-body
checks. See the
[verification matrix](../../../../../../docs/development-guides/08-testing-strategy.md#reanalysis-description-verification)
for runtime acceptance and local limitations.

Cross-area declarations do not remain in Shell merely because the root supplies
them. `Capture/Shared/Models` owns `CaptureMode`, the fixed control-row layout
used by Shell, Scan, Record, and Describe, and the pure haptic vocabulary also
consumed by Scan's video-start transition. `Capture/Shared/Utilities` owns the
composing-center environment contract used by Shell and Record, while
`Core/Media` owns the immutable `SendableCGImage` concurrency wrapper used by
Capture and Insights. The architecture suite also prevents Shell Models from
importing SwiftUI or UIKit.

`MediaModeToggle` remains fixed above that pager and uses one native
`UISegmentedControl`. Its bounded 200 by 56 pt frame uses compact tab-bar-like
proportions, displays 24 pt symbols, and leaves at least 24 pt side margins on
supported phone widths. Its equal segments display `viewfinder`, `waveform`, and
`text.bubble`; the action titles and symbol accessibility labels retain the
accessible names **Scan**, **Record**, and **Describe**. The selected thumb uses
a per-instance adaptive near-white tint, reaching full white under Increased
Contrast. Its symbol is black, while inactive symbols use white in dark
appearance and black in light appearance. On iOS 26, the full selector track
uses a regular interactive Liquid Glass capsule; earlier systems use an
`ultraThinMaterial` capsule fallback. UIKit continues to own the selected thumb,
segment interaction, and selected-state semantics. Normal and selected images
are attached before each action is installed, and `setImage(_:forSegmentAt:)`
refreshes the installed normal images from the actual selected index so UIKit
cannot show a white active icon. The coordinator snapshots the mode identifiers,
selected index, and appearance so unrelated SwiftUI updates do not reinstall
those images while UIKit is tracking an interaction. Do not mutate the immutable
action snapshots returned by the control on iOS 18. The existing SwiftUI binding
keeps taps, horizontal paging, configured order, and camera-session ownership
synchronized. The coordinator observes both documented native value-change and
primary-action events so direct, assistive, and automated activation converge on
one binding path. Its binding guard keeps the action callback and feedback at
one delivery when UIKit emits both events for a normal segment selection.
Successful selector changes and settled pager swipes each emit one selection
pulse through `HapticManager`, preserving the user's Haptics setting and
Expedition mode suppression without vibrating during programmatic page sync. Do
not replace the control with custom capsules or restore app-wide
`UISegmentedControl.appearance()` changes. This is the complete mode-selection
surface, not a trigger for a separate filter or pop-up menu.

`MainTabBar` is Capture-workspace navigation chrome rather than a Core UI route
owner. Its Capture-only `FloatingNavigationMenu` layout is co-located in
`Components/Navigation`; its visible labels are Explore, Library, and Profile.
Library uses `book.fill` and the accessibility label “Library”, retaining the
existing Scans route, unread badge and bindings. Its current UI-test identifier
remains `MainTabBar_Naturebook` for compatibility. The injected navigation view
model refreshes Explore badge sources on mount, foreground return, and Explore
dismissal. A UUID generation fence rejects an older overlapping result or a
completion after disappearance. An unavailable notification count preserves the
last known notification badge, while the existing feed-fetch failure behavior
clears the external-post badge. The view contains no network client, badge
coordinator, or haptic singleton lookup.

Describe keeps its vertical scrolling behind a UIKit `UIScrollView` hosting
boundary. Its prompt/dictation lifecycle observer and questions sheet are owned
by `CaptureWorkspaceView`, outside the horizontal pager. Capture chrome retains
`CaptureControlBarLayout` baseline dimensions and consumes the width-dependent
staging tray's measured height through `CaptureChromeLayout`. The control inset
is the greater of 124 pt or tray height plus 28 pt (12 pt panel floor and 16 pt
clearance). Camera/Audio preserve their 250 pt full-screen baseline and add the
same expansion delta; Describe adds that delta to its 204 pt reservation. Only
the tray reports height; capture controls and UIKit-hosted Describe content do
not feed back into that measurement. The primary and secondary controls retain
their common vertical centerline. At the top, the hosted page uses an 82 pt
selector band without adding another safe-area inset; UIKit automatic
content-inset adjustment is disabled. Together these boundaries prevent the
nested scroll, sheet, and preference feedback that previously formed a startup
AttributeGraph cycle when Description was the configured first mode.

Automatic single-capture submission owns its chrome transition explicitly.
Camera, video, and crop-confirmed commits set
`isAutomaticStagedSubmissionPending` in the same MainActor mutation that adds
the eligible staged media. While that ownership is active,
`shouldPresentActiveScanToolbar` keeps the ordinary `MainTabBar` mounted and
prevents the manual **Identify** tray from flashing before the asynchronous
admission task begins. Durable acceptance clears the staged buffer; a failed
admission attempt releases automatic ownership while retaining the media, so the
Active Scan toolbar intentionally returns as the user's retry path.

Image imports also cross admission before expensive or user-visible import work.
`PhotoLibraryButton` and the staged toolbar's add-photo action await
`requestPhotoPickerEntryAdmission` before presenting the system picker; entry
previews a one-photo addition and includes pending shared text. The selected
count is admitted through a registered draft operation before file loading. A
pending external Photos/Files receipt uses `requestImageImportEntryAdmission`
before metadata extraction, image preparation, or optional review. Known
quota/entitlement denial therefore opens the paywall with no staged image or
crop sheet; the durable external-import receipt remains available for retry.
This preview is read-only, so whole-observation submission still performs the
normal admission recheck to catch a concurrent account/quota change. Once an
import is allowed, `shouldSuppressCaptureChromeForCrop` owns the visual handoff
from the staged commit through the optional review presentation's dismissal.
While that fence is active the capture row and bottom navigation are inert. They
stay drawn beneath the opaque review layer so its crossfade reveals them, and
the observation toolbar stays visible above it. `CropSheetModifier` is the only
review presentation owner; the workspace adds no separate transition canvas. Its
fade-out completion releases the presentation ID, and the orchestration modifier
then resumes deferred routes and the camera.

## Fresh-launch presentation

The Capture workspace remains the application root. When the default-off
`AppSettings.opensExploreOnLaunch` preference is enabled and onboarding is
complete, `MerianApp` creates `CaptureWorkspaceView` with `.explore` as its
initial root sheet. The preference is sampled once per process; scene activation
and foreground returns do not reevaluate it.

An initially presented Explore sheet must not start the camera underneath it.
After dismissal, the workspace restores the user's configured Scan, Record, or
Describe mode and starts only the hardware that mode requires.

Generic launch Explore is the lowest-priority route. Photos/Files image imports
dismiss it before staging and crop. Explore-post, community-request, scan, and
Scans-library routes replace it with their requested destination. External
routes arm the one-shot foreground-timeout suppression so the timeout reset
cannot erase the user intent that launched or reactivated the app.

All routed root destinations share `CameraSheetRouter`'s single item-based
sheet. Feature-local editors still use the presentation style appropriate to
their workflow: staged description and questions are sheets; staged video and
crop are covers; the feedback survey is a sheet. Each contributes to one
`isFeaturePresentationOccupied` fence. A global route claimed during any of
those workflows records `deferred(.presentationOccupied)` and resumes only from
the feature presentation's exact `onDismiss`. Routed-sheet interactive teardown
is fenced separately by `dismissingPresentation`. Do not substitute an elapsed
sleep for either callback.

The workspace is also the base visual-feedback host. It binds typed
`ToastPayload` state to `merianSystemFeedback`; passive toasts do not block the
viewfinder, and the modifier serializes ordinary feedback with the shared
milestone stack. Nested Explore, Insight, Scans, or Settings hosts temporarily
take exclusive milestone rendering ownership and restore this workspace host on
dismissal without restarting the item lifetime or effects.

## Active capture goal

`CaptureWorkspaceView` owns the compact active-outing target indicator because
it is fixed capture chrome alongside or beneath `MediaModeToggle`, not part of
the camera preview. It reads app-injected `ActiveCaptureGoalStore` state and
appears only when Field trips are enabled, the on-by-default
`AppSettings.showsCaptureGoalProgress` preference is enabled, visual Scan is
selected, a real unfinished target or validated introduction exists, the staging
tray is empty, refinement is inactive, and video is not recording. Turning the
setting off hides the entire capsule without deleting cached context or changing
outing progress. Loading with no cache renders nothing and never blocks camera
startup or capture.

Capture consumes only the generic `CaptureGoalContextSnapshot` read model, whose
active `CaptureGoal` values and optional `CaptureGoalIntroduction` remain
distinct. The first provider, `FieldTripCaptureGoalProvider`, owns conversion
from Field trip API DTOs, including exact artwork selection and the typed
`CaptureGoalDestination`. Adding another source must happen through that
provider/destination boundary; the camera must not import the source's network
models or reproduce its eligibility and ranking rules.

The accepted long-term boundary, second-source integration path, cache-version
rules, and alternatives are documented in
`docs/rfcs/active-capture-goal-context.md`.

With active targets, the indicator starts as a 50 by 50 pt artwork circle on the
same vertical centerline as `MediaModeToggle`, to its right while the selector
remains centered on screen. It matches the secondary capture-control diameter,
uses 42 pt artwork, and remains above the 44 pt minimum touch target. It keeps
the established 32 pt trailing workspace margin when space permits and
compresses that margin only enough to preserve an 8 pt gap on narrow phones. It
shows exact bundled goal artwork when mapped, otherwise a neutral binoculars
symbol. Tapping the artwork moves and expands the same glass surface to the full
goal row beneath the selector; its leading control returns to 56 pt with 36 pt
artwork. The centered `Goal: {target}` label and outing title then sit between
equal 56 pt artwork and up-chevron slots. Tapping the expanded artwork or
trailing chevron collapses the surface back onto the selector row, while tapping
the centered text region opens the outing.

Expansion is local to the current visual-Scan visit. It survives goal changes,
root sheets, foreground transitions, and temporary staging, refinement, or
recording suppression. Leaving visual Scan, switching or signing out of an
account, or disabling **Field trip goals** resets the next presentation to the
artwork-only circle. A horizontally dominant swipe on either size moves through
every unfinished target across active standard outings and wraps in both
directions. Opening uses the shared light sheet haptic; expansion, collapse, and
selection use selection feedback. All respect the global haptics and Expedition
mode settings. Reduced Motion makes the size change immediate. In compact form,
VoiceOver still announces the goal, outing, progress, expansion action, and
adjustable previous/next actions; in expanded form, the artwork and trailing
chevron expose Collapse while the centered region exposes Open and the
adjustable actions.

New and migrated accounts normally receive active Backyard Safari Level 1 goals
from the server. After a complete successful empty context, such as after Reset,
the provider looks up the accessible unstarted `backyard_safari` template by
slug. It then supplies the non-selectable **Start an outing** / **Backyard
Safari · 2 goals** introduction through the same collapsed artwork and expanded
title-and-chevron treatment. Its artwork cross-fades between Bird and Dog every
three seconds in either size and stays static under Reduce Motion. The rotation
keeps only its currently visible asset mounted between transitions, resets when
refreshed artwork changes, and uses the neutral binoculars fallback if a named
bundled asset cannot be resolved; the live camera's glass redraws therefore
never depend on a transparent sibling remaining renderable. A started,
completed, locked, missing, or empty template produces no introduction. The
introduction has no goal swipe or adjustable action. Its expanded content opens
outing detail without starting it, while its artwork toggles size.

The capsule is untinted interactive native Liquid Glass on iOS 26 and later.
Earlier supported versions use a neutral material fallback, and semantic
foreground styles preserve adaptive contrast without reintroducing a branded
fill.

`ActiveCaptureGoalStore` preserves the last successful generic payload,
introduction, and selected goal in a versioned cache per Supabase account.
Capture force-refreshes after relevant progress or routing invalidation events.
First appearance, account restoration/change, foreground return, and visual-mode
return all use the five-minute freshness path. Overlapping startup lifecycle
callbacks share the in-flight provider fetch instead of scheduling a duplicate
follow-up. Failures keep cached state without placing an error over the
viewfinder.

For a camera-only still submission, the selected standard-outing destination is
converted to an optional `FieldTripPreferredGoal` containing only the owned
`userFieldTripId` and checklist `itemId`. Selection is captured before the
staging tray hides the capsule and is carried through foreground or queued
completion. Gallery imports, Describe, Record, refinement, video, mixed media,
hidden goal UI, and missing selections submit no preference. The preference is
only a validated tie-breaker inside that outing; the server still determines
eligibility, may reject stale or unauthorized hints, and independently chooses
one goal for every other active outing or joined Event.

Tapping the pill calls `CaptureWorkspaceViewModel.openCaptureGoal`, then
`CameraSheetRouter` passes one typed destination to `ExploreView`. Explore owns
converting the Field trip destination into its optional focused checklist-item
route, selecting Field trips, opening the outing, expanding and highlighting the
matching Tips card, or highlighting the Goals tile when guide content is absent.
Introduction destinations use the existing authenticated `template_detail` slug
lookup and open the unstarted outing without focus. The complete data, privacy,
interaction, and deployment contract lives in
`docs/features-and-hardware/25-field-trips.md`.

The shared milestone banner reuses the same routing boundary. A Field trip
progress tap requests `AppRoute.captureGoal`; `AppRouteCoordinator` serializes
the request with any active root presentation, and `CaptureWorkspaceViewModel`
clears conflicting Explore destinations before opening the Explore sheet.
`.fieldTrip(templateId:checklistItemId:)` selects Outings and focuses the
credited goal, while `.fieldTripChallenge(challengeId:)` selects Events and
opens Seasonal Challenge detail. The refresh events emitted after progress
remain data invalidations only and must not create another Capture or Explore
toast.

The indicator emits privacy-safe `shown`, `opened`, `next`, `previous`,
`zero_state_shown`, and `zero_state_opened` telemetry through `AppTelemetry`.
Events include only the coarse source kind; goal IDs, prompts, outing
IDs/titles, progress, and account identity are excluded.

## External image imports

Naturebook's Merian iOS target declares `public.image` as an alternate document
type so a single photo shared from iOS Photos can open the main app. `MerianApp`
copies the incoming file into `ExternalImageImportStore` before submitting the
typed `processExternalImageImports` route to the capture workspace. The durable,
backup-excluded inbox allows the import and terminal intake feedback to survive
a cold launch or unfinished onboarding without retaining access to the
Photos-owned URL. Security scope begins before type validation, provider reads
are coordinated, and recovery reconciles interrupted copies and acknowledgement
tombstones.

`CaptureWorkspaceViewModel` consumes pending imports through the same
file-backed preparation path used by `PhotosPicker`. External imports preserve
embedded capture date and location when present, enforce the normal quota and
staging-capacity rules, require the gallery crop flow, and use the standard
online or offline scan submission pipeline. The same immutable historical
snapshot drives the immediate queue and foreground inference; gallery imports
never fall back to the device's current location or invent a missing embedded
capture date. Unsupported or unreadable images are removed from the inbox and
surface the standard capture feedback toast.

Quota-blocked receipts remain pending while the existing paywall is presented.
When Pro entitlement changes, the workspace dismisses that paywall, waits for
the matching root-sheet `onDismiss`, and only then retries admission. A direct
retry while the paywall is mounted or dismissing remains blocked, so crop can
never appear behind the paywall. A full capture tray keeps the receipt and shows
"Finish your current capture to import the shared photo." The workspace also
retries after staged media clears or the scene becomes active. Receipt
acknowledgement happens only after one staged image is committed or a decode
failure becomes terminal.

V1 intentionally supports one photo per Photos share action. It does not add a
Share Extension or promise availability for multi-photo selections.

The canonical routing, privacy, telemetry, and device-QA contract is
`docs/features-and-hardware/26-photos-share-import.md`.

Root Describe and the tray share `descriptionDraft`. Text updates do not reveal
the tray until staged; once visible, edits update its single note. Discard
confirmation and all capture/import/crop completions are fenced by
`CaptureDraftSession`. Auto-submit is opt-in through `autoSubmitScans` and
eligibility is minted before asynchronous capture work, never inferred from
later draft size. Auto-submit off/on cycles cannot rearm a capture. Recording
failures release readiness without clearing existing content. The current
[staged-review contract](../../../../../../docs/features-and-hardware/29-staged-capture-review.md)
defines settings, provider dependencies, acceptance, and validation.

## Finished audio handoff

Checkmark and maximum-duration completion both publish the original WAV directly
to `stageFinishedAudio`. Shell verifies recording identity, live draft
generation, and capacity, takes ownership once, acknowledges the recorder, then
resolves the operation. Only the draft decides Auto-submit eligibility.
Successful staging never opens the intermediate recorder review; it returns
Record to idle and makes the audio node available. Current-draft capacity
failure retains recovery playback/discard and manual retry. Stale completion
cleanup never clears a newer operation or deletes an already-staged original.

## Protected reanalysis editor

The
[shared-workspace redesign](../../../../../../docs/rfcs/identification-history-version-actions-and-redesign-2026-10-11.md#november-14--preserve-the-existing-media-toolbar-composition)
preserves the existing toolbar's remove/add/replace media behavior without
locking the final input to the source media type. Its preparatory
`loadForWorkspace` helper loads the entire verified photo/notes timeline or
leaves the editor unchanged on failure. If a legacy source exposes no immutable
original photos, the route returns to the saved identification with an
explanation instead of silently opening an empty toolbar. This does not recover
missing originals or borrow mutable parent media. `updateWorkspacePhotoCapture`
validates photo lineage before accepting edits and cannot replace a frozen
submission; empty media and unfinished notes remain editable. The protected
photo route now uses these helpers in the shared workspace. Audio, video and
mixed submission adapters remain incomplete; photo-route coverage does not
qualify those paths.

The prepared `historicalReanalysis` route carries an explicit observation,
historical analysis and expected owner. `CaptureReanalysisAccess` validates the
owner and frozen source at entry, then
`CaptureWorkspaceViewModel+HistoryWorkspace` loads the shared Capture workspace
without mounting the separate photo form. Its owned load task and draft
generation prevent stale completion from replacing another draft. An occupied
draft is retained rather than overwritten. The old sheet remains compatibility
code, not the ordinary protected photo route.
`CaptureWorkspaceDependencies.reanalysis` defaults to nil: ordinary entry
remains disabled until the complete activation contract is qualified. The
prepared access factory requires a current-owner/session check and account
generation from its assembler, plus the queue-owned shared preparation
coordinator; idle sheets hold no Auth work lease. Producer and local recovery
reserve the same child before metadata access, so recovery cannot invalidate a
writer that has not reached its file lock.

`CaptureReanalysisEditor` owns explicit original-photo selection, private
preview loading, a complete verified staged cohort, photo additions and note
edits/removal. It uses the existing immutable source, selection, loader and
session owners. Its five-photo budget is independent of ordinary Capture's two
physical slots. The shared workspace loads all supported original photos and
notes in source order, or leaves the editor unchanged on failure. In the
retained compatibility chooser, selection starts empty, retains exact mixed
source order and never takes the first N originals. Photos can be previewed
before selection; unsupported originals require choosing another photo or adding
new evidence. V1/V3 analyses inherit no mutable observation media or notes.
Added photos use file-backed import and bounded existing image preparation,
without borrowing parent location or gallery metadata into the reanalysis
request.

Shared workspace staging does not request ordinary new-scan funding. The History
producer retains funding/admission ownership. A frozen request locks media and
notes while leaving exact retry and explicit discard available. Successful
submission or discard returns to the source identification; account change
clears only ephemeral staging and leaves saved work with its durable owner.

The photo editor submits only through `CaptureReanalysisSession.stage`; it never
calls ordinary admission, local funding, replacement or
`InferenceEngine.analyze`. The single **Reanalyze** action freezes the exact
plan and explicitly requests submission before private files are written. A
failed or ambiguous save retains that identity and action, and disables edits
until explicit discard succeeds. After durable preparation and fresh
owner/generation checks, the editor invokes the required injected submission
callback with the persisted child ID. The assembler connects it to the queue's
`.submitted(childID)` admission opportunity; ordinary access remains gated. An
exact already-bound replay stays owned by execution and does not reenter
advisory admission. Saved presentation confirms local submission only, without
claiming provider completion or changing the selected identification. Processing
waits for current consent and an eligible connection; old saved-only drafts
remain inert.

Explicit discard retires only the session's unattempted child and requests
receipt-bound local cleanup after commit. Account-generation changes and root
presentation teardown instead invalidate the editor and clear private previews,
selection and source references. The sheet also clears its picker, preview and
discard-dialog state; a late preview cannot assign an image after closure. These
transitions do not claim cancellation of durable work. Suspended operations
check the editor and account fences before exposing results. Interactive sheet
dismissal is disabled so normal user cancellation uses the explicit discard
boundary.

`CaptureReanalysisEditorTests` covers explicit subsets above ordinary capacity,
source/order preservation, durable submission before its wake, unchanged
selection, same-identity retry after failed file writes, withheld stale-owner
completion, bound replay without advisory wake, exact discard, account
invalidation and owner-qualified route identity. The existing Core routing and
Capture architecture/refinement gates remain applicable. The protected editor's
final end-to-end UI and execution qualification remain part of the disabled
activation contract.

The inert App history composition supplies `CaptureReanalysisAccess.prepared`
with the same account client, private-photo resolver and session predicate as
History/status. Protected server-photo loading and original-photo preparation
use that verified photo owner; they cannot fall back to the shared Supabase
manager. The November 4 retained-baseline candidate separately injects the
existing native owner for AI-role reads. The chooser resolves that lookup before
Continue becomes available; a completed failure permits explicit new photos or
retry. Only the exact saved baseline A association supplies native input, even
when another result is selected. Typed local provenance survives editing and the
first durable child insert; exact child retries use copied inputs. See the
[frozen refinement contract](../../../Core/Data/AnalysisHistory/README.md#frozen-refinement-source).
An opened editor retains session values, not an account-work lease, and checks
owner, generation and session validity before use. The documents-location seam
allows isolated qualification without changing production file ownership.
Ordinary live Capture access remains nil.

The root initializer accepts the App's exact optional `reanalysisAccess` and
supplied AppDI container. Its ViewModel initializer resolves workspace
dependencies before establishing route subscriptions, so a historical route
cannot arrive before installation. Views only forward the injected values.
Explicitly injected workspace dependencies are authoritative, including their
nil access. The App installation gate is fixed false and does not construct the
bundle; ordinary Capture remains unchanged and unavailable for historical
routes.

### Legacy reanalysis admission fence

Legacy refinement routes check fresh enrollment protection before Capture
staging or the Pro paywall. A staged enrollment intent, acknowledged history,
damaged intent, missing record or unavailable context denies the route. The
independent historical route still requires its exact protected access. Insight
toolbar, chat, biological/candidate and confidence actions withhold legacy
reanalysis when protected access is absent and repeat the fence at delayed
handoffs. The content action checks again before feedback or navigation.
Ordinary unenrolled scans retain legacy behavior; protected failure never
authorizes replacement.

Already-open legacy drafts repeat enrollment checks before admission preview and
after its suspension, before enqueue. A denial preserves the draft and its
original target. Completed legacy results also check fresh protection before
copying source tags, collections or notes; the existing deletion fence remains
independent. This does not cancel or refund an already dispatched legacy child,
and legacy requests do not carry a server-verifiable parent association.

### Prepared audio access

`CaptureAudioReanalysisAccess` opens only an explicit historical target in the
current container. A short account lease validates and freezes its source,
authentication session and generation; opening retains no idle lease. The
returned session freezes input at the actual tap. Its submit closure supplies
the common account/container checks to the producer and binder and accepts a
separate presentation predicate for foreground handoff only. No hidden account,
file or network fallback is created.

This access exists only in the inert App composition. It is not installed in
ordinary workspace dependencies, routing or the photo editor. Presentation loss
after durable preparation/binding leaves that work intact. A fresh session is
not recovery of that work: the separate explicit saved-child access below
recovers its original proof. No user-selected resume UI route is installed. No
scheduler, automatic adoption or replacement is authorized. Fresh audio opening
and exact saved-child recovery use `captureForAudio`, which retains V4 source
authority without loading its WAV. New submission still requires explicit new
audio bytes; descriptions are optional and caller-supplied. Photo entry remains
closed to V4.

### Explicit saved audio resume access

`CaptureAudioReanalysisAccess.openResume` accepts an explicit saved four-ID
child scope. Unlike fresh `open`, it creates no source/plan or child/media UUID
and defers source validation to the retained resume reader. Its short opening
lease ends before returning the closure. The closure checks current presentation
before work and after awaits, while retained preparation uses only common
account/session/generation/container scope. Closing presentation can withhold
queue handoff without cancelling a committed binding. Reopening with the same
identity recovers that binding without new consent or local files.

A fresh exact snapshot read precedes handoff to the existing App-injected queue
entry. Consumed work preserves its outcome-only marker; resume grants no second
provider invocation. No latest-child choice, automatic discovery or ordinary UI
route is installed. A bounded user-selected saved-child surface remains
required.

### Inert saved audio status access

`CaptureAudioStatusAccess` is separate from submission and resume. Opening
requires explicit owner/observation/container, captures the account session and
generation, validates the enrolled parent through the status reader's shared
lock, and releases the opening lease. The returned page closure delegates
cursor/limit handling to the injected retained `ObservationAudioStatusOwner`. It
acquires no idle lease and exposes no execution action.

Only common owner/session/generation/container checks reach the retained owner.
The waiter checks its own cancellation and presentation before and after the
await; a stale presentation cannot receive a private page or cancel another
waiter's shared read. Account loss, deletion and enrollment holds fail closed.
The prepared App bundle supplies the queue's owner explicitly. Construction
starts nothing, ordinary access stays nil, and no route or child-selection UI is
installed. An advisory page never authorizes new work or redispatch.

### Explicit saved audio chooser model

`CaptureAudioSavedRequestsModel` is an inert presentation model. The App
bundle's `openSavedAudioRequests` factory requires explicit
owner/observation/container, opens the scoped status capability, and supplies
exact-child resume separately. There is no sheet, ordinary route or automatic
invocation in this checkpoint.

An explicit load holds at most one 20-link page. Refresh/next clears previous
rows, cursor, omissions and selection before awaiting. Failed pages expose no
old action or absence claim. Choosing a row requires membership in the displayed
page; loading never selects a child. The final Continue tap synchronously opens
that exact four-ID resume before scheduling a waiter. It creates no operation,
uses no phase as permission, and keeps the same selected identity after failure.

Page and resume callbacks validate presentation generation and common scope.
Closing clears private presentation state and cancels only the model's waiter,
not the retained status/preparation/execution owners or durable work. Started or
coalesced admission reports only that checking began, never successful analysis.
Refresh is explicit; there is no polling or automatic retry. Consumed requests
remain outcome-only through the existing exact resume and queue boundaries.

### Rendered saved audio chooser

`CaptureAudioSavedRequestsSheet` renders the explicit-selection model. Rows use
page-local numbering and advisory saved phases; they do not invent dates,
species names or media thumbnails. A separate View saved audio action verifies
the selected child’s exact WAV under the existing preparation/file owners before
creating an in-memory player. Missing, changed or inaccessible bytes yield an
unavailable explanation without changing the request. Playback uses the shared
serial executor and session lease; closure/background/scope loss retires it. No
temporary export, consent, provider call or execution retry is added. This
preview candidate awaits focused runtime qualification. The final action stays
disabled until a row is selected. Consumed phases display Check saved result;
unconsumed phases display Continue saved request. These labels grant no
authority: the model still opens the exact saved request through the existing
resume/queue boundary.

Refresh and paging clear selection. Omitted work has an explicit notice and is
never treated as absence. Closing or losing account/presentation scope closes
the model. While the audio preview is open, a local half-second scope check
retires stale playback; there is no network polling or provider replay.
Completion is not inferred from queue acceptance. The alternatives card is
unchanged.

The sheet is rendered only by an explicit Debug/UI-test fixture for now.
Ordinary routes and the App installation gate remain disabled. Its fixture
proves rendering and interaction, while native integration tests separately
prove persistence, exact consumed recovery and account ownership.

### Retained initial audio candidate host

`CaptureAudioReanalysisHost` is an inert parent-retained presentation owner,
constructed explicitly by `PreparedHistoryReanalysisComposition.openAudioHost`.
It does not install a workspace route or sheet. The composition retains an
injected or locally constructed `CaptureAudioReanalysisHostOwner` when audio
access exists. Copies share this reference. The owner indexes at most four hosts
by exact owner, observation, source analysis and container. Opening the same key
returns the same host without another access opening or lease. Capacity denies
new keys before opening access; it never evicts a retained candidate.

Errors, closure, task exit and apparent completion do not release entries.
Common scope loss invalidates the host and, through a weak callback, the whole
parent. Parent invalidation closes every host and permanently denies further
opens, including after waiters exit. A new composition is not evidence that
durable work is absent: startup/new-account UI admission still must use
saved-child recovery before offering a new request. This checkpoint adds no
release or replacement authority. The opened access retains its original
account/session/generation/ container predicate without an idle lease.

The final submit tap freezes canonical audio, ordered descriptions and
child/media identity synchronously before launching the host waiter. Failed or
ambiguous saves keep that session and plan. Explicit retry invokes the same
session's strict admission read: already-bound work skips preparation and
consent, and consumed work remains outcome-only through the queue. An
unavailable or completed request never resets the host into a fresh candidate.

Closing hides presentation and cancels only its waiter. The host keeps both the
candidate and task until the waiter actually exits, and refuses reopening while
that waiter is running. Late completion cannot repopulate a closed presentation.
Account-scope validation invalidates the host; it never falls back to legacy
submission. Queue admission reports checking only, not a completed result or a
selection change. Durable recovery after process restart remains owned by the
existing saved-child status/resume boundaries.

`CaptureAudioReanalysisHostTests` covers committed and uncommitted bind-save
failure followed by dismissal/reopening with the original UUID, exact input,
single durable job and no repeated authorization for an existing binding;
delayed waiter exit; changed-input rejection; and current-account loss through
prepared access. Parent tests additionally cover exact reuse across composition
copies, four-entry capacity without eviction, failed opening without admission,
and permanent common-scope/reentrant invalidation. These are domain tests.
Rendered initial input, parent lifetime wiring, and the assembled
Capture-to-History UI route remain open. The installation gate remains false and
ordinary access nil.

### Prepared caller-file audio lifecycle

The inert `CaptureAudioReanalysisHost.prepareInput` accepts an explicitly
injected `CaptureAudioInputPreparer`. Its separate retained task returns only
canonical bytes after temporary-file cleanup. Presentation and common scope are
checked around preparation; closing clears ephemeral input and cancels the task,
but reopening remains denied until actual exit. Late results cannot populate a
closed or replaced presentation. This task holds no account lease.

`submitPrepared` preserves explicit description order before and after that WAV,
then uses the existing synchronous final-tap freeze. Input preparation cannot
replace a frozen plan. Closing clears the input preview but preserves any frozen
request; explicit retry uses its original bytes and identity. No file picker,
ordinary route or fresh-entry authority is installed by these methods.

### Inert audio submission sheet

`CaptureAudioReanalysisSheet` requires an explicitly supplied, already-presented
host and input preparer. It is not installed in an ordinary route. Its file
importer accepts one audio file, with an opaque host-issued token captured by
value for completion and cancellation. Tokens belong to the original
presentation; delayed callbacks cannot prepare input, cancel a newer picker or
close a reopened host. The sheet retains its presentation snapshot in SwiftUI
state across body reconstruction. Repeated `present` on the same open, idle host
does not silently create a new presentation generation.

Before submission, optional descriptions remain editable presentation state and
are ordered before/after the canonical recording at the final tap. Choosing a
file does not create an analysis or media identity. Picker/preparation work
blocks submission. Once a plan is frozen, the sheet only offers continuation of
that original request and does not import or apply changed descriptions. Closing
uses the exact presentation scope and preserves any durable request. The sheet
creates no Task, account lease, status lookup, automatic retry or selection
change. Fresh-entry/recovery authority and runtime UI qualification remain
separate requirements.

### Prepared source-based audio access

`CaptureAudioSourceReanalysisAccess` is separate from legacy
`CaptureAudioReanalysisAccess`. Its required source-start dependency admits a
strict saved source only through the retained source coordinator; a repeated
fresh tap that finds an exact execution binding uses the existing execution
owner with unchanged consumption markers. `openSourceResume` reads only V10
source work, then applies the source service's durable admission policy. It
never treats a source reply as provider permission. Opening holds no idle lease;
both paths freeze and recheck owner/session/generation/container around awaits,
and check presentation separately before synchronous handoff.

This boundary is available through the explicit source host factory described
below. Source saved-request status uses the separate typed factory described
below. Ordinary access remains nil and alternatives-card layout is unchanged.

### Explicit source host presentation

The existing `CaptureAudioReanalysisHost` and sheet share presentation/input
mechanics through an exhaustive legacy/source access value. Distinct typed
constructors cannot fall back between routes. The immutable host route never
changes after opening. One parent owner retains at most one host per
owner/observation/source/container tuple; opening that tuple through the other
route fails closed before creating another candidate. Both routes share the same
four-host capacity and invalidation lifetime. Source close/reopen keeps the
frozen plan, cancels only its waiter, and retains it until actual exit.

`openAudioSourceHost` is an explicit prepared factory using the required source
access. The ordinary installation gate stays false. Source status-list routing
is explicit; the legacy status decoder remains unchanged.

### Explicit saved audio source presentation

`CaptureAudioSourceStatusAccess`, `CaptureAudioSourceSavedRequestsModel` and
`CaptureAudioSourceSavedRequestsSheet` expose bounded source-only discovery.
Selection retains the exact owner, observation and child. Only the final “Check
saved source” action opens source resume, synchronously before launching its
waiter. Closing or changing account/presentation fences late page and
continuation callbacks. Refresh failure clears stale selection; page omission
never establishes safe absence or permission to replace a request.

The list cannot fall back to execution recovery, reserve a source, bind
execution or dispatch while reading. Bound execution remains in the existing
saved-audio list. Both page routes share four retained slots and account drains.
The new sheet is explicitly injectable, not installed in ordinary Capture.
Existing identification and alternatives cards are unchanged.

## Inactive original-photo ownership (NCO-1)

Explicit qualification composition may supply `photoOriginalPreparation`;
`.live` leaves it nil. Its local branch retains original bytes before draft
release, stores AI/display assets separately and freezes only into
`preparedHeld`. It cannot request funding, upload or AI work. Original handles
travel only in local staging, not ordinary admission/queue payloads. Failures
retain the draft and block submission. This candidate is under native
validation; capture-tools layout and later redesign remain separate.

### Explicit saved video continuation

`CaptureVideoStatusAccess`, `CaptureVideoSavedRequestsModel` and
`CaptureVideoSavedRequestsSheet` page existing video children through the shared
four-slot status owner. No row is selected automatically. A final explicit tap
opens the exact four-ID target through `CaptureVideoResumeAccess`; account,
generation, container and presentation fences are checked before queue handoff.
Closing the sheet cancels its waiter and clears private presentation, while the
existing owners retain work through actual exit.

`ObservationVideoResumeSubmission` recovers complete saved preparation only,
stages initial reservation or an already-observed reserved upload, and hands
ready uploads to explicit consent binding. Unknown reservation/upload attempts
and unconsumed non-idle execution stay held. Consumed execution uses only the
original outcome reader. A throwing stage save cannot return dispatch authority.
The prepared composition exposes `openSavedVideoRequests` and uses the existing
queue/account owners and authenticated transport; ordinary installation remains
false. This source has independent review; native runtime qualification is
pending. Fresh current-video hosting and cleanup ownership are described below;
HQ-230 runtime/resource qualification remains open.

### Prepared fresh-video lifetime

The explicit current-video host freezes choice, optional text and one child at
the final tap. Dismissal retains that candidate; interrupted freeze retries
validate the original choice and exact temporary copy. The existing bounded
audio host owner shares four slots with video and retains failed token-bound
cleanup. AppDI arms its exact-manager lifetime on explicit opening; Auth waits
for actual host exit and cleanup before its remaining drains. No ordinary route
is installed. See the canonical `docs/development-guides/25-scan-to-history.md`
section “Prepared current-video host and cleanup lifetime” for ownership, limits
and remaining qualification.

## Saved-video original preview candidate

The saved-video screen has an independent View saved video action. Its resume
access verifies the exact saved child and complete canonical cohort under the
existing preparation/account/file owners, then returns only the original clip
from the provenance source. It never calls resume, consent, admission or
provider execution. Missing or changed siblings refuse the entire preview and
preserve the request. The transient full cohort is bounded by the existing
manifest limits; playback retains only the source clip (maximum 12 MiB).

A separate preview model owns the in-memory asset, player and audio-session
lease. Load is silent; Play validates the request and acquires the existing
session lease. Close, background, selection/refresh and account/container/job
invalidation stop playback and drop the source. A local validation loop runs
only while the preview remains open. No temporary file or export is created.
Native27803 passes focused local runtime checks (34 methods/59 cases across six
suites, zero skips), independently verified. Initial-native original viewing,
full RUX, UI accessibility and physical-device qualification remain separate
open work.
