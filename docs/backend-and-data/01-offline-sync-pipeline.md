# The Offline Synchronization Pipeline

## Native receiving cleanup protection under qualification

Legacy queue flushing, soft deletion and invalid-media quarantine check fresh
persisted ownership and the transaction context before any hint, row, event,
funding or scheduler side effect. Missing queues still check surviving consumer,
local/analysis and job-marker evidence. Cached downgrades and ambiguous reads
fail closed. Funding keeps its separate exact-identity checks across later
asynchronous work. These synchronous MainActor checks do not claim a background
scan lock; existing background writer locking remains required.

The DEBUG startup fixture reset now runs before the container is injected into
ScanRepository and queue/background setup. Its read-only preflight refuses dirty
main contexts, shared-media liabilities, nonlegacy queue/local/analysis rows and
orphan receiving-marker jobs even if their kind changed. Refusal does not save,
rollback or clear drafts. This is a startup-only denial check, not runtime reset
authority. Native purge/receiving remain closed pending their typed owner paths.
The independently and IC-1 reviewed candidate passed 36/36 methods in five
focused suites, with no failures, skips or runtime warnings. All 2,848
source/project hashes stayed unchanged; evidence is retained in
`.artifacts/native-legacy-closure-20261019/focused01-result.json`. This is
scoped shared-checkout validation, not a new full-target or integrated
acceptance claim. Activation remains disabled, PR116 frozen, deployment hold
active, AWS unapproved and limits unchanged.

Naturebook's core differentiator is treating off-grid nature encounters as a
first-class citizen using native Apple offline architecture.

This scheduler and transport detail is governed by the joined
[Scan Ingestion Reliability and Recovery
Contract](./16-scan-ingestion-reliability-and-recovery.md).

The iOS status and deletion wire methods live in
`Core/Network/Endpoints/MerianNetworkClient+ScanLifecycle.swift`.
`ScanLifecycleAPIModels.swift` owns status DTOs, and
`Decoding/ScanLifecycleResponseDecoder.swift` owns strict response validation.
`Core/Network/Transport/` owns pure route/error/replay and value-only
Auth-recovery policy, the request-scoped executor that applies retry and
injected effects, the sole pinned session/TLS owner, and the per-attempt
authenticated dispatcher. The main network client injects those transport
owners; owner-row recovery orchestration stays in `Core/Network/Recovery/`, and
Core Data retains durable state, generation checks, scheduling, and deletion
retries. The
[scan lifecycle verification matrix](../../apps/ios/Merian/Core/Network/README.md#scan-lifecycle-verification)
joins endpoint tests with the queue and deletion-service tests described here.

The iOS implementation boundary is inventoried in the
[Offline Sync ownership guide](../../apps/ios/Merian/Core/Data/OfflineSync/README.md).
`Models` owns Sendable queue and inference values; `Policies` owns stateless
metadata, task-description, staging, storage, retry, and background-inference
response/status decisions; `Coordinators` owns process-local generation task
cancellation; `Persistence` owns shared SwiftData lookups; and `Services` owns
diagnostics plus the focused cloud-deletion, collection-sync, media-upload,
queue-maintenance, capture-admission, funding, Field Trip progress,
inference-replay, and background-inference orchestration.
`Services/BackgroundInference` owns exact process-generation lifecycle,
generation-fenced request preparation and dispatch, plus accepted task-result
and transport-failure completion, injected response-to-persistence finalization,
delayed status probing, and exact-generation background-task retirement.
`BackgroundInferenceFinalizationService` shares the stateless Core AI response
preparation boundary with foreground completion and invokes a fresh database
actor without hopping through `InferenceProcessingActor` under the scan lock.
Result and transport-error callbacks acquire one process-local terminal lease
per URLSession task before suspending; only that owner releases the task's Auth
work lease. Each callback preserves its response in a unique temporary file. A
separate scan-generation completion guard prevents a concurrent callback from
retiring the accepted owner's generation, scheduling a retry, or repeating
completion effects during persistence. Durable generation checks continue to
fence replacement work and replay after process restart.
`Services/BackgroundTransfer` owns terminal tracking, Auth quiescence, owner
validation/adoption, terminal callback routing, and URLSession delegate routing.
`Services/MediaUpload/OfflineQueueManager+UploadCompletion.swift` owns
generation-fenced upload callback accumulation and the durable
staging-to-inference handoff, while
`Persistence/OfflineQueueManager+QueuedScanExtraction.swift` owns queued-row
lookup, the main-actor live-row-to-`QueuedScanContext` route projection, and
inference-replay snapshot mapping. The projection decodes captured media once
and delegates its local-media footprint to `OfflineQueueStoragePolicy`. The
lookup throws when persistence is unavailable; it returns `nil` only when a
successful fetch proves the row is absent.
`Persistence/OfflineQueueDurableAuthorityReader.swift` similarly projects the
mirrored scan/job error markers, attempt counts, and required-video count from
one fresh throwing context.
`Services/BackgroundInference/OfflineQueueManager+InferenceRecovery.swift` owns
server-status recovery, durable result ownership, and retryable server-status
persistence. Its `InferenceHydration` sibling owns completed-result history
hydration, compatibility checks, local promotion, and cleanup before completion
effects; its `InferenceReconciliation` sibling owns the durable-authority
projection used to identify server-owned inferencing rows, and its
`InferenceRetry` sibling owns compare-before-clear poll validation, general
transport-retry persistence, and server-poll execution. The existing manager and
durability file remain the other live orchestration owners; there is no longer a
queue, sync, or URLSession aggregate.
`Core/Data/Database/BackgroundDatabaseActor+BackgroundAccountWork.swift` is the
separate persistence-only owner for background-account activation, exact-owner
validation, candidate projection, and durable retirement. It does not own Auth
or URLSession effects. Throwing scan/job reads preserve private failure context
and fail closed; a genuinely absent legacy ingestion job is created in the same
activation save as its owner marker.
`Core/Data/Database/BackgroundDatabaseActor+InferenceLifecycle.swift` separately
owns inference eligibility reads, staged/inferencing transitions, durable
generation checks, telemetry writes, and timestamp-fenced orphan recovery.
Recovery acquires candidate persistence fences in stable ID order and rereads
durable eligibility in a fresh context before mutating the batch, so newer
deletion, completion, or retry work cannot be overwritten after a wait.
`BackgroundDatabaseActor+InferenceRetry.swift` owns both retry commits. Those
persistence owners use throwing scan/job reads, support genuinely absent legacy
jobs, and keep process state, scheduling, URLSession, network, Auth, file, and
UI effects in the existing Offline Sync services. Live and offline result
commits now live in `BackgroundDatabaseActor+LiveScanPersistence.swift` and
`BackgroundDatabaseActor+OfflineFinalization.swift`; shared actor-isolated
record support and stateless record/media mapping remain separate focused
owners. The primary actor file contains only the `@ModelActor` declaration.

Across `Core/Data`, a SwiftData read failure is never equivalent to an empty
result. Production `fetch` and `fetchCount` calls do not use `try?`: failed
reads log private diagnostics and stop the related mutation, network dispatch,
or reconciliation pass. This fail-closed rule preserves genuine missing-row
compatibility while preventing storage outages from manufacturing absence.

## Native receiving ownership and legacy helpers

`SharedMediaLegacyQueueAccess` is a denial boundary for the existing queue,
job-reset, deletion, diagnostics and funding helpers. It checks queue and local
record authority, surviving consumer routes, and the reserved
`native_receiving_v1` job marker with bounded row fetches. Missing queue state
alone never downgrades a surviving native receipt. Malformed scan-job metadata
fails closed. This is not native admission or execution authority, and does not
qualify media availability. Existing shared V1 and native receiving authority
remain distinct.

Creating or resetting a scan-ingestion job requires its actual ordinary queue in
the same transaction, including `ensureScanIngestionJob`. That bridge
deliberately returns nil for missing queues; it cannot recreate a job from an
identifier. Exact recovery reads the existing admitted operation/status/outcome
and never creates new submission authority. Synchronous retry/attention/status
writers also check fresh and transaction ownership before changing queue or job
metadata. Missing-queue legacy completion remains possible only when no shared
ownership survives. Deletion checks fresh persisted ownership before task
enumeration and again after its suspension points, before clearing process
owners or cancelling tasks. Generic event pruning preserves native or ambiguous
receipts; typed native terminal release remains future work.

Background upload claims/completion/recovery, empty-media quarantine, inference
claims/retries/recovery, account-work mutation and finalization revalidate both
a fresh context and their transaction context while holding
`ScanInferencePersistenceCoordinator`. Batch writers use a canonical, sorted,
deduplicated UUID lock order. Read-only selectors filter fresh ownership without
claiming to hold that lock; the mutation boundary remains authoritative.
Synchronous MainActor Capture, job-reset, diagnostic and funding transactions
check ownership without suspending through their save. They cannot interleave
with the MainActor native owner during that interval.

Future native receiving admission, transfer and retirement must acquire this
same per-scan coordinator before their synchronous MainActor fresh validation
and save. This is a required composition precondition, not implemented native
admission or a claim that activation is ready. Legacy Auth retirement also fails
closed for nonordinary or ambiguous ownership; it cannot certify that the native
drain completed. No native executor or live owner is installed by these legacy
guards. Capture's nonvisual transaction remains synchronous; its visual refactor
remains separately owned.

Legacy funding reconciliation compares the same job creation time, generation
metadata and reservation across status/entitlement awaits. Deferred resolution
requires eligibility for both the reservation and every blocker before changing
in-memory funding. Terminal confirmation receives an explicit eligible set.
Excluded native reservations remain untouched; unknown ownership is retained as
a conservative capacity blocker even after stale local terminal state. These
checks do not authorize another AI invocation, refund an uncertain operation, or
implement native settlement. Activation remains disabled.

## How the Queue Works

### 1. Realtime Inference Mapper (`saveLiveScanRecord`)

When a user scans a subject with an active network connection, the Gemini
response cascades back from the Edge node. To persist this inference against iOS
RAM loss,
`BackgroundDatabaseActor.saveLiveScanRecord(mappedData:localImagePaths:observationContextsJSON:audioFilePaths:videoFilePaths:mediaTimeline:persistenceFence:)`
is invoked on its isolated `@ModelActor` thread. It accepts the current ordered
mixed-media timeline, the image/audio/context arrays derived from that same
source, and the exact queue-backed foreground owner. It validates that fence
under the per-scan persistence coordinator, writes both the scalar
`capturedMediaJSON` read mirror and the V41 `capturedMediaEntries` relationship
mirror, then inserts a `LocalScanRecord` and calls `modelContext.save()`.

The live mapper intentionally uses the actor's replacement helper rather than
the offline idempotent-insert helper. If the background queue already inserted a
minimal row for the same `scanId`, live persistence captures field notes and the
existing species UUID, deletes the collision row inside the actor context, and
inserts the richer live record with the current ordered media timeline.

Live visual and live non-visual persistence both acquire
`ScanFinalizationCoordinator` for the stable `scanId` before they resolve
species IDs or replace rows. This lock is shared with background URLSession
finalization. Without it, the live path and background path can save the same
unique `LocalScanRecord.id` from separate SwiftData contexts, forcing Core Data
to merge `capturedMediaEntries` during unique-constraint conflict resolution.
That relationship intentionally has no inverse, so the correct fix is to
serialize finalization per scan id rather than relying on merge-policy behavior.

### 2. Scan Submission & Immediate Durability (`submitStagedCapture` → `enqueueCapture`)

Every scan — regardless of network state or what the user does after pressing
the shutter — is made durable **at the moment of submission**, not on a
best-effort rescue later. The durable unit is now a single ordered mixed-media
timeline. Free composition permits one photo or standalone audio item plus one
optional note; Pro permits two physical media items plus one optional note, with
video remaining Pro-only. Reanalysis retains two physical slots, historical
descriptions, and one current supplement. These are client composition rules,
not a new queue schema or server media limit. The
[staged-review contract](../features-and-hardware/29-staged-capture-review.md)
owns draft readiness, attempt-bound Auto-submit, shared editing, and confirmed
discard. Unresolved capture/preparation/crop work blocks submission.

Timeline ordering comes from each staged wrapper's `addedAt` value. Images,
audio, video, and `StagedObservationContext` own that composition-only metadata;
the durable `ObservationContext` is text-only. Edits that replace media bytes,
especially manual image crops, must preserve the original `StagedImage.addedAt`
through `StagedImage.replacing(...)`; otherwise the queue can persist a
different media order than the user staged. The final owner timeline and
captured-media array order carry chronology across the wire, never a description
timestamp.

Source ownership follows that boundary. `Models/Media` owns the Foundation-only
durable `ObservationContext` and captured-media value graph.
`Capture/Staging/Models` owns `StagedCapture`, its modality wrappers,
`StagedImage`, `StagedObservationContext`, and canonical `StagedCaptureNode`
ordering. `Capture/Submission/Models` owns `CaptureSubmissionMediaTimeline`, the
aligned media projection, and the hand-written `Identify*` request/replay
descriptors consumed by live inference and offline replay. Core queue/network
code consumes those values but does not redefine their ordering or indexes.

Before that durable handoff, `prepareActiveStagedSubmission(descriptionDraft:)`
synchronously stages the current nonempty description or rejects the entire
submission while retaining the draft. Root Describe edits the same note or
reanalysis supplement, preserving its `addedAt` ordering; historical
observations stay separate. Clearing shared text removes only the current note
or supplement. `isRefinementSupplement` is ephemeral staging ownership only:
payload construction strips it and queues the unchanged text-only
`ObservationContext` plus the existing owner timeline. A failed later admission
check retains the shared draft for manual retry.

When `CaptureWorkspaceViewModel.submitStagedCapture(modelContext:)` fires:

1. Capture resolves a typed admission route before clearing staged input. Known
   offline state uses current local eligibility and selects queue-only. When
   reachability is satisfied, a no-cache/no-retry admission preview has an exact
   two-second deadline. A classified URL transport failure may also select
   queue-only when local eligibility permits; a valid denial opens the paywall,
   while cancellation, malformed/authentication/TLS, and server failures remain
   fail-closed with staged input preserved.
2. A stable `scanId` UUID and, only for a still-online foreground route, a
   foreground inference-generation UUID are generated. The scan ID identifies
   the durable capture; the generation identifies only the live attempt that
   currently owns it. A queue-only route deliberately has no foreground
   generation even if `NWPathMonitor` still reports online.
3. `enqueueCapture(imageDatas:displayImageDatas:audioFilePaths:videoFilePaths:telemetry:blurScore:scanId:observationContexts:mediaTimeline:visualMediaItems:preferredGoal:captureDate:foregroundInferenceGeneration:startSyncImmediately:onQueued:onAdmission:)`
   is called **synchronously on the main actor** after the caller-scoped
   admission preview returns and the staged-input snapshot is revalidated. No
   environment-context or provider await occurs between that revalidation and
   queue initiation. The queue wraps its work in a `.userInitiated` priority
   `BackgroundTaskWrapper`, dispatching disk writes to `FileIOActor` to prevent
   blocking the UI and ensuring the SwiftData insert completes before the
   cooperative thread pool can be preempted by an app suspension. GPS is sourced
   from `EnvironmentContextManager.lastKnownLocation` — which returns a fix only
   while current authorization allows access, then prefers the latest accepted
   accurate fix (≤30m) and otherwise uses the latest usable coarse reading.
   Negative-accuracy updates enter neither slot, and a coarse fallback is never
   promoted into the accurate cache. This lets authorized scans captured during
   a GPS satellite acquisition retain a macro-region coordinate. Weather and
   `locationName` may be absent from the initial queue record. A late
   shutter-prefetch result is merged into `OfflineQueuedScan` and submitted to
   `/update-scan-context`; background replay can still backfill missing
   historical context before its own inference dispatch.
4. The visual submit path waits for `onAdmission`, which returns the accepted
   timeline after durable insertion. Audio/video paths are remapped to unique
   queue-owned copies, and live analysis consumes those exact accepted paths. A
   definitive rejection rolls back provisional queue state/copies, shows an
   error, releases the submission lock and automatic eligibility, and retains
   the draft and original media for manual retry. After acceptance, Capture may
   clear its references and delete only its own source files. Later recovery
   belongs to the accepted scan ID, never a fresh submittable draft.
5. **Immediate Offline/Queue-Only Network Interceptor**: `submitStagedCapture`
   then synchronously evaluates `OfflineQueueManager.shared.isOnline`. If the
   device currently lacks network connectivity, or admission already selected
   the queue-only route after its bounded transport failure, the function drops
   the execution thread. It blocks the UI router from presenting the
   `"Analyzing..."` skeleton `InsightSheetView` overlay and completely skips the
   creation of the live analysis `Task` below, returning control to the
   viewfinder immediately. A non-intrusive `ToastBanner` natively informs the
   user that the scan is queued for upload, saving battery and tokens by
   recognizing that live inference would otherwise result in a network timeout.
6. Concurrently (if online, admission selected foreground, and the submission is
   an eligible live-camera still with no audio or video), a `Task {}` gives the
   pre-fetched `EnvironmentContext` (GPS + WeatherKit/geocoding, started at
   shutter press) at most **150 ms** to finish. If that grace period expires, it
   fires
   `InferenceEngine.analyze(scanId:foregroundInferenceGeneration:imageDatas:...)`
   with shutter-time coordinates, date/time, distance, and cached telemetry. The
   150 ms value bounds only the context wait; existing telemetry preparation,
   including optional LiDAR/Vision size estimation, still runs after the race.
   The late context is merged through the authenticated deferred-context
   endpoint and never causes a second identification request. This is the **live
   inference path** — it delivers results faster than the background upload +
   Gemini round-trip, directly to the open insight sheet. Before calling
   `analyze()`, the Task checks `pendingAnalyzeScanId == scanId` on the main
   actor — a property set on `CaptureWorkspaceViewModel` at scan submission
   time. If a newer scan has been submitted in the interim (overwriting
   `pendingAnalyzeScanId`), the Task returns without calling `analyze()` and the
   offline queue handles the scan independently. This replaces the weaker
   `guard isProcessing` that only detected completion (not supersession).

Captured context work has exactly one foreground consumer. Queue rejection,
queue-only admission, connectivity loss, supersession, or an unavailable
foreground generation cancels that work when no live request will use it. Only a
lookup that loses the accepted foreground attempt's 150 ms race remains for late
enrichment; its continuation retains the injected deferred-context service and
bounded telemetry inputs, not the workspace view model or full display-image
collection. That service persists locally before remote delivery. It retries a
real first endpoint failure at most once after 500 ms, while endpoint,
transport, and task cancellation are terminal and never start the retry. Primary
gallery media cancels an unrelated live-device lookup and derives its submission
context only from the imported asset's historical metadata.

Gallery images and audio-bearing or video visual submissions keep their
immediate queue-sync race. Non-visual audio/video/Describe submission follows
the same durability rule as visual capture: it commits cached telemetry
synchronously, gives optional context enrichment 150 ms only after queue
acceptance, and late-merges completed context without resubmitting media.
Gallery-specific behavior remains unchanged.

The Scan Library projects two different queue concepts. Runnable
`pending`/`uploading`/`staged`/`inferencing` rows without `queueNeedsAttention`
drive its bounded periodic refresh and automatic recovery kicks only while the
device is online and unconstrained. A pending playback video also requires the
current large-upload allowance or an explicit user-forced retry. Uploaded/staged
video remains eligible for lightweight status and inference work on an expensive
but unconstrained path. Needs-attention and path-ineligible rows remain visible
for explicit retry or deletion but must not keep polling or wake workers that
cannot advance them. The refresh task identity includes online, constrained,
expensive/large-upload, and explicit-override policy, so a satisfied-path policy
transition cancels or restarts monitoring without requiring a false offline
edge. The observable `unsyncedItemsCount` applies the same state-and-attention
predicate and therefore counts automatically runnable work, not every visible
queue record. It reads through a fresh SwiftData context so a background-actor
commit cannot remain hidden behind a cached main-context fault. Explicit retry
clears the attention fence, sends `.scanLibraryChanged`, and restarts monitoring
through a state-bearing task identity. The legacy `externalImport` state is
non-runnable, never offers an ingestion Retry action in either queue surface,
and is rejected by the retry mutation before durable state can change. The
serialized database actor enforces the same boundary after candidate selection:
upload and inference claims recheck `queueNeedsAttention` plus the persisted
retry deadline immediately before mutation, and orphan reconciliation does not
reset attention rows. Inference orphan recovery additionally fences every
candidate and performs a fresh durable revalidation after waiting. A stale
Library or worker snapshot therefore cannot bypass the explicit-retry fence.
Pending selection uses deterministic timestamp/ID ordering and pages through
future-dated retries, deferred live uploads, videos blocked on the current
network, and media-less legacy rows until the runnable-media limit is filled or
the eligible set is exhausted. Media-less rows use a separate bounded quarantine
budget, so older locally blocked or malformed rows cannot starve newer ready
work, while explicit user-forced video upload remains eligible.

`Core/Data/Database/BackgroundDatabaseActor+QueueSelection.swift` owns this
actor-isolated persistence boundary, and Media Upload's `UploadSync` is its sole
production consumer. Before scanning pages, the actor reads scan-ingestion
funding jobs once and applies the established stable tiers: complimentary Pro
and legacy rows, paid Pro, then immediate Flash; deferred Flash is not runnable.
If funding state cannot be read, selection returns no work rather than
dispatching rows under an assumed legacy tier. Empty-media quarantine re-fetches
state and media, loads any existing matching job through the shared persistence
helper, and commits scan/job/event attention state in one save. Scan/job fetch
or save failure rolls back the batch. A truly missing job remains compatible for
a legacy row, in which case the scan and diagnostic event still commit together.

The worker rechecks and, when needed, refetches after a process-local policy
change. Global server-owner reconciliation reads through the serialized queue
actor and excludes attention-paused inference rows; a cached main-context fault
cannot bypass that fence.

An eligible live visual Capture can also supply a selected standard-outing goal
as `preferredGoal`. V50 stores the two goal IDs in the scan-keyed companion
model `OfflineQueuedScanGoalHint`, leaving the released V49 `OfflineQueuedScan`
entity byte-for-byte stable. The companion row is inserted in the same
model-context transaction as the queued scan, read by foreground and background
completion paths, included in the scan-ingestion request so the insert trigger
can apply the atomic preference/progress contract, and repeated by the later
`apply_scan_progress` call when it retrieves the durable receipt. It is not
inference input and never changes upload eligibility. Camera-only still evidence
may retain the hint; gallery, audio, video, Describe, Record, refinement, and
mixed camera/gallery evidence must discard it before queue insertion.

The lightweight V49→V50 migration adds the companion entity but does not
backfill rows for queues created by V49. That release stored no selected-goal
value, so migration cannot safely infer one from current Field trip state,
cached capture context, scan content, or another mutable source.

The goal hint is a ranking preference, never an evidence override. If the saved
identification is below the applicable Possible-match boundary (75% Flash / 65%
Pro) and is not confirmed, the atomic progress receipt retains the complete hint
but issues no credit. A later confirmation or confirmed correction changes the
receipt revision, revalidates the hint, and can apply the pending goal without
resubmitting media or invoking the model again. A later confidence downgrade
follows the same trigger path and removes credit that no longer has qualifying
evidence.

For an eligible live-camera still, the live inference path owns the uplink
initially. The durable background path is handed off as soon as the inline
request body has finished sending:

- **Deferred background start**: `OfflineQueueManager` excludes the active live
  `scanId` from normal pending batches. Each URLSession attempt's
  `MerianRequestUploadDelegate` observes request-body progress and fires the
  logical completion callback when all bytes are sent.
  `InferenceLivePipelineCoordinator` sequences that callback and a two-second
  fail-safe; both retain `InferenceLiveAttemptCoordinator` independently and
  enter Offline Sync through `InferenceLiveQueueService+Live`. The callback's
  local-analysis update alone captures `InferenceLivePresentationCoordinator`
  weakly. A replayed logical request may notify again on a later attempt;
  generation-scoped queue release is intentionally idempotent.
- **Single inference owner**: recovery media may stage after that handoff, but
  `foregroundInferenceGenerations[scanId]` prevents staged replay from
  dispatching a second identification while the exact foreground generation
  still owns the scan.
- **Immediate recovery start**: request failure, connectivity loss, or app
  backgrounding releases both the upload hold and foreground inference claim.
  The suppression is process-local, so app termination/relaunch also leaves the
  durable row eligible for normal synchronization. Before a staged row starts
  background inference, it checks `/check-scan-status`; a processing/finalizing
  foreground ingestion remains server-owned and is polled instead of issuing a
  duplicate model call. A first recovery check that sees
  `finalizing / video_promotion_started` schedules one early follow-up after
  three seconds when the server has not supplied `retry_after`. Subsequent
  token-owned polls use the ordinary 15-second fallback; server-directed delays
  retain priority. This reduces the wait for a nearly completed video without
  repeatedly polling a stalled finalization at the shorter interval.

Every online live submission, including gallery, audio-bearing, video, and
text-only Describe paths, is queued before provider dispatch and registers the
same exact foreground-generation owner. Describe uses a zero-byte `.staged` row.
Only the eligible camera-still optimization defers the recovery upload; other
paths may stage recovery media immediately, but staged inference still waits
until the foreground generation succeeds or relinquishes ownership.

Current `/identify-multimodal` HTTP success is also a server durability fence:
moderation, required media promotion, primary species resolution, scan creation,
and owner-scoped read-back complete before `200`. The live path may persist and
clean up its queue row only after that response. Foreground inline images send
`imageBase64s` with an empty `r2ObjectKeys` array: a filename hint is not a
staged upload source and must never enter the promotion manifest. A retryable
`503 scan_persistence_failed` leaves the durable local queue source available.
When no owner row exists after a durable-stage failure, the queue clears
consumed staging keys and returns to `.pending` for a fresh signed upload; the
server marks the committed provider attempt failed so the stable idempotency key
can reserve a fenced metered retry. A terminal `400 observation_rejected`
follows the permanent failure path and cannot be converted into a successful
scan by owner-row recovery.

After handoff, either path can finish first:

- **Live wins**: the pipeline's live result service first persists through a
  `LiveInferencePersistenceFence`, then `InferenceLivePresentationCoordinator`
  revalidates the exact local/durable attempt before persisted-media projection
  and commits the observable result through the lifecycle and presentation-state
  owners. `InferenceLiveCompletionCoordinator` then delegates exact queue
  finalization to `InferenceLiveAttemptCoordinator`, whose injected live queue
  service calls `deleteQueuedScan` with the exact
  `ForegroundInferenceGenerationExpectation`. The generation is validated before
  and after URLSession task enumeration; only its current owner may cancel
  tasks, clear retry slots, remove the SwiftData queue row, preserve the goal
  hint as a durable progress outbox, delete queue-only inference frames, or
  preserve media adopted by the final `LocalScanRecord`. The attempt coordinator
  rechecks the complete local/durable tuple after deletion before the completion
  coordinator authorizes notifications, milestones, or hydration. Explicit
  cancellation removes the hint instead of preserving it.
- **Background wins** (user backgrounded or dismissed): the upload completes via
  the OS-managed background URLSession, `dispatchInferenceDownloadTask` issues a
  background URLSession download task for inference, and the OS delivers the
  result to `processInferenceDownloadResult` even while the app is suspended —
  firing a push notification when ready. `deleteQueuedScan` from the live path
  is a no-op if the record is already gone.
- **Local finalization lock**: both local persistence paths use
  `ScanFinalizationCoordinator` before touching `LocalScanRecord.id`. If the
  offline path waits behind a live save, it re-fetches inside the lock and skips
  insertion when the row now exists. This keeps the local SQLite store
  idempotent before Core Data's unique-constraint merge policy becomes involved.
- **Double-hit prevention**: both paths transmit the same `scanId` as
  `client_scan_id` to the Edge function. `insertScan` uses
  `.upsert(row, { onConflict: "id", ignoreDuplicates: true })`, so a second
  successful request for the same scan is silently discarded at the database
  layer.

Once queued media has been written or adopted into `URL.documentsDirectory`, a
new `OfflineQueuedScan` SwiftData record is inserted with the available
telemetry payload attached. On a successful `context.save()`,
`AppTelemetry.trackOfflineQueued()` fires a `ScanQueuedForSync` PostHog event to
measure offline usage rate. If the save fails, the main context rolls back, any
consumed free-tier quota token is refunded, and provisional queue-owned files
are deleted without dispatching sync. Caller-owned draft sources remain intact.

If cleanup encounters an orphaned hint after its queued scan was already
removed, `flushOfflineQueuedScan` deletes the companion and saves that repair.
This keeps later scan-ID reuse or correction work from observing a stale local
preference.

Queued-capture file I/O is actor-owned. `OfflineCaptureFileStore` writes image
bytes through `FileIOActor`, copies video/audio into unique `queued-*` Documents
files, and maps source paths to the accepted timeline, including video companion
audio. It does not consume caller files. Rejected inserts and failed saves clean
only the newly prepared queue-owned files through
`FileIOActor.deleteFiles(at:)`. Inline file writes/deletes on the manager's
queue path are not allowed.

Queued image bytes must already be bounded before this point. Camera, gallery,
and refinement paths stage inference-sized `compressedData` plus 2048 px
`displayData`; the offline queue must not receive original full-size library or
historical scan file bytes as `displayImageDatas`.

Temporary media cleanup has explicit ownership. Before acceptance, an enqueue
failure retains draft playback/companion sources. After acceptance, the queue
and live inference use queue-owned copies; Capture clears draft references and
may delete draft-owned sources. Confirmed discard, individual removal, and
replacement delete only draft-owned files through the existing file owner.
Historical and accepted queue media are not draft-owned. Do not delete or
enqueue again while acceptance is ambiguous; resolve the existing attempt first.

Video captures split display media from inference media before entering the
queue. `capturedMediaJSON` and `capturedMediaEntries` remain the user-facing
timeline: a video contributes one `SerializedMediaItem.video` with its playback
`.mp4`, poster thumbnail, and optional extracted-audio reference. Sampled video
frames are stored separately in `OfflineQueuedScan.inferenceImagePaths`, and
their matching `IdentifyVisualMediaItem` descriptors are stored in
`visualMediaItemsJSON`. This lets replay send every sampled frame to
`/identify-multimodal` while keeping Scan tiles, Insight previews, and Explore
sharing anchored to the single playback video item. Queue deletion treats those
sampled frames as inference-only cleanup candidates and preserves any video,
audio, or display media adopted by the final local scan.

Server finalization mirrors this split. Sampled frame URLs may remain in the
scan's compatibility image array but are not standalone canonical image rows.
Migration `20260729012153_fix_video_scan_canonical_finalization.sql` projects
the structured timeline when available and otherwise applies the legacy
standalone-image rule `max(images - videos × 5, 0)`, then requires every
projected image, playback video, and standalone audio row as exact owner-matched
ready media before completing the ingestion ledger. An offline video retry must
therefore preserve and promote its real playback key; it must not manufacture
display rows from inference frames or downgrade into a frame-only scan.

Still-image descriptors may also contain an optional normalized `focusRegion`.
The existing `visualMediaItemsJSON` field preserves it across queued upload and
replay without a SwiftData migration. `QueuedScanContext` snapshots the same
JSON so an analyzing queued Insight can render the identical region without
touching a live SwiftData model. Focus coordinates are transient and are not
copied onto completed scan records.

**UI Surface**: While a scan awaits network transit, its `OfflineQueuedScan`
record is rendered at the **top** of the Scans Library grid (`ScansGrid`) with a
dark overlay that reflects online, retry-wait, and needs-attention states.
Tapping a queued tile calls `LibraryView.openQueuedScan`. It first checks for a
completed local record to resolve the render-to-tap race; otherwise it emits a
fresh `QueuedScanContext` to `ScansSheetView`, which pushes
`InsightSheetView(presentationStyle: .embeddedInScansLibrary)` on the Scans
sheet's existing navigation path. No nested sheet is created. Queued scans are
excluded from batch-selection mode, so their IDs cannot enter the Share,
Download, or Delete pipeline.

The queued destination shares the foreground scanning layout: dynamic status
pill, `DidYouKnowCard`, Field notes, and scan information. Its phrase deck is
derived from exact queue/server state and uses the engine's generic phrases
during active inference. Only actionable queue status is added. It does not show
a separate heading, upload explainer, media-kind summary, or approximate file
size. `QueuedScanSnapshot` and `QueuedScanContext` still copy retry metadata,
captured media, telemetry, and approximate bytes so routing, recovery, and
diagnostics remain safe after SwiftData rows are updated or deleted.
`OfflineQueueStoragePolicy` performs the local file inspection and supplies the
byte value before either snapshot is created; the shared Models value itself is
effect-free. Insight's media-presentation owner separately restores persisted
focus descriptors when mapping the context to `ActiveScanMedia`.

Two presentation refresh loops have different scopes. While eligible queued
tiles exist, `ScansShellViewModel` asks `ScansShellDataStore` for fresh value
snapshots every 1.5 seconds to work around dropped presented-sheet SwiftData
notifications. While a queued Insight is visible, `QueuedContentView` reads the
exact row through a fresh `ModelContext` every second to update queue state and
retry presentation. Neither loop owns retry scheduling or pipeline authority,
and unchanged values remain silent. One safe presentation resolver maps stable
queue/server codes to customer reasons and never renders
`queueLastErrorMessage`. Future online deadlines show a live countdown plus
**Retry now** when another attempt can help. Offline rows explain that retry
resumes with connectivity and show neither a numeric countdown nor a **Retry
now** action. Local navigation such as **View plans** may remain available
because it does not attempt network recovery. Elapsed deadlines show no helper
or retry action because the analyzing state already communicates the attempt.
Consent, entitlement, missing-media, retry-limit, and terminal states use
category-specific copy or actions. A manual retry clears persisted backoff and
resets the bounded automatic attempt counter under the same scan UUID before
entering the same atomic claim path. Description-only staged work receives the
same fresh budget. A known cloud-complete result preserves its owner-result
recovery marker and never re-enables provider dispatch.

**Value-Type Snapshot Pattern** — `ScansGrid` never holds a live
`OfflineQueuedScan @Model` reference. When
`ScansShellDataStore.queuedSnapshots(in:)` fetches pending or needs-attention
scans, it immediately maps them to `[QueuedScanSnapshot]` value-type structs
while the objects are live. `LazyVGrid` renders tiles from this snapshot array —
after `context.delete(scan)` fires, no grid tile can access a zombie `@Model`
attribute. When the user taps a queued tile, a fresh `OfflineQueuedScan` is
fetched and snapshotted into `QueuedScanContext` (a richer value type with all
telemetry and queue fields) by the Offline Sync persistence projection before
the queued route is appended. That route retains the value snapshot through
queue deletion and completed-result handoff. `QueuedScanSnapshot.gridId` returns
`"q_\(id)"` to prevent duplicate `ForEach` keys against `LocalScanRecord` tiles
that share the same UUID. `ScanQueueState.isManualRetryEligible` is the single
basic state/deadline rule used by both queued value types; mutation owners still
re-fetch the live row, and the Insight presentation resolver may further
suppress retry for offline or reason-specific states.

**Failed-row retention (`purgeSoftDeletedRecords`)**: Terminal `.failed` (raw
value 5) rows are not all disposable. Rows marked `queueNeedsAttention == true`
remain visible so the user receives a safe explanation and only the action that
can help. Online transient or retry-limit rows may offer **Retry now**;
entitlement rows may offer **View plans**; consent, missing-media, auth,
validation, and terminal rows retain their dedicated explanation without a
misleading retry. Non-actionable failed rows are purged periodically. The purge
rebuilds paths through `CapturedMediaSnapshot` so image, audio, video,
thumbnail, and extracted-audio cleanup all follow the same canonical media
timeline. File removal happens after the SwiftData save via
`FileIOActor.deleteFiles(at:)`, keeping the database state authoritative.
`Services/QueueMaintenance/OfflineQueueManager+QueueState.swift` owns the live
count, tombstone, and main-context flush mutations;
`Services/QueueMaintenance/OfflineQueueManager+QueueDeletion.swift` owns
persistence-fenced explicit deletion and purge. Their shared offline-job and
Field Trip goal-hint lookups live under `OfflineSync/Persistence`, so the split
does not expose manager implementation helpers.

**The Circuit Breaker (`CircuitBreakerManager`)**: If repeated HTTP errors or
timeouts cross a threshold, the circuit "trips", routing all new captures
straight to the offline queue and bypassing useless network connections for a
guaranteed zero-latency shutter experience.

**Serialized Funding Admission and Advisory Flash Meter**: The observable
entitlement booleans drive presentation only. Before capture code writes files
or starts foreground inference, `insertAndPersistRecord` and
`enqueueNonVisualCapture` synchronously claim one account/scan-keyed
`ScanFundingReservation` on `@MainActor`. Its class is paid Pro, locally
reserved complimentary Pro, immediate Flash, or deferred Flash with earlier
complimentary blocker scan IDs. Verified server availability is reduced by all
unresolved local complimentary and conservative legacy blockers, so one stale
remaining credit cannot admit multiple queued Pro scans.

`Services/CaptureAdmission` owns that durable admission and its stateless local
file staging. Its internal `OfflineCaptureFileStore` is consumed only by
`OfflineQueueManager+CaptureEnqueue.swift`; other OfflineSync owners cannot turn
it into a parallel persistence entry point. `Services/Funding` separately owns
reservation restoration, server reconciliation, and proven pre-dispatch release;
capture admission calls its existing manager API without duplicating funding
policy. The admission architecture suite enforces this consumer allowlist.

`IdentificationEvidenceAllowance` makes one non-video photo or standalone audio
clip plus at most one note, or one description alone, Flash-eligible. Additional
physical media, multiple descriptions, video-derived evidence, and refinement do
not gain Free eligibility. Unfunded Pro-only work opens the upgrade flow and
does not enter the queue. Recipient preflight and server admission apply the
same evidence rule; [the allowance contract](./18-complimentary-pro-scans.md)
remains authoritative for funding precedence. Immediate and deferred Flash
claims reserve the separate advisory daily meter at enqueue time; if it is
exhausted, admission fails before durable capture. If queue persistence fails,
the context rolls back, any Flash token is refunded, the local funding claim is
released, and only provisional queue-owned copies are cleaned up. Draft sources
remain available for retry. `AppTelemetry.trackOfflineQueued()` is not fired for
rejected work.

Funding is persisted as `funding_reservation` in the scan job metadata beside
`inference_generation`; generation handoff removes only its property. Relaunch
restores nonterminal reservations. Active pre-protocol-3 jobs without funding
metadata remain potential complimentary blockers unless
`funding_reservation_released: true` durably proves a prior local release. A
proven pre-dispatch local failure writes that marker before releasing memory
state or the advisory token. If the save fails, capacity remains blocked.
Ambiguous network outcomes remain reserved. A manual retry of a released job
derives eligibility from the persisted media timeline and performs a fresh
synchronous funding claim before re-entering automatic work.

Locally complimentary-reserved scans dispatch first. Deferred work cannot run
foreground inference or dispatch until one bulk owner-scoped status lookup per
scheduler pass establishes earlier blocker states. All `held`/`consumed`
blockers safely choose immediate Flash. A released or absent terminal blocker
requires a fresh entitlement snapshot and may promote the later scan to
complimentary Pro; newly paid proof promotes it to paid Pro. A terminal
`consumed` status also remains blocked until a subsequent successful entitlement
refresh proves the installed balance includes settlement. Reclassification is
persisted before dispatch and paid/complimentary promotion refunds the
optimistic Flash token.

This remains advisory rather than provider authorization. On upload, Edge uses
the stable scan UUID as its idempotency key and atomically reserves database
UTC-day/user/IP quota and any required lifetime hold before Gemini. A modified
client or cleared `UserDefaults` cannot bypass that boundary. Provider attempts,
including non-biological outcomes or malformed responses, consume the server
reservation; only a proven pre-provider no-op may refund it. Provider failures
move to a charged `failed` state so a later same-scan retry can make a newly
metered attempt; an abandoned pre-provider reservation expires and is
automatically refunded. The non-biological correction entry point may bypass the
Pro-only reanalysis feature lock, but replacement capture follows normal paid →
complimentary → Flash selection and limits. Success reconciles local funding
from both authoritative `plan_used` and `credit_consumed`; `pro_complimentary`
with `credit_consumed = false` releases the local assumption.

The entitlement verification, original-analysis linkage, and hold-settlement
rules are canonical in
[Three Complimentary Pro Scans](18-complimentary-pro-scans.md).

### 3. Network Awakening (`NWPathMonitor`)

The `NWPathMonitor` instance listens to the network stack continuously. The
manager records satisfied, constrained, and expensive state on the main actor; a
change to any of those values is meaningful even when connectivity remains
`.satisfied`. Eligible changes debounce for **3,000 ms** to let the OS
networking stack fully settle before processing. The 3-second window covers the
typical WiFi → cellular → WiFi handoff sequence, which fires 3–4 `NWPathMonitor`
events within ~2 seconds — the 1-second window previously fired sync on the
first cellular `satisfied` event before the preferred interface was fully
associated.

Low Data Mode cancels the process-local persisted wake, all automatic drains
refuse a constrained path, and the background URLSession disallows constrained
network access. A later constrained → unconstrained change creates a new drain
even though the path stayed satisfied. Expensive but unconstrained paths may
continue eligible small image/audio work; playback-video rows remain pending
unless explicitly user-forced. An expensive → unmetered WiFi change likewise
wakes those blocked video rows. The same live values stop the Scan Library's
periodic refresh while all visible rows are path-ineligible and restart it when
work becomes eligible. The worker rechecks path policy after every actor
fetch/refetch and once more after Auth/filesystem preparation immediately before
its atomic pending → uploading claim, so an async suspension cannot dispatch a
video from a stale permissive snapshot. Immediately before each background task
resumes, dispatch rechecks online, constrained, expensive, and explicit-override
state. Every final PUT request disallows constrained access; every request
belonging to a non-forced playback-video scan also disallows expensive access at
the transport layer. This prevents an already-created mixed-media WiFi manifest
from partially continuing over cellular after a later handoff. Standalone
image/audio requests may still use an expensive unconstrained path.

Automatic inference request preparation, delayed status probes, server-ingestion
polls, retry callbacks, and orphan-status reconciliation revalidate that same
online-and-unconstrained predicate after every suspension and immediately before
their next network entry. Completed-owner recovery rechecks again before
targeted or fallback historical hydration and before persisting another local
recovery attempt. A satisfied-path change into Low Data Mode therefore does not
issue a foreground status/inference/history request or spend retry budget; the
durable row is reclaimed when an eligible path wakes the queue.

Connectivity restore now enters through `OfflineJobScheduler`. The scheduler is
the durable control-plane facade; it delegates scan ingestion to
`OfflineQueueManager`, cloud deletion to `PendingCloudDeletionTask`, and
collection sync to a coalesced `OfflineJobRecord`. Existing executors remain in
place, but retry ownership is no longer process-local: each job stores attempt
counts, last errors, next-run times, server status/stage, and user-attention
state in SwiftData.

The native scheduler's `DrainOperations` value preserves the existing dispatch
order: funding reconciliation, pending uploads, inference replay, Field trip
progress, cloud deletion, then collection sync. It arms the next persisted wake
before awaiting those effects and re-evaluates it after dispatch, so a suspended
drain does not delay a future retry. Fresh scheduler instances can inject inert
operations without replacing the production singleton. Those dispatch-policy
tests are separate from durable queue and provider-replay tests; see the
[Core Data ownership guide](../../apps/ios/Merian/Core/Data/README.md#offline-scan-durability-boundary).

The persisted date is an eligibility boundary, not an operating-system timer.
`OfflineJobScheduler` therefore selects the earliest active
`queueNextRetryAt`/`OfflineJobRecord.nextRunAt` and creates one token-fenced
process-local wake. It rebuilds that wake after every retry-date write, on
connectivity restoration, on each foreground activation, and when a queued
Insight opens. Attention-paused rows are excluded. A stale date wakes after a
bounded one second. The cloud-deletion discovery deadline is temporarily
excluded while its drain holds the single-flight latch and rearmed on release,
as described in
[cloud deletion tasking](#2-cloud-deletion-tasking-pendingclouddeletiontask). An
atomic upload/inference claim clears both the scan and job deadline before
dispatch so a stale label or second claim cannot survive. Connectivity loss
cancels only the ephemeral wake; the durable date recreates it after reconnect.
If iOS suspends or terminates the process, exact wall-clock execution is not
promised—the foreground/reconnect drain immediately re-evaluates all elapsed
dates.

When a collection job drains, `CollectionSyncService` holds one account-work
lease across local projection, remote replacement, and acknowledgement commit.
`BackgroundDatabaseActor.collectionSyncSnapshots()` fetches only non-Favorites
`ScanCollection` rows and prefetches their direct inverse `scans` relationships.
It emits sorted scan IDs for deterministic retries; it does not page through the
full `LocalScanRecord` table. The service revalidates the lease before dispatch
and after the response, while `MerianNetworkClient+Collections.swift` owns the
exact wire mapping and request. The `sync-collections` Edge function compares
that desired snapshot with current membership and writes only the server-side
delta. A fresh database actor then purges only rows still marked for deletion,
preserving a collection reactivated while the request was in flight. Collection
sync explicitly defers classified-401 session recovery to its durable retry
boundary. Starting recovery inside this task would make Auth quiescence await
the collection task and its outer lease while that task awaited the same
recovery. The accepted-result funding owner's bulk status probe applies the same
rule while retaining its settlement lease. Those failures therefore return to
durable scheduling and may retry after Auth stabilizes; endpoints without an
outer quiescence-owned lease keep ordinary classified-401 recovery. Before the
service or its network adapter starts, the manager must fetch the coalesced job
and commit its `.running` claim. A fetch or save failure leaves the job
conservatively pending, clears the process-local syncing latch, and starts no
remote work.

### 4. Background Processing & Batch Uploads

The manager guards against expedition mode, connectivity, and an in-flight sync
before proceeding. Every scan in the queue at this point has already passed the
quota check and had its token consumed at enqueue time — `syncPendingScans` has
no quota involvement and uploads all queued scans unconditionally.

`SyncStateManager.shared.beginSync(itemCount:generation:)` is called to
transition the shared state machine to `.uploading(count:)` and broadcast the
exact batch volume to the UI. The generation is the same UUID stored on the
active upload batch and encoded into every URLSession upload task created by
that batch.

Batch sizing is divided by responsibility:

- **`OfflineQueueBatchPolicy.pendingScanFetchLimit`** (50): maximum runnable
  `OfflineQueuedScan` records returned per cycle by
  `BackgroundDatabaseActor.fetchPendingScans(limit:)`. The focused
  queue-selection actor extension may inspect additional deterministic pages to
  move past future-dated retries, deferred live uploads, and network-blocked
  videos.
- **`OfflineQueueBatchPolicy.uploadBatchSize`** (5): maximum scans considered
  for R2 staging per cycle. Selection scans the full bounded runnable window,
  skips empty rows and non-fitting combinations, and admits later work that
  still fits. A malformed empty `.pending` row becomes needs-attention rather
  than remaining an invisible queue blocker; its serialized quarantine rechecks
  state and media before committing queue/job/event state. The selected scan
  batch is additionally capped by
  `MediaStagingContract.maxUploadItemsPerRequest` to the `generate-upload-urls`
  limit of 8 media files total. A video contributes five sampled inference
  frames, one playback clip, and optional companion WAV; a separate audio
  capture can use the eighth slot. Selection also enforces the combined per-kind
  limits across scans before requesting signed URLs.
- **`MediaStagingContract.maxAudioItemsPerRequest`** (2): maximum audio files in
  one upload-signing request, matching the Edge parser and the documented
  cross-language contract in
  `docs/contracts/media-staging-upload-manifest.json`. Ordinary inference audio
  is `audio/wav` only. `audio/mp4` is reserved for a deterministic
  `scan_share_restore` request whose filename ends in `.m4a`.
- **`MediaStagingContract.maxImageItemsPerRequest`** (5): maximum images in one
  signing request. The eight-file aggregate cap does not increase this image
  limit.
- **`MediaStagingContract.maxVideoItemsPerRequest`** (1): maximum video files in
  one upload-signing request, with `video/mp4` as the canonical queued content
  type. New Pro video captures prefer a compressed 720p playback clip of roughly
  3 MB before upload while retaining the 12 MB hard cap for capture-time
  bounding, compatibility, and fallback when export is slow or unavailable.

Before upload tasks are dispatched, `MediaStagingContract` builds the canonical
staging manifest: sanitized filename, deterministic
`staging/{userId}/{fileName}` object key, media kind, content type, byte size,
client scan id, media role, file URL, and upload task description. It also
validates the local media budget before any scan is promoted out of `.pending`:
staged images must stay within the edge's 5 MB image fetch budget, staged audio
must stay within the 2.7 MB raw audio budget, staged video must stay within the
strict video byte budget, and a signing batch may include at most 2 audio files
and 1 video file. Records that fail this preflight move to `queueNeedsAttention`
instead of being marked `.uploading`.

Audio admission has an additional local-source contract. New inference queue
rows accept only existing, bounded local `.wav` files that decode structurally
as supported PCM/Float WAV; URL-scheme, M4A, missing, and extension-spoofed
sources fail before funding or persistence. Immediately before an inline
foreground request, the network client repeats the existence, combined-budget,
and structural checks. The Edge signer independently limits ordinary audio to
`audio/wav` and binds audio MIME type to the canonical `.wav`/`.m4a` extension,
so a declared MIME/extension mismatch cannot obtain a signed upload. Presigning
cannot inspect the future object body; after upload, Identify fetches the
bounded object and verifies its RIFF/WAVE structure before provider dispatch,
rejecting an extension-only content spoof at that boundary.

The queue does not convert persisted inference audio. A source- and
release-history audit found no supported iOS queue producer that wrote M4A:
standalone capture and video companion tracks have used local WAV files from
their initial implementations. Watch capture still writes M4A, but there is no
supported watch-to-iOS queue receiver. Historical Explore publication playback
and restore are separate from inference admission and retain their own M4A
compatibility.

Unexpected non-WAV queue rows therefore fail closed instead of entering a
speculative migration state machine. Pending upload preflight rejects them
before signing. A surviving background upload callback checks the persisted
media snapshot and quarantines the row before durable `.staged` finalization;
staged replay applies the same needs-attention transition before dispatch. The
storage-aware, manifest-only decision belongs to
`OfflineSync/Policies/QueuedInferenceMediaPolicy.swift`, not the persisted media
model; byte inspection remains staging-owned. Documents storage accepts only
relative, scheme- and host-free paths without parent traversal. Absolute storage
accepts a slash-rooted path or a credential-free local `file://` URL whose host
is absent or `localhost`; remote storage is rejected even when its suffix is
`.wav`. The serialized `.staged` → `.inferencing` actor claim is the final fence
and refuses unsupported or remote audio references. The user-visible row remains
available for retry or cancellation with the stable `queued_media_invalid`
diagnostic. A completed cloud-result marker in either durable authority outranks
this local-media failure: quarantine preserves that marker and funding evidence,
and manual retry returns to result hydration without dispatching the provider
again. The released V49+ `queueSchemaRepairGeneration` property remains in V51
as an inert compatibility field; removing it requires a separately planned
SwiftData schema migration.

The locally predicted owner segment is planning data, not server authority.
`/generate-upload-urls` derives its owner from the authenticated request, which
may lazily replace a device identity with an anonymous-user UUID. The queue
validates the complete returned manifest and signed paths, requires one
canonical server owner, and carries each exact returned key in the background
task description. A malformed or partial response starts no PUT and returns the
claimed scans to `.pending`.

Signing registration is idempotent on the authenticated owner, client scan UUID,
and deterministic object key. If the first HTTP response is lost after its
`scan_media_assets` rows commit, a retry returns the same row and upload-session
IDs instead of creating another active staging generation. A retryable failed
row reactivates with its original session; terminal, completed, or
media-incompatible rows fail closed for normal queue uploads. Completed scans
have one separate, fail-closed exception for a deterministic
`scan_share_restore` request. The same exception applies to an exact
authenticated-owner `failed_terminal` job only when its server-written
`terminal_reason_code` is `replay_exhausted`, or when exact
`media_reconciliation_abandoned` is also backed by matching composite
dead-letter/quota/media-lifecycle proof. Current/later policy,
pre-result/unproven abandonment, legacy-unknown, arbitrary terminal,
moderation-rejected, moderation-pipeline-failed, and ordinary queue signing
remains closed. A fresh unrestricted scan lookup must confirm the active
authenticated-owner row or prove it absent for guarded reconstruction;
tombstoned and foreign rows reject signing. The offline queue never sets that
purpose. The database enforces one active staged row for that identity, and the
parser rejects duplicate filenames (including legacy names that sanitize to one
key) before signing. New ledger rows use a per-scan media slot, so retrying one
scan alone does not change its recorded order. Signing calls are composable
subsets: a foreground inline generation may have no staged sources while its
queued recovery later adds them, and live video may sign separately from queue
frames/audio/video for the same scan. Existing unrequested rows do not define an
immutable full manifest. Edge code bounds the combined active staged/processing
capture-key set at eight and ignores historical promoted rows when a completed
scan needs a later restore. A database trigger takes an owner-scoped transaction
advisory lock before enforcing the eight-row cap on `status = staged` rows, so
concurrent disjoint staging subsets cannot evade it. The Edge preflight also
counts unrequested `processing` keys; an explicitly requested processing row
remains a registration conflict.

After that preflight, the focused
`Database/BackgroundDatabaseActor+UploadLifecycle.swift` persistence owner uses
`BackgroundDatabaseActor.markScansAsUploading(scanIds:)` to atomically
transition only the valid selected scans from `.pending` to `.uploading`, save,
and return the set of scan IDs it actually claimed. `syncPendingScans` signs and
dispatches only files belonging to those claimed IDs. If the scan fetch,
matching-job fetch, or save fails, it rolls back the complete batch and returns
an empty set, leaving the queue in `.pending` for a later retry rather than
launching URLSession uploads whose state was never persisted. A successful job
lookup returning no row remains supported for legacy scans. This means
`fetchPendingScans` can never re-dispatch the same scans after an app restart —
the persistent state machine eliminates the need for an in-memory
`activeScanUploadIds` set that would be lost on process death. Each local media
file is streamed directly from `URL.documentsDirectory` to
`URLSession.uploadTask(with:fromFile:)`. Every image, audio, and video upload
uses the exact response-declared `Content-Type` and `Content-Length` headers.
These must match the values baked into the Cloudflare R2 pre-signed URL by the
`generate-upload-urls` Edge function; its signed-header set is
`content-length;content-type;host`. `ScanUploadItem` retains the size used when
signing. The queue re-stats the file immediately before PUT task creation and
discards/re-signs the URL if that size changed. The Edge function now consumes
the full `files` manifest (`fileName`, `mediaKind`, `contentType`, `sizeBytes`,
`clientScanId`, `mediaRole`) instead of inferring type from extensions, creates
staged `scan_media_assets` rows for scan media, and validates the
manifest—including a positive, nonzero size for every structured file—before
signing. The OS background session owns byte transmission from here, handling
interruption and resume transparently. The scheduled `replay-scan-ingestion`
worker can later retry staged media/audio/video or description-only scans whose
`scan_ingestion_intents` are resumable, so an app exit after successful upload
does not leave the phone as the only recovery path. The scheduled
`reconcile-scan-media-assets` worker can repair stale staged media when the scan
row already exists, or clean abandoned upload-session objects after their TTL.
Before cleanup, reconciliation checks the server `scan_ingestion_jobs` row keyed
by the same user and `client_scan_id`: active leases and future `retry_after`
windows keep staged media pending, repaired scans complete only through the
shared claimed-key and canonical-media finalization transaction, and abandoned
media records a structured terminal reason for status polling. Inline foreground
requests still depend on the iOS queue because raw media bytes are not stored in
replay intents. Queue diagnostics can be exported through
`OfflineQueueManager.writeQueueDiagnosticsExport(eventLimit:)`; the JSON
contains jobs, redacted scan queue metadata, and bounded event rows only. This
internal exporter is not exposed in Settings. The artifact binds that evidence
to the app version/build and embedded source revision/fingerprint/state. It
never contains raw media paths or payload contents, descriptions, Field notes,
location/GPS, raw metadata, or arbitrary free-form error/event messages.
Retained error codes and server status/stage values must match the canonical
lowercase machine-token grammar or they are omitted. The support schema
currently declares `formatVersion: 1`. Jobs, scans, and events are each capped
at 500 rows, and event requests are clamped to 1...500 even when an internal
caller supplies zero or an unbounded integer. The export uses complete data
protection at rest.

**`MediaStagingContract` + `ScanUploadItem`** (defined in
`OfflineSync/Policies/MediaStagingContract.swift` and
`OfflineSync/Models/MediaStagingModels.swift`): The flat arrays previously used
to pass per-image metadata (`fileNames`, `fileURLs`, `scanIDs`, `imageIndices`)
have been consolidated into a typed staging manifest. Each `ScanUploadItem`
carries `scanId`, `uploadIndex`, `mediaKind`, `localPath`, sanitized `fileName`,
`fileURL`, `contentType`, expected `objectKey`, and a `StagingUploadFile`
request DTO carrying `sizeBytes`, `clientScanId`, and `mediaRole` together,
eliminating the class of flat-index bug where indexing into parallel arrays at
position `N` could silently return mismatched values for mixed-media batches.
New URLSession upload task descriptions use
`upload_v2|{ownerUUID}|{scanId}|{uploadIndex}|{syncGeneration}|{serverObjectKey}`
through the same contract, preserving scan IDs that contain underscores, binding
each callback to its originating batch and authenticated account, and carrying
the authenticated destination through suspension. The parser still accepts the
earlier three-, four-, and five-part `upload|...` forms plus the legacy
underscore form for OS-owned tasks created by an older app build. Legacy
callbacks recover and validate the key from the signed request path. Before
signing, local validation rejects duplicate sanitized filenames or object keys,
including collisions produced by distinct local path spellings. Staged image
roles are a signing-time hint; final user-visible media still comes from the
saved `captured_media` manifest and ready `scan_media_assets` rows. The focused
source boundaries are inventoried in the
[Offline Sync README](../../apps/ios/Merian/Core/Data/OfflineSync/README.md).

Connectivity, constrained-path policy, live-upload ownership, and playback-video
cellular eligibility are rechecked immediately after the serialized database
claim as well as before it. A claim invalidated while the actor was suspended is
returned to `.pending` together with its durable ingestion job in one save,
without incrementing retry budget or recording a transport failure. The same
exact-claim release runs if signing fails after a connectivity/policy handoff or
if no upload task was created. Claims from a newer timestamp-fenced generation
and scans with a live URLSession task remain untouched.

Dispatch treats one scan manifest as one logical transport unit. All signed
destinations and local sources for that scan are validated first; then every
member task is created and resumed in one main-actor turn, or none are. A path
update cannot therefore interleave task creation and leave a generation waiting
forever for a sibling callback from a PUT that never existed. Once resumed,
transport-level constrained/expensive flags stop a later handoff, and the exact
successful-key accumulator still prevents partial completion from advancing to
analysis.

Upload retry accounting is scan-generation scoped, not file scoped. Each
successful callback contributes its exact key to the generation accumulator but
does not clear `queueAttemptCount` or the last durable error. Those fields reset
only after the accumulator proves the complete expected manifest succeeded and
the same actor save persists the exact keys plus `.staged`. If the queue/job
read is unavailable, an already-staged manifest differs, or persistence fails,
the callback cannot dispatch inference; replay uses only the durable row. If one
sibling succeeds and another repeatedly fails, each new generation therefore
advances normal backoff and eventually reaches the bounded needs-attention state
instead of restarting forever at attempt one.

Upload completion obtains that replay value through the single throwing
`extractedQueuedScanData(scanId:)` owner. A failed read restores the persisted
scheduler wake and returns; it is not reported as missing metadata. Background
inference completion uses the same lookup and commits the normal durable retry
path on failure. Only a successful fetch that returns no row is treated as work
already removed by another completion path.

Server completion is also not a retry-reset boundary by itself. Status `found`
starts exact-owner local hydration and promotion but does not clear attempt
count, backoff, or last error first. If targeted or full historical sync fails,
the queue remains server-owned and `.inferencing`; it advances that same durable
history and schedules local-recovery polling without becoming eligible for
another provider request. The exact-owner `found` observation is persisted
before hydration, so a relaunch or later unavailable/inconsistent status probe
cannot make orphan reconciliation reset the row to `.staged`. The latest server
status remains intact. The bounded retry limit pauses recovery for explicit user
retry instead of polling forever. That manual retry preserves the exact-owner
fence and performs owner-result recovery only; it cannot re-enable provider
dispatch during a temporary status outage. Successful local recovery deletes the
queue row.

A deterministic row decode failure is handled separately from those transient
paths. The targeted fetch returns `contractMismatch`, skips the expensive full
history fallback, and persists `server_result_local_recovery_contract_mismatch`
as needs-attention on the first attempt. That code deliberately shares the
completed-result prefix, so relaunch, orphan reconciliation, and manual retry
continue to treat the scan as server-owned and can never redispatch Identify.

An exact PostgREST `PT426` / `client_update_required` response produces a
separate `clientUpdateRequired` outcome after the account-lease check. It skips
full-history fallback and records `server_result_local_recovery_update_required`
as needs-attention. The shared update coordinator pauses subsequent history
reads for that account and installed build. Same-build manual retry reopens the
update prompt without claiming funding or resetting attempts. A changed
installed release/build lets history retry automatically; saved identification
scans require explicit retry from Scans. Completed-result retries retain server
ownership throughout.

**`ScanQueueState` enum (SchemaV33)**: `OfflineQueuedScan` uses a single
`scanStateRaw: Int` column (added in V32→V33 custom migration, replacing the old
`isUploaded: Bool` + `isDeleted: Bool` pair) to encode all pipeline states:

| State          | Raw Value | Meaning                                                                                                                                                    |
| -------------- | --------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `.pending`     | 0         | Awaiting upload to R2                                                                                                                                      |
| `.uploading`   | 1         | URLSession task dispatched, bytes in transit                                                                                                               |
| `.staged`      | 2         | All upload-backed media confirmed in R2; awaiting inference. Describe-only scans also enter `.staged` directly because they have no media bytes to upload. |
| `.inferencing` | 3         | Background URLSession download task dispatched to the unified inference edge path (`/identify-multimodal` for current app traffic)                         |
| _(reserved)_   | 4         | —                                                                                                                                                          |
| `.failed`      | 5         | Terminal — tombstoned, awaiting purge                                                                                                                      |

Each HTTP 200 callback records its exact server-issued object key in a
generation-scoped successful-member accumulator. Once no active sibling task
remains and that accumulator exactly covers the queued media manifest,
`BackgroundDatabaseActor.markScanAsStaged(scanId:r2Keys:)`, implemented by the
same focused upload-lifecycle persistence owner, atomically persists the
confirmed R2 object keys into `stagedR2Keys: [String]?` and transitions to
`.staged`. A task disappearing from `URLSession.allTasks` is only evidence that
transport work stopped; it is not evidence that the upload succeeded. Storing
the keys at upload time eliminates the auth-expiry 403 edge case that occurred
when keys were reconstructed from the current session UUID at inference time — a
session that may have expired hours later.
`Services/InferenceReplay/OfflineQueueManager+InferenceReplay.swift` owns
`replayInferenceForUploadedScans()`. It queries for `.staged` scans and
re-enters them through
`Services/BackgroundInference/OfflineQueueManager+InferenceDispatch.swift` using
the persisted keys.

The transition returns a durable `ScanStagingTransitionOutcome`; HTTP success is
not itself permission to start inference. Only `.staged` or `.alreadyAdvanced`
may continue to the generation-aware inference claim. `.retryRequired` keeps the
current completion evidence fenced until the delegate envelope releases its
callback token, then the timestamp-fenced orphan pass resets a row that is still
`.uploading` to `.pending` and restarts signing. `.discarded` clears the
in-memory manifest without resurrecting a missing, failed, or external-import
row. Likewise `updateQueuedScanForRetry` returns an attempt only after its queue
and job changes save; callers distinguish a failed durable schedule from the
bounded in-process retry wake.

**Audio, video, and non-visual scans**:
`OfflineQueueManager.enqueueNonVisualCapture` enters audio-bearing records at
`.pending` so their local audio file is uploaded through the same background R2
staging phase as images and videos. Description-only records enter `.staged`
directly because they carry no media bytes. Video captures can attach an
extracted Int16 PCM WAV track to the persisted video item; queued replay uploads
that track as audio inference input while keeping the user-facing media timeline
as one video item. `dispatchInferenceDownloadTask` splits persisted staging keys
into image `r2ObjectKeys`, audio `audioR2ObjectKeys`, and video
`videoR2ObjectKeys`, derives `observation_contexts` and `audioMediaItems` from
the canonical media timeline, passes video frame counts for telemetry/token
accounting, and routes replay through
`MerianNetworkClient.buildMultiModalRequest(...)` without building a large
inline audio body.

Standalone audio begins a pinned environment-context lookup when recording
starts, but `submitNonVisualCapture` never waits for it before inserting the
durable queue row. The first record uses `lastKnownLocation` and immediate
capture telemetry. After acceptance, the prefetched or fallback context gets a
150 ms grace for the live request; a later result updates the same local row and
`/update-scan-context` without another identification. The eventual
`LocalScanRecord` can therefore share enriched GPS, `locationName`, weather, and
capture-time context while durability remains independent of
WeatherKit/geocoding. Queue-only routing or failure to retain a foreground owner
cancels an unconsumed lookup instead of leaving recording-time work alive. This
is required for later Explore publication because post-level location sharing
can sanitize an existing label but cannot derive a text label from coordinates
by itself.

For video scans, `MerianNetworkClient.uploadStagedVideoFiles` is strict: every
requested local `.mp4` must resolve from an absolute path, `file://` URL,
Documents filename, or temporary filename, and every upload must succeed. The
foreground path no longer converts a video upload failure into
`videoR2ObjectKeys: []`; it throws and lets the already-durable queue retry. The
same rule applies on replay: a scan that began as video must reach the backend
with a durable playback video key, not as sampled frames alone.

The foreground method lives in
`Core/Network/Media/MerianNetworkClient+MediaUploads.swift`; its immutable
`StagedVideoUploadPlan` owns local-file resolution and pre-signing limits.
`Endpoints/MerianNetworkClient+MediaStorage.swift` owns the shared signer, not
queue admission, whole-response validation, background tasks, or retry
scheduling. The queue retains those responsibilities and exact account/key
binding. See the
[Network ownership guide](../../apps/ios/Merian/Core/Network/README.md#media-storage-and-upload-ownership)
and
[integration checklist](../../apps/ios/Merian/Core/Network/README.md#media-storage-integration-checklist).

**Distributed lock (`tryClaimForInference`)**: Before any inference pipeline
starts, the persistence-only
`Database/BackgroundDatabaseActor+InferenceLifecycle.swift` owner implements
`BackgroundDatabaseActor.tryClaimForInference(scanId:)` as an atomic
`.staged → .inferencing` transition. It returns `false` if the scan is already
`.inferencing`, preventing two concurrent pipelines from racing for the same
scan. A matching-job fetch failure fails closed; a genuinely missing legacy job
is created in the same claim save. This replaces the in-memory
`activeScanUploadIds` set which was lost on process death.

**Generation ownership and ABA safety**: Durable queue state prevents duplicate
claims across processes, and the winning inference UUID is persisted in the
scan-ingestion `OfflineJobRecord.metadataJSON` in the same save as
`.staged → .inferencing`. In-memory generations and slot tokens provide an
additional callback fence, but they are not the persistence authority:

- An upload batch receives one UUID before its background wrapper starts.
  Expiration, URL-generation failure, zero-task completion, and URLSession
  delegate teardown call `finishUploadSync(generation:)`. That method clears
  `isSyncing`, `syncTask`, and UI upload state only when the UUID still matches
  `syncGeneration`. Each successfully claimed scan also retains its latest
  upload generation after preparation ends; a delayed callback from an older
  batch is rejected even after the replacement batch has already finished.
- A scan receives a single-flight inference preparation UUID before
  `.staged → .inferencing`. `ScanInferencePersistenceCoordinator` serializes
  claims and retry retreats for that scan across independent SwiftData
  `ModelContext` actors, closing their fetch-then-save window. The same UUID is
  stored durably, becomes the active inference generation, and is encoded as
  `inference_v3|{ownerUUID}|{generation}|{scanId}` in the background download
  task. Request preparation, delayed status probes, retry scheduling, delegate
  callbacks, result processing, task cancellation, and queue deletion all
  compare that UUID before mutating state. Because background-task enumeration
  suspends, the watchdog repeats both its compare-before-clear probe-token check
  and exact-generation check after `URLSession.allTasks` returns and before it
  clears or retires either owner. Request construction races a 30-second hard
  deadline: timeout cancels and ignores the losing preparation without awaiting
  cooperative cancellation, while explicit caller cancellation remains
  `CancellationError`. An inference task created after the durable
  `.inferencing` claim does not resume until its exact Auth lease is retained.
  If lease retention fails, the queue row must return to pending before the
  suspended task is cancelled and the process-local generation is finished.
  Exhausted durable-retirement retries leave both the suspended task and active
  generation in place so an Auth-transition sweep or relaunch recovery still
  sees the unresolved durable owner; process state never claims completion ahead
  of SwiftData. When a later sweep or rejected terminal callback does commit
  that retirement, it immediately closes the matching process-local inference
  generation; an Auth sweep does so before transport cancellation.
- An online queue-backed submission receives a foreground inference UUID before
  enqueue. The queue transaction stores it in the scan-ingestion job and
  registers the same in-memory owner before upload/replay can start. Provider
  preflight, `InferenceLiveRequestService` dispatch and completion, live local
  persistence, main-actor result or failure commit, and queue cleanup all carry
  that UUID. `InferenceLiveAttemptCoordinator` contains the foreground task and
  local tuple; it reaches durable operations only through the injected
  `InferenceLiveQueueService`, whose `+Live` adapter resolves
  `OfflineQueueManager`. `scanId` alone is never sufficient ownership. The UUID
  is single-use: the adapter asks `OfflineQueueManager` to atomically consume an
  exact generation before `InferenceLiveSubmissionCoordinator` stages or
  launches its provider pipeline. Cancellation and pre-provider exits register a
  tokenized retirement task synchronously so the UUID cannot restart before
  asynchronous durable handoff completes. Transient handoff fetch/save failures
  retain that registry slot and retry with bounded backoff rather than reopening
  the UUID or permanently abandoning recovery suppression. Merely registering
  retirement immediately makes the attempt non-current, so delayed saves and
  UI/cleanup callbacks cannot act during the durable handoff window.
  `InferenceLiveFailureCoordinator` compares the full scan,
  presentation-attempt, and foreground generation before any failure or handoff
  effect. A current invocation performs synchronous release, retirement, or
  rejection through the attempt coordinator, rechecks local ownership after
  those callbacks, and only then emits telemetry, records a circuit-breaker
  failure, triggers a haptic, or returns a narrow presentation action for the
  engine to apply. It introduces no suspension; a stale invocation is an
  idempotent no-op. Confidence-zero responses preserve their terminal no-record
  behavior, but queue-backed foreground and generated background paths require
  the response to echo the exact scan ID before cleanup is allowed. A mismatched
  or missing ID leaves the durable row intact for recovery. Foreground
  finalization rechecks the scan, process-local UUID, and durable generation
  after awaited deletion so a late success or failure cannot clear or retire a
  same-scan replacement. App backgrounding, connectivity loss, failure, or
  cancellation clears only the expected generation and then hands the durable
  row to recovery. Replacing the insight presentation with a persisted library
  record performs the same exact-generation handoff before changing
  `activeScanId`; it never abandons the old foreground claim or deletes its
  queued capture.
- Retry accounting plus `.inferencing → .staged` is one persistence operation
  and succeeds only when the `OfflineJobRecord` still contains the expected
  generation. A stale callback therefore cannot consume retry budget or make a
  replacement runnable. Upgrade recovery may adopt a generation only when the
  legacy metadata is `nil`; once any UUID is present, ownership is exact.
- Delayed probe, server-poll, and replay tasks live in `GenerationTaskRegistry`.
  Each registry entry has both an owner generation and a unique slot token.
  Replacing an entry removes the old slot before cooperative cancellation; a
  resumed old task can neither clear the replacement nor perform delayed work
  unless its token still owns the slot. Status probes and server polls retain
  that slot through their awaited status, cancellation, database-transition, and
  recovery work, then compare before clearing it. A replacement also cancels the
  old Swift task, and post-await guards require both a live token and
  non-cancelled task before mutation. After a retryable server-status transition
  commits, the central durable wake is restored first; the caller must then
  revalidate task cancellation, network policy, any supplied poll token, and the
  inference generation before it may replace the keyed process-local server
  poll. General inference retries use the same immediate durable-first ordering,
  with no suspension between the actor's return and central wake restoration,
  before their cancellation and ownership fences; only their optional in-process
  retry task depends on the surviving process owner.
- Upload-completion callbacks use independent membership tokens until ownership
  transfers to inference preparation. A callback removes only its own token;
  another callback for the same multi-file scan remains visible to orphan
  reconciliation. The scan's latest upload generation is revalidated after every
  suspension before either callback may mutate queue state or dispatch
  inference. Successful callbacks also record their exact canonical
  server-issued key in a generation-scoped accumulator. The scan can become
  staged only when that set equals the duplicate-free expected manifest key set;
  missing, extra, or duplicate expected members fail closed, and disappearance
  from the URLSession task list is never success evidence. Each handler
  publishes its outcome before its first suspension.
- Inference-driven queue deletion carries either a background
  `InferenceGenerationExpectation` or foreground
  `ForegroundInferenceGenerationExpectation` and revalidates it after awaiting
  `URLSession.allTasks`. A recovery initiated by a server-poll slot carries that
  slot token through the same check. It then acquires the per-scan persistence
  coordinator, validates the appropriate durable generation, and keeps that
  ownership across URLSession cancellation and the main-context queue-deletion
  save. That one save marks the scan job complete, clears transient job errors,
  inserts the completed event, and deletes the queue row; it never persists a
  successful inference as cancelled in an earlier transaction. Explicit user
  deletion remains intentionally unguarded and records cancellation for all work
  on that scan. A crash replay that finds no queue row and an already-complete
  job succeeds idempotently without inserting another completed event.
- Connectivity loss invalidates the current upload and inference generations,
  cancels registered delayed tasks, clears preparation ownership, and calls
  `SyncStateManager.forceIdle()`. Late callbacks carry retired UUIDs and become
  no-ops; reconnect reconciliation returns durable `.uploading` / `.inferencing`
  orphans to runnable states.

**Startup reconciliation & ongoing orphan recovery**: On first connectivity
restore per process life, `replayInferenceForUploadedScans` runs a gated
cold-start `reconcileOrphanedUploadingScans(activeScanIds:observedThrough:)`
through the focused upload-lifecycle persistence owner after Inference Replay
cross-references pre-existing URLSession tasks. The task-list snapshot captures
`observedThrough` before its first suspension, and the actor resets only rows
whose `queueUpdatedAt` is not newer than that cutoff. Upload claims,
reconciliation, inference claims, and retries all use the same cached queue
actor, so a replacement claim that reaches the actor before an older reconcile
is ordered first and excluded by the cutoff. This closes the snapshot/actor
queue ABA window without relying on task cancellation. Both orphan reconcilers
also exclude `queueNeedsAttention` rows before reset; paused work retains its
exact durable state until explicit retry.

The replay/orphan driver also has a process-local single-flight boundary.
Library presentation, scheduler, reconnect, and URLSession completion wakes
share one active reconciliation. Any number of wakes received while it runs
coalesce into at most one trailing pass. This preserves a wake that observes new
durable state without overlapping task snapshots, duplicate status probes,
duplicate orphan transitions, retry-budget inflation, or a Library log storm.
Process termination remains safe because runnable authority is durable and the
next process can claim a new driver.

The all-upload-tasks-settled callback invokes this recovery even when a
reattached generation cannot finish the old process-local global sync latch. On
every pass, a proven `.uploading → .pending` orphan reset refreshes the unsynced
count and calls `syncPendingScans()` immediately; it never waits for another
app-active or connectivity event. This is also the recovery path when a process
terminates after only part of the in-memory callback success set was recorded.

`reconcileOrphanedUploadingScans` returns `Bool` — `true` if at least one orphan
was reset and that batch save committed. A matching-job read failure rolls back
every scan/job/event mutation in the batch and returns `false`; an absent legacy
job is still a valid result. The cold-start callback calls `syncPendingScans()`
**only when the return value is `true`**. This is critical: the initial
`syncPendingScans()` call from `handleActivePhase` runs before the cold-start
reconcile completes (the reconcile is async), so it finds no `.pending` scans
(the orphaned scan is still `.uploading` at that moment). Without calling
`syncPendingScans()` after the reconcile, the reset scan would sit in `.pending`
indefinitely — there is no subsequent trigger until the next connectivity change
or foreground. Guarding on the return value prevents a spurious second sync in
the common case (no orphaned uploads). On every subsequent call it also runs
`reconcileOrphanedUploadingScans` again via a live-task cross-reference — this
catches `.uploading` orphans created mid-session when `generateUploadURLs` fails
or the `syncPendingScans` Task is killed before its catch block can run, and
resets them to `.pending` and immediately restarts signing. Additionally, on
every call it runs
`reconcileOrphanedInferencingScans(activeInferenceScanIds:observedThrough:)`
with the same snapshot cutoff. It cross-references live background URLSession
inference tasks, preparation slots, completion slots, active generation owners,
and server-poll slots before selecting `.inferencing → .staged` candidates. The
actor carries only stable scan IDs across suspension, acquires every candidate's
inference-persistence fence in sorted order, rereads durable eligibility through
a fresh context after the wait, and then preloads all matching jobs before its
single batch save. Terminal or retry state committed while recovery waited
therefore remains authoritative, and one unreadable job aborts the complete
batch. Current tasks use `inference_v3|{ownerUUID}|{generation}|{scanId}`
descriptions; the parser also recognizes generation-only
`inference_v2|{generation}|{scanId}` and legacy `"inference_{scanId}"` tasks
created before account ownership tagging. This replaces the old blind
`resetOrphanedInferencingScans()` — a background download task for inference can
survive app suspension and re-attach after a relaunch, so blindly resetting all
`.inferencing` scans would dispatch a duplicate inference task against a scan
already owned by a live OS task. Transient inference failures reset the scan
back to `.staged` (via `transitionScanToStaged(id:)`) so
`replayInferenceForUploadedScans` can reclaim it on the next connectivity
restore. `transitionScanToStaged` is source-state guarded — it only writes if
the actor currently observes the scan as `.inferencing` and never intentionally
retreats a row already observed as `.failed`. Source-state checks do not by
themselves refresh a cached cross-context fault; suspending recovery paths use
the shared per-scan fence and fresh durable revalidation described above.

Background inference classifies a Supabase platform route `404` before general
HTTP handling. The response must omit `X-Merian-Handler: 1` and carry the stable
platform code, official missing-function envelope, or gateway-without-execution
evidence. That outcome preserves the local queue row and enters the normal
durable retry path. Handler-owned `401`, `408`, `425`, and `429` responses do
the same; the four exact Identify replay conflicts remain retryable as a
rolling-deployment safety net. `Retry-After` can raise the bounded persisted
delay. Exact handler-owned `403 ai_consent_required` is classified before the
generic `4xx` branch: it retains the row/media in user-actionable
needs-attention, invokes the durable account-scoped consent fence, and returns
without an automatic inference retry. Other handler-owned `4xx` responses retain
the media in a user-actionable failed row. Only an exact stable
`observation_rejected` response is a non-actionable terminal policy outcome.

**Server idempotency**: The iOS client passes its local `scanId` as
`client_scan_id` in the active `buildMultiModalRequest(...)` request body. The
edge function uses it as `generatedScanId` when provided, claims
`scan_ingestion_jobs` before AI inference, and records expected media counts,
staged image/audio/video object keys, recovered upload-session ids, and a
deterministic `manifest_checksum`. The atomic RPC calculates that checksum only
after it resolves the upload-session ids. It also writes a service-role-only
`scan_ingestion_intents` row containing the sanitized replay intent: telemetry,
observation context, media descriptors, staged keys, upload-session ids, and a
payload checksum calculated from the exact stored payload. Raw inline media
bytes are not stored; if a foreground request used inline base64 media, the
intent is marked non-resumable and the iOS queue remains the recovery source.
The scheduled `replay-scan-ingestion` worker claims due resumable jobs,
reconstructs the staged request, and invokes `/identify-multimodal` with the
same `client_scan_id`. `insertScan` still uses an upsert with
`onConflict: "id", ignoreDuplicates: true`, so a replayed inference request for
an already-inserted scan is a silent no-op rather than a duplicate-key error.
Completion is separate: the shared finalization RPC proves all claimed
staging-key dispositions and ready canonical media rows before writing
`complete` last. The response-aware finalizer atomically stores the validated
success envelope at that same boundary. A repeated request checks for a stored
completion or an exact reconstructible owner row before media resolution and
quota reservation, returns `200` with `X-Merian-Idempotent-Replay`, and never
calls the provider again. A reconstructed replay may coexist with a retryable
canonical ledger; older completed rows without an envelope use the same durable
scan/species reconstruction through the executable wire contract. The job ledger
plus intent therefore lets status polling, reconciliation, and server replay
distinguish the same-media retry from a changed media shape for the same scan
id. Account-deletion tombstones have no owner and are terminal for replay; a
delayed ingestion job cannot dispatch another provider request for them. When an
owned scan row exists but strict media finalization was interrupted, a
service-only completion repair distinguishes inline image hints from real queued
image keys using redacted inline counts. It requires exact owner-bound upload
rows and filename-to-canonical-URL mappings for every real image/audio/video
key, tolerates only migration-marked superseded signing rows, recomputes both
checksummed ledgers, and invokes the canonical finalizer without reopening quota
or inference.

> **Critical**: The `taskDescription` for each new upload task is
> `upload_v2|{ownerUUID}|{scanId}|{uploadIndex}|{syncGeneration}|{serverObjectKey}`,
> where `uploadIndex` is the per-scan media slot across the canonical upload
> list. It must not use the flat position across the entire batch, and the
> explicit owner must match the owner encoded in `serverObjectKey`.
> `processUploadCompletion` parses the identity structurally and records an
> HTTP-successful upload under its exact canonical server key. Because iOS
> multiplexed HTTP/3 background tasks can complete and dispatch callbacks out of
> order, neither `indexPart == count - 1` nor absence from `session.allTasks`
> proves the whole manifest succeeded. The final callback reconstructs the exact
> expected keys from the durable queue row and requires all of them in the
> generation-scoped success accumulator. A failed member never contributes a key
> and fences the generation; a callback also aborts when a different generation
> is preparing or transferring the same scan.

**Concurrent staging (`withTaskGroup`)**: Pre-flight guards — URL validation,
file existence checks, and tombstoning — remain serial. Once all guards clear,
the `FileManager.copyItem` and `uploadTask` creation for each image are fanned
out concurrently via `withTaskGroup`. For a 3-image scan this eliminates 500
ms–2 s of head-of-line blocking before the background session takes ownership.

**Bounded backoff for `generateUploadURLs` failures**: When the pre-signed URL
request fails, `syncPendingScans` first calls
`reconcileOrphanedUploadingScans(activeScanIds:observedThrough:)` to reset any
`.uploading` scans — which were transitioned before `generateUploadURLs` was
called — back to `.pending`. Without this reset those scans would be invisible
to the retry since `fetchPendingScans` only returns `.pending` records. After
the reset, each affected scan records durable retry metadata through
`OfflineQueueRetryPolicy`. Retries use jittered backoff capped by
`maximumRetryDelay`; once `maximumAutomaticRetryAttempts` is exhausted, the
queued scan is marked `queueNeedsAttention` instead of scheduling another
automatic retry. Process-local helper tasks and the central wake are cancelled
immediately on connectivity loss so stale retries never fire while offline;
their persisted deadline is retained and recreates the wake after reconnect.

All this payload work runs inside a `BackgroundTaskWrapper.execute` block so iOS
does not suspend the process during disk I/O or URL generation. Its expiration
handler captures the batch UUID and calls `expireUploadSync(generation:)`.
Expiration cancels and clears only the still-matching `syncTask`, removes only
preparation entries owned by that batch, and completes only that upload token in
`SyncStateManager`. A delayed expiration from batch A therefore cannot reset
batch B. If OS-level caching attempts fail locally and create zero transfer
tasks, the same generation-checked `finishUploadSync(generation:)` path releases
the latch without waiting for a URLSession delegate callback.

### 5. Upload Lifecycle via URLSession Delegates

The four focused owners under `Services/BackgroundTransfer` separate the
lock-protected terminal-work tracker, Auth-bound lease retention/quiescence,
private task-owner validation/adoption plus main-actor terminal routing, and
nonisolated delegate callbacks. Accepted upload callbacks enter
`Services/MediaUpload/OfflineQueueManager+UploadCompletion.swift`.
`Services/BackgroundInference/OfflineQueueManager+InferenceRecovery.swift` owns
server recovery and retryable server-status persistence, while
`OfflineQueueManager+InferenceHydration.swift` owns compatible completed-result
hydration, promotion, and queue cleanup before completion effects.
`OfflineQueueManager+InferenceRetry.swift` owns general transport-retry and
server-poll processing. The recovery and retry services delegate their durable
retry mutation to `Database/BackgroundDatabaseActor+InferenceRetry.swift`; the
actor extension does not own the scheduler or network policy. Generation
lifecycle, request dispatch, accepted task completion, and delayed
status-probe/task-retirement handling live in the other four focused
`Services/BackgroundInference` owners. This source split does not change the
sequence:

- **Step A**: iOS transmits the staged file to the Cloudflare R2 staging bucket.
- **Step B**: `urlSession(_:task:didCompleteWithError:)` and inference
  `urlSession(_:downloadTask:didFinishDownloadingTo:)` callbacks synchronously
  register terminal work before crossing an actor or background-task boundary.
  Their processors persist terminal queue state and release the task's
  transferred Auth-work lease before unregistering that work. A rejected or
  stale transport makes a bounded durable `.pending` retreat while the callback
  still owns its Auth-work lease. The persistence-only
  `BackgroundDatabaseActor+BackgroundAccountWork.swift` owner performs that
  exact-generation retreat; cancellation cannot run unless its save succeeds.
  Its scan/job lookups are throwing, so unreadable persistence cannot be treated
  as missing ownership. If persistence stays unavailable, the untouched durable
  owner makes the Auth-transition quiescer fail closed on its independent retry.
  A task reattached after relaunch atomically reacquires an exact-session lease
  from its encoded owner before its first SwiftData suspension; the transition
  drain therefore also waits for terminal processors that began in a later
  process.
- **Step C**: `urlSessionDidFinishEvents(forBackgroundURLSession:)` waits for
  every registered terminal processor, then takes and invokes the `AppDelegate`
  completion handler exactly once so the system knows it is safe to suspend. For
  upload completion, non-Sendable task properties are captured as local
  immutable variables before crossing the actor boundary. Terminal routing
  forwards only accepted work to the focused upload-completion owner, whose
  private `fetchScanMetadata` helper consumes the shared queued-scan extraction
  mapper. The upload processor evaluates the callback explicitly through its
  private `handleUploadFallback` helper:
  - **Transport errors — file missing** (`NSURLErrorFileDoesNotExist`,
    `NSURLErrorCannotOpenFile`): terminal local problem — mark
    `queueNeedsAttention` and keep the row visible for user retry/cancel.
  - **Transport errors — transient connectivity** (`NSURLErrorTimedOut`,
    `NSURLErrorNetworkConnectionLost`, `NSURLErrorNotConnectedToInternet`,
    `NSURLErrorDataNotAllowed`, `NSURLErrorInternationalRoamingOff`): retain in
    queue, persist `queueAttemptCount`, `queueLastError*`, and
    `queueNextRetryAt` via `OfflineQueueRetryPolicy` until the automatic retry
    budget is exhausted.
  - **Transport errors — other**: logged, retained in queue with persisted retry
    metadata until the automatic retry budget is exhausted.
  - **HTTP 429 / 5xx**: Recoverable — retain in queue and persist the next retry
    time until the automatic retry budget is exhausted. **HTTP 503** returned by
    the `identify` Edge function for transient Gemini errors (including non-STOP
    finish reasons) falls into this category — the scan is retained for retry
    rather than tombstoned while retry budget remains.
  - **HTTP 401 / 403 and other permanent upload 4xx**: mark
    `queueNeedsAttention`. The user media is not silently deleted after a fixed
    retry count. Inference response handling separately recognizes exact
    `403 ai_consent_required` as the no-auto-retry disclosure transition.
  - **HTTP 200**: Records the exact server-issued object key in the current
    upload generation's successful-member accumulator, then uses an active
    sibling-task snapshot only as a wait condition. Inference can start only
    after the accumulator contains the complete expected media-key manifest;
    task disappearance alone is never treated as success evidence.

  > **Retry durability**: `uploadRetryCount` is no longer the source of truth.
  > Retry ownership lives on `OfflineQueuedScan.queue*` fields and the paired
  > `OfflineJobRecord`. Automatic scan-ingestion retries are capped by
  > `OfflineQueueRetryPolicy.maximumAutomaticRetryAttempts`, use jittered
  > backoff up to `maximumRetryDelay`, and then move to `queueNeedsAttention`. A
  > process kill no longer resets retry history or deletes user media after
  > three local failures. Successful upload/inference paths clear retry
  > metadata; server-owned work persists `job_status`, `job_stage`, and
  > `retry_after` from `/check-scan-status`. Server-side resumable replay is
  > also bounded: after 10 replay claims for the same sanitized intent,
  > `claim_replayable_scan_ingestion_jobs` marks the job `failed_terminal` at
  > `server_replay_limit_reached`.

  > **Failed Upload Notifications**: Any pathway that natively tombstones a
  > queue payload (due to transient exhaustion, HTTP 4xx permanence, or explicit
  > file-system corruption) proactively fires a
  > `PushNotificationManager.shared.sendUploadFailedNotification()` alert
  > containing an isolated `{"type": "failure"}` payload if the application is
  > currently backgrounded, allowing the user to gracefully intercept lost sync
  > cycles without inadvertently routing to deleted `InsightSheet` indices.
- **Step D**:
  `dispatchInferenceDownloadTask(scanId:extracted:preparationGeneration:)`
  validates the single-flight preparation owner, builds an authenticated
  `URLRequest` via `MerianNetworkClient.buildMultiModalRequest(...)`, and issues
  a **background URLSession download task**
  (`backgroundSession.downloadTask(with: request)`). The preparation UUID is
  claimed before any suspending status/request work and becomes the task
  identity: `"inference_v3|{ownerUUID}|{generation}|{scanId}"`.
  `SyncStateManager.shared.beginInferencing(generation:)` registers that exact
  token. The inference download is suppressed while an active sibling upload
  remains and until the generation-scoped successful-member accumulator exactly
  covers the queued media manifest. The `session.allTasks` snapshot is only the
  sibling wait signal; it is never upload-success evidence. This prevents
  partial-payload submissions even when completed tasks disappear before their
  callbacks finish. The request body is small for queued media: images travel as
  `r2ObjectKeys`, audio travels as `audioR2ObjectKeys`, and only
  descriptions/telemetry are inline. Because this is a background URLSession
  download task (not a data task), iOS can deliver the response body even while
  the app is completely suspended. To pass the server's case-sensitive IDOR
  block, the deterministically awaited user UUID embedded within the R2 keys is
  strictly lowercased. Background replay deliberately performs no WeatherKit or
  reverse-geocoding lookup during request construction, so optional enrichment
  cannot hold the queue. Telemetry already persisted on `OfflineQueuedScan` is
  still included.
- **Step E (background)**: When the inference download task completes,
  `urlSession(_:downloadTask:didFinishDownloadingTo:)` fires. The temp file is
  immediately copied to a task-specific stable path and
  `processInferenceDownloadResult(scanId:generation:resultFileURL:statusCode:functionRouteEvidence:)`
  in
  `Services/BackgroundInference/OfflineQueueManager+InferenceCompletion.swift`
  is invoked inside a `BackgroundTaskWrapper`. The parsed generation must still
  own the scan; otherwise the result is discarded as stale and the task-specific
  result file is still removed. Once claimed, the process-local completion lock
  is tagged with that exact generation. Deferred teardown clears it only when it
  still matches; a replacement completion owner installed across a suspension is
  preserved, and diagnostics distinguish the cleared and preserved branches.
  `SyncStateManager.shared.beginFinalizing(generation:)` transitions that exact
  token to `.finalizing`. `BackgroundInferenceFinalizationService` keeps the
  same per-scan persistence coordinator across durable generation validation,
  shared response preparation, exact response-ID validation, and the final
  persistence handoff. The stateless `InferenceResponsePreparationService`
  supplies foreground and background JSON decoding, success validation, domain
  mapping, exact response-ID comparison, and immutable funding-settlement
  projection without routing the locked background workflow through
  `InferenceProcessingActor` or mutating account state. A fresh
  `BackgroundDatabaseActor` then inserts `LocalScanRecord` when confidence is
  positive, writes `audioFilePaths`, `videoFilePaths`, and `capturedMediaJSON`,
  and calls `modelContext.save()`. The background actor intentionally does not
  delete the `OfflineQueuedScan`; after the save succeeds,
  `processInferenceDownloadResult` rechecks the inference generation before it
  calls
  `deleteQueuedScan(scanId:explicitlyAdoptedMediaPaths:preservePreferredGoalHint:inferenceExpectation:serverPollTokenToPreserve:)`
  on the main actor. The expectation is rechecked after URLSession task
  enumeration, so a delayed finalizer cannot cancel or delete a replacement
  generation. Job completion, its completed event, and queue deletion commit in
  that same guarded save; the generation is checked again before later UI,
  notification, funding, and retry-accounting side effects. Only after that
  exact deletion succeeds does
  `Services/Funding/OfflineQueueManager+InferenceSettlement.swift` apply the
  carried entitlement snapshot, advisory `plan_used` meter result, and funding-
  reservation settlement. The injected `InferenceFundingReconciliationOwner`
  retains every accepted account- work lease, coalesces trailing reconciliation
  passes, and owns the task that Auth admission cancels and awaits before
  replacing the source session. That main-context deletion still provides the
  reliable `@Query` re-evaluation trigger for open sheets, but it also has
  access to the queued row before deletion, so it can delete
  `inferenceImagePaths` and other queue-only files while preserving display
  images, video clips, and audio files adopted by the saved `LocalScanRecord`.
  If the background save fails, `wasCleaned` is `false`, no
  push/discovery/hydration side effects fire, and the queue record remains
  retryable. If the main-context delete fails, final user-facing side effects
  stay suppressed until a later retry can commit cleanup. On zero-confidence
  HTTP 200 responses no `LocalScanRecord` is inserted; successful queue deletion
  removes the queued row and purges its media footprint. Inference download task
  failures and retryable non-200 HTTP responses route through the same
  completion owner's
  `handleInferenceTaskNetworkFailure(scanId:generation:error:)` before entering
  the residual `handleInferenceRetry(scanId:generation:reason:)` recovery path.
  `NSURLErrorCancelled` (Code=-999) is short-circuited because it is produced
  when an owner path cancels background work after live inference already
  succeeded or the user deleted the queued scan. Before scheduling a retry,
  `handleInferenceRetry` calls
  `MerianNetworkClient.shared.checkScanStatusDetails(scanId:requiredVideoCount:)`
  (POST `/check-scan-status`) to probe whether the scan already landed in
  `public.scans` or is still owned by a server ingestion job. For queued video
  scans, `requiredVideoCount` is the count of video entries in the queued
  captured-media timeline, so a frame-only cloud row does not count as
  recovered. When the poll returns `found`, targeted historical sync pulls the
  server row immediately and `deleteQueuedScan` removes the queue entry only
  after local promotion succeeds. Retry metadata is retained until that
  deletion; a failed hydration persists a completed-result recovery marker and
  advances bounded recovery instead of becoming a new inference attempt. A
  scheduled server poll keeps its registry token until this awaited recovery
  finishes; replacement cancels the old task and all post-await mutations
  revalidate that exact token. When the row is not found but the job is still
  `processing`, `finalizing`, or `retrying`, the local row stays `.inferencing`
  and another server poll is scheduled. The first `failed_retryable` observation
  honors `retry_after` and atomically writes the exact
  `server_retryable_failure` latch plus incremented attempt count. It restores
  the central persisted wake immediately after that save; only a non-cancelled
  caller on an eligible network whose generation and any supplied poll token
  remain current may then replace the process-local server poll. Cancellation or
  replacement therefore cannot strand the durable deadline or overwrite a newer
  local poll slot. A not-found durability/promotion generation that consumed
  staging clears `stagedR2Keys`, returns to `.pending`, and uploads retained
  local media again; its latch and attempt survive successful
  `.uploading → .staged`. The marker and count are mirrored on
  `OfflineQueuedScan` and its `OfflineJobRecord`. Fresh reads consult both
  copies; claim, retry, upload-claim, and staging transitions repair drift from
  the surviving high-authority marker and nonnegative monotonic maximum before
  mutation. A cloud-complete marker wins over retry state in either copy.
  Transient signer or PUT retries also retain the latch, append their precise
  failure event, and increment from the maximum committed count rather than a
  cached snapshot. After the persisted delay, only that exact durable marker
  lets the next generation-fenced status preflight dispatch Identify and reclaim
  the backend attempt. Marker-free, unrelated, manual, processing/finalizing,
  completed-result, and terminal states still reject duplicate inference. Both
  marker and attempt reads use a fresh context and both mirrored rows so cached
  main-context faults or a migrated queue-row snapshot cannot hide
  background-actor authority. Expected duplicate retreats already committed by
  another serialized owner are silent. Retry exhaustion cancels server polling
  and retains the scan in needs-attention state rather than creating a
  status/upload loop. Other provider/inference failures return the row to
  `.staged`. A retry timestamp that is already stale schedules a one-second
  recheck rather than a newly computed backoff, so clock skew or an expired
  lease cannot stall recovery. Scan-analysis backoff has a five-second minimum,
  jittered exponential growth, a 30-second ordinary local maximum, and ten
  automatic attempts. HTTP `401`, `408`, `409`, `425`, and `429` are retryable;
  a safe integer `Retry-After`, or a status-poll `retry_after`, is an
  authoritative minimum and may exceed 30 seconds within the existing safety
  bound. Exact `403 ai_consent_required` preserves local media in
  `queueNeedsAttention`, durably closes the active account's consent gate, and
  schedules no automatic inference retry while consent is invalid. After the
  user explicitly reapproves, the queue resumes at most its newest matching row
  only when durable funding metadata proves the current account, exact scan ID,
  unreleased reservation, and dispatch eligibility. It never bulk retries or
  claims replacement funding; unproven rows remain paused. Other handler-owned
  `4xx` responses preserve local media in `queueNeedsAttention`, while exact
  `observation_rejected` is terminal. Server-ledger terminal failure marks the
  queue row as needing attention. Unresolved `not_found` responses or
  status-probe failures fall back to the same persisted retry budget
  (`OfflineQueueRetryPolicy.maximumAutomaticRetryAttempts`) used by upload
  staging only when no durable exact-owner result has previously been observed.
  Once a completed-result recovery marker exists, an unavailable or temporarily
  inconsistent probe remains `waitForServer` and can never re-enable provider
  dispatch.

  **Inference presentation recovery (background-wins race)**: After the shared
  scan milestone coordinator task is started, if `processingResult.speciesData`
  is non-nil, `processInferenceDownloadResult` calls the stable
  `InferenceEngine.commitRecoveredBackgroundResult` facade. The engine delegates
  to `InferenceSessionLifecycleCoordinator`, which compares `activeScanId`, the
  live presentation UUID, its released foreground UUID, and the absence of a new
  foreground owner before publishing. When these checks succeed, the background
  URLSession path has raced ahead of the suspended live task registered by
  `InferenceLiveSubmissionCoordinator` through `InferenceEngine.analyze()` —
  which happens when the user backgrounds the app immediately after capture. In
  that case the attempt owner atomically detaches the exact live task, clears
  the old presentation UUID, and retains and cancels that displaced task before
  publishing the recovered result. A synchronous presentation observer may
  therefore install replacement B without later caller cleanup cancelling B. The
  cleared identity also prevents the displaced task's defer or error handler
  from overwriting the recovered result. A stale background completion that
  finds replacement generation B returns without detaching or cancelling B. This
  prevents the old live task from resuming after foregrounding, finding a cold
  network, and overwriting a scan whose result is already committed to the
  database. The required queue-backed connectivity path publishes
  `queuedPresentationScanId`; the open Insight snapshots that durable row and
  shows **Queued for later** while the background owner resumes, instead of
  manufacturing a **Network timeout** result. Durable foreground retirement and
  local presentation authority must be evaluated separately: path monitoring can
  retire the former before URLSession returns, while the exact still-current
  sheet still needs to acknowledge queue takeover. The current catch path
  separates those checks, and queue-backed Identify returns the first transport
  failure without generic inline replay. Its foreground request is capped at 15
  seconds, while a direct queue-less request retains the 90-second window. A
  protected gated transport test reproduces both retirement-before-callback
  ordering and a path-satisfied timeout with the durable owner still active.
  Exact-SHA and device acceptance remain release-blocked in the
  [live scan connectivity handoff incident](../incidents/2026-08-live-scan-connectivity-handoff-gap.md).
  Same-ID background completion continues to use the result observer
  (`isProcessing == false && speciesData != nil`). Queue takeover instead uses
  `InsightSheetView`'s task keyed by `queuedPresentationScanId`, with a bounded
  exact-ID SwiftData fetch before it routes to queued content.
- **UUID Terminality**: `OfflineQueueManager` strictly awaits the resolved
  finalized database UUID from
  `BackgroundInferenceFinalizationService.processAndCleanupOfflineScan(...)`
  (the "Terminal ID"). This effectively terminates the ephemeral offline
  properties forever. Downstream notifications or `AppRoute.scan` requests
  ALWAYS execute traversing the Terminal ID, guaranteeing user interactions bind
  directly to `.biological` persistence blocks instead of ghost records.
- **Long-lived transition actors; fresh finalization actors**:
  `BackgroundDatabaseActor` and `ProfileDatabaseActor` are stored as persistent
  properties (`_queueDbActor`, `_profileDbActor`) on `OfflineQueueManager` and
  initialized lazily on first use. The queue actor is reused for serialized
  upload/inference state-machine transitions that require one immediately
  coherent context, while the profile actor is reused for award recalculation.
  Final `LocalScanRecord` persistence is deliberately excluded: each background
  inference completion creates a fresh `BackgroundDatabaseActor` and passes it
  to `BackgroundInferenceFinalizationService`, containing any failed-save
  pending state to that attempt. `resolvedQueueDbActor(container:)` and
  `resolvedProfileDbActor(container:)` each track the container that owns the
  cached actor. If the caller provides a different container, the corresponding
  cache is replaced with a fresh actor. In production the container is a
  process-lifetime singleton so this is a no-op; store recovery and tests can
  replace it, and the identity check prevents reuse of an actor bound to the old
  store. Post-inference `calculateAwards()` also invalidates its value
  projection before reading because inference can update an existing record
  without changing its count, latest ID, or timestamp.
- **Step F**: Background completion records a new discovery only when the
  finalized result carries `isNewDiscovery`, and schedules the inference-
  complete push only when the notification preference is enabled. The final
  database scan ID, decoded `SpeciesData`, and model container then enter
  `ScanMilestoneCoordinator`, the same boundary reached from an authorized live
  completion through `InferenceLiveCompletionCoordinator+Live`. The server
  ingestion transaction has already attempted Field trip progress before the
  scan becomes visible. The coordinator deduplicates foreground/background races
  by final scan ID, waits for remote persistence, retrieves the idempotent
  progress receipt through the Edge action, publishes progress refresh events,
  calculates newly eligible achievements without immediately presenting them,
  and atomically enqueues standard outing progress, Seasonal Challenge progress,
  achievements, then **New to Naturebook**. A failed or no-match progress
  attempt releases the later milestones only after it finishes. Award
  calculation is per final scan rather than process-lifetime burst-debounced,
  because strict notification ordering and scan-level deduplication are now the
  contract. The Retryable progress failures leave the SwiftData goal-hint outbox
  intact and schedule bounded in-process retries; a later scheduler pass replays
  it after termination.
  `Services/FieldTripProgress/OfflineQueueManager+FieldTripProgress.swift` owns
  goal-hint acknowledgement and that replay bridge; the milestone coordinator
  retains receipt and presentation semantics. `UserDefaultsKeys.hasUnseenScan`
  is set to trigger the MainTabBar red dot, **unless**
  `suppressInferenceBanners` is `true` (the insight sheet is open and the user
  is watching the transition to results — setting the badge in that case would
  cause it to appear and immediately need clearing on sheet dismiss). The push
  notification, once enabled, is scheduled without an application-state guard
  through `PushNotificationManager.sendInferenceCompleteNotification`.
  Foreground banner suppression is delegated to
  `PushNotificationManager.willPresent`, which reads `suppressInferenceBanners`
  and either presents the banner or delivers silently based on whether the
  insight sheet is currently visible.

**Offline telemetry at dispatch**: Background replay includes the environmental
telemetry already persisted on `OfflineQueuedScan`. Its request builder has no
WeatherKit or reverse-geocoding branch: queue recovery must not wait on optional
enrichment before the OS-owned inference task is created. A scan without stored
weather therefore proceeds with its durable GPS, location, and capture-time
fields as available. Any future backfill must remain generation-guarded and be
persisted before task dispatch because there is no opportunity to alter the
request after URLSession takes ownership.

When all background upload tasks for a batch settle,
`finishUploadSync(generation:)` calls
`SyncStateManager.shared.completeUploadPhase(generation:)`. A stale delegate
cannot clear a replacement batch. If `unsyncedItemsCount > 0` after the matching
batch completes, `syncPendingScans()` is called recursively to drain the queue
automatically.

## The Sync State Machine (`SyncStateManager`)

`SyncStateManager` is an `@MainActor @Observable` singleton that exposes the
current phase of the upload pipeline to UI components. It replaced the original
pair of `isSyncing: Bool` + `pendingUploadCount: Int` booleans with an
exhaustive `SyncPhase` enum:

```swift
enum SyncPhase: Equatable {
    case idle
    case uploading(count: Int)  // Media files are being PUT to R2 staging
    case inferencing            // Gemini Edge function is running
    case finalizing             // Writing LocalScanRecord, cleaning up queue
}
```

Backward-compatible computed shims (`isSyncing: Bool`,
`pendingUploadCount: Int`) are preserved for existing UI components. New UI can
branch on `phase` directly for richer progress display. `OfflineQueueManager` is
the only writer.

**Concurrent pipeline safety**: `SyncStateManager` stores one optional upload
activity keyed by its batch UUID and a dictionary of inference UUIDs whose
values are `.inferencing` or `.finalizing`. `begin*` calls are idempotent for an
existing token, and `completeSync(generation:)` /
`completeUploadPhase(generation:)` remove only the exact token that began the
work. A completion from generation A after `forceIdle()` and generation B has
started is therefore a no-op instead of decrementing B. Phase priority is
`.finalizing`, `.inferencing`, `.uploading`, then `.idle`, so concurrent work
still presents the most advanced active phase. Connectivity-loss resets use
`forceIdle()` to invalidate all current tokens; late completions cannot match
new work.

**Operational diagnostics**: stale ownership is expected during cancellation
races and is logged at debug level rather than treated as queue corruption.
Relevant messages include `ignored stale generation`, `ignored stale callback`,
`superseded while enumerating tasks`, `replacement upload owns`, and
`owner changed while enumerating tasks`. If a scan appears stuck, export queue
diagnostics and correlate its durable `scanStateRaw` / job timeline with these
messages and the generation-bearing URLSession task description. Never remove
the compare-before-clear checks to silence these logs.

## Deletions in Offline Environments

An unfinished scan owned by the native capture worker uses the same **Retry
now** and **Cancel upload & delete** actions as a queued upload.
`OfflineQueueManager` routes both to that worker; legacy queue mutation still
refuses these rows. Neither action interrupts a request that is on the network
for that scan. See the
[capture storage contract](../../apps/ios/Merian/Core/Data/SharedMediaStorage/README.md#accepted-capture-recovery-and-removal).

Historical sync never edits a scan protected by identification history. The only
exception is a finished scan saved without any media: it may take the media the
server lists for it.

### Reanalysis history compatibility status — October 2, 2026

The replacement and deletion flows below remain the current native behavior. The
[history foundation](./04-database-schema.md#prepared-observation-analysis-history)
does not activate append reanalysis or restore already-deleted originals. V57
storage, explicit owner reads, selection/Undo intent and an injected native
history sheet are prepared. Ordinary enrollment/history scheduling and normal UI
access remain disconnected; there is no automatically scheduled selection queue.
See the
[prepared interface](../features-and-hardware/05-insight-sheet.md#prepared-identification-history-sheet).

The prepared server rejects legacy `/delete-scan` requests for enrolled history
with `409 legacy_observation_delete_requires_upgrade` before creating a
tombstone or reading media. The person's own deletion instead sends
`includesHistory: true`, which deletes the observation with its history. The
native queue decides this from the saved intent: only `explicitUserDeletion`
bound to the current account includes history. For every other origin it
persists the refusal as `needsAttention` with the stable code and no retry date,
retaining the pending task. Generic status recovery and duplicate enqueue cannot
release this hold. Optimistic local removal may already have happened. New
deletion requests persist requesting-account and origin provenance; ambiguous
older requests are held locally and still need reconciliation. Never translate a
queued legacy request into permission to delete child history.

A finished capture is deleted by its native owner, `SharedMediaCaptureRemoval`.
One save removes the library record, history, private-file rows and queued work,
queues the explicit cloud deletion, and records which files to unlink; a crash
on either side of that save leaves the whole scan or none of it. A scan whose
allowance is still being settled reports busy and stays in the library. Deleting
all non-biological scans uses the same owner. Automatic non-biological expiry
never takes a captured scan, and exempts held and enrolled observations at
discovery and locked revalidation. This protection does not lift the
[activation hold](./06-supabase-deployment-runbook.md#observation-analysis-history-activation-hold).

Scan permanence and user privacy require that explicitly deleted datasets are
permanently erased, even fully offline.

Prepared reanalysis staging now atomically persists a qualified V58 child and
its exact immutable request before upload or analysis admission. It preserves
the parent selection, verifies enrolled owner/source membership and shares the
parent deletion transaction lock. Missing row/job pairs cannot be reconstructed
by retry, and terminal jobs never reopen. Child media uses an isolated local
namespace; the preparation and execution owners must verify the original bytes.
These rows remain held until explicit durable execution admission. The
completion validator rechecks the full V2 result, exact source and saved request
digest, and the complete ordered manifest before atomic append; it does not
apply selection or review state. Ordinary scheduler deadlines ignore qualified,
invalid and orphan ingestion work; a separate strict owner-qualified reader now
restores explicitly admitted reanalysis pending/waiting/running deadlines. New
bound metadata version seven durably consumes the first analyze attempt before
network dispatch. Consumed work and older bound version-one work recover
outcomes only; target absence never authorizes another analyze call. Unbound
versions 2–6 and original request bytes remain compatible. See the
[local persistence contract](../../apps/ios/Merian/Core/Data/AnalysisHistory/README.md#prepared-immutable-reanalysis-staging).

Offline preparation now has a strict local draft phase containing the permanent
child/parent/source/owner linkage and original ordered evidence before recipient
preflight. No provider is guessed to persist it. Binding compares the saved
draft and replaces only its metadata with one immutable request; later changes
conflict and terminal work never revives. A recovery-only preflight cannot bind
an unbound draft. Drafts remain held until explicit admission; pristine bound
work requires that same durable admission before execution. This adds no
SwiftData model field or schema version.

Explicit submission intent now has a separate prepared local path: version-4
files-pending metadata records the user's requested action before private
writes, and verified completion/recovery preserves its original source
fingerprint in version-5 admission-pending metadata. Legacy held preparations
remain held. Submitted unbound work is not an execution candidate; source-proof
validation and current consent precede atomic binding. Bounded admission
recovery is connected for explicitly submitted work; saving an ordinary held
draft remains inert and the final editor action is not yet connected.

The prepared admission store adds a closed version-6 recovery wrapper retaining
that exact submitted preparation. Its private phase, claim generation, retry and
hold fields do not modify execution queue fields. Only locked successful cohort
verification promotes files-pending to admission-pending; recipient binding
consumes the current ready claim and source proof atomically. Consent-off ready
work and all held work contribute no admission deadline. A dedicated advisory
runtime now schedules recovery separately from the general network scheduler,
including local file recovery offline. Producer and targeted local recovery now
require the shared queue-owned preparation coordinator. It reserves the child
before metadata access, retains cancelled tasks until exit, and is
cancelled/awaited before the final Auth lease drain. Automatic admission uses
that same reservation and claims only after file locking. The prepared
single-phase advisory executor now implements that locked claim and source-proof
boundary. It verifies local files without inference consent and distinguishes
pre-claim uncertainty from durable retry. Ready admission requires current
consent and connectivity; only an explicit grant CAS rearms a consent hold.
Recovery-only responses hold for reconciliation. Automatic scanning, bounded
pre-lock cooldowns, grant events and final Capture submission remain
unconnected.

Dedicated delivery now processes only explicitly admitted bound children. Atomic
processor binding plus pristine `pending` status closes the restart gap before
first dispatch. The retained single-flight owner cancels on offline/constrained
paths and is awaited before Auth lease drain. Foreground target recovery
precedes inference consent; absent targets still require current saved-processor
consent. Strict candidate reads keep drafts, remediation holds and damaged
records out of automatic wakes. Local persistence uncertainty uses a bounded
fallback floor. Ordinary UI submission and all activation gates remain disabled.

### 1. Transactional Destruction (`ScanRepository.eradicateScan`)

Reanalysis must first pass `InferenceScanReplacement`: a typed persisted
outcome, distinct valid IDs, a store-visible replacement, and successful user-
metadata persistence. Confidence-zero/no-record results and failed replacement
lookups or saves retain the original without queuing its deletion. This is a
two-stage safety boundary: replacement metadata commits before the existing
deletion/outbox transaction below. If cleanup fails afterward, both scans may
remain; the original's metadata is not sacrificed. Explicit user deletion keeps
its existing contract.

Deletion follows a strict ordering designed to guarantee consistency: **database
operations commit first, file deletion runs after**.

1. `offlineQueue.softDeleteQueuedScan(scanId:)` — tombstone any in-flight
   upload.
2. Insert `PendingCloudDeletionTask` + `modelContext.delete(record)` +
   `modelContext.save()` — **atomic DB commit**. If the save fails, the method
   returns immediately without touching disk; state remains fully consistent.
3. `FileIOActor.shared.deleteImages(at:)` — purge local `.webp` files
   asynchronously, skipping remote R2 URLs (those are cloud-owned). Runs only
   after the DB commit succeeds.
4. `offlineQueue.syncPendingDeletions()` async — attempt the cloud deletion
   immediately. Ordinary failures retry from durable eligibility dates until the
   server explicitly confirms erasure; the exact history-upgrade refusal remains
   held without automatic retry.

The post-commit file cleanup and immediate cloud attempt are structured children
of the optional task returned by `eradicateScan`. UI and inference callers may
ignore it; tests await it before restoring shared queue state. A nil handle
means the local commit failed. A completed handle means this cleanup attempt
ended, not that remote erasure succeeded; any failed remote deletion remains in
the durable outbox.

### 2. Cloud Deletion Tasking (`PendingCloudDeletionTask`)

A `PendingCloudDeletionTask` SwiftData record is inserted at deletion time,
queuing the `scanId` for cloud erasure. The UI executes an optimistic delete
immediately. On the server, `/delete-scan` first commits a private,
owner-verified generation tombstone, then erases canonical R2 media, then
removes the PostgreSQL row. A failed or lost response leaves both the local task
and server tombstone available for idempotent retry; stale inference or a second
device cannot recreate that UUID. The local task is a latency optimization, not
the only completion mechanism: `reconcile-scan-deletions` independently leases
and resumes pending server tombstones every five minutes, so uninstalling the
app or permanently losing the deleting device cannot strand the privacy request.
The GitHub-backed Scan Media Health Monitor separately alerts on oldest-pending
age, backlog, and expired leases.

A `409 legacy_observation_delete_requires_upgrade` is a durable refusal of a
deletion that does not include history, not a completed deletion or retryable
transport failure. It keeps `PendingCloudDeletionTask` and records the hold in
existing `OfflineJobRecord` fields, without changing the SwiftData schema. No
automatic reconciliation exists for those holds. An `explicitUserDeletion` is
never held for this reason: if an older server refuses it, it retries with
ordinary backoff, and one that an older app held resumes by itself.

`CloudDeletionIntent` stores version 1, exact scan ID, requesting account UUID,
and origin in the deletion job's existing `metadataJSON`, atomically with the
pending task and local removal. Explicit library/Insight and non-biological bulk
deletion use `explicitUserDeletion`; both inference/review replacement paths use
`reanalysisReplacement`; automatic non-biological expiry uses
`nonBiologicalRetention`. This is requester provenance, not proof of scan
ownership or authorization to delete observation history. The server still
verifies ownership. The `/delete-scan` body is `{scanId}`, plus
`includesHistory: true` for `explicitUserDeletion` only.

An existing pending task never acquires or replaces provenance on re-enqueue.
Missing jobs are rebuilt without inferred authority. Bounded discovery holds
missing, malformed, unsupported-version, or scan-mismatched intent as
`needsAttention`, code `cloud_deletion_intent_requires_review`, and no retry
date. This is a lazy semantic migration using V54's existing fields; there is no
SwiftData schema/model change. Older tasks cannot be attributed to the currently
signed-in user. Explicit local removal without a stable session can still
commit, but its unproven cloud request is held. Automatic expiry waits for a
stable account lease before starting.

`CloudDeletionAccountWork` retains an account-work lease through queue
discovery, dispatch, and acknowledgement. Only matching-account intent is
claimed; other accounts' tasks and deadlines are left intact. Each request binds
the transport to that account. A classified 401 returns to the durable retry
owner without starting session recovery while its outer lease is held. A stale
lease or replaced model context prevents acknowledgement, preserving running
tasks for idempotent replay. Foreign-account and unproven job deadlines do not
wake the scheduler; normal authentication/foreground/reconnect drains reconsider
matching work when its account returns. All-foreign sweeps finish without
recurring wakes, just as all-held sweeps do.

Discovery uses timestamp/scan-ID keyset pages: at most two 200-row pages and 200
runnable tasks per drain. The scan-ID tie-breaker uses lexical ordering to match
the cursor predicate; localized numeric sorting is not a valid keyset order. A
dedicated `cloud-deletion-discovery` job persists a version-2, account-bound
cursor in `metadataJSON` and a scheduler wake when the budget is exhausted, even
if every inspected task is held. The cursor also records whether an earlier page
offered runnable work. End-of-sweep clears the cursor and, when that marker was
persisted, schedules one head sweep so an interruption before batch
dispatch/acknowledgement cannot strand earlier tasks. All-held sweeps finish
without recurring wakes; new earlier tasks join the next head sweep. This bounds
task discovery without letting a held prefix starve later deletion requests. An
account change, old unbound cursor, or invalid cursor restarts at the head:
another account's sweep may have skipped this account's earlier requests. Cursor
ownership only scopes discovery; each task still requires its own valid intent.

While a deletion batch owns the process-local single-flight latch, the scheduler
ignores only the discovery job's deadline. Its cursor and deadline remain
durable for restart, and unrelated jobs retain their wakes. Every exit from the
drain releases the latch and rearms persisted deadlines. This prevents a slow
network batch from repeatedly waking all sync services once per second.

### 3. Upload Interception (`softDeleteQueuedScan` & `deleteQueuedScan`)

If the scan being destroyed is actively queued for upload, invoking
`deleteQueuedScan(scanId:)` cancels isolated URLSession transmission streams,
deletes the `OfflineQueuedScan`, and removes local files only after the
SwiftData save succeeds. Save failure rolls back the pending queue deletion and
leaves disk intact for retry. The secondary `softDeleteQueuedScan(scanId:)`
tombstones the `OfflineQueuedScan` record
(`scanStateRaw = ScanQueueState.failed.rawValue`) only when its save commits,
structurally excluding it from future sync attempts across disconnected logic
flows. Records are hard-purged later via `purgeSoftDeletedRecords()`, which also
rolls back on save failure before touching disk.

### 4. Network Polling Sync (`syncPendingDeletions`)

On `NWPathMonitor` reconnect or a persisted scheduler wake,
`syncPendingDeletions()` drains the `PendingCloudDeletionTask` queue. Discovery
examines at most **two 200-record pages** and selects at most **200 runnable
tasks**, using the durable continuation described in
[cloud deletion tasking](#2-cloud-deletion-tasking-pendingclouddeletiontask).
Remaining work can advance on that continuation without another reconnect.
Deletion requests are fanned out **concurrently in batches of 10**, reduced to
**3 in Low Power Mode**, via `withTaskGroup`. Each batch fans out all its child
tasks simultaneously, collecting results before the next batch begins. A single
`modelContext.save()` runs once after all batches complete, removing all
successfully confirmed tasks in one write. If that save fails, the context rolls
back so the deletion tasks remain durable and can be retried, even though the
remote deletes may already be idempotently complete. Capping concurrency
prevents connection-pool exhaustion; batch duration depends on the network and
server responses.

The task is removed only when `MerianNetworkClient.deleteScan` returns after
`ScanLifecycleResponseDecoder.confirmDeletion` accepts a 2xx body with explicit
Boolean `success: true`. `invalidResponse` is not not-found proof: it can
represent a missing/non-HTTP response, an unresolved auth/session failure, or a
malformed/contradictory 2xx body. Ordinary transport, HTTP and decoding failures
retain the task for retry until the server explicitly confirms success. The
exact `409 legacy_observation_delete_requires_upgrade` instead retains a
replacement or retention task as a durable hold without automatic retry; the
person's own deletion keeps retrying. Ordinary cloud erasure does not inherit
the scan-analysis ten-attempt pause: its maintenance-scope exponential delay
still caps at 15 minutes, but the privacy request never expires. A pending task
is authoritative, so the next drain also repairs legacy `needsAttention` jobs
and contradictory local `complete` or `cancelled` job states before retrying,
after excluding every job carrying the history-hold code. The owner-bound
endpoint rejects a different active account rather than confirming someone
else's deletion; the task remains queued until its owner session can resume it.
Server-declared already-absent scans use the same validated `success: true`
envelope, so idempotency never requires guessing from a client error category.
The result-processing loop builds a `[String: PendingCloudDeletionTask]`
dictionary once before iterating results, making each lookup O(1) instead of the
previous O(n) linear scan (was O(n²) overall for large batches). Before
dispatch, the drain resolves every matching `OfflineJobRecord`, excludes held
jobs, repairs contradictory legacy status, and commits all `.running` claims
before sending a request. A job-read or claim-save failure sends nothing. After
transport, each result must still resolve and update its durable job before the
matching deletion task is removed; a read or save failure rolls back and retains
the task for idempotent retry. A process-local single-flight latch serializes
the whole drain across scheduler, repository, and UI wake sources. Its `defer`
releases the latch and rearms persisted wakes; after process termination, the
persisted `.running` status remains runnable and the owner-fenced endpoint makes
replay idempotent.

## The Collections Pipeline

Merian supports creating custom `ScanCollection` buckets while fully
disconnected.

1. **Entity Instantiation**: A user taps "New Collection" — a `ScanCollection`
   is inserted into SwiftData and `modelContext.save()` is called immediately.
   The collection is durable locally from this point.
   `CollectionMutationService` trims names, rejects duplicates against
   non-deleted local collections, reserves `"Favorites"` as a protected system
   collection name, rejects attempts to rename or delete that folder, and only
   enqueues cloud sync after the local save succeeds. The feature-owned
   `CollectionActionAlertModifier` owns alert presentation and delegates the
   mutation to that service. A failed save explicitly restores the captured
   pre-mutation model values before rolling back the SwiftData context; no
   library invalidation or collection-sync job is emitted for the rejected
   mutation.
2. **Background Upload**: `OfflineQueueManager.shared.enqueueCollectionSync()`
   is triggered, creating or updating the coalesced
   `OfflineJobRecord(id: "collection-sync")` instead of treating a process-local
   or `UserDefaults` flag as the source of truth. A one-release startup bridge
   imports any legacy `UserDefaultsKeys.needsCollectionSync` bit into that job
   record, then the shared `syncCollectionsIfPending()` /
   `drainCollectionSyncIfPossible()` single-flight path pushes
   `CollectionSyncSnapshot` arrays through `CollectionSyncService` and the
   `MerianNetworkClient+Collections.swift` endpoint owner. The private network
   DTO preserves the `sync-collections` Edge contract. The upload is wrapped in
   `BackgroundTaskWrapper.execute(name: "CollectionSync")` so iOS grants
   additional background time if the user closes the app immediately after
   creating a collection. Repeated automatic push failures use the same bounded
   retry budget as other offline jobs; after the budget is exhausted, the
   coalesced job moves to `needsAttention`. A later local collection mutation
   re-queues the job and resets that retry budget because it represents new user
   intent. A classified `401` also returns through this durable failure path
   rather than starting Auth recovery from inside the task that Auth recovery
   must first drain.

   **Diff-based Edge sync**: The `sync-collections` Deno function handles
   explicitly passed soft-deletions (`is_deleted: true` or `isDeleted: true`)
   securely before performing a set-based delta sync for `collection_scans`
   membership. It computes the desired membership from the client payload and
   diffs it against the current Supabase state. Existing memberships are fetched
   for all owned incoming collections with one keyset-paginated
   `.in("collection_id", ownedIds)` query ordered by `(collection_id, scan_id)`,
   resuming after the last composite primary key rather than using range/OFFSET
   pages or one round trip per collection. Only the delta (rows to add and rows
   to remove) is written. We intentionally do not use implicit destructive diffs
   for whole collections to prevent devices with missing histories from
   obliterating remote databases. Collection ownership is admitted atomically by
   `upsert_owned_collections`: new and same-owner IDs continue, while foreign or
   concurrently colliding IDs remain unchanged and are skipped without blocking
   unrelated collections. Membership additions use
   `insert_owned_collection_scans`, which joins both the collection and scan to
   the authenticated owner. Scans that have not synced yet—and foreign scans—are
   skipped for a later sync pulse rather than causing the whole chunk to fail.
   An ownership-RPC error stops hydration and membership writes. A database
   owner-match trigger and split authenticated RLS policies independently reject
   cross-owner memberships. Removals are grouped by `collection_id`. A
   `MAX_COLLECTIONS = 200` cap is enforced server-side.

   **Strict Concurrency Gating**: To prevent race conditions where out-of-order
   network requests resurrect deleted collections, all collection pushes now
   flow through one shared drain path. `OfflineQueueManager` retains the active
   `collectionSyncTask`, so concurrent callers await the same in-flight work
   instead of launching parallel requests. A monotonic `collectionSyncRevision`
   is incremented on every local collection mutation; a successful sync marks
   the collection-sync job complete only when the captured revision still
   matches. If a newer rename/delete arrives while the old request is in flight,
   the job remains pending/waiting and the next drain loop replays the newer
   state. The active V52 application-owned `isPendingDeletion` marker is mapped
   to the released `isDeleted` column, so this ordering guarantees
   `is_deleted: true` reaches the Edge function after any stale upsert
   snapshots.

   **Local Tombstone Lifecycle**: When a collection is marked for deletion in
   the UI, `CollectionMutationService` assigns the local marker and executes its
   injected `ModelContext.save()` boundary before enqueueing sync. It restores
   the previous value, rolls back, and suppresses downstream work when that save
   throws. Once an acknowledged payload contains `is_deleted: true`, a fresh
   `BackgroundDatabaseActor` hard-deletes the matching local row only if it is
   still marked `isPendingDeletion`. A concurrent local reactivation therefore
   survives the stale acknowledgement. The original V50 `isDeleted` Swift
   property remains only in its frozen fixture; the later processed V50 graph
   and the V51 active model use `isPendingDeletion` for the durable boundary.

   The V50 repair froze the released graph and mapped the active non-reserved
   property with `@Attribute(originalName:)`. V51 retains that field and wire
   behavior while its custom migration changes only preferred-name ownership.
   Disk-backed fixtures for both released V50 checksums cover the full boundary.
   See
   [ScanCollection schema](./04-database-schema.md#scancollection-user-albums).

   > [!IMPORTANT]
   > **Apple Sign-In (`ES256`) and Edge Functions:** Merian utilizes Apple
   > Sign-In on iOS, which issues JWTs signed with `ES256` rather than the
   > typical `HS256`. Supabase's Kong API Gateway natively rejects `ES256`
   > tokens by default, resulting in silent **401 Unauthorized** errors that do
   > not even reach the Deno runtime. Anonymous-compatible authenticated routes
   > must be deployed with `verify_jwt = false` / `--no-verify-jwt`. This
   > bypasses Kong's fast-path validation and allows our internal `requireAuth`
   > wrapper in `_shared/auth.ts` to validate the token. Most routes retain
   > `supabaseClient.auth.getUser()`; latency-sensitive
   > identify/deferred-context routes use the cached-JWKS `getClaims(token)`
   > path with explicit claims validation. Both strategies natively support
   > `ES256`. Deliberately public routes such as `species-dictionary` also use
   > `verify_jwt = false`, but skip `requireAuth` and must document their public
   > data boundary.

3. **Resilient Sync Architecture**: `syncCollectionsIfPending()` /
   `drainCollectionSyncIfPossible()` no-op when offline or unauthenticated.
   Collections created in these states remain in SwiftData and are picked up by
   the push-before-pull ordering described in step 4.
4. **Push-Before-Pull Ordering**: `syncHistoricalScansDown` routes pending
   collection uploads through the same
   `OfflineQueueManager.drainCollectionSyncIfPossible()` path — **before**
   fetching the cloud collection list. This guarantees that any collection
   created while offline or before authentication completes is in the cloud
   before the reconciliation delete pass runs, and also prevents launch-time
   historical sync from bypassing the normal collection single-flight latch. If
   pending collection mutations cannot be drained safely, historical
   reconciliation aborts rather than reconciling against stale cloud state.
5. **Reconciliation**: After all scan pages have been streamed,
   `syncHistoricalScansDown` calls
   `HistoricalDatabaseActor.syncCollectionsDown(remoteCollections:)`.
   Collections present in the cloud response are upserted. **Inbound Tombstone
   Shield**: If the cloud response erroneously includes a collection with a
   durable local application tombstone, the cloud response is ignored. This is
   intended to protect against delayed Edge work resurrecting a deleted entity;
   the active V52 property-name mapping makes that shield durable for reopened
   stores. Collections absent from the cloud response and not named "Favorites"
   are deleted locally. Because step 4 guarantees every local collection is
   already in the cloud, the delete pass only removes collections the user
   genuinely deleted on another device. `syncCollectionsDown` also clears the
   actor's `cachedLocalIds` set, releasing the accumulated ID set from memory at
   the end of the sync cycle.
6. **FK Safety**: If the assigned scan UUID hasn't reached Cloudflare R2 yet
   when the collection payload arrives, the Edge node safely absorbs the
   Postgres foreign-key rejection. The collection itself is saved. On the next
   collection-sync drain the scan reference resolves.

**Collections debugging quick-check**:

- Confirm the local `isPendingDeletion` tombstone persisted in SwiftData after
  save and refetch. The same reopened value must project to `is_deleted: true`;
  a false payload is a regression, not convergence.
- Confirm the coalesced `OfflineJobRecord(id: "collection-sync")` remains
  `pending`, `running`, or `waiting` until the newest collection mutation has
  been pushed successfully. `UserDefaultsKeys.needsCollectionSync` is only a
  legacy bridge and should not be the active scheduler authority.
- Confirm the remote `collections` row is absent after the `sync-collections`
  delete path runs.
- If a deleted collection ever reappears, inspect whether a stale upsert raced
  the tombstone or whether historical sync pulled an unexpected remote row.

**Critical ordering rule:** The collection push drain must always complete
before the pull (cloud collections fetch) in `syncHistoricalScansDown`.
Reversing this order causes local-only collections to be treated as obsolete and
deleted.

## Restoring Historical Workloads (Rehydration)

To support multi-device access and app reinstalls,
`ScanRepository.syncHistoricalScansDown(modelContext:)` pulls cloud history and
reconciles it with local SwiftData. `ScanRepository` owns push-before-pull
ordering, pagination, account fencing, and event publication;
`HistoricalSyncCloudClient` is the sole live Auth/PostgREST query owner;
`HistoricalScanPageDecoder` isolates malformed rows; and
`HistoricalDatabaseActor` owns actor-isolated persistence. The repository does
not resolve Supabase or construct scan/collection queries directly.

### Paginated Cloud Fetch

Both the scans and collections queries are paginated via Supabase PostgREST's
`.range(from:to:)` to prevent OOM on accounts with large histories:

- Scans: pages of `HistoricalSyncPolicy.scanPageSize` (200) records
- Collections: pages of `HistoricalSyncPolicy.collectionPageSize` (100) records

Each loop runs until the raw returned page is smaller than the page size,
indicating the last page. Scan pagination uses the remote row count before
decoding, not the count of accepted rows, so quarantining a malformed row cannot
repeat or skip offsets.

`HistoricalScanPageDecoder` applies the production PostgREST `JSONDecoder` to
each scan row independently. Captured Media Wire V1 compatibility accepts legacy
key aliases, retired description timestamps without decoding them, historical
nested video audio, empty manifests, and `localFile` references. Device-local
references are discarded during domain mapping and durable URL columns provide
the fallback. A still-invalid row is logged only with a bounded coding path and
quarantined; valid rows in the same page continue reconciling.

### Streaming Reconciliation (`reconcileScanPage` + `syncCollectionsDown`)

Each fetched page is processed immediately via
`HistoricalDatabaseActor.reconcile(_:in:)` before the next page is fetched. New
scans are saved in the background; only scans that changed are updated on the
main thread, and unchanged scans are left alone. This prevents the full cloud
scan list from accumulating in memory — at 10 k+ scans, the old
"accumulate-then-reconcile" approach could hold 100 MB+ of
`HistoricalScanResponse` structs in RAM simultaneously and trigger JetSam OOM
kills.

A response is left out of the page while its scan waits for a confirmed cloud
deletion, while History owns its identification, or while this phone is still
working on the same native capture. That capture creates its own library record
together with its result and allowance, so a second copy from the server would
lock it. Sync updates the scan again once the capture has saved its result.

Each page passes through these steps inside the actor:

1. **ID Page Bounding Fetch (per page)**: Inside `reconcileScanPage`, the actor
   restricts fetching strictly to the `responseIds` in the current PostgREST
   batch (typically `200` items). It shards this ID set into chunks no larger
   than 500 and issues an array-intersection `FetchDescriptor<LocalScanRecord>`
   for each chunk. The descriptor projects only `\.id`, avoiding full record
   faults while preserving the versioned `LocalScanRecord` typealias. The
   resulting ID set divides the page between `updateExistingScans` and
   `ingestScans`.
2. **`updateExistingScans`**: Receives only the local record sets securely
   matched from the previous bounding fetch. Updates: `localImagePath`,
   `additionalImagePaths`, `referenceImageUrl`, GPS fields, `locationName`,
   taxonomic ranks (`taxonomyKingdom` through `taxonomyGenus`), and
   `customTags`. Backfills `imageQualityScore` when the local value is `nil` and
   the cloud `HistoricalScanResponse.image_quality_score` is non-nil
   (one-directional — never overwrites an existing local value). Saves only if
   any field actually changed. Note: Overwriting `customTags` defaults to
   cloud-wins reconciliation, erasing offline-only tag additions if they failed
   to push before the downward sync.
3. **`ingestScans`**: Inserts new `LocalScanRecord` rows for cloud records
   absent locally entirely. Checkpoint-saves every
   `HistoricalSyncPolicy.ingestCheckpointInterval` (100) records to limit data
   loss if a background task is killed mid-ingest. Rows with invalid timestamps
   are skipped and excluded from the returned insertion count. SwiftData read
   and save failures abort the page as retryable local failures instead of being
   treated as an empty successful reconciliation. _Crucially, it defaults
   `hasBeenViewed: true` when instantiating the record to prevent re-installing
   users from being inundated with thousands of "New" badges on their historical
   archive._
4. **`syncCollectionsDown`**: Called once, after all scan pages have streamed.
   Delegates to `syncCollections` (fetches only the `ScanCollection` records and
   local scan references; upserts collections _except_ those marked as
   `isPendingDeletion` locally which block cloud overrides). It differentially
   merges scan relationships to protect offline queued scans from being
   overwritten, and deletes obsolete non-Favorites collections.
   `syncCollections` now builds its existing-membership map from
   `LocalScanRecord.collections` rather than traversing `ScanCollection.scans`,
   keeping reconciliation aligned with the zero-OOM scan-side relationship rule.
   **Precondition**: `syncHistoricalScansDown` always drains pending uploads
   through `OfflineQueueManager.drainCollectionSyncIfPossible()` before this
   step so that the cloud collection list already contains every local
   collection mutation — the delete pass therefore only removes genuine remote
   deletions, never unsynced local creations. Cancellation is checked before
   pruning and before the final save, and rolls back pending relationship and
   deletion mutations rather than committing a partially traversed remote
   snapshot.

### Lifecycle Execution Hook

This synchronization fires the moment a user transitions from Ghost →
Authenticated and whenever the app recovers foreground state
(`AppLifecycleManager.handleActivePhase`). For the Auth path,
`AuthSessionLifecycleCoordinator` admits historical synchronization only after
the exact manager-published user, nonexpired SDK session, and originating
Auth-event generation are revalidated. `SupabaseManager` retains the deferred
task, which repeats that fence after preferred-name synchronization and before
historical scan hydration, so an account replacement or newly opened Auth
transition cannot inherit a predecessor's work. The existing repository and
offline-queue account leases remain the mutation authority inside each sync.

### Ghost-Rendering Image Optimization

Historical scans restore their Cloudflare R2 URLs directly into `localImagePath`
and `additionalImagePaths` when the physical photo is absent locally.
`Core/Data/Images/Policies/ExternalReferenceImagePolicy.swift` admits only
credential-free HTTPS image URLs before `LocalImageLoader` routes them. Eligible
durable R2 URLs first consult `Recovery/LocalScanMediaRecoveryResolver.swift`
for a surviving Documents file established by exact filename, read-only
rescue-store alignment, or constrained timestamp grouping. Recovery identity is
credential-free HTTPS normalized across scheme/host casing, the default port,
query parameters, and fragments. Without a match, the loader routes the bounded
async network fetch transparently so the user downloads only what is on screen.
A local recovery hit can request `Services/CloudScanImageRepairActor.swift`, but
the actor admits only an exact local URL backed by direct filename or registered
strong evidence. Timestamp-only matches can render locally and never authorize
cloud effects. The actor rechecks evidence across suspension before continuing
authenticated inspection, staging upload, and atomic Scan/Explore reference
repair. An evicted timestamp mapping also advances the affected URL's recovery
revision: the loader bypasses obsolete cached/in-flight results, and retained
image views reload through the shared Core UI modifier. These rules do not
change offline-queue inference ownership; see the canonical
[image recovery contract](../system-architecture/03-image-pipeline.md#historical--remote-images-rehydration).

### SwiftData Typealias UI Quirks

When building UI that references the `LocalScanRecord` typealias, **never attach
a `#Predicate` to a `@Query` property wrapper directly** if the predicate
executes string evaluations across the versioned schema boundaries. The same
internal macro resolution that faults in the background actor will crash the
Main thread upon unboxing `_wrappedValue`. Instead, fetch unbounded records and
filter locally:

```swift
@Query(sort: \.timestamp) private var rawRecords: [LocalScanRecord]
private var cleanRecords: [LocalScanRecord] { rawRecords.filter { $0.isBiological } }
```

## Sync policy owners

The pipeline uses focused, domain-local owners instead of one cross-domain
configuration aggregate:

| Owner and value                                                  | Purpose                                                              |
| ---------------------------------------------------------------- | -------------------------------------------------------------------- |
| `OfflineQueueBatchPolicy.uploadBatchSize` = 5                    | Scans dispatched per sync cycle                                      |
| `OfflineQueueBatchPolicy.pendingScanFetchLimit` = 50             | `OfflineQueuedScan` records fetched per cycle                        |
| `MediaStagingContract.maxUploadItemsPerRequest` = 8              | Media files allowed by `generate-upload-urls` per request            |
| `MediaStagingContract.maxVideoItemsPerRequest` = 1               | Video files allowed by `generate-upload-urls` per request            |
| `ScanMediaPayloadPolicy.maxStagedImageBytes` = 5 MiB             | Maximum staged image bytes fetched by edge inference                 |
| `ScanMediaPayloadPolicy.maxInferenceAudioBytes` = 2.7 MB         | Maximum inline or staged audio bytes accepted for inference          |
| `ScanMediaPayloadPolicy.videoPlaybackExpectedMaxBytes` = 3 MiB   | Client-side target for preferred compressed Pro video playback clips |
| `ScanMediaPayloadPolicy.maxSavedVideoBytes` = 12 MiB             | Hard maximum staged video bytes accepted for persistence             |
| `OfflineQueueStoragePolicy.minimumFreeDiskBytes` = 100 MiB       | Free-space reserve after queue admission                             |
| `OfflineQueueStoragePolicy.singlePayloadSoftLimitBytes` = 25 MiB | Soft ceiling for one queued payload                                  |
| `HistoricalSyncPolicy.scanPageSize` = 200                        | Records per page for scans rehydration                               |
| `HistoricalSyncPolicy.collectionPageSize` = 100                  | Records per page for collections rehydration                         |
| `HistoricalSyncPolicy.ingestCheckpointInterval` = 100            | SwiftData save frequency during bulk ingest                          |

## 2026-04 Hardening Updates

- Offline scan completion now preserves the user’s original capture timestamp
  all the way through `BackgroundInferenceFinalizationService` and its focused
  persistence actor handoff. Replayed scans no longer jump to the top of the
  library purely because they synced later.
- The deletion side of the offline pipeline now follows a strict order: persist
  `PendingCloudDeletionTask` + local row deletion first, then remove local media
  after the SwiftData save commits.
- `InferenceEngine` cancellation now forwards a presentation reset to its
  private `InferenceWriteCoordinator`. The coordinator clears stale pending
  background DB writes, increments the generation so queued work cannot drain
  into the next presentation, and cancels active handles. Those handles remain
  tracked until completion so an Auth transition can await write quiescence
  before changing identity.
- Live, historical, and identification-review follow-up hydration now uses
  `InferenceHydrationCoordinator` task slots. GBIF remains a structured child of
  whichever slot resolves or loads its taxon key. A replacement cancels its
  current slot without discarding the old handle, so a cancellation-ignoring
  operation remains visible to the Auth-transition drain until it terminates.
  Offline result recovery still enters through the stable `InferenceEngine`
  methods. Exact background/queued-result admission and queued-record handoff
  order live in `InferenceSessionLifecycleCoordinator`; the hydration
  coordinator does not own durable queue or recovery-presentation state.

## 2026-05 Queue I/O Update

- `deleteQueuedScan`, `purgeSoftDeletedRecords`, and `enqueueCapture` now funnel
  disk cleanup and queued media writes/adoption through `FileIOActor`, not
  inline main-actor `FileManager` calls.
- Collection reconciliation is now scan-driven: use
  `LocalScanRecord.collections` projections for membership diffs instead of
  traversing `collection.scans`.
- Queue mutations now use rollback containment: failed queue saves roll back
  pending SwiftData changes, refund any just-consumed free quota, and keep
  external side effects behind committed local state.

## Composed terminal acceptance

The runtime audit includes staged visual Capture submission through a private
SQLite queue and production inference terminal routing. A paused decoder proves
that duplicate callbacks cannot drain the owner's Auth lease or let sign-out
advance before durable finalization. The same test verifies queue retirement,
retained media and Insight binding. Scoped terminal dependencies isolate SDK
session state and publication effects while live defaults retain their existing
behavior. This is local runtime evidence; it does not emulate an OS-delivered
URLSession callback, camera hardware, or process termination/relaunch.

### Pro foreground timeout trial (2026-09-20)

Live queue-backed Identify uses a 30-second URLRequest timeout for paid or
complimentary Pro funding, with 15 seconds for other or unknown funding and 90
seconds for queue-less callers. Admission snapshots funding from the exact
persisted job and foreground generation without a suspension or a later
entitlement read. This is local transport policy, not server authorization.
URLRequest's timeout measures inactivity rather than a total pipeline deadline.
The longer Pro wait may avoid recovery for a healthy slow response, at the cost
of waiting longer on a stalled connection. No inline transient replay is added;
the durable queue retains retry and duplicate-inference ownership. The existing
three-second initial `video_promotion_started` poll and later 15-second polls
remain unchanged, with server `retry_after` taking precedence.

## Library identity replacement

The [guest library transition contract](./21-guest-library-transitions.md) owns
the operation-specific inventory, final write fence and sign-out journal.
`LibraryMutationInventory` includes failed/needs-attention jobs and
unacknowledged local details. `LibraryDetailsSyncService` persists immutable
owner-bound notes, tags and Favorites operations in `OfflineJobRecord` before
saving edits. Species preference acknowledgment records exact accepted values
rather than inferring completion from a sync timestamp. Neither upload
acceptance nor durable pausing alone authorizes identity replacement.

### Prepared history enrollment and local erasure protection

QueueManager retains a bounded explicit enrollment owner, separate from the
scheduled drain and child-analysis preparation. At most four parent operations
run; repeated taps share work only under the same owner, auth generation and
container and exact review/display baseline. The caller can capture an eligible
baseline before suspension; the same ticket must match before durable staging,
when joining existing work and at commit. This prevents a later tap for a
different correction from joining the original request. Environment and token
checks fence service admission and returned results. Cancelling a waiting caller
withholds its result without cancelling shared work. Auth cancels and awaits
retained operations before draining account leases; cancelled operation slots
remain occupied until transport exits. Direct repository deletion cancels a
matching parent/container only after its database commit. Other erasure paths
preserve their durable deletion fences. None of these events removes an
ambiguous enrollment hold or schedules its retry. History/status reads do not
enroll, and enrollment requires no inference consent. Ordinary entry remains
disabled.

Before the prepared enrollment RPC, native code persists an owner-bound intent
in the existing `.future` job store. The namespace is never scheduled; errors
and restart preserve its explicit-retry hold. Under the shared persistence lock,
replacement deletion and automatic expiry protect held and acknowledged history.
Explicit user deletion atomically retires a protected observation's intent to a
metadata-free terminal identity fence alongside normal cloud deletion and local
erasure. Cloud deletion receipt cleanup does not remove this fence; late history
pages remain unable to recreate the scan. Full account purge removes it. This
local fence does not authorize remote deletion of retained history or release
backend rollout controls. The
[native history owner](../../apps/ios/Merian/Core/Data/AnalysisHistory/README.md#prepared-native-enrollment)
defines the exact intent and tombstone lifecycle.

## Legacy review protection during history enrollment

The native review outbox retains a scan-only request when staged or acknowledged
history makes it ineligible. Its enqueue, carry endpoints, dispatch admission,
response commit and conflict-recovery writes check a fresh context under the
shared review persistence lock. Existing protected jobs become `needsAttention`
with no deadline and retain their exact payload. The server's exact
`analysis_bound_review_required` response applies the same hold even when this
device has not yet learned about enrollment. No alternative endpoint, automatic
revision rebase or legacy-authority fetch is attempted. Carry rechecks both
observations after post-acceptance work before source retirement.

The interactive review/Community guard also requires exactly one current local
record; missing context, deletion, duplicate rows and lookup failure deny the
operation. History activation remains disabled.

## Prepared analysis-bound review outbox

The separate native review outbox saves exact owner, observation, analysis,
operation, decision and expected revisions before dispatch. An operation UUID
cannot rebind locally; an exact replay recovers its original request or receipt
before checking whether a new foreground decision is still current. Undo needs
the saved applied Reject association for the same owner and target. A current
rejected flag alone is insufficient.

Server receipt and local projection completion are separate durable phases.
After receipt storage, request dispatch is forbidden. The prepared reconciler
reads exact target and selected states under one account lease and requires the
same observation revision and selection. Its fresh locked transaction applies
the selected state before advancing the outgoing target cache, then completes
the receipt in that same save. Reading a nonselected target cannot advance the
parent revision by itself. Baseline, claim, account and deletion changes deny
commit; failed admission or save rolls everything back. New reads require a live
claim, while an unchanged late final reply can settle. The prepared delivery
service handles one saved operation under an account lease. Its mutation
validator rechecks the exact claim after Auth awaits before sending; ambiguous
replies retain the original request. Acknowledgement requires a new
receipt-phase claim, and reconciliation failures never resubmit a received
decision. A dedicated queue-owned pass delivers at most eight due operations
under a retained account lease without blocking other drains. Its task remains
retained through cancellation and is awaited before Auth lease drain. Offline,
constrained, owner and context changes invalidate work. Strict review candidate
dates restore pending and interrupted work; the raw kind stays outside generic
wake discovery. Malformed running claims cannot be reclaimed without their
original start/expiry, and held work has no recurring timer. Database
uncertainty propagates to a five-second owner/manager/container-qualified
fallback, rather than silently losing recovery. Ordinary UI remains unconnected.
This adds no SwiftData stored fields or schema version.

Owner, deletion and claim fences apply to every commit. Direct/bulk deletion
uses the immutable observation-qualified job namespace even after metadata
corruption; cloud-confirmed cleanup requires decoded ownership. The
[native review owner](../../apps/ios/Merian/Core/Data/AnalysisHistory/README.md#prepared-analysis-bound-review-persistence)
defines the receipt, claim and recovery boundary. History activation remains
disabled.

## Prepared community-help delivery completion

The queue-owned publication drain retains one task across joined callers and
Auth cancellation. Only the actual task exit, after account-lease release,
notifies `publicationDeliveryGeneration`; a replaced account or model context
suppresses that notification. Scheduling is rearmed by the same exit, not by
each joiner. The generation supports local exact-operation status refresh and is
not proof of successful admission or current public visibility. No idle polling
or idle account lease is introduced, and ordinary consent access stays disabled
pending the remaining presentation and rollout qualifications.

The prepared local operation-status reader requires exact owner, observation,
analysis and operation identities. A valid parent/child scope with no exact job
returns absence; deletion, account mismatch or malformed state returns an error.
It shares structural validation with discovery and direct claims, preventing a
running row with a missing or changed recovery deadline from redispatching.
Acknowledged waiting work without a previous dispatch remains valid. Local
attention and terminal receipts stay out of scheduling; storage failures retain
the bounded recovery wake. The status is a minimal saved-operation projection,
not current public visibility, and adds no idle network work.

Foreground community-help preparation has a separate retained owner, bounded to
four exact ticket/session/generation/container scopes. It coalesces identical
reads and withholds stale private results. Queue account-transition quiescence
cancels and awaits these tasks before Auth lease drain; slots remain occupied
until the service releases its lease, including cancellation-ignoring responses.
Overlapping drains block admission until all captured work exits. A cancelled
waiter does not cancel another caller's shared read. This adds no durable
intent, automatic replay, timer, idle lease or ordinary UI activation.

### Prepared native audio task lifetime

`ObservationAudioExecutionOwner` is queue-retained independently of the photo
scheduler. It admits at most one explicit operation and coalesces only an exact
saved snapshot/session/generation/container key. The task owns an injected
account lease through actual operation exit; lease release precedes clearing the
slot and its sole completion callback. A duplicate caller neither starts another
operation nor emits a completion notification.

Offline or constrained connectivity cancels dispatch but retains the slot and
same-account known-answer settlement. Auth invalidation immediately revokes both
predicates, closes admission even before awaiting, and overlapping drains keep
admission closed until retained work exits. Both existing queue Auth quiescence
seams invalidate and await the audio owner. Common scope must fence account,
session, generation and container; presentation dismissal and connectivity must
not be folded into the known-answer predicate. Durable claim/source/deletion
checks remain mandatory in the execution store.

The owner cannot grant a dispatch permit or reset a consumed attempt. The
explicit queue entry and execution ordering below connect injected service work
to this owner; App/UI callers and automatic scheduling remain absent. All gates
remain disabled.

### Exact audio interruption recovery

The retained audio scope now gates `readForInterruption` and `interruptRunning`.
These use a separate, narrow noncancelling persistence transaction for reads and
safety holds; ordinary dispatch transactions still check cancellation. Scope
construction remains private to the owner file. It binds the full original
intent and container, current settlement authority, at most one claim
advancement and preserved consumed-marker lineage. The original source, owner,
parent including pending deletion, child namespace, erasure absence and
queue/job shape are revalidated under the shared persistence lock. Current
settlement scope is checked again before saving.

The only mutation is exact running-to-held CAS. An exact duplicate can recover
its corresponding held state after a lost save acknowledgement. A replaced
snapshot, later generation, completed child, erasure receipt, changed source or
invalidated owner fails closed. Request bytes, attempt and consumed marker are
unchanged; no claim or dispatch capability is returned. After consumption
commits then throws, the cancelled task can read the saved marker and hold it;
it cannot use the failed call to authorize HTTP. Consumed held work permits only
outcome recovery. Unconsumed held work still requires explicit fresh consent and
the existing resume transaction. The explicit retained queue connection
preserves these fences; no timer or automatic adoption was added.

### Explicit audio execution ordering

The prepared `ObservationAudioExecutionService` is dependency-injected and can
run only with an exact-entry scope from the retained audio owner. It does not
install live delivery or automatic queue admission. Explicit running recovery
first persists a hold. Held consumed work advances a recovery claim and performs
only exact outcome lookup; it never reads files, asks for inference consent,
uploads or analyzes. Held unconsumed work needs fresh fixed-Gemini authorization
before resuming. Initial idle work can claim its first invocation.

For unconsumed claims, locked WAV verification and exact upload receipt checks
precede a fresh authorization and consumed-marker save. A throwing save grants
no dispatch capability, including commit-then-throw. Noncomplete dispatch
receipts, missing/malformed outcomes and network uncertainty persist a hold.
Complete receipts require exact V4 outcome recovery before append and cleanup.
Ordinary cancellation can settle already received result bytes; account/claim
loss cannot. No timer, successor, refund, selection change or legacy funding is
introduced. `ObservationAudioExecutionDependencies.live` binds an explicit
client and file store to the closed audio boundaries. `requestAudioExecution`
requires the original snapshot and verified preparation, current account context
and eligible connectivity. Its retained task awaits a single exact receipt erase
through the injected erasure owner, then checks settlement scope before its
completion notification. This bounded cleanup never joins the backlog loop.
Cancellation, purge suspension or I/O failure preserves a pending erasure
receipt without changing successful result completion. Auth teardown awaits
actual lease exit. App/UI invocation and automatic scheduling remain separate,
disabled work.

### Audio submission recovery before binding

The typed `ObservationAudioExecutionStore.admissionState` read is the
prerequisite for explicit Capture submission retry. Under the shared transaction
it validates the frozen source and namespace, then returns only exact absence,
an exact preparation phase (`files_pending` or `admission_pending`) or the saved
execution snapshot. Damaged, mixed or unknown state fails closed. Both binding
replay and the final binding CAS use that same strict discriminator; decoding
errors cannot authorize another preparation.

`ObservationAudioSubmissionBinding` retains authorization through the shared
preparation owner, acquiring and releasing its account lease inside the task.
Existing Auth drains cancel and await it. Exact saved binding is recovered
before current inference consent; this preserves the original request and
consumed marker but grants no provider invocation. Fresh authorization is used
only for verified `admission_pending` work. A throwing save returns no success,
even if committed; a later explicit retry recovers the exact binding. File
preparation and explicit queue start remain separate operations. This owner has
no scheduler or live Capture/UI caller, and all activation gates remain
disabled.

### Capture audio submission handoff

The prepared `CaptureAudioReanalysisSession` freezes its source/container and
presentation generation at entry, then freezes child/media IDs, exact WAV bytes
and ordered descriptions synchronously at the explicit submit tap. Off-main
verification uses only this plan. Every retry retains it; changed input fails
instead of silently reminting a child.

Strict admission recovery precedes file preparation. Bound work bypasses files
and fresh consent; unbound work uses the existing producer and retained binder
with common account scope. Presentation currentness separately gates post-await
return and queue handoff. A bind that throws cannot start execution, even when
its save committed; later explicit retry reads the same binding. A fresh exact
snapshot read must match before invoking the injected queue entry. Queue
unavailability retains the request. The queue's long-lived predicate must not
capture presentation lifetime. No ordinary Capture route or scheduler is
installed, V4 source reuse remains explicitly unsupported, and activation gates
stay disabled.

### Inert audio Capture access

`CaptureAudioReanalysisAccess` binds the prepared session to explicit App-owned
cloud, preparation, authorization and queue dependencies. Opening checks owner,
auth session/generation and container, captures the exact historical source, and
releases its short lease before returning. Submit retains the frozen common
scope independently of its caller's presentation predicate. The queue adapter
receives only the saved snapshot, proof, frozen auth/session generation,
container and file store. It uses the existing retained audio execution and
receipt-bound erasure owners. Connectivity controls dispatch, while known-result
settlement remains account scoped.

The App installer stays false and ordinary Capture routing is unchanged. A
closed presentation can leave durable work inert. The explicit resume adapter
below supplies the saved-child boundary; bounded child-selection UI, ordinary
installation and the V4 source contract remain required before the complete
audio journey is qualified. No opening, construction or ordinary scheduler
dispatches that work.

### Exact audio child recovery proof

The read-only `ObservationAudioResumeStore` takes explicit owner, observation,
source and child IDs. It recaptures that source's immutable local snapshot,
reads only the exact child/job pair, and reconstructs the saved submitted
preparation from its original manifest or bound request. Source digest and
identity must match. Off-main reconstruction is followed by the shared strict
admission validator, so current row shape, deletion/erasure namespace, source
and account fences apply after suspension. Missing work is unavailable, never
new preparation; malformed and held-draft metadata fail closed.

The returned phase or exact execution snapshot preserves any consumed marker. It
grants no claim or provider capability and performs no network, file, consent,
scheduling or write operation. A valid in-flight phase advancement may be
reflected only when immutable proof still matches. Explicit resume ownership,
user-selected child presentation and locked missing/changed-file remediation
remain separate. Ordinary access and activation stay disabled.

### Retained explicit audio resume phases

`ObservationAudioResumeSubmission` uses the shared preparation owner
sequentially for exact proof lookup, existing-only file recovery and binding.
Account leases begin and finish inside each retained task, so Auth quiescence
includes actual lease release. It never holds an owner slot while invoking
another phase that requires that slot. Suspended callers revalidate account and
the frozen source through the lock-owning boundary before returning private
state.

A nil-byte audio producer is now a recovery operation only: missing saved work
fails instead of inserting a child. Bound resume bypasses files and binding
consent and preserves original request and consumed marker. The returned ready
value contains proof and snapshot, not provider authority. Unbound recovery
verifies the exact saved file under the filesystem lock, then uses current
consent for binding. Concurrent binding may require another explicit same-ID
retry; there is no automatic replacement, timer or provider replay. UI and queue
handoff remain uninstalled, and activation stays disabled.

### Inert explicit audio resume handoff

The prepared audio access accepts an explicit owner/observation/source/child
identity and freezes common account/session/generation/container scope with a
short opening lease. It creates no new Capture plan and defers proof recovery to
`ObservationAudioResumeSubmission`. No lease remains idle in the presentation.

The returned closure gates entry and handoff on presentation currentness, but
passes only common account scope to retained preparation and the execution
queue. After recovery it requires a fresh exact saved snapshot before starting
the existing queue owner. Presentation loss preserves committed binding for a
later explicit same-ID resume; account loss prevents stale binding/handoff.
Consumed requests retain outcome-only recovery, never a provider successor. The
ordinary installer remains false. Bounded saved-child selection/status UI and
automatic adoption are not introduced by this adapter.

### Saved audio status is not execution authority

The local `ObservationAudioSavedStatus` reader uses owner/parent-scoped lexical
child pagination with a 1–20 limit and one look-ahead. It releases the shared
persistence lock before exact asynchronous proof reads, and rechecks common
scope and enrolled parent before return. A cursor cannot cross owner or parent.

Each accepted summary contains the exact four-ID child identity and persisted
phase only. Running/held states retain the distinction between consumed and
unconsumed attempts. Reading never rearms, binds, claims or dispatches work,
reads files, requests consent, or acquires an Auth lease. Omitted records are
counted without exposing their metadata. Expected validation failures can be
omitted; cancellation, account changes and unclassified store/parser failures
abort the page. Cursor advancement includes omitted links, not the look-ahead.

Pages are advisory per-child reads, not an atomic execution snapshot or proof
that new work is admissible. A later explicit action revalidates through exact
resume and queue admission. Retained account-scoped presentation, saved-child
selection UI and ordinary App installation remain separate work.

### Retained audio status account lifetime

The queue's `audioStatusOwner` retains up to four local status reads. Coalescing
requires the same owner, observation, account session, generation, container,
cursor and page limit. The injected reader remains responsible for locked
identity/proof validation; the owner checks the captured account lease around
the await. Lease release precedes slot removal, including failure and
cancellation. The owner has no idle lease, polling or connectivity requirement.

Cancelling one joined waiter only withholds that page. Its presentation must be
checked separately after return; it cannot cancel another waiter or substitute
for the common account predicate. Exact common-scope cancellation and Auth
invalidation cancel retained work. Both queue Auth quiescence seams close
admission immediately, then await actual read exit before account-lease drain. A
drain count and invalidation token preserve closure across overlapping drains
and a later invalidation; cancellation alone never releases a live read's slot.

No status access or selection UI is installed by this owner. Reading neither
starts execution nor authorizes retry or replacement. Every explicit saved-child
action still requires exact resume and execution admission. Gates remain false.

### Inert audio status presentation boundary

`CaptureAudioStatusAccess` captures exact owner/observation/session/generation/
container scope during a short leased opening. The reader's shared-lock parent
validator checks current enrollment without enumerating children. The lease ends
before the page closure escapes. The injected queue status owner retains only
active page reads, repeating parent/proof validation and accounting for all
cursor and page-limit checks.

Presentation currentness is checked before and after each awaited page and is
never part of shared account ownership. A cancelled or stale waiter receives no
page; it does not cancel a different joined waiter. The inert composition
installs this optional capability separately from audio capture/resume, using
the same injected cloud and account context. Ordinary App installation stays
false. No UI route, selection, execution wake or automatic recovery is added.

### Explicit saved audio presentation model

The inert App factory connects `CaptureAudioSavedRequestsModel` to its scoped
status capability and the separate exact four-ID resume access. It does not
install a rendered chooser or ordinary route. Status pages remain advisory:
loading, paging and reopening never select or resume a request.

The model retains one bounded page, clears previous rows/selection before each
load, and offers no stale action after errors. Only an explicit current-row
selection followed by the final Continue tap opens resume, synchronously before
creating its presentation task. No identity is minted or substituted; failure
retains the selected saved identity. Existing preparation/binding and execution
transactions remain the authority for every action, including consumed
outcome-only recovery.

Stale page/resume callbacks cannot restore a closed presentation. Closing
cancels only its waiter; queue-retained tasks and durable work remain separately
owned. Opening a model has no idle lease, timer, automatic rearm or dispatch.
Account scope still comes from the injected access; the model never adopts a new
account generation. All installation gates remain false.

### Retained video reservation boundary

The queue owns one explicit initial video reservation task independently of
presentation. It saves its claim, verifies the complete saved cohort, and sends
one exact reader12 candidate. Known settlement may complete after connectivity
cancellation under the original account lease; Auth invalidation prevents it.
Both account-transition barriers await actual retained-task exit. Running,
unknown and terminal work never redispatch through this entry point. Upload,
execution and restart lookup remain separate; no scheduler or ordinary UI access
is enabled. See the
[canonical contract](05-api-contracts.md#native-retained-video-reservation-delivery).
