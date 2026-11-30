## Manual photo-selection gesture fixture

`PhotoSelectionUITestPresentation` is a Debug-only harness enabled only by the
existing UI-test opt-in, test execution context and `-seedPhotoSelectionReview`.
It presents the production photo editor with synthetic pixels and exposes source
selection and framing diagnostics to UI tests. It does not install a submission
owner, enable ordinary Debug selection, or qualify live Identify/Reanalyze. The
seed is forbidden in Release binaries. Real device review uses the existing
HistoryTesting normal-OAuth configuration; see the
[device review guide](../../../../docs/development-guides/24-identification-history-device-review.md).

## Initial photo result and History verification

The existing `-seedInitialMediaHistory` Debug fixture now accepts a staged photo
with and without optional text. Completion295 native01 passed all six initial
photo/audio/video optional-text UI methods: ordinary submission, queue
extraction, completion, the actual result sheet, explicit History enrollment and
retained-store reopening after clean process relaunch. Engine independently
verified the XCResult and all 4,253 unchanged inputs. The overall run remains
red: eleven methods passed, one older recovery fixture violated the unchanged
enrollment-owner architecture guard (HQ-321), and two video QoS warnings remain.
Its scoped correction uses the existing retained enrollment owner, stable
synthetic generation and current validator, without weakening the architecture
rule. Native02 passed all six owning architecture checks and both native-photo
recovery UI tests: eight passed, zero failed/skipped/warnings, 4,253 unchanged
inputs. Engine independently verified the source fix and result; HQ-321 is
closed. The positive native recovery test verifies explicit Add History and an
exact result-route request, not actual Insight rendering. Native01 separately
provides the six ordinary-media actual result/History/relaunch passes. Its
failed aggregate and video warnings remain retained; source-specific evidence is
not flattened into a single wholly passing run.

Photo input is a pair of distinct bounded synthetic inference/display JPEGs, not
camera or codec qualification. Inference-file bytes are checked before
completion; reopening checks retained display bytes and the immutable witness/
proof, not a fresh inference-file read. The shared synthetic result still uses
the existing “Synthetic Audio” label, not photo-specific provider evidence. No
live account, funding, upload, provider, native reserved dispatch, abrupt crash,
resource, phone or cumulative acceptance is inferred. Backend CI524 and the
separate unpublished beta release candidate stay frozen.

The earlier Auth architecture allowance was explicitly approved and applied:
completion293 passed all fourteen architecture methods with independent
verification. HQ-319 is closed for that exact SHA-pinned Debug-only allowance;
the caps are unchanged and earlier failed evidence is retained.

## Initial audio/video completion UI candidate

The Debug-only `-seedInitialMediaHistory` fixture exercises ordinary initial
audio and video, each with and without optional text, through the existing
submission, terminal completion and explicit History enrollment owners. It
retains one private disposable store across clean process relaunch.
Queue-adopted media and exact submitted text/order are frozen before completion;
video original clip, prepared playback, inference frames and extracted audio
remain distinct.

The real terminal owner must preserve its original account/generation proof,
publish exactly once and release its account lease before the fixture is ready.
The actual Insight sheet opens from the captured queue context after its queue
row retires. Explicit enrollment uses a synthetic V3 imported baseline derived
from the immutable completion proof; original provider/media evidence remains
unavailable in that History baseline. Relaunch opens the persisted result and
History without resubmission or reenrollment. The four UI selectors are in
`InitialMediaHistoryUITests`. Native29205 passes all four audio/video
optional-text journeys and all fourteen lifecycle-provider tests. Engine
directly verified the XCResult and 4,253 unchanged inputs. The batch remains
red: 30 methods passed, two architecture checks failed, zero skipped, two
structured QoS warnings. Seventeen coordinator methods passed in the interrupted
prior run and remain separate reused evidence.

Earlier failures are retained: the result-title oracle (HQ-315), controlled weak
AVAsset lifetime reproduction/correction (HQ-316), synthetic funding state lost
during initial Auth cleanup (HQ-317), and a cancelled-stream test-helper hang
(HQ-318). The corrected Debug join observes actual initial handler exit before
one-time synthetic setup and rejects superseded work. All four scoped fixes are
independently verified. The interrupted run is not a green batch or evidence of
a production deadlock. The exact transport inventory correction (HQ-320) passed
its single-method native29207 check with independent verification; the Auth
aggregate budget (HQ-319) was open at that historical checkpoint. Completion293
supersedes that status: the owner approved the exact two-source, SHA-pinned
66-line Debug allowance; all14 architecture methods passed and Engine verified
the result. Physical/adjusted counts and unchanged caps remain recorded; prior
failed evidence is retained.

The synthetic account, entitlement override, running-state transition and server
response do not qualify live Auth, paid dispatch/server admission, upload,
uncertain legacy recovery, abrupt crash, resource bounds, phone installation or
cumulative acceptance. Existing reanalysis review/Undo evidence remains
separate. Shared test seams are restored; fixture-owned retained media and
evidence remain available after the run. Production installation/activation
holds are unchanged.

## Successful persisted reanalysis UI candidate

The additional Debug-only `-seedReanalysisRecoverySuccess` mode supplies an
independent durable synthetic-server ledger to the existing reanalysis restart
fixture. It is unavailable without the existing explicit fixture opt-in. The
three new selectors exhaust the real persisted 30-second checking allowance,
close, make only the synthetic original result available, relaunch, then request
one explicit exact recovery. No new provider dispatch is permitted.

Photo and video use their current completion stores. Audio uses the existing
recovery-only claim/service owner and joins its actual exit; read, upload,
authorize and analyze boundaries fail if invoked. The canonical result binds the
original saved request. Existing History session, selection and review owners
write application records; the separate server ledger validates exact request
identity, revisions and operation replay before returning receipts.

The candidate checks three preserved immutable versions, explicit selection,
rejection/review Undo, a fresh selection Undo, and terminal process relaunch.
After completion, the original fingerprint is retained as a witness; separate
checks verify actual terminal records, selection, review receipts and unchanged
submitted media. Real pending erasure receipts are required, but cleanup is
intent-only: this fixture does not delete media or qualify filesystem cleanup.
Terminal charge is the independent exhausted-budget witness, not a live sidecar
after completion. Native29101 compiled and passed three architecture checks; all
three UI cases failed on an incorrect acknowledgement-message oracle after
review revision invalidation. The source-reviewed test correction requires the
actual stale preview message, explicit Refresh and receipt-backed child
authority/Undo. Corrected native29102 passed all three media UI cases with zero
failures/skips, 4,248 unchanged inputs and independent fix/runtime verification.
Three unchanged architecture01 passes remain applicable: six distinct methods
across the runs. Both01 and02 have a structured QoS priority-inversion warning;
retain both and the original failures. Full iOS tooling01 passed with unchanged
tooling inputs. This qualifies the bounded rendered journey described here.
Synthetic Auth/results, clean restart and local persisted UI do not establish
hosted/phone, abrupt-crash, resource or cumulative functional acceptance.

## November 10 — recovery fixture large-text follow-up

DEBUG witnesses use bounded text size independently of product sheets. Existing
tests reveal controls within the unique visible named sheet/list and swipe the
stable list viewport with finite gesture/readiness bounds and retained failure
attachments. Loaded row-count/cursor witnesses read the actual History model;
virtualized accessibility row counts are not stored row counts.

History-row taps additionally require the exact enabled/hittable row's center
inside the usable list/window viewport beneath intersecting navigation bars.
Ordinary directional list swipes position oversized rows without requiring
whole-row containment. Fresh geometry is checked before one ordinary tap, then
`HistoryBack` must prove preview mode before subsequent actions. XCTest still
chooses the hit point; the mode witness alone does not prove target identity, so
existing exact selection/review/count and persistence assertions remain.

The actual `history.selected` DEBUG witness supports prompt selection Undo under
a conservative15-second pre-tap test budget, before expensive row traversal.
This is not the exact production acknowledgement-started window. The real named
action and all production deadlines remain unchanged. Review-message reveal and
its expected-label check share one readiness deadline.

Completion308 compiles and passes the three reanalysis success methods at the
largest simulator text size. Completion306's two initial-photo passes retain
source applicability; do not describe these as a same-binary five-method pass.
Original300–307 failures and their bounded diagnoses remain retained. This is
functional interaction evidence, not complete RUX-5, VoiceOver/focus/clipping,
physical-device or live acceptance. Cosmetic refinement of the UI scheduled for
replacement is deferred. No live gate, installation or automation status
changed.

## Persisted reanalysis recovery UI qualification

`-seedReanalysisRecoveryRestart` installs a standalone Debug-only fixture for
one explicit photo/audio/video branch. Its UUID-namespaced Application Support
container and media root persist across UI-test process relaunches; ordinary
seeding never owns that container. Existing history, preparation, admission and
execution stores establish one synthetic consumed/held operation. Video uses a
small valid silent MP4 and real cohort preparation, with synthetic reservation
and ready-upload replies. This does not prove provider or network execution.

Reopen validates the same saved child/request/media/selection and checking
budget without staging, claiming or consuming again. Existing media-specific
accesses and sheets own checking; the controlled synthetic reader is released
and joined on Close before settled diagnostics and relaunch. Tests check the
production 30-second allowance and persistence after exhaustion. Separate
identities and selectors qualify each medium independently. Native29001 compiled
and passed video plus three architecture methods; audio setup and photo
action-isolation failures remain retained. Audio now uses the existing canonical
preparer, and photo row actions are explicitly isolated. Corrected native29002
passed audio/photo plus three architecture methods with zero failures/skips and
4,246 unchanged inputs; Engine independently verified both fixes. The unchanged
video01 pass remains applicable. Original failures and the01 QoS warning remain
retained;02 has no structured runtime warning, which is not resource
qualification. This candidate adds no ordinary app activation, replacement,
export or new production owner.

## Positive native recovery UI candidate

The explicit Debug `-seedNativePhotoRecoveryHistory` mode extends the existing
isolated native fixture through bound-role allocation, canonical initial result
recovery, local application and History enrollment.
`NativeRecoveryUIHistoryFixture` adapts the existing synthetic document builders
and cloud enrollment fixture; all saves remain in the existing native and
enrollment owners. The UI test bundle supplies a bounded subset of the shared
canonical JSON fixtures. The app receives no fixture resources or active
behavior in Release.

The positive selector passed native28902: no enrollment on status observation,
one enrollment after explicit Add to History, and a separate exact Open-result
route request without changing selection. Its direct fingerprint hashes prepared
submission bytes; existing apply/acknowledgement postconditions preserve the
receiving row while the applied consumer cohort changes. The observe-only
restart selector retains its prepared-and-received-record comparison. Open uses
a fixture-owned route coordinator, so ordinary result-screen navigation remains
unqualified. Synthetic cloud/account state, no upload, no positive process
restart and no hosted or physical-device qualification remain explicit limits.

Native28901 compiled and passed the observe-only restart and three architecture
methods but failed the positive case's immediate enabled-button assertion.
Observed-record copy precedes action readiness; the corrected test waits for the
same enabled button and rechecks zero enrollment/no route before its single tap.
Engine independently verified the correction and one passing02 method/case, zero
failures/skips and all 4,242 frozen inputs. The four unchanged01 passes remain
applicable; this is five-method coverage across runs. Original01 remains failed
with its precise runtime cause uninstrumented. Full iOS CI tooling passed.

## Native photo recovery fixture

The Debug-only `NativeRecoveryUITestPresentation` mounts the actual
`CaptureNativeRecoverySheet` on a uniquely owned persistent fixture store,
selected only by the existing UI-test gate and
`-seedNativePhotoRecoveryRestart`. Its native owner initializes or reopens that
store, acquires a synthetic photo, prepares derivatives and saves a received
candidate through existing APIs. It never inserts a lookalike native graph or
opens the ordinary app container. Synthetic account and observation send remain
explicit limits; production qualification gates are unchanged.

The UI selector exercises explicit checking, pause, close/reopen and process
relaunch. Immutable prepared/received record bytes and the charged
visible-checking budget are compared across relaunch; a server observation
cannot add a result to History. The record hashes include declared media
digests; this UI oracle does not independently reread raw media. The unique
Application Support namespace is retained in a keepAlways attachment for
evidence and later narrowly owned cleanup. Initial seed preparation can take
longer than the user-facing check; the setup wait is not responsiveness
acceptance. The selector passed native28703 with independent verification.
Container construction releases its exclusive store fence before owner
bootstrap; fixed setup-stage diagnostics identify fixture failures without raw
error data. Failed compilation/startup evidence is retained. See
[runtime methodology](../../../../docs/development-guides/18-ios-runtime-quality-and-benchmarking.md).

## November 9 — held queue process-relaunch UI fixture

The Debug-only `QueuedObservationUITestPresentation` uses the existing
`UITestSeedCoordinator` gate and an explicit `-seedQueuedObservationRestart`
argument. It mounts the real `QueuedContentView` with a dedicated disposable
SQLite library under the launcher's unique `UITestKeychainNamespace`; the
primary test library remains in memory. The existing fresh authority reader and
pure queued-context refresh callback read that store. Auth and observation
responses are synthetic; wake scheduling is a no-op. No real backend or primary
app data is accessed.

`QueuedObservationUITests` is registered in the existing runtime-audit UI group.
It checks explicit absent/processing/complete observations for held audio/video,
then terminates and relaunches the process with the same namespace. Created vs
reopened state, changed PID, unchanged authority fingerprint and rendered
unconfirmed-result messages distinguish persistence from reseeding. This fixture
uses media references, not playback bytes, and does not qualify live Auth
leases, scheduling, primary-library upgrades or complete recovery acceptance.
The exact UI selector passed native28504 (one method/case, zero failures/skips);
Engine verified the result and actual relaunch activities. Prior compilation and
fixture failures remain recorded. The underlying fixture overlay is absent while
its queued-content cover is presented, keeping diagnostics unique.

The synthetic SQLite store and sidecars are intentionally retained as candidate
evidence. A keepAlways XCTest attachment names the exact temporary namespace.
Termination is not cleanup. Later disposal must verify that the test app and all
readers stopped, identify only that attachment-named nonsymlink directory inside
the Simulator app's temporary directory and preserve unrelated entries and the
main app store. No cleanup is performed by this fixture.

# App Root

`App` owns process entry, root composition, application-delegate bridges,
startup presentation, external URL admission, lifecycle forwarding, and
compile-time-gated UI-test setup. Product workflows remain in `Features`, while
reusable infrastructure remains in `Core`.

## Ownership

- `MerianApp.swift` is the composition root. It constructs app-scoped
  dependencies, requests and attaches the Store Recovery-owned SwiftData
  bootstrap outcome, selects the root surface, binds scene phase, owns
  account-deletion recovery presentation, and remains the sole asynchronous
  caller for fallback Supabase authentication URLs. It retains the first-success
  native startup admission with the exact container for the inactive media
  composition. The AppDI configuration call remains behind the hard-false
  installation gate; ordinary launches install no native Auth hook. The explicit
  feature admission now installs the lifetime/hook only after stable account
  admission, retains the actual owner and shared opening task, and revalidates
  readiness before returning it. Fresh bootstrap promotes the same repository
  without releasing fences. Failed shutdown retains the owner; only successful
  reconciliation clears it, while the lifetime stays terminal. Discovery retains
  its account lease before filesystem work, and native shutdown joins before
  photo preparation and the final Auth account drain. Configuration alone does
  not open a profile or enable Capture; the
  [startup contract](../../../../docs/backend-and-data/08-startup-store-recovery.md)
  owns its fence and recovery-denial requirements.
- `AppDelegate.swift` is the UIKit callback bridge for background URLSession
  completion and APNs registration results. The platform-required delegate may
  forward into the established app-scoped managers; views must not duplicate
  those callbacks.
- `Lifecycle/` owns scene-phase admission and app-wide maintenance after the
  root forwards a phase transition.
- `Presentation/` owns deterministic launch/root selection, startup-store
  environment keys and rendering, and configuration-warning composition. Store
  Recovery supplies the value-only startup state and notice. Presentation
  performs no networking or persistence. Scroll-edge appearance belongs to the
  shared Core UI modifier applied directly by scrolling surfaces.
- `Routing/` owns value-only URL classification. `MerianApp` intentionally
  evaluates Google Sign-In first, then handles Naturebook/Merian routes, file
  imports, and finally fallback Supabase authentication. That ordering is a
  behavioral contract.
- `UITesting/` owns deterministic fixture preparation behind `#if DEBUG` and the
  signature-compatible Release no-op surface. Release code must contain no seed
  arguments, deterministic `ui_test_` identifiers, or fixture mutation. It
  consumes the process-wide test detector owned by
  `Configuration/TestExecutionCoordinator.swift`; reusable Core services do not
  depend on an App-root declaration.

## UI-test reset ownership

The DEBUG fixture reset runs before `ScanRepository.configure` injects the
container or starts durable bridge/funding/favorites work. The sole startup call
is synchronous and precedes root/scene tasks. Its preflight refuses an unsaved
main context and fresh shared-media or protected native authority, including
orphan job markers with altered kinds. Refusal leaves drafts and fixture state
untouched. This helper is not runtime reset authority or a background lock;
native whole-library purge remains unavailable until its typed cleanup owner
qualifies. Ordinary fixture setup still uses the same existing container.

## Startup persistence boundary

Before dependency and Auth bootstrap, ordinary launches inspect the deletion
recovery proof through `AccountDeletionRecoveryCapabilityStore`. A prior
lookup-only barrier is cleared only on verified proof absence; a cached session
is not required at this stage. The store suppresses runtime events until
bootstrap is complete. App-hosted XCTest and UI-test processes skip that live
probe because their Keychain implementation is synthetic. Direct store tests
exercise the recovery logic with isolated defaults and injected secure storage.
See the
[account-deletion contract](../../../../docs/backend-and-data/20-sign-in-with-apple-account-deletion.md#client-crash-recovery).

`Core/Data/StoreRecovery/Services/ModelContainerFactory.swift` owns SwiftData
construction, source-isolated migration-plan routing, and duplicate-checksum
fallback. Its empty current-schema safe-mode container is plan-free, so a bad
historical stage cannot defeat the final recovery boundary; the full plan is
validated independently in `MigrationPlanTests`. `ModelContainerBootstrapper`
owns launch diagnostics and the quarantine, rescue, safe-mode, and blocked-state
ladder. `MerianApp` invokes one bootstrap entry point and retains only
composition after the result. Every Release production owner in `App` and Store
Recovery stays within the 600-line review guard. The UI-test coordinator is
excluded from the production ceiling because its fixture implementation is
compiled only in Debug and the same source owns the Release no-op contract. The
app-wide `IOSHygieneClosureArchitectureTests` inventory records that coordinator
as the only oversized App owner and rejects any additional App source above the
shared ceiling.

## Tests and safeguards

Mirrored tests live under `MerianTests/App/`. `AppRootArchitectureTests` freezes
the focused source inventory, production line ceiling, Store Recovery
delegation, DEBUG/Release seed separation, and root scene/Auth-task ownership.
Presentation and routing tests own their deterministic policy behavior.
Configuration tests freeze the shared test-execution signals and declaration
owner. The portable iOS workflow contract extracts every seed marker from the
Swift files in `UITesting/`, including focused extensions, and requires the
Release archive denylist to match exactly. A literal outside DEBUG remains
forbidden in the archived binary.

`UITestSeedCoordinator+OpenAIPermission.swift` owns the Debug/UI-test-only
synthetic permission ledger and matching saved-job funding used by the
permission recovery smoke. `AppDIContainer` selects this fixture only under the
dedicated UI-test argument. It does not replace a production SDK identity or
perform provider requests; test-mode synchronization and Realtime stay disabled.

The required-consent UI fixture seeds at initialization and again when the
consent manager adopts a nonnil account. Initial unowned receipts stop applying
after account adoption, while test mode deliberately disables the cloud sync
that would bind them. The App root observes the consent owner directly; Core
does not call fixture code. Seeding still requires Debug, `UITesting=true`, and
the existing consent seed argument, and its failure diagnostic contains only the
error type. Debug UI-test consent storage is process-local; normal launches
retain durable consent and every production readiness check.

See the canonical
[app lifecycle contract](../../../../docs/development-guides/02-app-lifecycle.md),
[startup recovery contract](../../../../docs/backend-and-data/08-startup-store-recovery.md),
and
[event routing contract](../../../../docs/system-architecture/10-event-and-presentation-routing.md).

Sign-out confirmation feedback is owned by `MerianApp`, outside the root
presentation switch. Profile, Settings, and explicit purchase-continuity
recovery invoke the `showSignOutConfirmation` environment callback only after
success; the shared top toast remains mounted when consent onboarding replaces
the workspace. The callback does not alter Auth or consent state.

`Presentation/WhatsNewLaunchStore.swift` owns the device-local highlight-set
acknowledgement. After required consent, the root mounts Workspace with the
announcement as its initial `CameraSheetRouter` destination. The App-owned
`acknowledgeWhatsNew` callback persists only after dismissal and rechecks
consent and recovery state. Workspace stays mounted; Settings reuses the content
view. See the
[What’s New contract](../../../../docs/development-guides/12-in-app-changelog.md#whats-new-sheet).

`Lifecycle/AppUpdateCoordinator` owns the account/build-scoped compatibility
pause and prompt dismissal state. Dismissal persists per account and installed
release/build across launches; explicit retries can reopen the prompt without
clearing the pause. The update action routes sandbox-receipt installations to
TestFlight, with Apple's TestFlight help page as a fallback if it cannot open;
other installations use the App Store listing. The root uses
`Presentation/AppRootAlertHost` and one `AppRootAlertPolicy` to defer the update
prompt behind account-deletion recovery, Apple-revocation cleanup, and
onboarding. The App Store action does not clear the pause. Debug builds on
physical devices and all simulator builds suppress the update prompt because
these installations have no App Store update path; compatibility pauses still
apply. Release device builds retain the prompt. See the
[update-required UX contract](../../../../docs/system-architecture/10-event-and-presentation-routing.md#update-required-presentation).

## Guided device review

The shared `Merian Device - …` Xcode schemes reuse existing Debug/UI fixtures
for manual iPhone review. They set `UITesting=true`, a scenario keychain
namespace and the same launch arguments as the automated scenarios. They install
no live history bundle and use an in-memory SwiftData library. The
[device checklist](../../../../docs/development-guides/24-identification-history-device-review.md)
records exact supported inputs and the separate live/restart/migration limits.

## Prepared history composition

`Composition/PreparedHistoryReanalysisComposition.swift` assembles the existing
History, read-only reanalysis status, and protected Capture accesses. It
performs no work at construction and ordinary live dependencies do not install
it. The AppDI factory uses its supplied Supabase manager, route coordinator and
queue's shared preparation owner. Exact submitted-child and erasure callbacks
return to that same queue; no second runtime, route store or enrollment
scheduler exists.

All three accesses share the injected cloud client, account/session generation
and private-photo resolver. Photo preview, editor loading and original-photo
preparation use that resolver and the same verified downloader. An invalidated
session cannot regain access after A → B → A. The bundle does not enroll scans,
change selection, request consent or enable rollout. Explicit enrollment and
release qualification remain separate. `HistoryReanalysisCompositionTests`
exercises the actual prepared photo/editor/persistence/status handoff with
synthetic tickets, bytes and isolated files.

The history/reanalysis composition also exposes a protected saved-result entry
using the same cloud/account/session dependencies and QueueManager's retained
enrollment owner. Its current-container predicate follows the queue's bound
ModelContext. Constructing the bundle starts no work. Explicit History or
reanalysis taps freeze the displayed baseline and may import an eligible saved
identification as the first entry through the guarded enrollment owner. Status
reads do not enroll.

The App root now retains one optional bundle from `appInstallation`. The
immutable `isAppInstallationQualified` constant is false in default Debug.
Release and `HistoryTesting` enable this same complete bundle only after
compiled/bundled primary-identity and beta-host validation, using normal OAuth;
`HistoryQualification` retains its separate scoped Auth controls. No user
preference, remote flag or consent state can enable this source-controlled
boundary. When qualified, the same retained bundle supplies Capture
synchronously before its State ViewModel is created and supplies a feature-owned
grouped Insight environment value across the complete workspace, including
navigation and modal hosts. It never installs individual global optional
services. Explicit injected feature dependencies take precedence.

### Prepared audio Capture assembly

`PreparedHistoryReanalysisComposition+Audio` supplies an optional audio access
inside the inert bundle. It uses the same cloud account and queue preparation
owner. The adapter explicitly receives the network client, builds closed audio
execution dependencies from the opened file store, and starts only the exact
saved key/proof through `requestAudioExecution`. Cleanup uses the queue's
existing erasure owner and completion publishes through the injected App event
publisher. Account/session/generation and container validity govern retained
work; no presentation predicate reaches the queue. Construction performs no I/O.
The fixed-false App installer remains unchanged.

The same optional access now exposes explicit saved-child `openResume`. It
accepts owner/observation/source/child IDs, freezes the current account session,
generation and container through a short opening lease, then releases it. No
source lookup or new Capture plan occurs at opening. Explicit resume delegates
to the retained exact-proof reader and preparation/binding service. A fresh
matching snapshot and both common and presentation checks precede the injected
queue handoff. Presentation never enters retained execution. Construction and
opening start no queue; ordinary installation and automatic adoption remain off.

### Saved audio chooser UI qualification

`UITestSeedCoordinator+SavedAudio` supplies a Debug-only, UI-test-only chooser
model under the explicit `-seedSavedAudioChooser` argument. A DEBUG-gated root
modifier presents the real model and sheet with in-memory domain rows and an
unavailable-only resume closure. It acquires no lease and touches no
persistence, queue, media, consent or provider. `MerianApp` contains no raw
launch argument; Release compiles out both modifier and fixture. The existing
release-binary seed denylist includes the argument. Ordinary prepared-history
installation remains disabled. This fixture is rendering evidence, not durable
audio or backend qualification.

### Prepared audio sheet fixture

`-seedAudioReanalysisSheet` installs the Debug-only
`AudioReanalysisSheetUIFixture` through the synchronous seed coordinator. It
reuses the immutable V2 enrollment fixture and saves it before opening
`CaptureAudioReanalysisAccess` in a fresh context. The actual host and input
preparer convert a local WAV; the actual submission path persists and binds the
request. Synthetic account and unavailable-only start boundaries perform no
provider dispatch, upload or receipt fabrication. The retained fixture checks an
exact persisted snapshot and one queued row across explicit continuation.

`AudioReanalysisSheetUITests` exercises the production sheet before and after
submission, dismisses and reopens the same host, and verifies its saved UUID is
unchanged. The seed is release-denylisted and its test belongs to the runtime
manifest. The Models integration architecture guard permits explicit bundle
construction only in this named fixture, verifies its single enclosing Debug
conditional and opt-in launch flag, and checks that the App presentation
modifier is Debug-only. Every ordinary caller remains excluded. This does not
install ordinary Capture access or qualify the native file importer, device
permissions, process restart or hosted execution.

The same audio fixture also opens the real
`PreparedHistoryReanalysisComposition.openSavedAudioRequests` factory. An
explicit Debug control marks its actual bound request consumed through the
production claim/consume transaction, then removes only its owned WAV to model
an interrupted attempt. This simulates execution evidence without invoking any
provider. Reopening creates a new presentation model over that same durable
child. The fixture compares exact snapshots, requires one queued row, counts
start/authorization/exact-outcome-check calls separately, and can invalidate its
synthetic account. Consumed recovery uses the dedicated `recover` capability,
validates the same snapshot, and returns synthetic absence without a broad
execution start or renewed consent. No production recovery or admission behavior
is changed by these controls.

`PreparedHistoryReanalysisComposition.audioSourceStart` assembles the source
reservation/consent/binding service and existing audio execution/erasure owners
through the queue coordinator. It shares the same account/session/generation
predicate as the prepared audio execution factory. The closure is not installed
in Capture yet; ordinary access and the App installation gate remain disabled.

`audioSourceConfiguration` now assembles a distinct
`CaptureAudioSourceReanalysisAccess.Configuration` with required source and
existing execution handoffs. It does not replace the legacy audio configuration
or install an ordinary route. The explicit source host factory is described
below.

The prepared bundle now exposes `openAudioSourceHost` using separate typed
source access and the shared bounded audio host owner. Legacy and source
configurations remain independently optional at assembly; a source-only bundle
cannot open a legacy host. When both are present, a target already retained by
one route cannot create a second host through the other route. The existing
sheet consumes either explicitly constructed host without duplicating picker,
freeze or dismissal rules. No ordinary route is installed; source saved-request
status is available through the explicit factory below.

`prepared(in:)` intentionally assembles both inert audio entry points to retain
legacy execution recovery and Debug-fixture compatibility. It is not a
source-only installation. Both use one target-occupancy owner; the global
installation boundary still returns nil.

### Explicit saved audio source composition

`audioSourceStatus` and `openSavedAudioSources` assemble a separately typed
source list over the same retained status owner used by legacy execution pages.
Opening or refreshing only reads evidence. The final selected-source tap uses
`openSourceResume`; execution records remain in `openSavedAudioRequests`. No
source page grants admission or dispatch authority. Both factories remain inert
until explicitly injected; ordinary installation stays nil.

Launch/foreground account-deletion recovery forwards Auth's exact recovery scope
into the repository purge validator against the original model container.
`AppDIContainer` captures that container before the first suspension and permits
terminal prepared-media acknowledgement only after full authorized purge
success. See the
[account-deletion contract](../../../../docs/backend-and-data/20-sign-in-with-apple-account-deletion.md)
for current qualification limits and later lifetime-renewal work.
