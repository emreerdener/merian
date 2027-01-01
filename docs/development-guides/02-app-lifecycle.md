# App Lifecycle Management

`MerianApp` constructs the `@MainActor` `AppLifecycleManager`
(`App/Lifecycle/AppLifecycleManager.swift`) with its `AppDIContainer` and
forwards scene phases to it. The manager owns app-wide admission and
maintenance; Capture-specific interruption and queue-claim release remain with
`CaptureWorkspaceViewModel.handleScenePhaseChange`. The app also forwards
activity changes directly to `InferenceEngine` for its ephemeral local-analysis
and phrase-cadence lifecycle.

Process-level test detection is a separate Configuration contract.
`Configuration/TestExecutionCoordinator.swift` is the sole owner of UI-test and
XCTest process signals used to suppress lifecycle and other production side
effects; neither `MerianApp` nor a Core manager may read those raw signals
directly.

## Phase Contract

Ordinary work in `handleActivePhase()` and `handleInactivePhase()` is guarded by
`AppSettings.hasCompletedOnboarding`. Before that gate, the active handler
refreshes app-update state and requests local reanalysis erasure recovery.
`ObservationReanalysisErasureOwner` performs only receipt-authorized local
filesystem cleanup, independently of network, Auth, onboarding and AI consent.
It rechecks the active model container and child absence under the filesystem
lock, and durably acknowledges successful erasure. Failed receipts remain
pending for another local recovery opportunity. Repository configuration and
committed parent deletion also invoke this coalesced owner. Full-account cleanup
suspends and drains this worker, then awaits namespace erasure before retiring
its recovery barrier. Owner-bound reanalysis result recovery and local
complete-cohort preparation recovery also run before the UI consent route. The
dedicated advisory runtime verifies files offline but requires current consent
and an eligible network for recipient admission; see the
[private reanalysis contract](../../apps/ios/Merian/Core/Data/AnalysisHistory/README.md#verified-file-production).

After the onboarding routing gate, the active handler always schedules
`ConsentManager.synchronizeWithCurrentSession()` so a closed required gate can
hydrate account evidence or retry an offline withdrawal. After that await, the
original account, onboarding and current consent are rechecked before an
explicit advisory grant wake rearms consent-held submissions. The dedicated
runtime suppresses ready-work deadlines while consent is closed; a generic
scheduler wake cannot revive a hold. Onboarding completion sends the same grant
wake through its injected dependencies after durable consent. The separate
purchase-identity-readiness retry also runs after onboarding even while required
consent is closed. All ordinary hardware, notification, usage, and queued
provider work remains guarded by current adult, Terms, and Gemini consent. The
inactive handler stops the camera after the onboarding guard.
`handleBackgroundPhase()` records the background timestamp for later timeout
evaluation and starts the owned native-media suspension drain.

The account-switch synchronization, Realtime retry ownership, OAuth analytics
suppression, and adjacent consent test defects are closed in source. Hosted
exact-SHA iOS and validation-only Supabase execution remain pending; the
production exit evidence is canonical in the
[consent readiness record](../legal/production-consent-readiness-2026-08-03.md).

---

## Cold-Launch Root Presentation

Native storage admission and Capture recovery share an owned lifetime. If native
opening fails, `NativeMediaLifetimeCoordinator` requests
`SharedMediaNativeOriginalDrain.beginShutdown()` without awaiting it from that
opening task. Admission seals synchronously; the error returns to any Capture
work awaiting opening, allowing that work to exit before cleanup joins it. The
retained cleanup task records completion and releases fences only after all
consumers finish. Existing account-transition callers still await `shutdown()`,
which joins the same task. Failure leaves the lifetime sealed and retains
resources for explicit retry. Tests compose a Capture work host with both
synchronous opening-configuration failure and asynchronous bootstrap failure;
validation status is recorded in the
[History incident](../incidents/2026-11-history-opening-admission.md).

Scene-phase handling and root presentation are separate contracts. `MerianApp`
evaluates the deterministic `App/Presentation/AppRootPresentation.swift` policy
before mounting either the onboarding flow or Capture workspace:

1. Incomplete onboarding presents `OnboardingView` immediately.
2. Completed onboarding plus current required consent mounts
   `CaptureWorkspaceView`. Eligible existing installations use What’s New as its
   initial root-sheet destination, so the camera workspace remains mounted
   throughout announcement dismissal. Fresh installs skip the announcement. The
   [in-app changelog contract](./12-in-app-changelog.md#whats-new-sheet) owns
   acknowledgement, recovery deferral, Settings replay, and the subsequent
   Explore preference. Authorized lifecycle work and queued app routes retain
   their existing owners.
3. Completed onboarding plus missing local evidence presents
   `ConsentRestorationView` while `ConsentManager` is awaiting the initial auth
   result, waiting for an expired cached session to refresh, reconciling the
   restored account, or holding an automatic/explicit retry.
4. An authoritative initial result with no active session presents onboarding at
   `.ready`. For an authenticated account, a successful merge presents `.ready`
   when evidence is absent or opens the workspace when evidence is restored.

`ConsentRestorationView` matches the black launch screen and waits 350
milliseconds before showing an accessible progress indicator. It prevents a
completed user from seeing actionable approval controls for a fraction of a
second while account evidence loads. Supabase's immediate local-session event
may contain a known user with an expired access token;
`AuthSessionLifecycleCoordinator` keeps that user attached to consent
restoration while leaving authenticated request state closed. The retained
`AuthSessionLifecycleLiveProvider` owns and maps the SDK stream/listener task;
restarting the listener cancels the superseded task and its deferred replay, and
canceled work cannot publish the trailing credential-revocation resume effect. A
Debug-only initial-media UI fixture join observes the initial signed-out
handler's actual exit, including identity cleanup, before installing synthetic
test state. It is bounded and cancellable, rejects deferred/superseded initial
work and does not stop the indefinite listener. This is a test synchronization
boundary, not an app startup readiness or authentication contract.

`SupabaseManager` injects only weak facade effects. Only the subsequent
`tokenRefreshed` or `signedOut` event may advance the root. A non-cancellation
reconciliation failure retains this neutral root, shows an immediate retry
action, and enters a bounded 5-, 10-, then 20-second account-fenced retry
schedule. Exhaustion keeps the explicit retry action visible; it does not treat
the failure as authoritative absence. `RequiredConsentRestorationCoordinator`
owns this state and a UUID-keyed registry of outstanding retry tasks. Canceled
handles remain registered through completion and are included in the
Auth-transition drain; stable task identity and post-suspension
account/session/generation checks prevent a late canceled retry from clearing or
entering a replacement session. Cancellation caused by account/session
replacement keeps the transition pending until the replacement is evaluated. If
invalidation cancels a scheduled retry for the same unresolved account, the
state returns to `.reconciling` under the new synchronization generation rather
than leaving an orphaned `.waitingToRetry` state.

An SDK Auth event received while an Auth transition owns the session is deferred
instead of discarded. `AuthLifecycleReplayCoordinator` records that obligation
and, after the transition finishes, replays one exact snapshot of the current
SDK session only if its Auth generation, expiry, and transition context are
still current. A newer SDK event cancels the synthetic replay, while another
transition carries the obligation forward. Its injected lifecycle effects hold
the live Auth facade weakly, allowing facade teardown to cancel a suspended
replay rather than being retained by the replay dependency graph. Signed-out
handling also revalidates the exact nil session and generation after purchase
cleanup before cancelling linked-user, public-author, Apple-revocation, or
Ghost-merge work.

This presentation policy does not weaken the phase contract below. Hardware,
provider requests, ordinary sync, and queued work still require both completed
onboarding and current required consent.

The phase gate is local and intentionally not the final provider authority.
Before the first or any later Identify request is built,
`ConsentManager.ensureCloudConsentForInference()` pushes pending account
evidence and requires a fresh remote adult/Terms/Gemini-head proof. Exact
`403 ai_consent_required` durably closes only the affected account, preserves
queued media, stops automatic inference retry, and returns the root through
restoration to Ready. It is not a quota-exhaustion transition and does not run
the paywall or daily-limit lifecycle path.

---

### `handleActivePhase()`

Triggered by `MerianApp.swift` when `scenePhase == .active`.

After current required consent passes, the handler runs these **synchronous
triggers (Main thread):**

1. `UsageManager.evaluateDailyRefresh()` — resets daily scan token count if the
   calendar day has rolled over.
2. `PushNotificationManager.setupDelegate()` — re-registers the
   UNUserNotificationCenter delegate.
3. `PushNotificationManager.syncPermissionState()` — reconciles local
   notification settings with the OS authorization status to handle revocations
   in Settings.
4. `PushNotificationManager.registerForRemoteNotificationsIfAuthorized()` —
   re-registers APNs when the user has already granted notification access.
5. **Session timeout reconciliation:** reads
   `UserDefaultsKeys.lastBackgroundedDate`. If the app was backgrounded for more
   than 5 minutes, publishes `.appDidResumeAfterTimeout`, then clears the stored
   background timestamp.
6. `AppSettings.refreshFromDefaults()` — reconciles settings written by
   background delegates while SwiftUI was suspended.

Camera session startup is owned by `CaptureWorkspaceView` /
`CaptureWorkspaceViewModel.handleScenePhaseChange`, not by
`AppLifecycleManager`. `handleActivePhase()` should not directly start
AVFoundation hardware.

Before any ordinary active-phase work, the app root checks the identity-free
`pendingLocalAccountDeletionCleanup.v1` barrier. A backend-accepted deletion
uses capability preparation, intake, cleanup, and retirement phases. iOS first
records `capability_preparation_pending`, then atomically read-after-write
verifies distinct recovery and acknowledgement capabilities in device-only
Keychain before the first request suspension. It is intended to call the
non-destructive server prepare, record `capability_prepared_pending`, and record
`capability_intake_pending` before destructive commit. It keeps the exact cached
session solely so that JWT-derived, idempotent commit can be replayed after a
crash or lost response. Both preparation markers are admitted back into that
single deletion-owned recovery transition on relaunch; every other SDK Auth
event, background sync, OAuth callback, and scene-phase operation remains
closed. If the Auth listener observes a cached SDK session while accepted
cleanup is pending, `AuthSessionLifecycleCoordinator` clears the published Auth
session, purchase-principal binding/readiness, and local server-verified
entitlement projection before recovery performs any further work. This local
reset neither edits the server entitlement ledger nor resolves the deletion
marker. A successful or publicly recovered receipt advances to
`capability_cleanup_pending`, which authorizes verified local sign-out and the
accepted-cleanup sequence. `ScanRepository.purgeAllData` synchronously resets
sensitive private-map projections, deletes every active SwiftData model, saves,
and read-back verifies the classified account-derived `UserDefaults` inventory.
Only then does it reset observable settings, gamification, the generation-fenced
app badge, and the RAM image cache. Device settings, consent, the deletion
marker, and the manual Apple-revocation notice remain; this boundary does not
replace the SQLite store file or traverse unreferenced app-container files.
Acknowledgement then advances to `capability_retirement_pending`; verified proof
removal precedes marker removal. Retirement relaunches re-run verified local
sign-out and the idempotent SwiftData/preferences cleanup before proof removal.
Launch and foreground show a blocking recovery surface and retry with bounded
backoff. Unused-intent retirement requires definitive noncommit evidence: legacy
intake needs explicit `409 purchase_continuity_pending`; v2 accepts
`not_committed` or, outside the installed mixed-domain compatibility state
below, a genuinely unknown proof. A live v2 `409` must still be confirmed as
`not_committed`. The app first persists
`capability_rejection_retirement_pending`, then verifies removal of the unused
Keychain proof before clearing the barrier. Relaunch in that phase never signs
out or purges local data. Legacy unknown proofs and all ambiguous failures
retain both authority and barrier. A v2 `not_committed`, or an unknown v2 proof
admitted after compatibility routing, definitively retires only the unused
intent; before ordinary lifecycle work reopens, it verifies proof retirement,
adopts the same cached unexpired session into the transition coordinator while
the barrier is still present, clears the barrier, and only then republishes that
session. The UUID and anonymous/account kind must match exactly. A tombstoned
expired preparation retired during another device's commit is non-authorizing
and retains the barrier. Only a server-matched expired committed capability
permits conservative local erasure. Legacy `intake_pending` and
`cleanup_pending` remain readable. Proofless `intake_pending` compatibility
creates one verified raw v1 proof before legacy replay so a later launch stays
in the v1 recovery domain. A proofless `capability_prepared_pending` marker
restores the exact cached session without starting deletion because destructive
commit had not begun. If an installed intake/cleanup marker carries the former
mixed v2 envelope and v1-intake history, a v2 unknown result checks legacy
recovery before any restore; a second unknown keeps the launch barrier in place.
The checked-in prepare response is decoded by the dedicated non-destructive
preparation receipt and locked to the handler through a shared fixture; see Core
Network's
[preparation contract](../../apps/ios/Merian/Core/Network/README.md#preparation-receipt-contract).
The lifecycle barriers above still prevent a terminated deletion from restoring
the source account or later erasing a newly signed-in account's cache.

At runtime, Apple, Google, Sign out, anonymous bootstrap, 401 recovery, and
deletion share one `AuthRuntimeState` owner for transition, generation,
transition-analytics, exact-session lease/drain, and local sign-out state.
`SupabaseManager` retains the live SDK listener and effect assembly. Ordinary
account-bound work acquires an exact-session lease before direct Supabase or
authenticated HTTP I/O. A keyed `AuthSessionBootstrapCoordinator` owns
existing-session resolution and true-missing-only anonymous creation. It stores
the task's complete transition token and permits sharing only while that token
is still the exact active owner; an ownerless caller can join only an active
anonymous-bootstrap token. Caller cancellation before admission or while waiting
for sign-out stops before any lease, transition, or SDK-session operation, and
publication is revalidated after purchase readiness. A focused bootstrap service
projects the SDK session and classifies missing-session evidence; its `+Live`
adapter alone reads the cached/loaded session or creates an anonymous one, while
the facade retains publication and its stable `User?` result. The task-free
`AuthSessionRecoveryCoordinator` owns ordinary and transition-owned
exact-session refresh, anonymous replacement, and terminal local clear. It
snapshots the expected session before quiescence and repeats the
expected/current-session check after quiescence before mutation, alongside
cancellation, transition ownership, purchase and entitlement readiness, Auth
generation, and final SDK readback around the applicable suspension points. Its
typed terminal-clear outcome distinguishes completed cleanup, rejected context,
and a purchase-handoff block. A blocked clear retains Apple
credential-revocation work without a hot lookup loop; publishing the aggregate
handoff fence as resolved resumes it. If Auth context changed while clear was
suspended, the stale attempt revalidates after the deferred result instead of
losing the earlier lifecycle wakeup. After local SDK sign-out begins, the
coordinator still invokes observable-state, secure-marker, analytics, and
purchase-identity cleanup if the SDK call fails or cancellation arrives. The
task-free `SupabaseAuthSessionService` projects refreshed and loaded sessions;
its shared `+Live` adapter alone performs recovery, OAuth, and local-sign-out
SDK calls and owns their privacy-safe diagnostics. The recovery coordinator owns
terminal-clear sequencing. The separate local sign-out coordinator owns ordinary
and account-cleanup retained task lifetime and cleanup sequence; both paths use
the shared SDK adapter without moving task or cleanup policy into it.
`SupabaseManager` composes lifecycle, adoption, and cleanup effects around those
injected operations. It supplies Auth state, account-work, and handoff closures
to `PurchaseIdentitySessionLiveService`; that service's `+Live` adapter acquires
ordinary RevenueCat, entitlement, resolver, profile-query, and diagnostic
dependencies. Deferred snapshot linking and entitlement refresh weakly capture
the service lifetime and fail closed after facade teardown.

A transition closes new admission, snapshots, cancels, and awaits every
outstanding scheduled and active consent synchronization handle—including
superseded and previously invalidated work—every registered consent-restoration
retry, and every started consent Realtime removal. It then drains the Inference
subsystem's live-attempt, hydration, and bounded-write tasks (including
cancellation-ignoring tails), collection work, and every lease before changing
the SDK session. `InferenceLiveAttemptCoordinator` owns the current foreground
task plus cancelled displaced handles retained until termination; Auth cancels
and awaits both sets. `InferenceHydrationCoordinator` owns live, historical, and
identification-review hydration admission and task retention; GBIF requests stay
inside those owning operations. `InferenceHistoricalHydrationCoordinator`
sequences the historical slot's deferred decode, override refresh, and reference
work without owning another handle. The review action/effect coordinator
delegates bounded persistence and review work to the engine-shared
`InferenceWriteCoordinator`; both fences remain closed until the transition
finishes. Background upload and inference tasks are terminal-owned rather than
resume-owned: their Auth UUID and generation are persisted in both job metadata
and versioned task descriptions, their leases remain held until terminal
callbacks, and the drain restages rows/clears source object keys before
cancellation. Relaunched or late callbacks require the same durable owner and
live session; unknown legacy tasks fail closed and cannot be adopted by a
replacement account. Consent and Explore Realtime channels close for the
transition and restart only after the verified final account is installed. This
makes scene activation and background completion safe even when they coincide
with a provider sheet or sign-out. Every terminal delegate callback registers
its asynchronous persistence work synchronously before hopping actors.
`urlSessionDidFinishEvents` waits for that tracker to become idle before taking
and invoking the system completion handler, so iOS cannot suspend the process
between network completion and the durable queue/result update.

The app root separately restores `pendingManualAppleRevocationNotice.v1` on
appearance and every active transition. That non-sensitive flag is written
before a legacy Apple account signs out, so authentication teardown and local
database purge cannot erase the customer instruction. Opening Apple's support
page dismisses the current alert but leaves the flag pending; returning to the
foreground presents it again. Only the explicit **I Revoked Access** action
resolves it.

This restoration path exists only in supporting binaries. Older clients can
ignore the server's manual-revocation disposition, so public promotion requires
the minimum-supported-build or independent server-delivery control defined by
the
[canonical Sign in with Apple deletion contract](../backend-and-data/20-sign-in-with-apple-account-deletion.md).

**Deep links and intents:** `MerianApp.handleMerianDeepLink(_:)`,
`PushNotificationManager.handleNotificationAction(...)`, and App Intents submit
typed `AppRoute` values to `AppRouteCoordinator`. The notification manager
parses its OS payload and invokes an injected route-request closure; its live
closure targets the app-host coordinator, while tests can use an isolated
coordinator. `CaptureWorkspaceViewModel` claims each route and applies it
through the single root presentation host. Species routes contain only the
validated canonical dictionary UUID. Identify and recall intents use the same
queue rather than a separate event subscriber.

**Photos document import:** `MerianApp.onOpenURL` handles Google Sign-In and
Merian deep links through `App/Routing/AppURLRouting.swift` before classifying
file URLs, and leaves remaining URLs for Supabase authentication. The existing
app-root `Task` is the sole asynchronous caller for that fallback Auth URL;
`AuthenticationCallbackCoordinator` creates no task and owns transition
admission, SDK-session reconciliation, cancellation, and post-install sign-out
fencing through injected effects. An accepted image is copied immediately into
`ExternalImageImportStore`; only then does the app request
`AppRoute.processExternalImageImports` with the `durableExternalImport` source.
The durable inbox, not the process-local route envelope, is authoritative.
`CaptureWorkspaceView` also checks the inbox on appearance and every active
transition so cold launch, onboarding, or a request sent before the workspace
mounts cannot lose the photo. Capacity and quota blocks retain the receipt. See
`docs/features-and-hardware/26-photos-share-import.md`.

**Fresh-launch Explore preference:** `AppSettings.opensExploreOnLaunch` is
default-off and sampled once when the app process is created. After onboarding
and current required consent, an ordinary launch may initialize the Capture
workspace with the root Explore feed presented over it. Foreground phase changes
never resample the preference. Because the Capture workspace is still the root,
this is an initial sheet presentation rather than a second app root or an
architectural mode switch. Camera startup is suppressed while that sheet is
visible; dismissing it restores the configured Scan, Record, or Describe mode.

Launch presentation precedence is:

1. A Photos/Files image handoff clears or dismisses generic Explore and
   continues into the durable pending-import staging and crop flow.
2. Deep links and tapped notifications replace generic Explore with their
   requested Explore post, Species Dictionary page, community request, scan
   Insight, or Scans library.
3. The generic Explore feed remains only when no explicit intent supersedes it.

When adding a new external route, clear any generic launch destination before
presenting the requested state and protect it from the same foreground timeout
event that accompanied the launch.

**Internal cross-sheet routing:** Cross-module navigation uses
`AppRouteCoordinator`, including Insight actions that open refinement,
non-biological scans, Scans Library, Field trips, or an achievement detail. If a
root sheet is occupied, the coordinator records a deferral, dismisses that
presentation, and resumes the same request from the sheet's `onDismiss`; no
fixed animation sleep or sibling root sheet is used. Feature-local Capture
editors and covers also defer the route, but are allowed to finish normally;
their exact `onDismiss` requeues it. Supabase marks only its `initialSession`
event as cold restoration, so interactive sign-in cannot adopt private launch
routes from a prior account generation. Loss-tolerant cache invalidations
continue to use `AppEventPublisher`. See
[Event and Presentation Routing](../system-architecture/10-event-and-presentation-routing.md).

**Async tasks:**

The local reanalysis-erasure request precedes onboarding and consent checks. Its
own paged worker yields between batches, retains failed/malformed receipts, and
never starts provider work or a network retry timer. Test process detection
suppresses automatic lifecycle triggers; focused cleanup tests invoke the owner
explicitly. The ordinary account/network tasks follow:

1. Before the required-consent guard,
   `ConsentManager.synchronizeWithCurrentSession()` reconciles local and account
   evidence. It must remain session-bound after every suspension point and must
   push target-owned pending rows in the same synchronization pass.
2. Also before that guard, a separate task retries purchase-identity readiness
   through the container's existing manager entry point. That entry composes
   `PurchaseIdentityReadinessCoordinator`, which holds an account-work lease,
   republishes durable handoff state to the provider mutation fence, and
   revalidates the exact SDK session after identity and entitlement suspension.
   It repairs the same identity after a transient failure; it does not require a
   new Auth event or open the consent gate.
3. After the guard, Core Notifications' source-compatible
   `AppIconBadgeCoordinator` refreshes the Explore unread count through its
   controller, and
   `PushNotificationManager.syncRemotePushRegistrationIfPossible` admits the
   latest account-scoped APNs snapshot to `PushRegistrationCoordinator`. The
   account scope participates only in local coalescing and is not sent over the
   wire.
4. `OfflineQueueManager.purgeSoftDeletedRecords()` removes safe local records.
5. When a model context exists, expired non-biological records are purged.
   Historical downloads retain the 15-minute foreground throttle. Foreground and
   Auth-listener triggers enter `AuthHistoricalSessionSyncLiveService`, joining
   one task for the exact published session and Auth generation. That task
   stamps the throttle, synchronizes preferred names, and hydrates scans. A
   throttled foreground still synchronizes preferred names.
6. `OfflineJobScheduler.drainRunnableJobs(using:)` drains work and recreates the
   next process-local wake from durable retry dates. This scheduler owns pending
   upload and interrupted-inference replay; the lifecycle manager no longer
   calls `syncPendingScans()` or `replayInferenceForUploadedScans()` directly.

Preferred-name auth, foreground, and edit triggers all enter the same
`SpeciesPreferredNameCloudSyncCoordinator` task. A trigger received during an
active pass replaces the trailing context but accumulates force intent, so a
clean foreground request cannot suppress an edit-triggered reconciliation. Its
60-second freshness check is account-specific and requires the latest outcome to
be successful. The coordinator repairs overlapping local row/tombstone state
before planning, and after an upsert suspension it refetches and re-bounds local
state before applying the earlier remote page. Lifecycle code must not add a
parallel PostgREST path or perform its own freshness check.

Lifecycle tests inject inert consent-sync, identity-retry, and authorized-work
callbacks to exercise all onboarding/consent combinations without launching live
maintenance. Required consent is necessary for items 3–6, not for the two repair
tasks. A source guard checks the live scheduler route; the separate
`OfflineJobSchedulerTests` exercises the scheduler's ordered dispatch and
future-wake behavior with injected inert operations. Neither test boundary
proves a real durable staged claim or provider replay. Background-phase fixtures
restore their standard-preference timestamp, and queue fixtures await their own
work before restoring shared state. Use the
[focused inference matrix](08-testing-strategy.md#live-inference-requestresult-verification)
and full unit target for the combined regression gate.

---

### `handleInactivePhase()`

Triggered when `scenePhase == .inactive` (app switcher, incoming call overlay,
system alerts, **iOS limited photo library access prompt**).

1. `CameraManager.stopSession()` — immediately queues AVFoundation shutdown on
   the controller-owned serial camera queue to preserve thermal budget and
   release hardware resources. Its MainActor completion converges observable
   running/flash state even when no session exists or it is already stopped.

> **Sheet dismissal is NOT performed on inactive.** System overlays — including
> the iOS limited photo library access prompt — transition the scene to
> `.inactive` without ever reaching `.background`. Closing sheets on inactive
> would cause the insight sheet to disappear behind the system prompt whenever a
> user with restricted photo library access completed a scan, requiring them to
> manually reopen results. Stale sheet cleanup is deferred to the foreground
> session-timeout reset.

---

### `handleBackgroundPhase()`

Triggered when `scenePhase == .background`.

Records `UserDefaultsKeys.lastBackgroundedDate` so `handleActivePhase()` can
evaluate the 5-minute session timeout on foreground. It does not directly
dismiss sheets or mutate view models.

Native-media admission seals synchronously on background. The existing ordered
drain cancels and joins borrowers before invalidating and closing its store
fence. A finite UIKit execution assertion protects this cleanup; expiration
never fabricates borrower exit or drops locks under active work. A failed drain
stays sealed. Foreground waits for the retained drain, retries a failed drain
once, and renews only after quiescence through the existing
account/session/container checks. Repeated foreground calls coalesce; a new
background transition makes earlier completions stale. Capture observes
successful renewal, retires old runtime presentation, and restores saved drafts
while retaining same-account retry inputs and notes. Queued inference durability
and the inference engine are unchanged. Physical-device suspension remains a
required runtime verification; this policy does not identify which lock caused
an earlier crash.

An account change also seals native storage, before its pending-change check can
refuse it. A refused or failed change leaves the same session signed in and
produces no Auth event, so `finishAuthTransition` calls
`reopenAfterUnchangedSession` when no session reconciliation is scheduled. It
renews a sealed lifetime in place with the same account, session and container
checks, retires old Capture presentation like a foreground return, and wakes
pending identification and uploads. A backgrounded scene is left to the
foreground path.

**Why timeout starts from background (not inactive):** The iOS scene lifecycle
distinguishes two classes of interruption:

- **System overlays** (limited photo prompt, incoming call banner, Control
  Center): `active → inactive → active`. The user never leaves the app; the
  overlay dismisses and the app returns to full activity.
- **Leaving the app** (home screen, app switcher):
  `active → inactive → background`. Only this path reaches `.background`.

Recording the background timestamp only on `.background` means the limited photo
library prompt does not count as a session exit. The actual UI reset is deferred
until the next `.active` transition and only fires if the user was away for more
than 5 minutes.

#### `CaptureWorkspaceViewModel` session timeout reset policy

`CaptureWorkspaceViewModel.handleSessionTimeoutReset()` handles
`.appDidResumeAfterTimeout` with selective state preservation:

**Always reset (unconditionally):**

- `activeSheet`, `pendingExplorePostId`, `imageToCrop`, `editingCropIndex` —
  sheets hold UI locks and must not reopen stale.

**Conditionally preserved — governed by `shouldPreserveStagingOnBackground`:**

- `stagedCapture` (the `StagedCapture` value — `images: [StagedImage]` bundling
  compressed inference copy, 2048 px display copy, bounded `UIImage` thumbnail,
  and crop/metadata bundle, plus staged video/audio/description items) plus
  pending required gallery crop routing. When
  `shouldPreserveStagingOnBackground` returns `false`, the reset uses
  `clearStagedCaptureAndCropState(discardStagedMediaFiles: true)` so temporary
  playback videos and companion WAV files are deleted instead of only dropping
  UI references.

`shouldPreserveStagingOnBackground` is a private computed property that returns
`true` when the user has images staged in the Active Scan Toolbar
(`!stagedCapture.isEmpty`). This prevents a brief background trip (e.g.
switching apps momentarily) from silently discarding the user's in-progress scan
workflow.

To add new interrupt-sensitive states in the future, add a condition to
`shouldPreserveStagingOnBackground` — the wipe path is already gated on it.

#### External route timeout suppression

External routes can arrive at the same time as the foreground timeout reset.
Widget taps, Explore activity pushes, and scan-result pushes should win over a
stale camera reset when they are the direct reason the app opened.

Photos document imports use this short route-suppression deadline once the
workspace receives their event or confirms a durable pending receipt. The
durable inbox still protects the source image independently, while suppression
prevents the same foreground timeout from clearing the crop presentation after
the import is staged. The import also clears a generic launch-time Explore sheet
before beginning the Capture workflow.

`CaptureWorkspaceViewModel.protectExternalRouteFromImmediateSessionTimeoutReset()`
creates a short one-shot suppression deadline when a scan, Explore post, or
Species Dictionary deep link is handled. If `.appDidResumeAfterTimeout` arrives
during that window, `handleSessionTimeoutReset()` consumes the suppression and
skips the reset. This prevents the sequence
`external URL -> activeSheet = .explore -> timeout reset -> activeSheet = nil`.

The suppression is intentionally narrow:

- It applies only to the next timeout reset after an external route.
- It is cleared whether it is consumed or expired.
- Ordinary stale sheets still clear on timeout.
- `resetModalsForSessionTimeout()` clears `pendingExplorePostId` and
  `pendingSpeciesDictionaryRoute`, preventing old external destinations from
  carrying into a later manual Explore open.

**Scan durability note:** This handler is a no-op for scan durability. Scans are
made durable at submission time in
`CaptureWorkspaceViewModel.submitStagedCapture`. After the caller-scoped
admission preview returns and the staged input is revalidated, queue initiation
occurs while the app is still in the foreground and before any optional context
or provider await. It does not cancel inference, enqueue captures, or modify
`InferenceEngine` state.

**Why the old rescue pattern was removed:** The previous architecture called
`enqueueCapture` from `handleBackgroundPhase`, `CaptureWorkspaceView`'s former
`activeSheet` change handler, and `InsightSheetView.onDisappear`. All three
paths were unreliable for the same structural reason:
`Task(priority: .background)` tasks can be starved by the cooperative scheduler
before `urlSession.uploadTask(...).resume()` is ever called if the process
suspends within milliseconds. The `isSyncing` guard in `syncPendingScans` also
silently dropped the rescue if a prior sync was in-flight. See
`docs/development-guides/11-swiftdata-and-api-gotchas.md` §10 for the full
analysis.

---

## Phase Ordering & Critical Rules

This table includes both app-wide handlers and Capture's separate scene-phase
work; it is not an inventory of effects inside `AppLifecycleManager` alone.

| Phase      | Camera Session                                                     | Offline Queue                                                                                               | Inference                                                                                              |
| ---------- | ------------------------------------------------------------------ | ----------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------ |
| Active     | Capture starts only when visual mode and presentation state permit | Consent-gated scheduler drain and persisted wake restoration                                                | Resume eligible local phrase cadence; normal live/recovery ownership remains fenced                    |
| Inactive   | Stop                                                               | No queue rescue or claim release                                                                            | Pause local analysis/cadence, not the durable provider/persistence pipeline                            |
| Background | Already stopped                                                    | Capture releases live-upload suppression and foreground claims; the already-durable row remains recoverable | No rescue enqueue or Free/Pro cancellation split; stale completions cannot acquire a replacement claim |

**Rules AI agents must follow:**

- **Never re-introduce rescue logic in `handleBackgroundPhase`.** Scans are
  enqueued in `submitStagedCapture` immediately after admission and staged-input
  revalidation, before optional context or provider work. Rescue handlers
  re-added here will be unreliable for the same structural reasons the originals
  were — see §8 of `docs/development-guides/11-swiftdata-and-api-gotchas.md`.
- **Never start `AVCaptureSession` without verifying `scenePhase == .active`.**
  When UI sheets implicitly close during a background transition, they may emit
  state changes that inadvertently trigger `startSession()`. Firing a hardware
  start request into AVFoundation while suspended permanently deadlocks the
  video data queue on foreground return.
- **Do not treat a presentation binding becoming `nil` as proof that UIKit has
  released the camera presentation slot.** Stop the session when observed
  root/local presentation state becomes occupied. During dismissal,
  `isRootPresentationDismissing` prevents an early restart; the exact root or
  feature-local `onDismiss` may restore the session only after rechecking visual
  Capture mode, `scenePhase == .active`, no remaining presentation, and no
  in-flight or queued route. Ordinary non-presentation hardware state still
  follows deterministic `.onChange(of:)` observation.
- **Never bypass the free user queue cap** in `enqueueCapture`. The cap is the
  primary defence against free-tier scan hoarding — do not remove or loosen it.
- **Never classify transport failures as paywall requests.** Capture normally
  presents the paywall at local and server-backed admission. `InferenceEngine`
  retains one exact `429 ai_quota_daily_exceeded` fallback for an authoritative
  post-preview quota race; it invokes its injected paywall request without
  publishing synthetic Insight data. Cancellation, authentication, TLS, server,
  and connectivity failures must never use that path.
- **Never add direct ViewModel references** to `AppLifecycleManager`. Send a
  loss-tolerant `AppEvent` for lifecycle invalidation, or enqueue an `AppRoute`
  when delivery changes navigation. Do not encode routes as lifecycle events.
- `syncHistoricalScansDown` is throttled to once per 15 minutes. Do not add
  additional call sites without also checking
  `UserDefaultsKeys.lastHistoricalSyncDate`. Auth-listener scheduling must also
  retain its originating account and Auth-event generation: it revalidates the
  exact manager-published user and nonexpired SDK session before stamping the
  throttle and again between preferred-name and scan synchronization. A
  replacement account must never continue the predecessor's scan-hydration task.
  Foreground callers use `SupabaseManager.syncHistoricalSessionForForeground`
  rather than invoking the repository directly. Same-key triggers join the
  active task; a different session/generation cancels displaced work, whose
  completion cannot clear its replacement. Completed work does not permanently
  suppress a later eligible synchronization.
- **Always let `OfflineJobScheduler.drainRunnableJobs(using:)` own foreground
  network queue drain and replay after the required-consent guard.**
  `NWPathMonitor` only fires when connectivity changes, while delayed Swift
  tasks do not survive process termination. Do not restore direct lifecycle
  calls to `syncPendingScans()` or `replayInferenceForUploadedScans()`; preserve
  the scheduler's durable wake reconstruction.
- All async work inside `handleActivePhase` is intentionally fire-and-forget
  (`Task {}`). Errors are logged but never surface to the user during a phase
  transition.

## 2026-04 Hardening Updates

- App startup now uses corruption-specific store recovery. A generic
  `ModelContainer` init failure is no longer treated as permission to delete the
  local SwiftData store.
- Recovery-first startup behavior is now: inspect store metadata, choose the
  narrowest safe `ModelContainer` strategy (current-store open, source-isolated
  recent migration plan, or full historical plan), inspect the error chain for
  SQLite/Core Data corruption signatures if opening fails, quarantine the store
  bundle only when corruption is confirmed, then retry container creation
  exactly once. Non-corrupt legacy migration failures archive the old store
  bundle under `store-rescue/` and open a fresh persistent store instead of
  looping in safe mode.
- `handleActivePhase()` continues to trigger scheduler-owned replay recovery,
  but any new lifecycle work must not resurrect stale scan mutations.
  `InferenceEngine` forwards scan cancellation and replacement to
  `InferenceWriteCoordinator`, which invalidates pending generation-scoped
  writes. Auth transitions additionally close the coordinator's new-write
  admission and await every retained active handle before the SDK session may
  change.

## 2026-05 Startup Safety Update

- If the post-quarantine retry still cannot open the persistent store, startup
  now falls back to a plan-free, in-memory `CurrentSchema` container and
  surfaces a recovery notice banner instead of crashing in a launch loop. The
  full historical migration plan remains an independent test obligation and
  cannot prevent this last-resort workspace from opening.
- Lifecycle code must tolerate this safe mode. Do not assume persistent storage
  was available just because the app reached `.active`.

## 2026-07 Startup Store-Recovery Guardrails

The full operating contract lives in
`docs/backend-and-data/08-startup-store-recovery.md`.

- SwiftData/Core Data can raise Objective-C `NSException`s during
  `ModelContainer` initialization, which Swift `do/catch` cannot catch directly.
  `Core/Data/StoreRecovery/Services/ModelContainerFactory.swift` wraps container
  creation with the tiny Objective-C bridge so those launch-time exceptions
  become Swift errors and can enter the existing recovery path. `MerianApp`
  requests one result from `ModelContainerBootstrapper` and attaches it.
- Startup reads SwiftData store metadata before creating the persistent
  container. Fresh/current V52 stores open without a migration plan, known
  recent stores use source-isolated V51/V50/V49/V48/V47/V46/V45/V44/V43/V42
  plans, and unknown older stores use the full historical plan. V50 uses the
  custom V50→V51 preference-ownership stage and lightweight V51→V52; V49 first
  uses the lightweight V49→V50 hop and then the shared V50→V51→V52 tail. The
  full plan stays linear through V42→V49→V50→V51→V52 so SwiftData does not
  validate the source-isolated V43...V48 cluster during older-store migrations.
  V42/V43 use short direct plans to avoid validating older full-historical
  custom stages that can raise SwiftData's equal-model-reference exception. V46
  is a no-op checksum twin of V45, so its recent plan keeps V46 as the only
  duplicate-cluster source representative and jumps directly to V49. V47 has its
  own source-isolated plan for stores already stamped V47. Every older selected
  migration path then applies V49→V50→V51. Duplicate-checksum failures retry
  through the same descending V50...V42 recent-plan ladder before legacy rescue
  or safe mode. Recent source stamps are represented by a finite enum ending at
  `CurrentSchema - 1`, and the container factory dispatches every case without a
  generic full-history fallback.
- The empty safe-mode container uses `CurrentSchema` in memory without a
  migration plan. `MigrationPlanTests` constructs the complete historical plan
  separately, so invalid historical stages fail validation without coupling the
  final recovery path to that plan.
- Store quarantine remains corruption-only. The Store Recovery façade preserves
  the production SwiftData configuration, `Policies/` owns eligibility, and
  `Services/StoreRecoveryArtifactArchiver.swift` moves `default.store`,
  `default.store-shm`, and `default.store-wal`. Non-corrupt failures on legacy
  migration strategies archive those artifacts under `store-rescue/`, then
  recreate a fresh persistent current-schema store. Generic current-store
  failures still boot safe mode without moving user data. An archive is complete
  only after all moves and the atomic manifest write succeed; otherwise the
  archiver restores completed moves in reverse order and reports failure.
- Quarantine and rescue directories include `recovery-manifest.json` with
  app/build/OS metadata, archive reason, moved artifact names, error code, an
  allowlisted stable error domain or domain fingerprint, and deterministic
  error-text fingerprints. Captured Core Data metadata strings and keys are
  fingerprinted before diagnostic persistence or telemetry. These artifacts must
  not include raw error prose, arbitrary identifiers, user IDs, paths outside
  the archive, access tokens, or profile data.
- Store recovery must never clear Keychain auth, Supabase sessions, device
  identity, profile state, or cloud ownership. Local SwiftData recovery is
  isolated from account identity so a damaged local library cannot sign a user
  out or orphan Explore posts.
- Rescue-store media registration is post-startup work. `MerianApp` must not
  synchronously inspect the legacy index or fetch the scan table. The repository
  owns a cancellable task, Core Data Images pages fresh contexts in two bounded
  passes, and a replacement `ModelContainer` invalidates the prior task before
  its completion can be accepted. The process-local registry makes strong
  evidence authoritative even when another bounded caller interleaves, and
  admits or evicts every multi-image timestamp group atomically.
- Recovery emits `StartupStoreRecovery` only after analytics initialization. It
  includes coarse `outcome` and `reason` values plus the bounded, redacted
  diagnostic projection documented in
  [Gamification and Telemetry](../features-and-hardware/03-gamification-and-telemetry.md#apptelemetry-posthog-facade).
  String model identifiers, captured metadata keys/values, arbitrary error
  domains, and error prose must cross that boundary only as deterministic
  fingerprints.
- Folder-level `README.md` files are documentation only. `project.yml` excludes
  markdown from the Merian target, and `make validate-ios-project` fails if
  generated Xcode resources start bundling markdown docs again.
