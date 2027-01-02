## November 21 — V74 native erasure carrier candidate

The current source alias is V74. Frozen V73 compiled successfully before any
active schema addition (`native-capture-v73-freeze37.log`); all 3,453 source and
32 runtime fixture pins matched after completion. V74 adds
`SharedMediaNativeErasurePageRecord` to the same SwiftData store. Its bounded
header/page bodies are cleanup bookkeeping, never normal media access authority.
The lightweight V73→V74 stage creates no cleanup rows and preserves opaque draft
journal bytes. Full and recent startup plans include the new stage and a V73
source fallback. Generic cleanup blocks on any carrier row; the 21-table source
fingerprint excludes the carrier while checking complete schema registration.
Full and recent V73 disk migration paths passed on iOS 26.5 in native38,
preserving all journal fields and opaque bytes. The overall run failed a stale
architecture expected-file list, corrected in native39. The iOS 18 migration
matrix, erasure-owner integration, and end-to-end qualification remain pending.
This addition does not activate Capture producers.

## November 21 — V73 draft journal candidate

The previous source alias was V73. V72 was frozen and compiled before the active
schema addition. V73 uses global active model types and adds
`SharedMediaCaptureDraftJournalRecord`, with owner/store/root identity, stable
observation and draft generation, revision, canonical body and digest. It has no
queue cascade. The lightweight V72→V73 stage invents no journal rows. Full and
source-isolated recent startup plans include that stage, including a dedicated
V72 fallback. Disk migration and recovery qualification are pending; this schema
addition does not by itself enable Capture producers.

## November 21 — unbound refund isolation correction

Forward migration `20261121095704` narrows the isolation guard added by
`20261121092320`: only UPDATE from reserved to refunded, NULL original identity
on both sides, refund count incremented exactly once, and every other field
unchanged except state/refund timestamp/update timestamp may continue under
Repeatable Read or Serializable. It skips only the isolation precondition, never
the remaining quota/identity/permit guards. Existing maintenance refunds retain
their accounting semantics; dispatch continues to require a current statement
snapshot. The correction follows four failures in the broad Edge suite. Focused
regression and alias checks pass; clean replay passes. The explicit disposable
catalog passed 221 files / 12,498 assertions and the full Edge suite passed
4,849 tests / 1,314 steps. Actual reservation-wrapper/refund concurrency passed
six tests / 19 steps, including ordinary reopening and private-alias denial
(`private-refund-wrapper03.log`). Native integration and cleanup qualification
remain open. No hosted change or activation has occurred.

## November 21 — private dispatch snapshot isolation

Forward migration `20261121092320` rejects Repeatable Read and Serializable at
entry to private-dispatch locking, quota-state guarding and invocation guarding,
before evidence classification. Existing row/advisory locks serialize current
reads but cannot refresh an older transaction snapshot. Read Committed remains
the supported dispatch isolation. No rollout or privilege change is included.

Clean replay and the full catalog passed 221 files / 12,490 assertions. Actual
two-connection tests establish a snapshot before admission, then verify quota
finalization and commit deny with SQLSTATE 25000 and no permit/invocation.
Direct invocation insertion also denies with 25000 through the earlier
initial-analysis guard. Fresh Read Committed controls succeed after each denial.
Duplicate and account/terminal retirement schedules verify exactly one dispatch
or none when retirement wins. Evidence: `private-dispatch-concurrency05.log` and
`capture-snapshot-catalog01.log` under the retained Capture artifact directory.

## November 20 — V72 local capture artifact liabilities

V72 was the current SwiftData schema at this checkpoint; the V73 candidate below
supersedes its current alias. It adds `SharedMediaOrdinaryArtifactRecord` for a
local artifact's complete plan role, media identity, registered
allocation/reference/lease, owner, scan and generation. Request,
stage-readiness, acceptance and retirement bytes have separate digests. Rows
survive queue deletion; no server-prepared audio placeholder creates a local
file liability. This is storage scaffolding, not an activated mixed-media owner.

V71 was frozen and compiled successfully before the addition. The lightweight
V71→V72 stage creates no artifact rows and does not reinterpret V70/V71 photo
submission bytes. All forward and source-isolated startup plans include the new
stage. Exact V71 detection has a dedicated recent plan; corruption/quarantine
criteria are unchanged. Source guardrails pass. Disk migration and native tests
are running and are not yet qualified.

## Private capture admission and completion — November 20

`20261120205233` adds the schema-4 complete-stage admission join under the
existing ingestion owner. `20261120210630` preserves photos-only image counts
and separate video-frame counts. `20261120212500` adds the exclusive private
retained-evidence finalization arm; it cannot fall through to legacy
public-media completion. `20261120213300`, `20261120213600` and `20261120214300`
scope owner checks, introduce retained discrimination after mutable intent loss,
and preserve later scan privacy edits while requiring valid frozen admission
privacy.

`20261120214900` adds service-only exact-plan sealed recovery independent of
job/intent TTL. The complete source/prepared graph, order, notes and selection
must match immutable V9 evidence. Account deletion, scan tombstones, foreign
ownership and evidence retirement remain blocking. This read-only path grants no
admission, storage or provider capability. Focused real-handler/disposable-SQL
checks pass. Clean replay and the catalog through `20261120214900` passed 218
files / 12,432 assertions. The forward `20261120222500` correction records an
immutable `private_capture_request_sha256` on retained evidence and uses it as
the finalizer discriminator. V9 geometry alone does not identify an ingestion
route: direct V9 photo retention remains valid, while private-stage origin
survives transient intent/witness cleanup. The correction passed clean replay
and 66 focused tests / four media steps; the complete revised gate is running.
No hosted database or rollout gates changed.

## Durable prepared-audio stages and private cleanup — November 20

`20261120195723_prepare_initial_capture_audio_stages.sql` adds private stage,
object and erasure tables. All have RLS and no direct API-role access. The
service-only action RPC retains the canonical complete plan, recipe, request
hash, backend and exclusive preparation attempt before processing. It binds all
actual output metadata atomically before any write authorization. Readiness
follows trusted service byte verification, never a client assertion. Stage
records do not create ingestion jobs or funding.

Account deletion, scan tombstones and identity merge retire the stage, clear its
complete plan and transfer opaque objects/backend to permanent cleanup
obligations. The forward trigger repair `20261120200525` branches on the table
before accessing table-specific row fields. No TTL retires live or adopted work.
`20261120202921` joins the existing ordinary retention owner to the exact stage
manifest. The last verified retained artifact records `adopted_evidence_digest`
and retires staging atomically. Adopted replay validates the same digest without
recreating DSP output; missing V9 audio staging fails closed.

`20261120200815_integrate_capture_stage_private_erasure.sql` adds typed V4
acquisition/settlement to the existing dispatcher and aggregate health schema2.
Old acquisition remains History-only. Stage settlement requires the recorded
backend and unexpired original token; pause does not invalidate prior
settlement. Marker failure/expired claims remain observable. Only the owned
disposable local database has received these migrations. Focused rollback tests
pass 46 stage lifecycle and 40 typed-erasure assertions. Clean replay through
that migration passed 217 files / 12,385 assertions.

`20261120203942` adds `initial_capture_client_stage_objects` under the same
parent, with separate client-only roles, exact plan inventory, immutable object
identity and one-shot write/readback markers. `client_inventory_at`
distinguishes this complete graph from the earlier audio-only helper. A separate
exclusive preparation claim follows all client readiness; prepared DSP roles
remain under the original server-only capability. Retirement inventories both
child tables into the same permanent stage outbox before clearing them. New
private helpers have no API-role grants; the two action RPCs permit only service
role. The focused local client/adoption tests pass five mixed-media steps and 35
catalog assertions. Clean replay and the full catalog including these successors
remain due. Later forward migrations install the begin/finalization successors
below; no migration enables submission.

## Capture staging plan parser — November 20

The forward migration `20261120194518_validate_initial_capture_staging_plan.sql`
adds `internal.initial_capture_plan_contract(uuid,jsonb)`. This private,
invoker-only helper validates the exact client-known plan and returns ordered
uploads and reserved audio associations. Internal minimum-size audio
placeholders are used only to reuse V9 shape, geometry, identity and budget
validation; no placeholder manifest or digest escapes the helper. It creates no
records, capabilities, ingestion jobs or funding. All API roles lack execution
grants. Actual prepared audio must be bound and validated separately before
admission. Twenty-six rollback-isolated catalog assertions pass on the owned
disposable database. No hosted database was changed.

## Initial photo geometry successor — November 20

`20261120184235_preserve_initial_photo_preparation.sql` extends the ordinary
initial evidence validator with nested manifest V9 and the private immutable
`internal.initial_photo_preparation_fields(jsonb)` fingerprint helper. API roles
receive no direct helper privilege. V7/V8 canonical bytes and limits are
unchanged; V9 retains V8 storage/provider bounds and adds closed geometry.

Reader18 is negotiated across enrollment, page/state, review/selection and undo
readers. Old readers reject geometry-bearing baselines. The outer baseline stays
snapshot8 with exact initial proof, ordinal1 and no predecessor. Private media
protocol4 handles V9 using the existing role-aware receipt. Guarded replacements
preserve existing ownership, locks, rollout gates and completion boundaries. The
migration does not activate a writer or change funding/provider ownership.

## November 20 — ordinary retained-original V8 candidate

`20261120181001_prepare_ordinary_retained_original_v8.sql` extends the existing
initial-evidence validator with nested manifest8. Source images have a 32 MiB
per-artifact and 64 MiB cohort bound; prepared images and video frames retain
their 5 MiB aggregate bound. V7 framing and limits remain unchanged. Existing
ordinary evidence object rows already admit 32 MiB; no new table, permission or
execution owner is introduced.

Outer initial result snapshot8, null predecessor, exact completion proof,
retirement and accepted-result recovery remain unchanged. Origin/proof
constraints, baseline validation and deleted-result fences recognize both
initial manifest versions. Reader17 dual-reads V7/V8; reader16 remains V7-only.
Media SQL protocol4 requires exact sealed membership and returns internal
receipt3 with the verified artifact role for V8. Older protocols cannot resolve
V8. Public delivery strips internal role/object fields and rechecks the receipt
after signing. The migration preserves existing gates and privileges; source
qualification and live ordinary submission integration are still in progress.

## November 19 — V71 ordinary submission binding storage candidate

Current source schema V71 adds `SharedMediaOrdinarySubmissionRecord`. It retains
one exact, versioned submission wrapper around the existing canonical photo
cohort and ordered hold membership independently of queue/job cleanup. The
wrapper binds each hold/request digest and per-source preparation digest; UUID
sorting never changes media order. It does not define a second observation DTO
or establish mixed-media support.

Unique account/scan and account/scan/generation keys prevent representing a
second submission for the same logical observation. Admission must explicitly
reject unequal existing identity and bytes before insertion; SwiftData unique
upsert behavior is not immutable replay enforcement. The generation is also the
record ID. Inventory, account, queue job/event and writer epoch are lookup
identities, not authority.

The typed read-only receipt correlates that exact body with the complete V70
member set and its per-source acceptance digests. It validates parent scalar
mirrors, canonical bytes, same-context membership and the aggregate metadata
limit. Partial/missing/extra holds, mismatched generations and nil/unknown
terminal bodies are rejected. A descriptive exact replay still requires the
registered owner to prove queue postconditions and current graph/file facts.

Payload, acceptance and retirement fields support a separately qualified
lifecycle. Nullable request bytes are valid only after terminal erasure, once
all upload, finalization, recovery and hold dependencies end. The minimal
terminal identity/digests must reject delayed resurrection without requiring the
erased private body. Account and scan deletion must explicitly cover this record
and govern retained terminal fields. No typed acceptance or erasure writer is
activated by this storage change.

V70 was frozen, independently checked against the outgoing stored shapes and
compiled before the active-model addition. The lightweight V70→V71 stage
preserves existing holds and queue/server evidence without inferring submission
records or rewriting requests. Every forward plan appends the stage; a V70
source-isolated startup plan and checksum retry preserve existing recovery
classification. The new record participates in liability and bootstrap/purge
inventory. Existing owners reject even a standalone binding until correlated
accounting and lifecycle interpretation are qualified.

Disk-backed migration/reopen, startup recovery and body/membership validation
are the required local checks. Passing them does not qualify the remaining
atomic binding + queue/job/event + holds + counter save, original read/upload,
release, History completion or end-to-end selection flow.

The subsequent explicit `auditAcceptedOrdinary` reader validates full accepted
V71/V70 membership and current original/lease facts before checking P1 live
pairs plus accepted holds against the saved counter. It permits an original held
without a surviving P1 reference. This adds no stored shape or migration;
default P1 audits and generic lifecycle barriers remain closed. Queue
postconditions, physical inspection and final zero-count retirement require
their separate owners and qualification.

## November 16 — V70 ordinary original transfer storage candidate

The V70 storage candidate added `SharedMediaOrdinaryTransferRecord` as a
separate ledger under the existing registered shared-media owner. It does not
reuse acquisition receipts, native receiving intents or consumer cohorts. The
row retains inventory/account identity, source lookup identities, recipient scan
and frozen submission generation, writer epoch, phase/revision and exact
request, copy-completion, queue-acceptance and retirement envelopes with hashes.
These are storage fields, not file or cleanup capabilities. Exact source
generation/revision, immutable destination identity, byte liability and
writer-termination evidence belong to the typed envelopes.

A subsequent November 16 History/Hardening review selected owner-retained
originals with opaque durable queue holds instead of a physical queue copy. The
active candidate's typed lifecycle and vocabulary are being reconciled to that
direction before activation; the fields described here are not a qualified copy
protocol. See the
[capture plan](../product/capture-review-plan.md#follow-up--november-16-2026-owner-retained-originals).

V69 was frozen and compiled before active-model edits, and an independent
read-only review found no stored-shape or relationship discrepancy. The
lightweight V69→V70 stage creates no transfer rows and changes no saved request,
initial admission/completion sidecar or accepted evidence. All forward plans
append the stage; startup includes a source-isolated V69 plan and checksum
retry.

Transfer rows participate in liability and bootstrap/purge inventory. Existing
owners reject populated transfer storage until its typed lifecycle is integrated
and validated; original accounting cannot ignore a transfer against the asset.
This checkpoint does not enable acquisition, copying, queue admission, manual
selection or runtime rollout. Disk-backed migration/reopen and startup tests are
required independently of the schema compile.

## November 14 — prepared composition ownership and allocation

Local migrations `20261114212929` and `20261114214232` reuse source bindings,
occupancy and evidence-object/erasure stores. New private composition cohort and
allocation tables retain the complete ordered artifact inventory, with exact
binding foreign keys, RLS, revoked direct API access and immutable-row guards.
Owner/parent/source/child locks and tombstones fence every writer.
Parent/account deletion remains authoritative. Older source writers count the
new namespace and hold retained V5 predecessors until the exact completion proof
permits source release.

Reader14 service-only source reservation/recovery and allocation/readiness RPCs
are allowlisted individually. All new admission/evidence/runtime flags default
false. The source reader's two SQL envelopes are schema3 over input schema5;
reader11/12 and saved request bytes remain intact. Private allocation guards run
before the shared upload-receipt guard and reject unallocated/changed objects.
One fixed expiry applies to the whole inventory. Older single-object expiry
cannot split it. The dedicated expiry RPC requires the existing current cleanup
dispatch and retains allocation identity plus permanent erasure obligations.

No hosted migration, rollout change or mixed runtime consumer is installed.
Local migration `20261114221256` adds private transaction-local whole-cohort
readiness and canonical execution-profile derivation. Readiness locks the
owner/parent/source/child, cohort, allocation and ordered objects, rejects
partial or expired evidence, and uses the existing closed composition receipt.
Neither helper is callable by API roles or grants funding, dispatch or release
authority. Local migration `20261114214815` adds the third cleanup stage and
correlated V3 receipt/health support while retaining V2 readback. Local
migrations `20261114223045`, `20261114223231` and `20261114223656` add
composition admission, settlement, result-6 readers and successful source
release. Completion also writes a private random selection-operation binding and
invokes the existing selection owner atomically. Immutable receipt proof permits
later intentional selections without invalidating completion replay. Native
delivery is wired locally; candidate validation and coordinated deployment
remain required before activation. See the
[composition wire contract](05-api-contracts.md#prepared-shared-toolbar-composition-contract--november-14).

## November 14 — completed original-media resolver

Local migration `20261114194625_resolve_completed_history_media.sql` adds
`public.resolve_owned_observation_media(uuid,uuid,uuid,uuid,integer)` for the
verified Edge adapter only. It uses an empty search path, a 10-second statement
timeout, the existing owner/deletion locks and reader gates, exact completed
manifest membership and receipt metadata comparison. PUBLIC, anonymous and
authenticated callers have no execution grant; service_role is explicitly
registered in the privileged-routine inventory. The migration changes no media,
rollout flags or existing read contracts and notifies PostgREST to reload
schema. See the
[API contract](05-api-contracts.md#prepared-completed-media-resolution--november-14).
This local preparation is not deployment or completed mixed-media integration.

## November 14 — private composition metadata contract

The local `20261114192749_prepare_composition_source_contract.sql` migration
adds three private, stable invoker codecs for schema-5 ordered reanalysis
metadata. `observation_composition_source_contract` is the single SQL owner of
validation, the versioned fingerprint and the complete node-indexed artifact
inventory; its two projections expose only fingerprint or inventory internally.
The existing retained-video metadata validator is reused without saving or
executing a synthetic video request. Cross-node identity collisions and
aggregate media/text limits remain composition-wide.

All three functions use an empty search path and revoke execution from PUBLIC,
anon, authenticated and service_role. There are no tables, public RPCs, grants,
rollout changes or installed runtime consumers in this migration. It does not
implement source reservation, upload, execution or cleanup. See the
[prepared composition contract](05-api-contracts.md#prepared-shared-toolbar-composition-contract--november-14)
for the native/Edge boundary and outstanding integration.

## November 9 — prepared original recovery service reads

The local `20261109154413_prepare_initial_completion_recovery_reads.sql`
candidate exposes two service-only wrappers for the existing locked immutable
readers: `discover_initial_completion_v1` and
`read_initial_cpm_saved_admission_v1`. Each checks the service caller inside a
postgres-owned SECURITY DEFINER function with an empty search path and a
five-second statement-timeout configuration. The existing abortable transport
deadline remains required; this catalog setting alone does not qualify server
execution or lock-wait duration. Exact signatures are registered in the existing
privileged-routine allowlist. Anonymous/authenticated callers and direct
internal access remain denied.

The wrappers delegate original owner/admission/dispatch/funding and
cancellation/deletion validation without copying those rules or adding writes.
The saved-admission response includes private assignment context for server
validation; it must never be relayed as the native acknowledgement. The local
status route now composes these readers through the existing
`initialRecovery.ts` owner. Full S0 admission, media/execution/settlement and
old-writer quiescence prerequisites remain. Ordinary legacy absence cannot gain
an immutable result through these reads.

Local validation passed: full 516-migration replay, 190 catalog files with
10,384 executed assertions and two existing declared skips, strict
public/internal SQL lint, and four owned recovery journeys with 341 checks.
Independent review verified the permission-test correction, source applicability
and owned cleanup. The migration remains unpublished and unapplied to hosted
environments. These synthetic SQL journeys do not qualify the HTTP route,
concurrent deletion/merge, server timeout or native integration;
initial-recovery acceptance remains open.

The composed local HTTP recovery owner additionally passed four SQL-response
bridge journeys (341 checks), the full Edge suite (4,390 tests/1,170 steps),
whole-tree lint and 125 deployable entrypoint checks. Focused native wire tests
passed four methods/17 cases in the integrated app checkout. The tooling
components passed across retained split execution: the original monolithic run
failed because the sandbox denied synthetic hidden-input terminal access; the
unchanged fake-provider PTY test and remaining shell tests then passed with
terminal permission. Independent review verified these scoped results and
cleanup. Durable original recovery-to-History, actual audio/video queued UI
restart and broader S0/RUX/cumulative acceptance remain open.

## November 4 — V69 original admission and completion storage candidate

The V69 checkpoint added four nullable fields to the existing
`SharedMediaReceivingIntentRecord`: `initialAdmissionData`,
`initialAdmissionSHA256`, `initialCompletionData` and `initialCompletionSHA256`.
They reserve separate original server facts; `resultData` retains its existing
local Received-transition meaning. The staged reader and inactive admission-only
save composition now exist. An inactive completion-save candidate also exists;
no authenticated runtime adapter is installed. Populated or partial new pairs
remain closed to ordinary receiving, allocation and release mutation owners.
Complete raw snapshots include every new field. Qualification found an omission
in the allocation poststate after-image guard. The guard is now corrected and a
same-row mutation regression covers each new field. Both the regression and
positive allocation journey passed focused runtime verification and independent
review. Scalar ownership fields remain lookup aids, never authorization.

V68 was frozen and compiled before active-model edits; its queue presentation
bytes and all relationship types remain preserved. Lightweight V68→V69 leaves
all four new fields nil and never infers admission, results or retry authority.
All forward plans append the stage; startup selects an exact V68 plan and tries
that checksum representative before older sources. Current-store plan-free
opening and rescue/quarantine signatures are unchanged. Independent source
review and migration source guardrails passed. Selected disk upgrade/reopen,
migration, startup, receiving and populated-field rejection tests passed. That
run retained two stale architecture-inventory failures; their exact V68 path
corrections subsequently passed focused verification and independent review.
This is not complete functional qualification. Native authenticated admission
acquisition, first result pinning and History import remain unfinished. Follow
the [scan-to-History entry point](../development-guides/25-scan-to-history.md)
for the integration boundary; dated schema evidence below applies to its
recorded candidate.

### Planned staged native pin accounting

The reviewed next stage reserves the exact immutable admission acknowledgement
and its separate SHA plus the maximum encoded completion recovery record and its
separate SHA. The record includes the seven-field original result reference
(including invocation ID), result digest, full original provenance (64 KiB
maximum) and digest, exact receipt (16 KiB) and projection (64 KiB), and the
acknowledgement SHA. Base64 payloads use measured canonical framing overhead.
The full AI result remains server-owned and is recovered only under the pinned
reference/digests; a missing result remains held. This does not increase the
existing package, metadata or global storage limits.

Before the admission save, the existing receiving/allocation owner must reserve
that save and the remaining completion-pin save while preserving allocation,
presentation, peer and terminal obligations. Exact replay performs no save. The
completion-pinned state remains a retained hold. Application, enrollment and
cleanup remain closed until their own successor chain is implemented and
reserved atomically; this staged budget does not promise eventual application.
The all-removed Released terminal is not a successful completion handoff.

`InitialCompletionDocuments.CpmRecoveryRecord` now defines the inactive byte
representation and measured bound. All eight document methods passed focused
native validation; source review passed within this inactive scope. It validates
document consistency and preserves original provenance bytes, but neither
validates the full AI result nor authenticates a response. The full-result
validator now passed scoped parity checks, and the inactive completion writer
below consumes it. No new History envelope is installed. IC-1 retains existing
server V3 enrollment and the existing History page importer.

The dedicated `PhotoAllocationSnapshot.readInitial` reader and explicit
`ReceivingCleanGraph.initial` witness now validate the external saved SHA and
preserve the original allocation. Budget/peer accounting includes actual
admission bytes and the 197,533-byte completion reservation (record plus SHA),
with one remaining completion-pin advance alongside all existing liabilities.
Ordinary allocation, release and presentation mutation remain closed to this
state. Source review and focused reader/accounting runtime verification passed.
The original failed cached-model rollback assertion remains recorded; its
fresh-context correction and pre-hash byte bounds passed independent
verification.

`SharedMediaNativeAppPhotoAllocationOperations.recoverInitialAdmission` now owns
an inactive admission-only save composition through the existing account lease
and receiving locks. Its trusted injected reader must authenticate the original
owner/backend; no runtime reader adapter is installed. The save changes only the
admission bytes/SHA and inventory revision.
`PhotoAllocationPoststate.InitialPin` checks the complete expected receiving
row, preserves every submitted field and allocation, and rechecks the fresh
predecessor and storage/runway reservation immediately before saving. Exact
replay does not save; an uncertain save can return the admission only after
exact fresh successor readback. This return value grants no execution authority.
Focused writer validation and independent applied-fix verification passed; prior
failures remain retained in the findings register. Completion pinning, protected
delivery and application remain unfinished.

`recoverInitialCompletion` now composes the trusted admission-bound reader with
`CpmAcquisition`: full frozen result validation must agree with the completion
receipt before any compact recovery record can be saved. The complete-row seal
changes only completion bytes/SHA and inventory revision. It consumes the one
reserved pin advance and adds no charge because the full maximum record remains
reserved in the predecessor; the successor remains a retained hold. Replay is
exact, absence grants no execution, and ambiguous save requires fresh exact
readback. Engine source accounting review passed; integrated runtime checks are
pending. Authenticated transport and application remain unfinished.

## November 3 — private CPM atomic adoption candidate

The uncommitted consuming migration adds a private immutable terminal-retention
policy catalog and an original-bound `completion_adoption` payload to the
existing transaction stage. `complete_initial_analysis_cpm_v1` reuses original
settlement and ordered completion events to insert a v4 transfer receipt, scan
and immutable completion together. Original source/AI/display objects remain in
place. Legacy v3 transfer keeps its existing copy/retire semantics.

The transfer event checks fresh verification again after settlement. Historical
replay validates the saved policy and original cohort without requiring renewed
eligibility. Adopted sources and their intent cannot be retired by ordinary
expiry; existing scan/account erasure fences authorize their retirement and
transfer removal. No policy, API grant, serving route or activation is
installed. The
[owner contract](../../services/supabase/functions/_shared/initialAnalysis/README.md#cpm-terminal-retention-preparation-inactive)
describes bindings, time bounds and pending qualification. Local integration
qualification is in progress; physical retention and native delivery are not
qualified by this candidate.

## November 2 — dormant CPM admission service boundary

The new service-only read/begin/admit wrappers reuse existing private
preparation, verification-start, admission, original funding and
retained-capacity owners. They add no entity or client table grant. The
additional service-only current-verification assertion reuses the same saved
start and cohort owners; it writes no state and returns no renewed start or
lease. The
[API contract](05-api-contracts.md#dormant-service-only-cpm-admission-bridge--november-2)
owns their exact inputs, closed observations and recovery restrictions; the
[CPM contract](../rfcs/client-prepared-photo-content-contract-2026-10-27.md)
records transaction, retention and qualification evidence. Legacy routes remain
unchanged and no serving route or feature activation is installed.

> October 31 qualification update: the
> [current simulator qualification](16-scan-ingestion-reliability-and-recovery.md#october-31--simulator-qualification-after-component-repair)
> now includes both populated V67→V68 migration plans and startup recovery on
> iOS 27.0. The compile-only evidence below is historical; the wider runtime
> matrix, device install-over and RUX integration remain unqualified.

## October 31 — V68 recovery presentation storage candidate

The V68 checkpoint added nullable `OfflineQueuedScan.recoveryPresentationData`
through lightweight V67→V68. This is the storage prerequisite for RUX-1's
operation-bound, restart-stable visible checking budget. No existing metadata
carrier is safe: native receiving job/event metadata forms part of immutable
submitted bytes, and retry/execution fields retain their existing meanings. The
field belongs to the existing queue lifecycle; it creates no new job or
execution owner. Migration leaves it nil for every existing operation and
preserves media, request, allocation, retry and funding state. No presentation
writer, timer or remote UI caller is installed in this checkpoint. Native
receiving rejects populated presentation storage until its typed owner is
qualified, and transaction seals include the field.

V67 was frozen and compiled before active model changes, retaining the closed
V64 relationship graph and exact V67 receiving shape. All forward plans append
V67→V68; startup recognizes V67 with its source-isolated plan and checksum
fallback. Current stores remain plan-free and rescue/quarantine eligibility is
unchanged. Populated V67 full/recent migration plus cold reopen, V67 startup
recovery and malformed presentation cases are added. V68 app/test-target
compilation passed in 527.940s with all 3,229 pinned inputs unchanged; full
affected iOS tooling passed in 525.705s. Bounded independent source review
cleared schema and ownership; its stale V67 wording finding was corrected.
Scoped preflight, migration guard/mutation tests and lint passed with eight
inherited warnings. This compiles the existing shared working tree, including
unrelated inputs, rather than a clean commit-only checkout. Evidence:
`.artifacts/native-app-capture-handoff-20261020/rux-presentation-v68-compile-qualified01.json`.
**Zero runtime cases executed:** complete migration/startup and affected
persistence suites remain blocked by HQ-019. Source comparison and compilation
do not prove on-disk migration or checksum compatibility. Earlier V67 checkpoint
evidence below remains historical and does not qualify V68.

The
[scan contract](16-scan-ingestion-reliability-and-recovery.md#october-31--recovery-presentation-storage-prerequisite)
owns remaining RUX integration and release limitations.

## Inactive CPM backend projection — October 30

The forward
[backend projection migration](../../services/supabase/migrations/20261030131532_prepare_initial_cpm_photo_backend_projection.sql)
adds two service-only v3 allocation/recovery wrappers and a private projection
helper. Existing allocation/status routines retain their exact private v1
shapes. The wrappers reuse their account, owner, deletion, expiry and lock
boundaries in one transaction; status may still terminalize expiry. The helper
validates the response against the saved candidate/assignment, checks cohort
consistency, and derives the opaque backend tuple from saved generation and its
immutable registry row. Missing or inconsistent binding fails closed.

No new table, column, selector, eligibility, clock, funding, write attempt or
capacity transition is introduced. Historical rotation or revocation does not
change the tuple and supplies no fresh issuance authority. Terminal holds stay
closed and omit backend facts. The executable catalog extends
`tests/initial_cpm_photo_intents.sql` with exact legacy/v3 replay, rotation,
revocation, altered-response, owner-denial and ACL cases. All 502 migrations
replayed, the full 176-catalog suite passed 7,269 assertions, and the exact
additional fresh-create catalog passed 243 assertions on a second fresh replay.
The privilege audit and Engine source/corrective reviews passed. Both owned
instances were removed. Original failure and result evidence are retained in the
linked API checkpoint; full app acceptance remains open. The
[API contract](05-api-contracts.md#october-30--inactive-v3-allocation-backend-projection)
owns the public projection and native integration limits. Nothing is deployed or
activated.

## Dormant CPM write-status projection — October 29

`public.read_initial_cpm_photo_write_status(owner, scan, assignment_digest,
object)`
is a service-only non-transition observation. It reuses the existing
write-action status branch and owner/scan → capacity → registry → attempt lock
order. Owner mismatch, account deletion, scan deletion and cancellation retain
the existing denial fences. Current profile/backend/policy revocation does not
rewrite an accepted attempt or prevent its exact observation while the outer
scope remains accessible.

The closed result contains version 1, `authority: none`, the exact scan,
assignment digest and object, plus a nullable attempt. An existing attempt
contains only its ID, `bound` or `may_have_issued` state, original creation and
capability-expiry milliseconds, and saved `write_closed`. No backend, policy,
credentials, URL or headers escape. Null is an observation of absence, not
permission to retry begin or upload. Closed is the existing durable
write-closure fact, not byte verification, cleanup completion or capacity
release. This function changes no rows, clocks, funding or liability; it does
acquire the existing transaction locks. It is not a SQL read-only-transaction
interface.

The migration and `initial_cpm_photo_intents.sql` define the executable SQL
boundary. The fresh-issuance concurrency runner now also covers status waiting
for commit, rollback and cancellation. All 501 migrations replayed locally; the
repaired focused catalog passed 219 assertions and all 176 catalogs passed 7,249
assertions. Transaction schedules passed for status waiting across commit,
rollback and cancellation, alongside the existing issuance schedules. Engine
cleared the frozen production candidate. The initial catalog failure was in two
fixtures: the trusted direct owner was incorrectly expected to fail the service
guard, and a scalar capacity query matched multiple cohorts. Both were repaired;
the failure is retained. Evidence is in
`.artifacts/native-app-capture-handoff-20261020/cpm-status-checkpoint01.json`.
No route, native consumer, credentials or activation is installed. A closed
native transport contract and durable attempt binding remain the next
integration work.

## Dormant fresh-only CPM issuance transition — October 29

`public.begin_initial_cpm_photo_write(owner, scan, assignment_digest, object,
policy)`
is a service-only candidate that reuses the existing write-action,
policy-binding and authoritative observation owners in one transaction. It holds
their owner/scan, capacity, registry and attempt locks across the whole
transition. It returns `fresh` only when this invocation advances a bound
attempt to `may_have_issued`, with the exact server-derived observation and
original creation/capability clocks. A historical issued, retired or closed
attempt returns only `held` and its existing attempt ID if the outer scope
checks still permit recovery; it cannot return a fresh snapshot or renew a
clock. Cancellation, deletion or unavailable ownership may deny the call before
that projection. Neither result permits signing. A changed saved policy
conflicts.

The transaction must commit and its fresh acknowledgement must reach the future
qualified issuer before any signing. A lost acknowledgement leaves the
conservative hold if committed; repeating a committed transition returns `held`,
never fresh signing authority. Rollback leaves no transition and a later
invocation may be fresh. An unknown outcome does not authorize automatic retry
or signing. Policy/backend/profile and account eligibility remain enforced by
existing owners. No policy, credentials, signer, route or app installation is
added. This is an invocation distinction, not hosted payload-enforcement
qualification. A fresh local replay of all 500 migrations, all 176 database
catalogs and the dedicated concurrency schedules passed on October 29. The
concurrency cases cover committed duplicate replay, rollback, both cancellation
orderings and capacity denial; rollout remained disabled. Engine reviewed the
exact production/test candidate with no remaining blocking findings. These are
local SQL results, not installed-app or hosted-storage acceptance.

The existing CPM catalog covers exact replay, service/client-role boundaries,
policy denial, rollback and role binding. The dedicated
`services/supabase/scripts/test_initial_cpm_photo_fresh_issuance.py` adds
concurrent duplicate, commit/rollback, cancellation and fail-fast capacity
schedules on a disposable local database. No funding or provider execution is
part of this transition.

## Dormant CPM closure service boundary — October 29

The
[service migration](../../services/supabase/migrations/20261029203758_prepare_initial_cpm_photo_closure_service.sql)
adds three exact-signature, service-only RPCs:
`read_initial_cpm_photo_write_closure`, `read_initial_cpm_photo_observation`,
and `settle_initial_cpm_photo_write_closure`. Each has a fixed empty search
path, a five-second statement limit, the existing in-function service
authorization guard, and its exact privileged-routine grant record. User API
roles receive no execute privilege or direct table access. No policies,
installations, signer, route or rollout activation are added.

Receipt reads return only the permanent `(attempt_id, outcome)` closure or null.
They deliberately precede fresh eligibility, lifecycle and private-state reads,
so accepted receipts remain recoverable after retirement, revocation or erasure.
A receipt grants no fresh I/O. The snapshot RPC delegates to the qualified
internal reader below, retaining the original caller-owned cleanup token and
optional whole captured snapshot. It cannot acquire, discover or renew a claim.
The settlement RPC delegates once to the existing SQL owner and adds no capacity
release or funding authority.

The receipt wire fields are `attempt_id`, `outcome`, `policy_digest`,
`observed_at` and nullable `claim_digest`. `observed_at` is canonical UTC text
with exactly six fractional digits (`YYYY-MM-DDTHH:MM:SS.ffffffZ`), validated
before conversion and returned with all stored PostgreSQL microseconds.
Historical equality must never floor this value to milliseconds. Fresh
coordinator observations append three zero digits to their millisecond clock.
Snapshot scheduling bounds remain the separately conservative integer-ms
projection below. No persisted SQL receipt is rewritten.

The executable Edge decoder is
[`cpmPhotoWriteClosure.ts`](../../services/supabase/functions/_shared/initialAnalysis/cpmPhotoWriteClosure.ts).
The dormant database adapter is
[`cpmPhotoClosureDb.ts`](../../services/supabase/functions/_shared/initialAnalysis/cpmPhotoClosureDb.ts).
Its fixed environment-owned origin and credentials, bounded one-shot POSTs,
strict snapshot/backend validation and exact reply equality are tested beside
it. The candidate passed fresh local replay of 499 migrations, 175 focused CPM
assertions, 393 initial-analysis tests / 164 steps, the complete Edge suite
(3,500 tests / 648 steps; 532 explicitly ignored), and Engine source review.
These establish local SQL and synthetic adapter behavior, not hosted RPC or
storage qualification.

The complete 176-catalog invocation failed only the unchanged maximum-input
atomic-admission fixture at its enforced preparation deadline while other
validation was running. Its 175 other catalogs passed 6,283 assertions; the
remaining catalog subsequently passed all 922 assertions in isolation with
unchanged limits. Every catalog has passing evidence across these runs, but the
failed aggregate invocation remains retained and its timing sensitivity is an
open qualification gap, not a production fix. Repository tooling likewise
completed across a passing prefix and ten-shell-test suffix after the synthetic
PTY launcher required host terminal access. Evidence is under
`.artifacts/native-app-capture-handoff-20261020/cpm-bridge-*`. Earlier snapshot
concurrency evidence remains applicable to the unchanged internal lock owners.
No signer, route or external deployment is qualified or enabled.

## Inactive CPM observation snapshot candidate — October 29

The
[observation read migration](../../services/supabase/migrations/20261029194445_prepare_initial_cpm_photo_observation_snapshot.sql)
adds `internal.read_initial_cpm_photo_observation` as an unexposed
database-owner boundary. It reads the original issued attempt, immutable backend
and saved live-role declaration under the existing lifecycle lock order.
Retired-marker reads require the caller's original claim token and do not read
erased private declarations. Optional `p_expected` compares the whole captured
snapshot against fresh authoritative facts. Revocation, retirement, expiry and
claim replacement deny fresh work; each transaction ends before storage I/O.

The existing cleanup registry stores a microsecond expiry, with its settlement
guard deriving the lower bound as expiry minus one minute. The projection ceils
that lower bound and floors expiry to milliseconds, so it can only shorten the
coordinator's usable interval. Attempt issuance is similarly ceiled and
admission expiry floored. These are conservative scheduling bounds, not
replacements for the exact stored timestamps. No claim is acquired or renewed;
settlement keeps the original token and independently checks the precise
database timestamps. Receipt timestamp conversion remains a separate adapter
obligation.

This inactive owner passed a fresh 498-migration replay, all 176 database
catalogs / 7,180 assertions, 543 static migration checks and Engine source
review on the exact three-source candidate. The
[local concurrency runner](../../services/supabase/scripts/test_initial_cpm_photo_observation_snapshot.py)
then passed five schedules / 39 session commands: both retirement orders,
original-claim replacement, policy revocation and backend revocation. It uses
the existing owned disposable-database harness and retains metadata-only
receipts; run it after catalogs with `--container`, `--evidence-directory` and
`--replay-manifest`, then dispose only that owned database. These checks qualify
SQL serialization, not storage I/O, an installed adapter or native journeys.

It adds no public RPC, API grant, signer, storage request, closure mutation or
capacity release. The production adapter still needs a reviewed service boundary
and strict response decoding. The
[scan guide](16-scan-ingestion-reliability-and-recovery.md#inactive-cpm-storage-observation)
owns the complete observation-to-settlement sequence.

## Inactive CPM durable write closure — October 29

The
[forward migration](../../services/supabase/migrations/20261029180156_prepare_initial_cpm_photo_write_closure.sql)
extends existing write attempts with an immutable policy binding and permanent
closure receipts. No policy is seeded, API access granted, coordinator or signer
installed, or feature activated. The policy binds the backend generation and
configuration, observation build, enforcement evidence, reviewed revision and
conditional-create/permanent-marker protocol. It may only be revoked; an attempt
must bind it while still `bound`. An already-issued legacy attempt cannot
acquire a policy afterwards.

`settle_initial_cpm_photo_write_closure` records either `live_object` or
`retired_marker` for that exact attempt. Fresh live settlement requires the
original unfunded cohort, live registry, original admission deadline and current
policy/backend eligibility. Retired settlement requires irreversible retirement
and the original, still-current unexpired erasure claim captured before reading.
The receipt retains only a domain-separated claim digest. Both outcomes are
immutable; exact replay survives later erasure without becoming fresh authority.
A different observation time, policy or claim conflicts with the saved outcome.

Only a durable receipt permits `write_closed` and removes that attempt from the
one-outstanding-role exclusion. Closure and the next role serialize through the
existing scope/capacity/registry order. Rollback must preserve the original
hold. Historical issuance remains charged: live closure, marker closure and
cleanup acknowledgement do not release capacity, renew clocks, fund admission or
revive a retired scan. The preceding write-hold checkpoint below describes the
original no-closure increment; this section owns the new inactive metadata
transition.

These routines are database-owner-only metadata, not proof of a storage read.
The inactive coordinator performs the exact bound observation and preserves its
original claim through settlement; its production database bridge remains
unimplemented. That bridge must never accept client JSON as proof or substitute
a newly looked-up claim. Policy qualification, exact payload enforcement,
alternate writers, physical retention, server memory and full app journeys
remain open. Do not clear holds by deleting records or renewing identities. The
[joined scan guide](16-scan-ingestion-reliability-and-recovery.md#inactive-cpm-storage-observation)
owns coordinator behavior, remaining adapter obligations and validation status,
and connects this boundary to the observation primitive and native owners.

The exact repaired local candidate passed a fresh 497-migration replay, 136
focused catalog assertions and all 176 catalogs / 7,166 assertions (643.721
seconds). The first focused attempt caught two harness defects: a helper skipped
the call after private erasure, and a foreign key intercepted TRUNCATE before
the intended trigger. The corrected tests preserve pre-erasure identity and
exercise guarded cascading truncation; the failed receipt remains retained.
Engine then found a raw policy-bound issuance bypass of backend revocation. A
targeted rolled-back regression reproduced it even though the original 176
catalogs passed. The repaired guard locks both the exact eligible policy and
backend configuration with fail-fast share locks. Source review cleared the
repair and seven concurrency schedules; 540 static migration checks passed.
Seven new closure schedules / 50 session commands passed in 5.076 seconds,
covering durable next-role visibility, rollback, both retirement orders,
original-claim replacement and concurrent policy/backend revocation. Five
existing write-hold schedules / 37 commands passed in 4.154 seconds on an
identical fresh replay. Both suites restored the fixture gate and reported no
cleanup failures. Retained evidence is under
`.artifacts/native-app-capture-handoff-20261020/cpm-closure-runtime02` and
`cpm-closure-runtime03`; pre-repair failures and catalogs remain in `runtime01`.
The broader tooling gate's synthetic terminal test failed in the sandbox at
`key_entry`; its five scenarios passed with terminal access, followed by all
nine remaining shell tests. Earlier TypeScript/DTO/archive results were reused;
the retained main-run failure is not reported as a clean aggregate run. The
[closure concurrency runner](../../services/supabase/scripts/test_initial_cpm_photo_write_closure.py)
uses the same `--container`, `--evidence-directory` and `--replay-manifest`
arguments as the existing write-hold runner. Run catalogs for the exact
candidate before committing concurrency suites; each suite requires a fresh
owned replay with identical migration hashes. Dispose only its owned database
and retain all evidence. Local checks do not authorize deployment or storage
experiments.

## October 29 — native transfer reservation sidecar candidate

The existing V67 allocation columns now admit an explicit v3 sidecar for one
reserved, not-started photo role. No entity, persisted column or migration
changes. The
[scan-ingestion contract](16-scan-ingestion-reliability-and-recovery.md#october-29--inactive-single-role-transfer-reservation-candidate)
owns exact identity, metadata/copy accounting, held recovery and qualification
status. V1/v2 canonical bytes remain unchanged. This is not a backend write
attempt or release proof; the permanent backend accounting below remains
separate.

## Private canonical encoder optimization — October 29

The forward
[scalar-child optimization](../../services/supabase/migrations/20261029042120_optimize_initial_canonical_scalar_children.sql)
keeps `internal.initial_canonical_parts` as the single canonical encoder owner.
It encodes scalar children directly within array/object loops and recurses for
containers. Encoding, node accounting, depth, safe-integer and byte limits,
object key validation/order, SQLSTATE/message behavior, volatility and private
privileges are unchanged. Receipt callbacks, snapshots and admission deadlines
are unchanged; this is not a new wire format or admission policy.

The
[differential catalog](../../services/supabase/tests/initial_canonical_scalar_inlining.sql)
retains an independent copy of the original recursive implementation, including
its recursive self-calls. It compares encoded bytes/node counts or error
SQLSTATE/message for scalar, mixed-container, Unicode, numeric, depth, key,
element, node and byte boundaries. All 170 assertions passed on a fresh local
496-migration replay; Engine found no exact-source blocker and 536 static
migration checks passed. A rolled-back escaped maximum-input diagnostic retained
all 58 callbacks and measured finalization at 111.231 seconds versus the prior
127.878 seconds; canonical calls fell from 1,156,774 to 241,990 and canonical
self time from 71.790 to 61.072 seconds. These are single local diagnostic
samples, not a performance guarantee. The original deadline and checks remain
intact. The exact candidate subsequently passed all 176 catalogs / 7,130
assertions, including the unchanged maximum-input admission cases, plus five
write-hold concurrency schedules / 37 session commands. The complete catalog run
took 749.942 seconds. This qualifies the local database increment; it does not
qualify app journeys, hosted storage, deployment or activation. Retained
receipts and the comparison are under
`.artifacts/native-app-capture-handoff-20261020/canonical-scalar-runtime01` and
`canonical-scalar-comparison01.json`. Earlier failed attempts remain evidence.

## Inactive initial-photo CPM allocation candidate

The October 27 candidate migrations add private CPM profile, eligibility,
selection, role-mapping and capacity-reservation catalogs. They extend existing
initial preparation, cancellation and erasure owners; no additional queue or
funding owner is introduced. No profile, installation or active selection is
seeded. The executable schemas and complete scope are in the
[photo content contract](../rfcs/client-prepared-photo-content-contract-2026-10-27.md).

Every photo registers separate source, AI and display destinations in the
existing permanent source registry. The original assignment and 30-minute clock
are immutable; metadata recovery does not re-resolve current configuration.
Serialized pending limits are two per owner and sixteen globally. The
allocation-only reservation can be released only after terminal retirement with
proved never-issued state. Private owner detachment does not by itself release
global liability. Remote write issuance, uncertain closure, retained completion,
verification and funding remain unavailable and require coordinated extensions.
The full owner index covers pending and released reservations for account
erasure. The existing identity-merge reference policy preserves original owner
binding: either pending or released rows with a surviving owner reference hold
that owner's merge; unrelated owners remain eligible. No reservation is
reparented. Legacy five-minute assignments and their exact recovery are
preserved. The private role mapping belongs to the existing C1 intent-erasure
inventory with a six-row bound, deterministic photo/role capture and existing
mutation guards. Capacity survives erasure and does not become a private cascade
child.

Source review, focused allocation/capacity tests and the complete local catalog
gate cover this inactive branch. Legacy timing/concurrency and full app-journey
qualification remain open. No deployment or activation is implied.

## Inactive CPM outstanding-write accounting — October 29

The forward
[write-hold migration](../../services/supabase/migrations/20261029031705_prepare_initial_cpm_photo_write_holds.sql)
adds database-owner-only bookkeeping under the existing preparation, source
registry and capacity owners. It installs no API privilege, profile, signer,
write ticket, closure capability or feature activation. Engine source review,
100 focused catalog assertions, five deterministic transaction schedules and 534
static migration checks passed on the repaired candidate. A raw-insert /
retirement race found by review was reproduced, repaired and covered by the
concurrency regression. Evidence is retained under
`.artifacts/native-app-capture-handoff-20261020/cpm-write-holds-focused-qualification04.json`.

At write-hold checkpoint `42b81c722`, complete catalog qualification remained
open. The encoder optimization above subsequently passed the complete gate on
the new exact candidate. The two earlier 175-file runs observed 6,038 passing
assertions but aborted the existing maximum-input
`initial_atomic_admission_stage.sql` fixture with
`initial_analysis_preparation_expired`; the CPM catalog passed. The failed logs
remain in `cpm-write-holds-runtime03` and `cpm-write-holds-runtime05` under the
same artifact root. A rolled-back escaped-text diagnostic measured 24 ledger
entries, 58 deferred callbacks taking 91.365 seconds and a 107.456-second
constraint flush. Function profiling attributed 71.790 seconds to 1,156,774
calls to `initial_canonical_parts`. That diagnostic identified the optimization
target; its near-deadline pass alone did not repair the failed runs or establish
broad acceptance. The subsequent encoder change and qualification are recorded
above. All callback, snapshot, size and deadline requirements remain enforced.

`initial_cpm_photo_write_attempts` permanently binds one attempt per object to
its scan, exact assignment digest, backend generation/configuration and original
admission deadline. Private text, byte declarations and owner identity are not
copied into it. The fixed capability deadline is the earlier of ten minutes from
binding and the original thirty-minute admission deadline. A native transfer's
separate five-minute bound is unchanged.

The internal `initial_cpm_photo_write_action` supports `bind`, `status` and
`may_have_issued`. It serializes owner/scan, fail-fast global capacity, registry
and attempt access in that order. Exact replay returns the same identity and
clocks before checking fresh-transition eligibility. Fresh transitions require
the saved, unfunded cohort and current backend/profile eligibility; that
eligibility alone does not qualify a signer. There is at most one outstanding
role per scan. Raw inserts/advances also acquire the fail-fast capacity lock
before revalidating the registry; they never acquire an outer owner lock from a
row trigger. Deferred validation rejects unretired attempts after private
erasure even when capacity is released. This closes the reproduced
cancellation-first raw-insert race. A future qualified issuer must commit
`may_have_issued` before signer IO. A lost signer acknowledgement leaves that
state charged even if no ticket reaches the client. There is no close, refresh,
verification or release transition for an outstanding attempt in this increment.

Retirement is independent and irreversible. Existing C1 cancellation/deletion
retires every destination and attempt, erases private assignment/role mappings,
and releases capacity only when writes were never issued. An outstanding
reservation survives as `pending`; account deletion detaches its owner while
preserving global liability. The existing source-erasure marker acknowledgement
is not a remote write-revocation/drain witness and cannot release this hold.
Provider `dispatch_prevented` does not assert storage closure. Structural cohort
validity accepts this conservative state without granting IO or funding.

Future closure requires independently qualified adapter/profile/build evidence
bound to the exact attempt, object, backend generation/configuration, issuance
epoch and every capability that could still write. Clock expiry, client receipt,
local URLSession termination and marker acknowledgement are insufficient.
Closure, full-byte verification and physical cleanup are separate proofs. The
[photo contract](../rfcs/client-prepared-photo-content-contract-2026-10-27.md#coordinated-lifecycle-branch)
owns the complete transfer/admission requirements. Do not repair a stalled hold
by deleting rows, renewing clocks or minting another scan identity.

The [catalog](../../services/supabase/tests/initial_cpm_photo_intents.sql)
covers exact replay, API-role denial, monotonic attempts, cancellation, account
erasure and marker independence. The
[concurrency runner](../../services/supabase/scripts/test_initial_cpm_photo_write_holds.py)
requires an exact fresh owned disposable replay and covers issuance/cancellation
commit orders, rollback, account deletion and cross-owner fail-fast capacity.
Run the complete catalog gate before that committing suite, then dispose only
its owned database, preserving evidence on every outcome. These checks do not
qualify actual storage IO, physical retention, native transfers or app journeys.

# Database Schema & Data Models

This document maps the expected shape of our persistence layers. AI Agents
should refer to this to bind TypeScript interfaces and Swift `Codable` structs
without guessing.

## Migration Execution and Exposed-Schema Contract

CI pins Supabase CLI `2.109.1`, which owns migration transaction and history
boundaries. New migrations at or after `20260727183356` must not contain
top-level `BEGIN`, `START TRANSACTION`, `COMMIT`, `END`, `ROLLBACK`, or `ABORT`;
an embedded boundary can split schema state from history. Top-level
`lock_timeout` and `statement_timeout` guards use session `SET` plus matching
`RESET`, not `SET LOCAL`, so they work during both normal apply and fresh
replay. Historical applied files with explicit controls remain immutable
compatibility artifacts and are not examples for future migrations.

No checked-in migration may execute concurrent index DDL. A large production
index is built through the deployment runbook's separately supervised owner
session and then recognized by the unchanged migration. Every table created in
the Data API's exposed `public` schema must have effective RLS enabled. Default
table and sequence ACLs for the `postgres` migration role are revoked globally
and in `public`; API access is explicitly granted and reviewed. See
[`13-server-credentials-and-database-release-safety.md`](./13-server-credentials-and-database-release-safety.md)
for the complete release contract.

## Supabase PostgreSQL Schema (`00001_initial_schema.sql`)

### Prepared observation analysis history

The October 2 history migrations add private `internal.observation_histories`,
`observation_analysis_results`, `observation_analysis_authorities`,
`observation_selection_receipts`, and `observation_history_reconciliation`.
Ownership follows the stable parent scan. Immutable result and receipt updates
are rejected; analysis membership is enforced by composite foreign keys. API
roles, including `service_role`, have no direct table or private selection
function access. Default-deny RLS is enabled.

`observation_history_rollout` defaults enrollment, selection, reader and append
gates to false; missing configuration rejects each operation. Exact receipt
replay remains available to the private transaction after ownership/deletion
checks without changing state. The separately gated saved-identification
enrollment RPC described below is prepared; no backfill or live app enrollment
is enabled. Result and evidence JSON have individual one-MiB bounds; the reader
migration additionally bounds their complete transport snapshot to one MiB,
including immutable metadata and ordinal. review/projection JSON have 32-KiB
bounds, and revisions stop at 2,147,483,646. Strict result producers and the
connected consumer gates must be implemented before these storage envelopes can
be activated.

The private `append_observation_analysis(uuid,jsonb)` storage primitive is
separately held by `append_enabled` and has no API-role execution grant. It
accepts only canonical description evidence until protected-media admission,
owner delivery and cleanup exist. It serializes owner/deletion checks, immutable
result and unreviewed authority insertion, and server ordinal assignment. An
exact replay returns original snapshot bytes without reinstalling state.
Existing selection, review and public scan fields remain unchanged. Initial
selection additionally requires immutable `initial_selection_permitted = true`,
an empty history and revision zero. That permission defaults false for existing
rows and cannot be changed after insertion; a future admission owner must prove
new-observation creation before granting it. Blank migrated history is never
permission to select. The storage primitive does not mark provider work complete
or settle funding. The
[append contract](05-api-contracts.md#prepared-private-analysis-append) owns the
remaining orchestration requirements.

The private selection transaction validates the full operation identity and
expected observation/review revisions under owner-first locks. It commits the
selected pointer, current-authority projection, receipt, and reconciliation
obligation together. Exact replay returns the original receipt without restoring
old state. Review changes also advance the observation revision and create
reconciliation work. These obligations do not yet award credits or update public
consumers; no worker or public mutation RPC is enabled.

Legacy deletion refuses enrolled observations before fencing or erasure. Backend
non-biological retention excludes enrollment at discovery and locked recheck.
Account detachment locks the owner before scans and clears private history on
detachment. The prepared October 5 materializer preserves an explicit original
scientific allowlist and a separate closed, flat `scans.retained_identification`
before that cascade. It recomputes selected authority under owner-first locks;
private JSON/media/review state clear, and detached enrolled rows are immutable.
No new client column grant or activation is introduced. The exact classification
is in [scientific retention](./17-scientific-observation-retention.md). See the
[implementation status](../rfcs/reversible-reanalysis-and-identification-history-2026-10-02.md#implementation-progress)
and
[history contract owner](../../services/supabase/functions/_shared/analysisHistory/README.md).

The prepared `get_owned_observation_reanalysis_preflight(jsonb)` RPC is granted
only to `authenticated`, derives its owner from `auth.uid()`, and requires the
existing orchestration/admission/protected gates. It locks the owner and parent
before checking source membership and child identities. Matching saved intents
are recovery-only; fresh identities reuse the nonmutating recipient resolver. It
changes no history, evidence, funding or quota state. The
[API contract](05-api-contracts.md#prepared-child-analysis-orchestration-and-recovery)
defines exact protocol and response fields. All gates remain false.

### Privileged routine ACL catalog

`internal.privileged_routine_grants` is the reviewed source of truth for API
role execution on public-schema `SECURITY DEFINER` functions. Its primary key is
`(role_name, routine_signature)`; `role_name` is limited to `authenticated` or
`service_role`, the signature must be a fully qualified public function
identity, and `purpose` records the approved caller. `PUBLIC`, `anon`,
`authenticated`, and `service_role` cannot read or mutate the table directly.

Migration `20260723144640_harden_privileged_routine_execution.sql` revokes all
historical API execution from public definer functions before resolving and
granting each catalog entry. It aborts if an entry is missing, resolves outside
`public`, is not `SECURITY DEFINER`, lacks its grant, or if any unlisted API
grant remains. It also enforces:

- no `PUBLIC` or `anon` execution;
- an empty fixed `search_path` for every public definer;
- caller-bound authorization in authenticated RPCs;
- `internal.require_service_role()` in every service-exposed RPC;
- no API-role `CREATE` privilege on `public`; and
- owner-only function defaults for the `postgres` migration role, globally and
  in `public`.

Migration `20260727010340_fix_service_role_authorization_guard.sql` updates the
defense-in-depth `internal.require_service_role()` body without changing that
allowlist. The helper recognizes a legacy service-role JWT through
`auth.role()`, PostgREST impersonation for an opaque secret key through the
protected standard `role` setting (`current_setting('role', true)`), or a
`postgres`/`service_role` session used for migration or incident repair. These
are server-side database signals: the helper does not read request headers,
compare API keys, or trust a caller-defined GUC. API roles cannot execute the
helper directly, and `authenticated` still has no grant on service-only public
routines.

Migration `20260727013416_future_proof_server_key_boundaries.sql` adds the
private `internal.server_api_request_headers(text)` policy for database `pg_net`
dispatch. It rewrites installed HTTP routines and persisted cron commands so
opaque `sb_secret_...` keys use `apikey` only and legacy service-role JWTs use
both supported headers. API roles cannot execute the helper. The same migration
makes `get_owned_explore_media_incidents(self_id)` choose its service branch
from server-side identity state, allowing both server-key formats while
retaining the exact `auth.uid() = self_id` check for ordinary callers. Migration
`20260727183356_restore_identity_first_media_incident_guard.sql` restores that
final identity-first body after a later migration accidentally reintroduced
role-first dispatch. Future migration coverage rejects the JWT-only pattern.

The schema name `public` means PostgREST may discover a function; it does not
mean a client can execute it. Trigger functions and internal helpers stay
unlisted. New privileged RPCs require an exact catalog entry, fully qualified
objects/types/operators, a caller check, a migration-contract update, and the
catalog pgTAP test. A public definer owned by any role other than `postgres`
fails the hosted audit because that role's future default privileges are a
separate security boundary.

### Species-count projection ledger

Migration `20260724222838_optimize_species_count_trigger.sql` replaces the
historical per-row `COUNT(DISTINCT species_id)` trigger with
`internal.user_species_scan_counts`:

- primary key `(user_id, species_id)`;
- positive `scan_count BIGINT`, representing every scan currently assigned to
  the pair;
- a cascading user foreign key and a deferred `NO ACTION` dictionary foreign
  key, allowing the scan's `ON DELETE SET NULL` transition to own the ledger
  decrement before referential integrity is checked;
- a reverse `(species_id, user_id)` index for the species foreign key; and
- RLS plus explicit denial of all direct API-role access.

Separate `AFTER INSERT`, `DELETE`, and `UPDATE` statement triggers consume
transition tables, aggregate the net delta for each pair, and call one private
empty-search-path definer helper. The update trigger compares complete OLD and
NEW statement sets because PostgreSQL does not permit `UPDATE OF` together with
transition relations. An unrelated update therefore builds no net delta and does
not touch the ledger or public total. Owner changes lock every affected
`public.users` row in UUID order before applying deltas, so concurrent writes
cannot lose a distinct-species boundary and multi-owner helper calls follow one
deterministic lock order. A negative delta that exceeds a still-live owner's
ledger state aborts with `user_species_scan_count_underflow` instead of hiding
corruption. A truncate trigger clears the ledger and projections.

This immutable historical migration opens an explicit transaction, takes a
`SHARE ROW EXCLUSIVE` lock on `public.scans`, backfills the ledger once, repairs
historical `users.total_species_discovered` drift, atomically swaps the
triggers, and commits only after the final trigger exists. PostgreSQL rejects
`LOCK TABLE` outside a transaction block; the explicit boundary is therefore
part of the historical file's compatibility contract, not syntax to copy into a
new migration. Ownerless tombstones are excluded because their user ID is null;
the historical all-zero owner guard remains as migration compatibility. The
ledger intentionally follows raw non-null `scans.species_id`; it does not change
public Explore's separate biological/confirmed-species counting contract.

The dictionary foreign key lives in the `internal` namespace. Any diagnostic or
test that forces its deferred check must use
`SET CONSTRAINTS internal.user_species_scan_counts_species_id_fkey IMMEDIATE`;
an unqualified name is not visible when `internal` is absent from `search_path`.

### Ghost-profile merge reference policy

Migration `20260801210102_make_ghost_merge_schema_aware.sql` adds the private
`internal.ghost_profile_merge_reference_policies` manifest. Each current
single-column foreign key to `public.users` or each non-Auth-internal foreign
key to `auth.users` is assigned reviewed merge semantics: direct `reparent`,
`handler_then_reparent`, source-owned `derived`, immutable `preserve`, the sole
source-profile `delete_source`, or fail-closed `blocked`. The manifest is not an
API or a dynamic handler registry: RLS is enabled, all API-role table access is
revoked, and `handler_key` is documentation checked against a fixed allowlist.

Runtime catalog discovery now verifies and resolves reviewed objects; it never
decides that an arbitrary foreign key represents transferable ownership. A
missing or stale policy, an unsupported composite reference, a blocked policy,
or any source row attached to immutable administrative/audit/moderator
attribution aborts before the first merge helper mutates data. A migration that
adds, removes, or retargets an eligible user foreign key must update this
manifest in the same forward change.

`public.scans.user_id` has execution order 100 and moves before ordinary owned
rows. Its statement trigger is the sole owner of corresponding OLD/NEW deltas in
`internal.user_species_scan_counts`; that derived relation is never reparented
directly. Before source deletion, a bounded invariant compares exact per-species
scan aggregates with ledger rows for both users.

The migration is not production-ready merely because policy coverage passes. The
completed handler contract must also provide these table-level guarantees:

- `internal.revenuecat_reconciliation_queue` always has a destination row after
  a merge, even when the anonymous source had no row. The destination lookup is
  its permanent uppercase UUID from
  `internal.canonical_revenuecat_app_user_id(...)`, `next_reconcile_at` is no
  later than the transaction time, and attempt, lease, and error fields are
  reset. Provider recovery therefore does not depend on a source queue row or on
  receiving a webhook.
- RevenueCat reconciliation locks `public.users` before its queue row, matching
  the merge's parent-before-child order. The queue lease is checked again under
  lock before any entitlement or watermark write.
- `internal.community_identification_activity_actors` collisions are combined
  with update/delete only. Non-colliding source rows are left for the manifest's
  reparent operation; the handler does not insert a target actor after locking
  actors and thereby invert the activity-group-before-actor order used by normal
  writers.

These are release-blocking requirements for the pending schema-aware change, not
guarantees supplied by the current migration draft. They must be added in a new
forward migration and proven through the
[deployment runbook](./06-supabase-deployment-runbook.md#ghost-account-merge-security-rollout)
before production deployment.

### Versioned Terms and third-party AI consent

Migrations `20260804020351_record_legal_consent_receipts.sql` and
`20260804033307_add_adult_and_analytics_consent.sql` add four exposed but
owner-scoped append-only tables. Forward migration
`20260806024844_enforce_causal_consent_streams.sql` replaces receipt-time
authority for the two mutable provider streams with an atomic causal protocol.
Forward migration
`20260806144105_authorize_consent_from_provider_stream_heads.sql` makes the
provider-wide greatest revision the mandatory first authorization decision:

- `public.user_adult_eligibility_receipts`: UUID primary key, `user_id`, adult
  policy version, device confirmation time, `self_attestation` method, exact
  displayed statement, platform, app version/build, and server-controlled
  `recorded_at`; no birth date or exact age;
- `public.user_terms_acceptance_receipts`: UUID primary key, `user_id`,
  `terms_version`, device `accepted_at`, exact `acceptance_text`, platform, app
  version/build, and server-controlled `recorded_at`;
- `public.user_ai_consent_events`: UUID primary key, `user_id`, constrained
  provider (`google_gemini` or `openai`), `disclosure_version`, `event_kind`
  (`granted` or `revoked`), device `occurred_at`, exact disclosure/action text,
  platform, app version/build, and server-controlled `recorded_at`, server-only
  monotonic `consent_revision`, and the accepted event's `causal_parent_id`;
- `public.user_analytics_consent_events`: UUID primary key, `user_id`, PostHog
  disclosure version, `granted` / `revoked` event kind, device action time,
  exact disclosure/action text, platform, app version/build, and
  server-controlled `recorded_at`, server-only monotonic `consent_revision`, and
  the accepted event's `causal_parent_id`.

Authenticated users may select only their own rows under RLS. Adult and Terms
receipts retain narrow column-level insert ACLs. AI and analytics event tables
deny direct client insertion and sequence access; callers use
`append_user_ai_consent_event(...)`, `append_user_openai_consent_event(...)` or
`append_user_analytics_consent_event(...)`. Each `SECURITY DEFINER` routine
authenticates with `auth.uid()`, locks the caller's `public.users` row
`FOR KEY SHARE` to serialize against ghost-profile merge, then takes a
transaction-scoped advisory lock. Both AI recipients share the caller-level AI
lock to serialize global event IDs in the shared table; their head queries
remain provider-specific. PostHog keeps its separate account lock. Under that
lock, a grant whose supplied parent is not current returns `accepted = false`
with the authoritative head. A revocation always appends and stores that current
head as its accepted parent, so a stale device cannot preserve a grant. Every
accepted response returns the stored parent and the only authoritative server
revision. No table grants client insert, update, delete, or sequence access.
Reusing an event ID with a different owner, provider or immutable content raises
`consent_event_id_conflict`. An exact revocation retry may repeat its originally
observed parent after server rebasing; the existing stored parent is returned.
Exact `(user_id, provider, consent_revision DESC)` stream-head indexes and
partial causal-parent indexes support authorization lookup and the self-foreign
keys. All four user foreign keys are registered as conflict-free `reparent`
entries in the ghost-profile merge manifest so all evidence follows the
canonical signed-in account without deleting or combining rows.
`user_analytics_consent_events` is also added to the Supabase Realtime
publication so owner-scoped account changes can disable or enable capture on
other active devices. `ConsentRealtimeCoordinator` separately tracks requested
and confirmed channel ownership, generation-fences stale callbacks, retries
bounded failures for the same account, and repairs the subscription on
foreground or session adoption. Its live adapter is the sole iOS
analytics-consent Supabase Realtime owner. Explicit stop, listener completion,
and coordinator deinitialization share one coalesced channel-removal operation;
deinitialization starts cleanup independently of listener cancellation.

Database merge policies can reparent only rows already synchronized to Supabase.
After a confirmed server handoff, iOS now transforms the complete local ledger
in one verified write: ghost-synchronized evidence becomes permanent-account
synchronized evidence, while every other ghost-owned record becomes pending for
that permanent account. It preserves record IDs, exact text, versions,
client/server timestamps, platform, and app metadata, then pushes and refetches.
The final client merge independently rechecks cancellation, observed user, the
synchronous Supabase SDK session, and synchronization generation before mutating
or persisting evidence or applying analytics; durable queue removal follows
successful reconciliation. All tracked client findings are closed in source.
Production remains held until the same candidate SHA passes **iOS Build and
Test** and validation-only **Supabase Candidate Validation**, including a fresh
required-version catalog replay; see the
[production consent readiness record](../legal/production-consent-readiness-2026-08-03.md).

`internal.require_current_ai_consent(uuid)` first selects the all-version
`google_gemini` provider head by `consent_revision DESC`. A missing head or a
head revocation under any disclosure version denies immediately, before rollout
configuration is read. Only a head grant proceeds to the rollout matrix: the
current bundle requires adult policy `2026-08-03`, Terms `2026-08-03`, and
Gemini disclosure `2026-08-04.1`; older complete grants remain bounded by
`enforcement_mode`. Unknown future versions fail closed. Device time and
`recorded_at` remain evidence, not authorization clocks. Both service-only
`reserve_ai_quota` overloads call the helper before provider admission and
before entitlement or provider-counter reservation. Consequently,
`ai_consent_required` creates no quota reservation, included-Pro hold, or daily
Flash consumption and is not evidence that a new account has no scans left.
Clients must upload and freshly read the active account's evidence before its
first Identify request; locally persisted synchronization markers are not a
database proof. A policy copy or material-purpose change must update the Swift
policy and this database gate together and require a new user action. See the
[first-scan consent-policy incident](../incidents/2026-08-first-scan-consent-policy-retry-loop.md)
for the client failure mode and release closure gates.

### `users`

Tracks the global state of the anonymous/authenticated user.

- `id` (UUID): Maps to the `auth.users` GoTrue unique identifier, automatically
  generated via standard Supabase Ghost Sessions with IDFV fallback. This UUID
  is the PostHog distinct ID and, in uppercase RFC 4122 form, the case-sensitive
  RevenueCat App User ID; RevenueCat subscriber attributes also mirror auth
  email and public identity fields for support lookups.
- `subscription_tier` (ENUM): `'free'` | `'pro'`. This is the durable projection
  of authoritative RevenueCat-backed Pro state, not beta-membership data or an
  operator-controlled entitlement switch. Webhook/reconciliation is expected to
  overwrite a direct manual edit. Three introductory Pro scans are represented
  by the separate private entitlement ledger.
- `subscription_expires_at` (TIMESTAMPTZ, nullable): For recurring RevenueCat
  access, the later of entitlement expiration and grace-period expiration. It is
  also set for timed grants such as the detached `pro_week` non-renewing
  purchase. `NULL` is reserved for an explicitly non-expiring lifetime
  entitlement. The hourly `expire-subscription-passes` worker downgrades any
  expired timed access and clears this value, even when the final provider
  webhook never arrives.
- `entitlement_version` (BIGINT, default 1): Monotonic durable version advanced
  by `bump_user_entitlement_version` whenever `subscription_tier` or
  `subscription_expires_at` changes. Callers cannot increment it independently.
  AI reservations record the version they authorized so incident review can
  correlate a provider attempt with the exact entitlement generation.
- `default_geoprivacy` (ENUM): `'open'` | `'obscured'` | `'private'`. Dictates
  the privacy projection applied to scans. Current clients send this value on
  identify requests, and Edge insert helpers fall back to this column when the
  request omits or sends an invalid value. Updating this preference triggers a
  scan reprojection for that user: `private` clears public coordinates and
  public location labels, `obscured` rounds public coordinates with a 10 km
  uncertainty floor, and `open` restores exact public coordinates when exact GPS
  exists and species-safety rules allow it.
- `current_streak_count` (Int): Gamification metric.
- `total_species_discovered` (Int): Server-owned projection of the number of
  rows in `internal.user_species_scan_counts` for the user. Statement-level scan
  triggers increment or decrement it only when a non-null
  `(user_id, species_id)` ledger row is created or removed. Bulk writes are
  aggregated, owner transfers update both OLD and NEW owners, and unrelated scan
  updates leave it untouched. DO NOT MANUALLY UPDATE THIS FROM CLIENT CODE OR
  EDGE FUNCTIONS.
- `abuse_strikes` (INT, DEFAULT 0): Incremented by the shared identify
  moderation pipeline each time Gemini's safety ratings flag submitted media as
  `MEDIUM` or `HIGH` probability, or when `finishReason === "SAFETY"`. The
  active multimodal route awaits this pass; compatibility scan insertion may
  still run after its response. Never decremented automatically. See
  [Safety & Moderation](../development-guides/10-safety-and-moderation.md).
- `is_shadowbanned` (BOOLEAN, DEFAULT false): Set to `true` when `abuse_strikes`
  reaches 3. Public Explore, Community Identification, notification, and related
  projections exclude shadowbanned authors. The moderation helper does not use
  the flag as a blanket veto for every later safe private scan insert; the
  unsafe request itself is rejected, while later owner rows may persist without
  becoming publicly visible. Not currently read by the iOS client.
- `public_author_name` (TEXT, NOT NULL): Explore-facing public display label
  derived from auth metadata (`First L.`) when safe, otherwise from a stable
  alias fallback. For alias-source identities this now matches
  `public_username`, so default/ghost Explore authors render as handles such as
  `@juniper_trail_27` while logged-in display-name authors can still render
  labels such as `Emre E.`. Added in migration
  `20260425000000_add_explore_posts.sql`.
- `public_username` (TEXT, NOT NULL): Canonical public handle stored without
  `@`, unique across users, and used for profile handles and comment mentions.
  Validation requires lowercase ASCII letters, numbers, and underscores; 3 to 24
  characters; a leading letter; a trailing letter or number; no repeated
  underscores; and no protected brand namespace, official/system role, or exact
  brand-role combination in either order. The policy is exact rather than
  prefix-based and carries no authorization semantics. Added in migration
  `20260526090000_add_public_usernames.sql` and expanded in
  `20260808144244_expand_reserved_public_username_policy.sql`.
- `public_identity_source` (TEXT, NOT NULL): Source marker for the Explore
  author label. CHECK-constrained to `alias` | `derived_name` | `display_name`.
  Added in migration `20260425000000_add_explore_posts.sql`.
- `public_avatar_url` (TEXT, nullable): Public Explore avatar URL projected onto
  all public author surfaces. It resolves to `custom_avatar_url` when the user
  has uploaded a Merian profile picture; otherwise it falls back to auth
  metadata (`avatar_url` or `picture`) for authenticated users when available.
  `NULL` for ghost users or accounts with no avatar. Added in migration
  `20260426000000_add_public_author_avatar_to_explore.sql`; custom-avatar
  precedence was added in `20260528120000_add_custom_public_avatars.sql`.
- `custom_avatar_url` (TEXT, nullable): Public Cloudflare R2 URL for a user
  uploaded profile picture under
  `https://media.merian.app/avatars/{userId}/...`. This is durable profile media
  and must not be removed by scan purge jobs or R2 lifecycle expiration rules.
  Added in `20260528120000_add_custom_public_avatars.sql`.
- `custom_avatar_updated_at` (TIMESTAMPTZ, nullable): Last successful custom
  avatar promotion time. Updated by `/update-public-avatar`.

Authenticated Data API clients may update only `default_geoprivacy` and
`marketing_opt_in`. They have no table/column privilege to insert or delete user
rows, or update tier, timed expiry, entitlement version, identity, moderation,
or gamification fields. Identity and billing mutations use reviewed
service-owned boundaries.

Auth signup normally derives the three required public-identity columns through
`handle_new_user()`. Owner-only repair scripts and transactional database tests
that insert `public.users` directly bypass that trigger and must first insert a
matching transactional `auth.users` fixture, then supply a valid unique
`public_username`, a non-empty `public_author_name`, and a CHECK-valid
`public_identity_source`. These columns have no direct-insert fallback defaults;
do not weaken their Auth foreign key, `NOT NULL`, validation, or uniqueness
constraints for fixture convenience.

Migration `20260728232000_ensure_scan_user_profile.sql` adds service-only
`public.ensure_scan_user_profile(user_id)` as the scan-ingestion prerequisite
for a real Auth identity whose public profile is absent. It takes the canonical
ghost-merge advisory lock, requires and key-share-locks the exact `auth.users`
row, refuses active account deletion, merged-source retirement, and claimed
ghost cleanup, and derives every mandatory identity/avatar field through the
same canonical helpers as signup. An existing profile is an idempotent no-op;
the only retry is a bounded proven `public_username` uniqueness race.

This routine replaces the obsolete partial direct upsert of only the `id` and
`subscription_tier` columns, which cannot satisfy the current mandatory public
identity schema. It is an empty-search-path `SECURITY DEFINER` with its own
`internal.require_service_role()` check. Execution is revoked from `PUBLIC`,
`anon`, and `authenticated`, explicitly granted only to `service_role`, and
registered by exact signature in `internal.privileged_routine_grants`.

Migration `20260725041308_ownerless_account_deletion_tombstones.sql` normalizes
the profile primary key as a validated `ON DELETE RESTRICT` foreign key to
`auth.users(id)`. Every public profile therefore represents a real Auth
identity, and Auth deletion cannot precede relational cleanup. Deletion
infrastructure must never manufacture an all-zero or other synthetic profile;
retained observations use ownerless tombstones instead.

**Public identity refresh helpers**:
`refresh_public_author_identity(target_user_id)` and `handle_new_user()`
maintain the Explore-facing identity projection. These functions never expose
raw auth metadata directly; they copy only the safe public fields
(`public_author_name`, `public_identity_source`, `public_avatar_url`) onto
`public.users`. Username helpers `normalize_public_username(...)`,
`is_valid_public_username(...)`, and `build_unique_public_username(...)` keep
`public_username` valid and collision-safe. Avatar helpers keep uploaded profile
pictures sticky across OAuth metadata refreshes:
`resolve_public_avatar_url(custom_avatar_url, raw_meta)` returns the custom
avatar first and only then falls back to provider metadata. `public_author_name`
remains the display label; use `public_username` as the stable handle for
profile surfaces and comment mentions.

`refresh_public_author_identity(uuid)` is an idempotent backend maintenance
function: once name, source, and avatar are converged, it performs no `UPDATE`.
`repair_explore_post_ownership_for_user(uuid)` aligns denormalized
`explore_posts.user_id` only for posts backed by scans owned by the target user.
Both are `SECURITY DEFINER` with an empty search path, fully schema-qualified,
and executable only by `service_role`; `PUBLIC`, `anon`, and `authenticated`
have no execute privilege. Auth triggers continue to execute the refresh as the
function owner. Edge read endpoints never call either function; write and
ghost-merge paths own maintenance.

### `beta_waitlist_signups` and `internal.beta_waitlist_rate_counters`

Migration `20260724192124_harden_json_endpoints_and_waitlist.sql` turns the
public web waitlist into a bounded service-owned write path.

`public.beta_waitlist_signups` stores only the canonical lowercase email,
bounded source, bounded sanitized user agent, and its existing timestamps. New
rows must satisfy:

- email length 3–254 characters of ASCII-shaped canonical input, local part at
  most 64 characters, domain labels at most 63 characters, and no whitespace,
  controls, consecutive dots, or leading/trailing label hyphens;
- `source = 'web_waitlist'` at the RPC boundary and database source length 1–64;
  and
- optional user-agent length 1–512 with no control characters.

The three check constraints are initially `NOT VALID` so unknown historical junk
cannot block the production migration; PostgreSQL still enforces them on every
new or updated row. Operators must audit historical rows and validate the
constraints after cleanup. Do not weaken the new-row boundary to accommodate
legacy data.

`internal.beta_waitlist_rate_counters` stores transactional pre-challenge and
verified 10-minute/daily IP counters plus the daily global growth counter. Its
IP key is a purpose-separated, daily-rotating HMAC; raw IP addresses, CAPTCHA
tokens, and submitted email values never enter this table. RLS is enabled and
all direct access is revoked from API roles and `service_role`. Request-path
retention work uses the `updated_at` index, deletes at most 500 expired rows,
and selects them with `FOR UPDATE SKIP LOCKED` so concurrent calls do not
serialize on maintenance.

`public.claim_beta_waitlist_challenge_attempt(ip_hash)` is the service-only
distributed gate before Cloudflare Siteverify. It permits 20 challenge attempts
per IP/10 minutes and 100/day, then rejects before provider work. It has the
same empty search path, in-function service-role check, explicit revocations,
and privileged-routine allowlist requirements as the insertion RPC.

`public.submit_beta_waitlist_signup(email, ip_hash, user_agent, source)` is the
only insertion boundary. It is a service-role-only `SECURITY DEFINER` routine
with an empty search path and `internal.require_service_role()`. One transaction
allows at most 5 verified attempts per IP/10 minutes, 20 per IP/day, and 2,000
new unique rows globally/day. Duplicate canonical emails consume the IP budget
but not the global growth budget, and return an indistinguishable
`already_joined` result. The Next.js route must verify Cloudflare Turnstile
before calling this RPC.

### `species_dictionary`

Authenticated name-only page resolution uses the service-only
`resolve_verified_dictionary_species(jsonb)` routine. It accepts a
server-verified GBIF species proof, inserts with
`ON CONFLICT (scientific_name) DO NOTHING`, and rechecks the surviving public
identity and taxon key. An exact-name legacy row can receive its missing,
verified GBIF key; conflicting keys and curated content are preserved. This lets
subsequent accepted-name changes reuse the same UUID. The existing
materialization guard suppresses same-genus relations and recursive lookalike
jobs while retaining reference/habitat/tag hydration. Admission is separate:
`admit_species_dictionary_resolution(uuid)` consumes the existing pruned atomic
counters under dedicated non-AI buckets (six/user/minute, sixty/user/UTC day,
120 globally/minute), without provider reservations or scan allowances. Both
routines require the service role and are recorded in the privileged-routine
allowlist. No new user table or SwiftData schema is introduced.

The global source-of-truth for biological species models. The identify boundary
must keep manufactured, processed, or depicted objects out of this table; wool
rugs, leather goods, wooden furniture, paper, textiles, prepared food, toys,
artwork, ornaments, and species depictions are scan-level non-biological
results, not dictionary taxa.

- `id` (UUID): Primary key.
- `scientific_name` (Text): Unique. (e.g., _Danaus plexippus_)
- `common_names` (JSONB): Keyed by ISO 639-1 language code. e.g.,
  `{"en": "Monarch Butterfly"}`. Always written under the `"en"` key by the
  identify Cache Miss path. Existing `common_names.en` values are canonical and
  win over scan-level `common_name`; scan names only fill an empty English name
  for a normalized biological subject.
- `kingdom`, `phylum`, `class`, `order`, `family`, `genus` (Text, nullable):
  Standard Linnaean taxonomy. Migration
  `20260427000000_reset_invalid_lookalike_taxonomy.sql` removed the original
  `NOT NULL` constraint and normalized legacy placeholder values such as
  `"Unknown"` / blank strings to `NULL`. New identify writes never persist
  `"Unknown"` into these columns.
- `wikipedia_overview` (Text): Cached Wikipedia summary paragraph for the
  species. Written by the identify Cache Miss path from the Wikipedia REST API
  (`/page/summary`). Served to the client as `wikipedia_overview` in the
  `/identify` response. Mirrors `LocalScanRecord.wikipediaOverview` and
  `SpeciesData.wikipediaOverview` in the Swift layer.
- `hazard_type` (TEXT): Hazard classification for the species. CHECK constraint
  enforces one of: `'none'` | `'poisonous'` | `'venomous'` | `'allergenic'` |
  `'irritant'`. Added in migration `20260327000000_add_hazard_type.sql`. This
  column exists only on `species_dictionary` — **not on `scans`**. The feed
  reads it from `species_dictionary` via join.
- `wikipedia_url`, `gbif_taxon_key`: Extended biological context.
- `reference_image_url` (TEXT, nullable): Legacy comma-separated reference-image
  cache. New public dictionary and Explore detail readers prefer
  `species_reference_images` and fall back to this field for older rows/direct
  readers. Keep this cache until every iOS historical/backfill path has
  migrated.
- `native_region` (Text): Legacy free-text origin marker. New identification
  upserts omit this column so they preserve curated values on conflict and use
  its `Unknown` database default only for a new row. Regional catalog queries
  use `species_country_occurrences`, not this text field, once country coverage
  exists.
- `habitat_description` (Text): Summarizes the expected ecosystem parameters for
  the species.
- ~~`global_distribution_regions`~~ (JSONB): Dropped in migration
  `20260327140000_drop_global_distribution_regions.sql`. Previously populated
  with Gemini Flash-generated ISO 3166-1/3166-2 region codes that proved
  inaccurate. Species pages communicate geographic density through the GBIF
  occurrence tile overlay (driven by `gbif_taxon_key`), while Species country
  catalogs use normalized GBIF occurrence facets.
- `similar_species` (Text Array): Legacy flat array of validated similar-species
  scientific names. Kept only as a compatibility cache alongside the
  authoritative `species_lookalikes` join table. Raw Gemini Flash output is no
  longer persisted here. Foreground `enrich-scan` writes this field only after
  the names resolve to existing `species_dictionary` rows and pass taxonomy
  validation. The scheduled model worker rebuilds it from every nonrejected
  directional relation after its exact-GBIF transaction. Added as
  `diagnostic_lookalike_name TEXT` in
  `20260326200000_add_diagnostic_comparison.sql`, converted to
  `diagnostic_lookalikes TEXT[]` in
  `20260329062600_add_lookalike_species_array.sql`, and renamed to
  `similar_species` in `20260329070941_rename_similar_species.sql`.
- `lookalikes_flash_attempted` (BOOLEAN, DEFAULT `FALSE`): Species-level memo
  that at least one validated relation exists or bounded lookalike resolution
  reached a terminal empty outcome. Foreground `enrich-scan` flips it only when
  `resolveLookalikesToJoinTable` writes a validated relation. The scheduled
  worker flips it after any persisted relation and also when its candidate set
  is resolution-complete but empty, incompatible, duplicate, or
  reviewed-rejected. A partial result may therefore set the flag while its queue
  job remains retryable. Provider failures, incomplete identities, taxonomy
  gaps, and database identity conflicts with no persisted relation leave it
  false.
- ~~`diagnostic_primary_rationale`~~: Dropped in
  `20260329070941_rename_similar_species.sql`. Previously stored the primary
  identification rationale for low-confidence scans.
- ~~`diagnostic_differentiators_json`~~: Dropped in
  `20260329070941_rename_similar_species.sql`. Previously stored a JSON-encoded
  array of key field marks distinguishing the species from its lookalike.
- `group_tags` (Text Array): Broad-to-specific categorical labels for the
  species (e.g. `["animal", "bird", "songbird", "warbler"]`). Generated once by
  a `gemini-2.5-flash` background call on the first scan of a species;
  subsequent scans read from this cache. Returned to the client in the
  `/identify` response as `group_tags` and merged into
  `LocalScanRecord.semanticTags` for library keyword search. Added in migration
  `20260327100000_add_group_tags_to_species_dictionary.sql`.
- `alternative_common_names` (Text Array): All known English vernacular synonyms
  for the species beyond the primary `common_names.en` value. Populated from the
  GBIF vernacular names endpoint
  (`GET /v1/species/{key}/vernacularNames?language=eng&limit=30`) during primary
  external species resolution. The current multimodal route may await that
  bounded cache-miss resolution as part of durable finalization; compatibility
  routes may populate it in their background insertion path. English-only filter
  applied (`language: eng | en`), normalised to Title Case, and deduplicated.
  The primary `common_names.en` value is excluded from this array
  (case-insensitive). `NULL` when GBIF returned no additional names or the
  species has not yet been enriched. Has a GIN index for array containment
  queries. Added in migration `20260407000000_add_alternative_common_names.sql`.
  Served to the client as `alternative_common_names` in the `/identify` Cache
  Hit response and the public `/species-dictionary` response; stored in
  `LocalScanRecord.alternativeCommonNames` (SwiftData V34) for scan surfaces
  only.
- `inaturalist_taxon_id` (INTEGER, nullable): Stable public iNaturalist taxon ID
  used by `/species-observation-stats` for observation charts. Only the current
  fenced population owner may write it after resolving the canonical dictionary
  name exactly; observation queries require `taxon_id` and never fall back to a
  caller-controlled name. Constraint: `NULL OR > 0`. Added in migration
  `20260517190000_add_species_observation_stats.sql`; write ownership was
  hardened in `20260724170709_harden_species_observation_stats.sql`.
- `is_public_biological` (BOOLEAN, stored generated): Canonical eligibility for
  public Dictionary catalog, overview counts, country summaries, and local
  detail rows. It requires a nonblank scientific name plus either a positive
  `gbif_taxon_key` or a non-placeholder kingdom and at least one non-placeholder
  downstream rank. Migration
  `20260901180000_add_public_biological_species_eligibility.sql` adds partial
  keyset indexes for `(scientific_name, id)` and `(created_at DESC, id DESC)`.

**Public dictionary projection**: `/species-dictionary` reads only safe
species-level columns from this table: identifiers, canonical names, taxonomy,
hazard/conservation status, Wikipedia/habitat/GBIF fields, group tags, alternate
common names, and normalized public reference imagery from
`species_reference_images`. It must not project scan-specific or user-specific
data other than public media attribution labels stored on reference-image rows.
Catalog and overview SQL filter the generated `is_public_biological` value
before pagination or aggregation. The service-only country-summary routine joins
the same predicate, so counts and catalog pages cannot describe different
eligible sets.

**Public observation stats**: `/species-observation-stats` reads
`species_dictionary.id`, `scientific_name`, and `inaturalist_taxon_id` only. It
does not read `scans` and does not receive local SwiftData observation records.

### `species_reference_images`

Normalized public reference images for each species dictionary row. Added in
migration `20260513030000_add_species_reference_images.sql`.

- `id` (UUID): Primary key.
- `species_id` (UUID FK → `species_dictionary.id`, CASCADE DELETE): Owning
  species.
- `url` (TEXT): Public image URL. `(species_id, url)` is unique.
- `source` (TEXT): `merian`, `wikipedia`, or `gbif`. Merian rows come from
  published Explore post media that met the quality threshold; GBIF includes
  verified occurrence imagery such as iNaturalist-hosted records returned by
  GBIF.
- `license` / `attribution` (TEXT, nullable): Media rights metadata for iOS
  attribution display and the public web species page. The current web mapper
  treats either missing value as an attribution audit failure and omits that
  image from both page content and metadata.
- `width` / `height` (INTEGER, nullable): Optional pixel dimensions.
- `sort_order` (INTEGER): Display order for galleries and thumbnails.
- `created_at` / `last_verified_at` (TIMESTAMPTZ): Creation and health-check
  timestamps.
- RLS: anyone can read; non-service writes are not exposed by policy.

Ordering uses `public.public_species_reference_image_source_rank(...)`: Merian
images first, then Wikipedia, then GBIF, with `sort_order`, `created_at`, and
`id` as tie-breakers.

### `species_country_occurrences`

Normalized country occurrence evidence for species dictionary browsing. Added in
migration `20260731151344_add_species_country_occurrence_index.sql`.

- `species_id` (UUID FK -> `species_dictionary.id`, CASCADE DELETE) and
  `country_code` (uppercase ISO 3166-1 alpha-2 text) form the primary key.
- `occurrence_count` (BIGINT, positive): Number returned by GBIF's country facet
  for georeferenced PRESENT records without geospatial issues.
- `gbif_taxon_key` (BIGINT, positive): Taxon identity used for the provider
  query. Readers require it to match the current dictionary taxon key so stale
  rematches cannot leak into a country catalog.
- `source`: Fixed to `gbif_occurrence`.
- `last_refreshed_at`, `created_at`, `updated_at`: Refresh and audit clocks.
- Index: `(country_code, occurrence_count DESC, species_id)` supports exact
  country catalogs, counts, and representative-species selection.
- RLS: enabled with no public policies. `anon` and `authenticated` have no table
  privileges; `service_role` is granted only the operations required by the Edge
  read and replacement boundaries.

`public.replace_species_country_occurrences(...)` validates at most 300 facet
rows, locks the current dictionary taxon identity against concurrent rematches,
and replaces one species' complete country set in a single database call.
`public.get_species_dictionary_country_summaries(...)` returns exact ISO-country
species counts plus a representative species UUID for overview imagery. Both
functions are revoked from public client roles. A GBIF taxon-key change purges
the old rows, marks their provenance due, and enqueues a durable replacement.
The rows mean that GBIF has recorded the species in a country; they do not
assert that it is native there. The summary routine also requires the joined
dictionary row's generated `is_public_biological` value, matching the public
catalog boundary.

### Current-scan exclusion projection

Migration `20260721033935_exclude_current_scan_reference_images.sql` adds
`public.public_species_reference_image_urls_excluding_media(...)`. The helper
accepts a species ID, the legacy comma-separated fallback, and an array of media
URLs owned by the current scan. It delegates source selection to
`public.public_species_reference_image_urls(...)`, then removes exact trimmed
URL matches while retaining the base projection's ordinality.

Because the helper wraps the existing projection, Merian-first/Wikipedia/GBIF
ordering, the blocked-image policy, and legacy fallback behavior remain
unchanged. An all-excluded result is `NULL`, which is the existing no-reference
contract. The helper does not mutate `species_reference_images`, remove another
scan's promoted source, or add persisted provenance columns.

`public.get_explore_post_detail(...)` passes the backing scan's
`image_storage_urls` to this helper. The exclusion is therefore scoped to the
post being read and keeps the RPC result shape compatible with existing iOS and
web clients.

Exact external-media suppression is a defense-in-depth exception to normal
ordering. Migration
`20260719023147_suppress_european_wildcat_roadkill_image.sql` removes every
normalized URL matching
`inaturalist-open-data.s3.amazonaws.com/photos/605615444/`, scrubs the same
media from the legacy comma-separated cache while preserving the order of the
remaining values, and filters the public first/all-image SQL helpers. A
`BEFORE INSERT OR UPDATE OF url` trigger returns `NULL` for that exact path so
service-role refresh and repair writes cannot restore it. The trigger function
is not executable by `PUBLIC`, `anon`, or `authenticated`; `service_role`
retains execution for the trusted write path. Other GBIF/iNaturalist images and
other reference images for the same species are unaffected.

### `taxonomy_versions`, `taxon_nodes`, `taxon_names`

Community Identification uses a pinned Merian taxonomy graph. Added in
`20260620120000_add_community_identifications.sql`, hardened in
`20260620143000_rebuild_community_identification_core.sql`, and expanded into a
GBIF-backed Community Taxonomy Index in
`20260622030000_long_term_community_taxonomy_index.sql`.

- `taxonomy_versions`: Version records for Merian dictionary taxonomy with
  `draft`, `active`, and `retired` status. Only one Merian dictionary version is
  active at a time.
- `taxon_nodes`: Durable taxonomy nodes scoped by `taxonomy_version_id`.
  `(taxonomy_version_id, path)` is unique, so future taxonomy refreshes do not
  rewrite historical IDs. Nodes now carry index provenance fields:
  `gbif_taxon_key`, `accepted_gbif_taxon_key`, `taxonomic_status`, `source`,
  `last_synced_at`, and `import_run_id`. `species_id = NULL` is valid for
  GBIF-only taxa that are searchable but not yet materialized into
  `species_dictionary`.
- `taxon_names`: Search names for scientific names, common names, and synonyms.
  The active version is seeded from `species_dictionary.common_names`,
  `alternative_common_names`, and cached GBIF suggestions.
- `taxonomy_import_runs`: Private service-role audit rows for bounded GBIF
  imports and on-demand search cache misses. Tracks source, scope, status,
  requested query, target taxonomy version, row counts, errors, and metadata.
  `PUBLIC`, `anon`, and `authenticated` have no table privileges. The
  `service_role` grant is limited to `SELECT`, `INSERT`, and `UPDATE`; this
  table must never be used as an authorization capability probe because an
  RLS-filtered empty read is still a successful read.
- `taxon_node_replacements`: Optional future mapping from retired nodes to newer
  nodes without mutating old identifications.

`refresh_taxonomy_nodes_from_species_dictionary()` builds a draft version from
the current Merian dictionary and activates it atomically. Community requests
pin their `taxonomy_version_id`; the AI scan result is only an anchor label, not
a consensus vote.

`sync_taxon_nodes_from_species_dictionary()` upserts Dictionary-backed taxa into
the active taxonomy index in place and preserves existing GBIF-only nodes.
`upsert_gbif_community_taxa(...)` caches GBIF search results and lineage into
the active index so Community ID suggestions are no longer limited to enriched
Dictionary species. The service-role `sync-community-taxonomy-index` endpoint
uses the same bridge for bounded GBIF imports, starting with
`gbif_bounded_birds` pages under GBIF taxon key `212` (`Aves`). The service-role
`community-taxonomy-status` endpoint reports the active taxonomy row, node
counts by source/rank, GBIF-only taxon counts, recent import runs, enrichment
queue health, and coverage targets without mutating taxonomy data. For import
operations, its lightweight `view = coverage` mode reads only recent bounded
import runs and coverage target rows so operators do not need to run the full
taxonomy count query after every page.

### `explore_community_requests`

One active Ask the Community request per Explore post. Status is `needs_id`,
`resolved`, or `withdrawn`.

- `post_id` / `scan_id` / `requested_by`: Connect the request to the existing
  Explore post, source scan, and requester. `requested_by` is the source of
  truth for the Identify Yours filter and owner-only request actions. It must
  stay aligned with the current scan owner across ghost-account merges.
- `taxonomy_version_id`: Pins the request, its search results, and its
  identifications to one taxonomy version.
- `initial_taxon_node_id`: The AI-derived starting label. Detail responses
  hydrate this `ai_initial` suggestion with the backing scan's
  `ai_confidence_score`, `ai_reasoning`, and top-level `inference_tier` so the
  UI can present the starting ID, model tier, optional confidence, and collapsed
  reasoning separately from community consensus.
- `current_community_taxon_node_id`: Finest active community consensus, if any.
- `resolved_taxon_node_id` and `resolved_observation_taxon_node_id`: Public
  resolved projection once the request graduates.
- `explore_published_at`: Owner-controlled publish marker for resolved community
  requests. Until this is set, a resolved request remains visible in Identify
  but is excluded from normal Explore feed, map, author, and hashtag reads.
  Publishing a resolved species-level request materializes the resolved taxon
  into `species_dictionary` when needed, links `taxon_nodes.species_id`, and
  sets the source scan's `confirmed_species_id`.
- `consensus_score`, `consensus_identification_count`, `consensus_rank`: Cached
  consensus state maintained by queued consensus jobs.
- `consensus_processing_state`: `idle`, `queued`, `processing`, or `failed`.
- `note`, `requested_at`, `resolved_at`, `withdrawn_at`, `updated_at`: Request
  metadata and lifecycle timestamps.

Normal Explore feed, map, author, and hashtag reads use
`explore_observation_projection`, excluding `community_needs_id` posts and
excluding `community_resolved` posts until their request has
`explore_published_at` set by the owner. Community detail responses derive
initial Suggest ID options from this pinned taxonomy version: the initial AI
taxon plus any resolvable `scans.candidates` entries, capped and deduplicated
server-side. The initial suggestion is always kept as
`suggestion_source = ai_initial`; its confidence comes from
`scans.ai_confidence_score`, its reasoning comes from `scans.ai_reasoning`, and
the detail response's top-level `inference_tier` comes from
`scans.inference_tier`. Alternative suggestions remain
`suggestion_source = ai_candidate` and keep their candidate-level confidence and
distinguishing feature. The Community request queue can be scoped to all visible
unresolved requests or to unresolved requests created by the viewer.

Migration `20260725045544_repair_complete_edge_database_contracts.sql` restores
that publication gate in the canonical media-backed
`explore_projected_post_cards` projection after a later media migration
overwrote it. It preserves the later reversible-moderation exclusion and keeps a
withdrawn request visible through its original observation. Species sightings
reuse this projection, so an unpublished resolved request cannot remain visible
through a species-specific read.

### `explore_identifications`

Append-only human identification audit rows for community requests.

- `request_id`, `post_id`, `user_id`: Request, Explore post, and identifier.
- `taxon_node_id` / `taxonomy_version_id`: Chosen taxon within the request's
  pinned taxonomy version.
- `disagreement_mode`: `implicit_support`, `explicit_disagreement`, or
  `maverick`.
- `is_genus_best_possible`: Marks a genus-level consensus as good enough to
  graduate.
- `reasoning`: Optional explanation for conflicts.
- `withdrawn_at` / `restored_at`: Withdraw/restore lifecycle without deleting
  history.

A partial unique index enforces one active identification per user per request.
Changing an ID withdraws the old active row and inserts a new row.

### Internal Community Identify activity projection

Migration `20260731050009_add_community_identification_activity.sql` creates and
backfills this projection. Companion migration
`20260731063804_index_community_identification_activity_actor_user_fk.sql` adds
the reverse `user_id` lookup needed for actor foreign-key enforcement during
account deletion and identity maintenance. Migration
`20260801145720_use_usernames_for_community_identification_activity.sql`
switches read-time actor attribution from profile/display names to public
usernames.

`internal.community_identification_activity_groups` stores service-only
suggestion bursts, standalone consensus changes, and immutable resolution
milestones for each request generation.
`internal.community_identification_activity_actors` stores normalized per-burst
actor IDs, counts, and latest suggestion times; it stores no actor names.
Suggestions chain into one burst at intervals of up to and including 60 minutes.
Consensus events caused by a suggestion enrich the associated burst, while
unrelated consensus changes and every resolution remain separate.

`trg_record_community_identification_suggestion_activity` projects
`explore_identifications` inserts. `trg_record_community_consensus_activity`
projects `community_consensus_events` inserts. Both trigger functions are
`SECURITY INVOKER`; their internal maintenance helpers are revoked from client
roles and granted to `service_role`. Activity is historical: later suggestion
withdrawal does not rewrite an already emitted suggestion burst, while its
resulting consensus event may create or enrich the appropriate consensus
metadata.

Both tables have RLS enabled and no direct `PUBLIC`, `anon`, or `authenticated`
privileges. Only `service_role` can maintain or read the projection. The
service-only `public.get_community_identification_activity(...)` RPC resolves
visible actor public usernames at read time, applies the request feed's
visibility and shared scope/taxonomy filters, and paginates deterministically on
`(activity_at, activity_id)`. Migration backfill includes only each request's
current `requested_at` generation; older withdrawn/reopened generations remain
available through request audit detail. The RPC joins projection rows back to
the request's current `requested_at` generation, so prior generations remain
stored for audit but cannot leak into the Activity feed after reopen.

### `community_consensus_jobs`, `community_consensus_events`

Consensus recalculation is queued instead of driven by a heavy row trigger.

- `community_consensus_jobs`: One coalesced pending/failed/completed job per
  request. Submit, withdraw, and restore enqueue a job and attempt one immediate
  best-effort process pass.
- `community_consensus_events`: Append-only state-change history recording old
  and new status, taxon, score, count, rank, reason, and job ID.

Consensus still uses active human IDs only: at least two IDs, score strictly
greater than `2 / 3`, ancestor IDs neutral unless explicit disagreement,
species-level consensus resolving immediately, and genus resolving only when an
exact genus ID marks it as the best practical level.

### `explore_observation_projection`

One public projection row per Explore post. Projection state is `normal`,
`community_needs_id`, `community_resolved`, or `withdrawn`.

Community request creation sets the post to `community_needs_id`. Consensus
resolution sets it to `community_resolved` and points `public_taxon_node_id` at
the resolved community taxon. Normal Explore surfaces still hide
`community_resolved` projections until the owner explicitly publishes the
resolved request to Explore. Owner publish does not mutate `scans.species_id`;
it sets `scans.confirmed_species_id` to the resolved species after materializing
new GBIF-backed taxa into `species_dictionary`.

**Backfill and compatibility**: the migration splits, trims, and dedupes
`species_dictionary.reference_image_url` into this table, preserving order.
`upsertSpeciesDictionary` dual-writes verified cache URLs into this table for
new or refreshed species. Public readers now prefer normalized rows, while
`reference_image_url` remains a compatibility cache for older direct readers and
historical scan backfills.

### `species_reference_image_merian_sources`

Private provenance/candidate table for Merian-sourced reference imagery. Added
in migration `20260513080000_add_merian_reference_image_refresh.sql`; confidence
provenance fields were added in
`20260514110000_add_species_confidence_gate_to_merian_reference_images.sql`.

- Stores source `species_id`, `explore_post_id`, `scan_id`, `user_id`, image URL
  and index, scan-level `image_quality_score`, raw `ai_confidence_score`
  snapshot, confidence qualification source (`ai` or `confirmed_species`),
  author attribution snapshot, and qualification/promotion timestamps.
- `reference_image_id` links to the public `species_reference_images` row when a
  candidate is currently promoted.
- `(species_id, image_url)` is unique so duplicate Explore media for the same
  species collapse to the best candidate.
- RLS is enabled with no anon/authenticated read policy; only `service_role`
  receives table grants. `/species-dictionary` uses the promoted row's unique
  `(species_id, image_url)` key, rather than depending on nullable
  `reference_image_id`, to resolve only the contributor's public user ID and
  current public username. Source scan/post IDs, confidence snapshots, and other
  provenance are not exposed.
- The repair migration keeps candidate upserts and stale-source disqualification
  disjoint, then links promoted rows and demotes valid unselected rows in
  sequential statements. A provenance row is never targeted by competing sibling
  mutations, so active links converge and unshared or otherwise ineligible media
  is deterministically marked disqualified.

### `species_observation_stats_cache`

Server-side cache for global public species observation chart payloads. Added in
migration `20260517190000_add_species_observation_stats.sql`.

- `species_id` (UUID FK -> `species_dictionary.id`, CASCADE DELETE): Owning
  species.
- `source` (TEXT): Provider key. The current contract supports only
  `inaturalist`.
- `scope` (TEXT): Public aggregation scope. The current contract supports only
  `global`.
- `scientific_name` (TEXT): Normalized species name used for display/debugging.
- `payload` (JSONB): Full public stats response payload stored as an object.
- `status` (TEXT): `fresh`, `stale`, `no_data`, `unavailable`, or `partial`.
- `provider_error` (TEXT, nullable): Joined provider error messages from the
  most recent refresh attempt.
- `fetched_at` (TIMESTAMPTZ): Provider/cache payload timestamp.
- `expires_at` (TIMESTAMPTZ): Status-aware freshness cutoff. V2 writes seven
  days for `fresh`, 24 hours for `no_data`, one hour for `partial`, and five
  minutes for `unavailable`.
- `created_at` / `updated_at` (TIMESTAMPTZ): Audit fields. `updated_at` is
  maintained by trigger.
- Primary key: `(species_id, source, scope)`.
- Index: `idx_species_observation_stats_cache_expires_at`.
- RLS: anyone can read; writes are service-role only.

The fenced finalizer has stale-if-error semantics. When a provider refresh
finishes as `unavailable`, a positive `fresh`/`partial`/`stale` row whose
original `fetched_at` is no more than 37 days old is retained. The finalizer
sets both row and payload status to `stale`, preserves the original payload and
`fetched_at`, records the latest bounded `provider_error`, and advances only
`expires_at` by five minutes as a retry backoff. Cold misses, `no_data` rows,
and positive rows outside that retention ceiling use the ordinary five-minute
`unavailable` negative cache.

The payload contains public iNaturalist aggregates only: seasonality, rolling
seven-year history, life-stage annotation series, sex annotation series, total
observations, most recent observation date, provider metadata, and provider
errors. It must not contain Merian user IDs, scan IDs, Explore post IDs, field
notes, local media, locations, or local observation counts.

### `internal.species_observation_stats_rate_counters`

Private fixed-window counters added in migration
`20260724170709_harden_species_observation_stats.sql`.

- Keys: `(scope_type, scope_key, bucket, window_start)`.
- Scopes: request user/IP and cold-population user/IP/global.
- `scope_key` contains a verified user UUID, a daily purpose-separated IP HMAC,
  or the fixed global key. Raw addresses are never persisted.
- `request_count` is incremented with a conditional UPSERT; crossing a limit
  fails the same transaction.
- No API role, including `service_role`, has direct table privileges. Reviewed
  `SECURITY DEFINER` RPCs own access.
- An hourly bounded cleanup removes rows older than two days.

### `internal.species_observation_stats_population_leases`

Private distributed cold-population ownership added in migration
`20260724170709_harden_species_observation_stats.sql`.

- `species_id` (UUID PK/FK): one active generation per dictionary species.
- `lease_token` (UUID): fencing token replaced on expired-lease recovery.
- `lease_started_at` / `lease_expires_at`: 90-second population window.
- `attempt_count`: counts recovered generations for operations.
- `claim_species_observation_stats_population(...)` serializes the short claim
  decision with a transaction advisory lock; the row lease owns work after the
  RPC connection closes.
- `finalize_species_observation_stats_population(...)` compares the token and
  atomically validates provider identity, stores an exact taxon ID, upserts the
  public cache, and removes the lease. A late generation returns `false`. An
  unavailable refresh also preserves any still-retained positive payload in the
  same fenced transaction, so a provider incident cannot replace chart data with
  an empty response.
- No API role has direct table privileges; only the four allowlisted
  service-role RPCs can preflight IP use, authorize, claim, or finalize.

### `user_species_preferences`

Per-user preferred common name overrides. Keyed on `(user_id, scientific_name)`.
Added in migration `20260407000000_add_alternative_common_names.sql`.

- `user_id` (UUID FK → `users.id`, CASCADE DELETE): The owning user.
- `scientific_name` (TEXT): The species this preference applies to.
- `preferred_common_name` (TEXT): The user's chosen display name — one of the
  names from `alternative_common_names` or the species primary
  `common_names.en`; active values are constrained to 1...200 characters.
- `deleted_at` (TIMESTAMPTZ, nullable): Soft-delete tombstone for cross-device
  clears. Active rows have `deleted_at IS NULL` and a non-empty
  `preferred_common_name`; cleared rows have `deleted_at IS NOT NULL` and
  `preferred_common_name IS NULL`.
- `updated_at` (TIMESTAMPTZ): Auto-updated by trigger on every write.
- Primary key: `(user_id, scientific_name)`.
- RLS: the `authenticated` role can only read and write rows whose `user_id`
  equals `(SELECT auth.uid())`. `anon` has no table privileges, and
  authenticated callers have no `TRUNCATE`, reference, or trigger privilege. The
  hardened policy/ACL contract is installed by
  `20260904190000_harden_user_species_preferences_rls.sql`.

> **iOS implementation note**: `SpeciesPreferredNameRepository` uses SwiftData
> `UserSpeciesPreference` as the local source of truth. The narrow
> `SpeciesPreferredNameCloudClient` is the only owner that resolves the
> authenticated Supabase client and accesses this table, while
> `SpeciesPreferredNameCloudSyncCoordinator` owns single-flight reconciliation,
> account leases, scientific-name keyset pagination, bounded accumulation,
> last-outcome-aware account freshness, and one force-preserving coalesced
> trailing request for mid-flight triggers. V51 keys local rows by account plus
> scientific name. Because older rows and `speciesPreferredName_*` defaults have
> no trustworthy owner, the migration deletes rows while the V50 source is
> active and startup cleanup discards any residue rather than assigning it to
> the next signed-in account. Local clears are queued as account-qualified
> pending delete timestamps until the cloud tombstone upsert succeeds. The
> local, remote, and pending-delete union is capped at 1,000 species and fails
> before mutation when exceeded. Reconciliation also repairs the non-atomic
> SwiftData/UserDefaults interruption window before network planning, choosing
> the newer local state (with active winning ties) so a batch cannot contain
> both an active value and tombstone for one composite key. Upsert completion
> clears only a tombstone no newer than the captured request, preserving a
> mid-flight delete for the trailing sync. It then refetches local state before
> applying the earlier remote page, fencing edits made during the upsert.
> Lightweight account-qualified diagnostics (`lastAttemptAt`, `lastSuccessAt`,
> status/message, last pushed/pulled counts) remain in `UserDefaults`; those
> diagnostics are not database state and should not be modeled in Postgres.

### `species_lookalikes`

Self-referential join table linking species that are visually similar or
commonly confused. Added in migration
`20260329200000_add_species_lookalikes.sql`. This is the authoritative source
for rich lookalike data returned by the `/enrich-scan` Edge Function, the public
`/species-dictionary` endpoint, and the Explore post detail projection.

- `species_id` (UUID FK → `species_dictionary.id`, CASCADE DELETE): The subject
  species.
- `lookalike_id` (UUID FK → `species_dictionary.id`, CASCADE DELETE): A species
  that could be confused with the subject.
- `reason` (TEXT, nullable): Concise species-level explanation for why the
  relationship is visually confusing.
- `visual_traits` (TEXT[], default empty): Shared visual traits such as wing
  pattern, flower shape, silhouette, bark texture, or growth habit.
- `confidence` (NUMERIC, nullable): Relation confidence in the inclusive `0..1`
  range.
- `source` (TEXT): `model_enrichment`, `taxonomy_trigger`, `manual_curation`,
  `user_review`, `system_backfill`, or `unknown`.
- `review_status` (TEXT): `unreviewed`, `needs_review`, `approved`, or
  `rejected`. Public readers omit rejected rows.
- `is_bidirectional` (BOOLEAN): Curated marker that the relation is considered
  semantically bidirectional. It does not create or imply a reverse row.
- `sort_order` (INTEGER): Display order within a subject species'
  similar-species list.
- `created_at` / `updated_at` (TIMESTAMPTZ): Audit fields for relation metadata.
- Primary key: `(species_id, lookalike_id)`. Composite ensures uniqueness; a
  `CHECK (species_id != lookalike_id)` prevents self-links.
- All links are **one-directional** — `resolveLookalikesToJoinTable` inserts
  `(speciesId, lookalike)` only; the reverse `(lookalike, speciesId)` is
  intentionally not written. A pine cone is not necessarily a lookalike for a
  rose just because Flash once suggested the reverse. Bidirectional writes
  caused cross-family contamination that bypassed the kingdom-only validation
  guard.

**Postgres trigger** (`trg_link_taxonomy_lookalikes`): Fires `AFTER INSERT` on
`species_dictionary`. Auto-links same-genus species at zero token cost, but only
when both rows have a real non-placeholder genus and a matching real kingdom.
Migration `20260427000000_reset_invalid_lookalike_taxonomy.sql` replaced the
original trigger after `"Unknown"` genus values were found mass-linking
unrelated species. Migration
`20260513060000_add_species_lookalike_relation_metadata.sql` adds relation
metadata to these automatic rows with `source = taxonomy_trigger`, modest
confidence, and `sort_order = 100`. Migration
`20260903163744_recover_species_lookalike_enrichment.sql` suppresses this
trigger only while the scheduled model worker materializes a verified candidate.
The worker writes one explicit directional relation after validating it,
avoiding reciprocal same-genus fan-out. Ordinary dictionary inserts still use
the trigger.

**Rich hydration**: The `/enrich-scan` and `/species-dictionary` Deno paths
resolve entries via an explicit embedded PostgREST join — `species_lookalikes`
joined to `species_dictionary` via `!lookalike_id` FK hint, fetching only the
columns their client DTOs decode. Lookalike thumbnails prefer the first
`species_reference_images` row and fall back to the legacy comma-separated
cache. The Explore detail SQL RPC hydrates the same relationship into a public
`similar_species` JSONB array. All hydrated public lookalike entries include the
lookalike row's `species_dictionary.id` as `species_id` so clients can route by
stable dictionary identity instead of scientific name alone. New additive
metadata fields include `reason`, `visual_traits`, `confidence`, `source`,
`review_status`, `is_bidirectional`, and `sort_order`; old clients ignore them.
The `!lookalike_id` hint is required for PostgREST paths because
`species_lookalikes` has two FKs referencing `species_dictionary` (`species_id`
and `lookalike_id`); without the explicit hint PostgREST cannot determine which
FK to follow.

**Shared public projection**: Deno Edge code uses
`services/supabase/functions/_shared/publicSpeciesProjection.ts` for public
species DTOs, common-name fallback, normalized/legacy reference-image mapping,
and private-field contract checks. Explore detail uses matching SQL helpers
(`public.public_species_common_name`,
`public.public_species_reference_image_urls`,
`public.public_species_first_reference_image_url`, and
`public.public_species_similar_species`) so SQL-hydrated lookalikes follow the
same public projection rules.

**Taxonomy validation guard**: Foreground enrichment through
`resolveLookalikesToJoinTable` only persists rows when the primary species has
usable taxonomy (`kingdom` plus either `order` or `family`). Each candidate
lookalike must also have a real matching `kingdom`, and then either a matching
`order` or, if order is unavailable, a matching `family`. Candidates with
missing taxonomy, placeholder taxonomy, or no matching `species_dictionary` row
are not persisted by that foreground path. The scheduled model worker
additionally resolves every candidate to an exact accepted GBIF species, creates
a missing dictionary row from that proof, and rechecks the same
kingdom/order/family boundary inside one database transaction. These guards
prevent cross-kingdom and cross-clade hallucinations from becoming durable
cache.

### `species_content_provenance`

Species-level provenance and refresh metadata for public dictionary content.
Added in migration `20260513050000_add_species_content_provenance.sql`.

- `species_id` (UUID FK -> `species_dictionary.id`, CASCADE DELETE): Owning
  species dictionary row.
- `content_key` (TEXT): Field bucket being described. Current values are
  `common_names`, `alternative_common_names`, `taxonomy`, `wikipedia_url`,
  `wikipedia_overview`, `habitat_description`, `gbif_taxon_key`,
  `reference_images`, `country_occurrences`, `lookalikes`, `group_tags`,
  `iucn_red_list_status`, and `hazard_type`.
- `source` (TEXT): Origin classification. Current values are `gbif`,
  `wikipedia`, `model_enrichment`, `user_review`, `manual_curation`,
  `system_backfill`, `taxonomy_trigger`, `mixed`, and `unknown`.
- `source_detail` (TEXT, nullable): Human-readable detail such as
  `Wikipedia REST summary extract`, `GBIF vernacular names`, or
  `legacy backfill; original freshness unknown`.
- `confidence` (NUMERIC, nullable): Source confidence in the inclusive `0..1`
  range. Backfilled rows default lower than live GBIF/Wikipedia/model writes so
  the refresh queue can prioritize legacy data.
- `metadata` (JSONB object): Small structured details, such as populated
  taxonomy ranks, URL counts, or group-tag counts.
- `last_refreshed_at` / `refresh_after` (TIMESTAMPTZ): Freshness clock and next
  refresh target. `manual_curation` may set `refresh_after = NULL`.
- `created_at` / `updated_at` (TIMESTAMPTZ): Audit fields. `updated_at` is
  maintained by trigger.
- Primary key: `(species_id, content_key)`.
- RLS: anyone can read; non-service writes are not exposed by policy.

**Writers**: `services/supabase/functions/_shared/speciesContentProvenance.ts`
owns the Deno row builders and best-effort upsert helper. The shared identify
path, audio identify path, and `enrich-scan` write provenance when they update
dictionary fields, reference-image-backed content, group tags, or durable
lookalike rows. Provenance write failures are logged and do not fail the
user-facing scan or dictionary response.

The public row is a source/freshness record, not private execution provenance or
a store for competing provider candidates. Shared species-content generation now
requires the existing Gemini profiles at the Edge preparation boundary. Existing
rows are neither relabeled with invented model identities nor invalidated. A
future content provider needs reviewed private candidate storage and promotion
semantics before replacing canonical fields, lookalike relations or group tags.

**Backfill**: the migration inserts low-confidence provenance rows for existing
dictionary data, reference images, and lookalikes with
`source_detail = 'legacy backfill; original freshness unknown'` and a 30-day
refresh target.

**Refresh queue**:
`public.get_species_content_refresh_queue(max_rows INTEGER DEFAULT 100, as_of TIMESTAMPTZ DEFAULT NOW())`
returns stale or low-confidence content rows joined to
`species_dictionary.scientific_name`. It is revoked from `PUBLIC` and executable
by `service_role` only. The scheduled `refresh-species-content` Edge worker
consumes this queue, refreshes GBIF/Wikipedia-backed fields, and records new
provenance rows.

### `species_enrichment_jobs`

Operational queue for species-level hydration work. Added in
`20260622030000_long_term_community_taxonomy_index.sql`.

- `species_id` (UUID FK -> `species_dictionary.id`, CASCADE DELETE): Species to
  hydrate.
- `content_group` (TEXT): One of `gbif_wikipedia_reference`, `habitat`,
  `lookalikes`, or `group_tags`.
- `status` (TEXT): `queued`, `running`, `succeeded`, `failed`, or `cancelled`.
- `priority`, `attempts`, `max_attempts`, `next_run_at`, `locked_at`,
  `completed_at`: Retry and scheduling controls.
- `source_trigger`, `last_error`, `metadata`: Debuggable cause and failure
  context. A claimed legacy lookalike repair stores
  `lookalike_resolution_version = 1` in `metadata`; applying the migration alone
  does not write this marker or reopen work for an older worker.

`refresh-species-content` claims `gbif_wikipedia_reference` jobs first and uses
the older provenance queue only as a fallback. That group also refreshes the
normalized GBIF country-occurrence index and its provenance clock.
`refresh-species-model-content` claims `habitat`, `lookalikes`, and `group_tags`
jobs through `claim_species_model_enrichment_jobs(...)`. This RPC enforces one
global limit across those groups, uses `FOR UPDATE SKIP LOCKED` for real claims,
and runs previews as a pure select. A versioned one-time path reopens only
legacy empty successes or exhausted failures with no nonrejected relation;
normal retry budgets, future backoff, and running leases remain intact. New
GBIF-backed species materialized from Community ID publish enqueue all four
content groups so external refresh and model-heavy enrichment can proceed
independently. `20260707153931_species_dictionary_enrichment_queue_backfill.sql`
adds an insert trigger on `species_dictionary` so every future species row,
regardless of creator, queues only the enrichment groups it is missing. The same
migration backfills existing sparse rows into `species_enrichment_jobs` with
`source_trigger = 'species_dictionary_sparse_backfill'`.
`persist_species_model_lookalikes(...)` is the bounded service-role RPC for at
most three exact-GBIF candidate proofs. It preserves reviewed relations and
curated provenance, fills only missing/placeholder taxonomy, rebuilds the legacy
`similar_species` cache from every nonrejected directional relation, and records
valid empty outcomes without recursively expanding the lookalike graph.
Migration `20260917144804_avoid_unchanged_lookalike_writes.sql` preserves the
signature, service-only privilege boundary, and transaction advisory lock.
Candidate taxonomy, eligible unreviewed relations, and the subject's attempt
flag/compatibility array are updated only when their proposed values differ.
Unchanged dictionary and relationship rows retain their update timestamps.
Already-persisted valid relations still count as persisted and successful
refreshes retaining or materializing an unreviewed model relationship still
advance non-curated provenance freshness; curated/rejected relations and curated
provenance remain protected. `community-taxonomy-status` exposes queue counts,
next queued jobs, and recent failures for service-role monitoring.

### `taxonomy_coverage_targets`

Bounded taxonomy-completeness targets for future gamification. Added in
`20260622030000_long_term_community_taxonomy_index.sql`.

- `slug` / `display_name`: Stable target identity, starting with `birds`.
- `root_rank` / `root_scientific_name` / `root_taxon_node_id`: Defines the
  indexed taxonomy scope.
- `indexed_species_count`, `dictionary_species_count`, `coverage_ratio`:
  Coverage metric where enriched Dictionary species are compared with indexed
  GBIF species in the target scope.
- `last_imported_offset`: Most recent GBIF page offset that was successfully
  fetched and checkpointed for the target. It advances even when a raw nonempty
  page produces zero normalized taxa.
- `next_import_offset`: Machine cursor used by `sync-community-taxonomy-index`
  when `offset` is omitted. This is the preferred continuation pointer for
  operator scripts and cron.
- `last_successful_import_at`, `last_import_error`, `gbif_total_count`,
  `import_cursor_metadata`: Bounded-import health and cursor diagnostics,
  including the last GBIF count reported for the target and retry metadata.
- `last_computed_at`: Freshness marker for
  `refresh_taxonomy_coverage_targets()`.

The Birds target is populated by bounded `sync-community-taxonomy-index`
imports. Every successfully fetched live page checkpoints its raw next offset,
including pages whose results all normalize out; a later failure retains those
earlier checkpoints. Dry runs advance only a simulated response cursor and write
none of these fields. Individual GBIF upsert pages pass
`refresh_coverage = false`, and the worker calls
`refresh_taxonomy_coverage_targets()` once only when the completed run imported
at least one row and requested a refresh. Do not show gamified completion claims
until the target's `indexed_species_count` has been seeded from the bounded
import.

### `scans`

The transaction log for every successful identification.

- `id` (UUID)
- `user_id` (UUID - Foreign Key, nullable only for tombstones): Normally
  references `public.users(id)`. Account-deleted retained observations set it to
  `NULL`; validated `scans_ownerless_requires_tombstone_check` rejects every
  ownerless row whose `is_tombstoned` value is not true.
- `species_id` (UUID - Foreign Key nullable)
- `ai_confidence_score` (Float): 0.0 to 1.0. Bounded explicitly within the
  Gemini schema description ruleset.
- `identification_provenance` (JSONB, nullable): Immutable, versioned
  configuration projected only from the admitted successful server execution.
  Contains provider, binding, requested model, variant, operation, policy,
  prompt/schema/confidence references, diagnostic thresholds, safety profile,
  timeout and explicit generation settings. It contains no evidence, returned
  model text, account/request/reservation IDs or timing. These fixed facts
  intentionally share the scan's existing public/owner Data API visibility;
  curated Explore responses omit the full value. Identify responses include the
  optional non-null value, and owner history preserves it in native storage
  introduced by V52. Migration
  `20260926160249_persist_identification_result_provenance.sql` enforces an
  exact bounded shape and atomically stores a recovery copy in the matching
  ingestion job. Existing rows remain null; updates, including guessed legacy
  backfills, are rejected. See the
  [provenance record](../rfcs/identification-provider-result-provenance-2026-09-26.md).
  Forward migration
  `20260927165545_accept_openai_identification_provenance_v2.sql` preserves the
  exact V1 validator and adds V2 OpenAI settings (`max_output_tokens`,
  `reasoning_effort`, `image_detail`). The 2 KiB bound, existing columns,
  triggers, privileges and rows remain unchanged. V2 receives no Gemini metric
  interpretation and enables no provider assignment.
- `primary_identification` (JSONB, nullable): Dormant explicit AI answer
  snapshot, added by
  `20260929144441_prepare_primary_identification_resolution.sql`. Exactly four
  keys: version 1, one of five supported resolutions, and required nullable
  scientific/common labels. Strict 4 KiB and 255 UTF-16-unit name bounds match
  the wire validator. This is observation content under the existing scan
  visibility/retention policy, not content-free provenance. Only the reserved
  `merian_identify_primary_v1` provenance schema may and must carry it. Current
  profiles leave it null; no historical rank backfill occurs. Immutable triggers
  reject replacement, and client column INSERT/UPDATE remain revoked. A
  non-species snapshot cannot carry `species_id`, candidates or pet
  identification; the biological flag must agree. Species alternatives require
  their own species rank and at most two entries. Independently verified
  `confirmed_species_id` is a separate identity. Native and shared consumers now
  preserve the original answer while separately evaluating full verified review
  authority. The native reader source advertises capability 5; current producer
  assignments and binding minima remain unchanged.
- `confirmed_species_identity` (JSONB, nullable) and
  `confirmed_species_identity_revision` (INTEGER, initially 0): Migration
  `20260929170458_prepare_verified_scan_species_review.sql` prepares
  service-owned review authority only for explicit-primary scans. The bounded
  identity stores version 1, verified dictionary UUID/canonical name, null
  common name and GBIF key. A service mutation advances revision for
  confirmation, replacement or clear; an exact preceding-revision retry may
  return the same receipt. Original AI metadata never changes. Legacy edits
  invalidate both identity and confirmed FK, preserving review intent and
  advancing revision. Current legacy scans keep null identity/revision zero.
  There is no historical confirmation backfill or client write grant. Names
  follow existing scan visibility; account detachment clears the identity and
  confirmation fields while preserving its revision under the
  [retention contract](./17-scientific-observation-retention.md#account-tombstone-data-boundary).
  Verification establishes taxonomy, not photographic correctness or calibrated
  model confidence.
- Result-reader compatibility: migration
  `20260927185833_require_identification_result_reader.sql` adds an invoker
  capability check inside the original owner/public SELECT policy predicates.
  Visible V2 results require exact identification protocol 4 or 5; explicit
  primary results and their reserved schema require exactly 5. Native source
  advertises 5 after consumer integration; deploy the additive backend before
  distributing that app. Unsupported readers receive `PT426` /
  `client_update_required` for the whole query. Null/V1 reads, visibility
  predicates, service-role reads and write grants are unchanged. No row, score
  or provenance is rewritten. See the
  [reader contract](./05-api-contracts.md#identification-result-readers) for
  current-request replay checks and the required reader-first release order.
- Metric interpretation: the service-only pure helper
  `internal.identification_metrics_are_gemini_compatible(jsonb,text)` recognizes
  the exact existing profiles, including Pro audio comparison B. This is a
  compatibility rule, not an empirical calibration claim. Migration
  `20260927004054_qualify_identification_metrics_by_provenance.sql` gates public
  suggestion scores, Field Trip score credit, Perfect Lens, and both confidence
  and quality use in automatic reference promotion. Field Trip receipts include
  the derived flag; the migration reconciles newly ineligible credit and retains
  explicit confirmation independently of confidence. Existing source scores and
  immutable provenance are never rewritten. See the
  [public metric record](../rfcs/identification-public-metric-compatibility-2026-09-26.md).
- `blur_score` (Float): 0.0 to 1.0. Mathematically derived natively in the Edge
  orchestrator from Gemini's `image_quality.sharpness` score to reduce
  generation latency.
- `zoom_factor` (Float, nullable): Non-default camera zoom factor at capture.
  Added in migration `20260628100000_add_zoom_factor_to_scans.sql` so
  server-side follow-up surfaces can use the same capture-quality context shown
  locally. `NULL` for 1x captures, unsupported modalities, and older scans.
- `gps_lat_exact` / `gps_long_exact` (Float): **CHECK constraints**
  (`20260405000005`): `gps_lat_exact` bounded `[-90, 90]`, `gps_long_exact`
  bounded `[-180, 180]`. Added `NOT VALID` — future inserts/updates validated;
  existing rows not retroactively checked.
- `gps_lat_public` / `gps_long_public` (Float): Same CHECK constraints as exact
  columns. These are scan-level privacy-safe coordinate projections used as an
  input to post-owned Explore location projection, not the public map source of
  truth. Migration
  `20260428213000_fix_explore_map_public_coordinate_fallback.sql` added
  `derive_public_scan_coordinate(...)` plus the
  `trg_sync_scan_public_coordinates` trigger so inserts/updates automatically
  normalize public coordinates from exact coordinates, geoprivacy, uncertainty,
  and species safety context. `private` scans null these fields; `obscured`
  scans round into a coarse public display cell rather than exposing the capture
  point; `open` scans may retain exact coordinates. The same migration backfills
  older rows that were missing public coordinates.
- `geoprivacy` (ENUM): Per-scan privacy state (`open`, `obscured`, `private`).
  New identify/describe/audio inserts resolve this from the explicit request
  field when valid, otherwise from `users.default_geoprivacy`. Migration
  `20260613100000_sync_user_default_geoprivacy_to_scans.sql` adds a user default
  sync trigger so Settings changes reproject existing scans.
- `coordinate_uncertainty_in_meters` (INTEGER, nullable): Public-location
  uncertainty band paired with `gps_lat_public` / `gps_long_public`. The same
  trigger clamps obscured Explore-visible rows to a coarse uncertainty floor
  (`>= 10000`) and exact/public rows to a low-uncertainty range (`<= 999`).
  `private` scans clear it to `NULL`.
- `gps_elevation` (Float): Altitude at capture. CHECK constraint bounds
  `[-500, 9500]` (below Dead Sea floor to above Everest).
- `is_live_capture` (Boolean): AI flags whether this was a real photo vs a
  screen/book capture.
- `ecology_type` (ENUM): `'wild'` | `'urban'` | `'domesticated'` | `'unknown'`
- `colors` (Text Array): 1–3 dominant biological colors extracted by Gemini for
  semantic searchability.
- `weather_condition`, `semantic_location`, `device_locale`, `time_of_day`,
  `depth_scale_text` (Text)
- `public_location_label` (TEXT, nullable): Sanitized public label used by
  Explore feeds, maps, share text, and hashtag suggestions. Trigger
  `trg_set_scan_public_location_label` derives it from `public_location_label` /
  `semantic_location` for open and obscured scans and sets it to `NULL` for
  private scans. Local owner-facing UI must not treat `semantic_location` as
  display-safe without checking geoprivacy.
- `device_time_zone` (TEXT, nullable): IANA timezone identifier sent by the
  client as `deviceTimeZone` during identify, multimodal, describe, and audio
  ingestion. Added in migration
  `20260511120000_add_explore_author_profiles.sql`. Public Explore author
  profiles use the author's latest valid persisted timezone to compute current
  streak and 52-week heatmap day boundaries; rows without a valid timezone fall
  back to UTC.
- `estimated_size_cm` (Float): Physical size dimension computed client-side
  using LiDAR distance and Vision bounding boxes.
- `life_stage` (ENUM): Phenology tracking extracted by Gemini mapped to Darwin
  Core vocabulary (`egg`, `larva`, `pupa`, `nymph`, `juvenile`, `subadult`,
  `adult`, `seedling`, `sapling`, `unknown`).
- `reproductive_condition` (ENUM): Multi-kingdom condition tracking extracted by
  Gemini mapped to Darwin Core vocabulary (`flowering`, `fruiting`, `budding`,
  `vegetative`, `sporing`, `pregnant`, `gravid`, `mating`, `spawning`,
  `nesting`, `dormant`, `not_applicable`).
- `sex` (Text): Darwin Core sex annotation extracted by Gemini only when direct
  evidence supports it. Values are constrained to `female`, `male`,
  `hermaphrodite`, `mixed`, `cannot_determine`, or `not_applicable`.
- `sex_confidence` (Float): Confidence from direct sex evidence only, bounded to
  `0...1`.
- `sex_evidence` (Text): Short phrase naming the visible, described, or acoustic
  cue supporting the sex annotation.
- `individual_count` (Int): Primary subject population density within the frame.
- `image_storage_urls` (Text Array): Canonical image/media URLs. The validated
  DwC-A source constraint permits at most 24 non-null elements of 4,096 UTF-8
  bytes each and rejects control characters.
- `ecological_interactions` (Text Array): Biotic interactions between subjects
  (e.g., predation, pollination, parasitism) derived by the AI. The validated
  DwC-A source constraint permits at most 10 non-null elements of 2,048 UTF-8
  bytes each and rejects control characters.
- `extracted_visual_traits` (Text[]): Array of 3 specific physical/structural
  bullet points extracted by the Gemini vision model (Micro-CoT) _before_
  evaluating identity or scientific name (forced by schema key-ordering) to
  prevent false-positive pareidolia.
- `ai_reasoning` (Text): Per-scan visual justification text generated by the
  Gemini vision model for the specific photo submitted. Unique per scan — never
  shared across scans of the same species. Ordered aggressively at the top of
  the schema to guarantee it evaluates before classification. Returned as
  `insight_data.ai_reasoning` in the `/identify` response.
- `weather_temperature_f` (Float)
- `llm_prompt_tokens`, `llm_candidate_tokens`, `llm_total_tokens` (Int): Token
  counts from `usageMetadata` per scan.
- `current_month` (Int)
- `image_storage_urls` (Text Array): Public Cloudflare image links generated
  after moderation. For video scans, this remains a compatibility/storage
  surface for moderated sampled frames; the app-facing media timeline comes from
  `captured_media`.
- `video_storage_urls` (Text Array): Public Cloudflare video links for promoted
  upload-bounded playback `.mp4` scan clips. These are normally compressed 720p
  exports, with upload-safe original recordings allowed as a client fallback.
  The AI receives five sampled frames and optional extracted accompanying audio,
  not these public playback URLs. For new video scans this column is a
  durability gate: if a requested playback video cannot be promoted, the scan
  insert fails/retries instead of creating a frame-only video row.
- `audio_storage_urls` (Text Array): Durable standalone-audio links. Extracted
  video companion audio is not stored here because the playback MP4 is the
  public artifact.
- `captured_media` (JSONB): Canonical Captured Media Wire V1 timeline, validated
  by `_shared/capturedMediaContract.ts`. It retains the deployed iOS
  outer-key/`_0` enum wrappers and bounded credential-free HTTPS references. New
  validated owner timelines preserve every image, standalone audio clip,
  playback video, and description in submitted order; new description payloads
  contain only `freeText`. Video entries attach the playback clip and poster
  thumbnail together so sampled inference frames do not hydrate as standalone
  Insight carousel images, while inference-only extracted video audio is not
  retained as a server media reference. Video rows should be present whenever
  `video_storage_urls` is present. Ready display/playback rows in
  `scan_media_assets` are refreshed from this manifest when nonempty and fall
  back to legacy media arrays when it is null or `[]`. The compatibility reader
  accepts and discards retired description `addedAt`/`added_at` values and
  accepts historical nested video-audio and `localFile` references. Server
  canonical rewrites discard device-local references and nested audio, normalize
  aliases, and validate the result as strict V1 before persistence; new writes
  accept none of those legacy forms. Strict V1 requires at least one item, so
  server writers persist SQL `null` rather than `[]` when canonicalization
  leaves no durable item. Compatibility readers accept historical `[]` as a
  missing manifest; iOS then hydrates from the durable URL/context fallback
  columns. The compatibility image array is therefore not itself the canonical
  display-image set for a video scan.
- `is_flagged` (Boolean): Identification-review state only. Owner disputes set
  it atomically with a `flagged_reviews` insert through
  `20260831120000_submit_owned_flag_issue_atomically.sql` and its final
  `20260901032158_repair_owned_flag_issue_insert_detection.sql` routine
  definition; Explore post-content reports never change it.
- `is_tombstoned` (Boolean): Managed via `00006_apply_user_tombstone.sql` and
  the ownerless forward migrations for account deletion. Retained rows have no
  owner and clear media, semantic/public location labels, device context, custom
  tags, and free-form intervention notes. Exact coordinates, elevation, time,
  taxonomy, original AI identification, environmental, quality, and provenance
  facts remain as mandatory Scientific Data. Review guards separately clear
  owner-bound AI-review and verified-confirmation authority; these fields do not
  remain unchanged. Prepared private history also clears on detachment, with
  enrollment held pending the scientific allowlist/materializer. Tombstones are
  available only to reviewed backend scientific paths and are excluded from the
  broad anonymous scans policy. See the
  [canonical retention contract](./17-scientific-observation-retention.md) for
  the complete retained-versus-cleared boundary and required change procedure.
- `custom_tags` (Text Array): User-defined plain-text labels for personal
  categorization. The database allows at most 50 non-null/control-free elements
  of at most 256 UTF-8 bytes each; iOS additionally limits visible tag length to
  64 characters. Current clients call
  `update_owned_scan_custom_tags(scan_id, tags)`, which derives ownership from
  `auth.uid()` and updates no other column. Insight Content validates the same
  durable bounds before its local SwiftData commit, then serializes immutable
  cloud snapshots in mutation order. Each snapshot retains the authoring account
  ID and must acquire an exact account-bound Auth lease before the RPC; the
  account ID is never sent as a parameter. A failed remote mirror does not roll
  back the already committed local tag. Added in
  `20260328221000_add_custom_tags_to_scans.sql` and hardened in
  `20260728035237_harden_dwca_downloads_and_scan_finalization.sql`.
- `candidates` (JSONB, nullable): Per-scan array of 2 alternative species
  generated by Gemini for biological subjects. The edge function strips this to
  `NULL` server-side before insert when `confidence_score >= diagnosticTrigger`
  (`0.99` for both Flash and Pro — see `_shared/identify/thresholds.ts`). The
  threshold is intentionally above `FLASH_STRONG` (0.95) and `PRO_STRONG` (0.85)
  so that every Possible, Weak, **and Strong match** scan below that diagnostic
  line can still persist candidates as an escape hatch. Client UI visibility is
  separately gated by `CandidateReviewVisibilityPolicy`. Only scans at or above
  `0.99` (effectively certain) have candidates stripped. `NULL` for those
  near-certain scans, non-biological/processed-material demotions, and all scans
  captured before migration `20260330000000_add_candidates_to_scans.sql`. Shape:
  `[{"scientific_name": "...", "confidence_score": 0.71}, ...]`. A partial index
  (`idx_scans_candidates_not_null WHERE candidates IS NOT NULL`) keeps index
  overhead minimal since the majority of scans are high-confidence (NULL).
  Processed-material demotions are normalized before insert so the stored scan
  is `is_biological_subject = false`, has no source-species link, and cannot
  carry biological candidates forward.
- `user_identification_override` (TEXT, nullable): The scientific name the user
  selected when they disputed the AI's primary identification in
  `CandidatesCard`. `NULL` for scans where the user confirmed the AI's
  identification or has not yet reviewed. Added in migration
  `20260330120000_add_user_identification_override.sql`. The database caps it at
  1,024 UTF-8 bytes. Current clients synchronize the complete coherent review
  through `update_owned_scan_identification_review(...)`; that routine derives
  the owner from `auth.uid()`, validates typed state/nullability, and updates
  all related review fields atomically.
- `user_confirmed_identification` (BOOLEAN, default `FALSE`): Set to `TRUE` when
  the user explicitly confirmed the AI's primary identification as correct via
  the `CandidatesCard` "Yes, correct" button. Distinct from override — this
  records ground-truth positive feedback (the AI was right) rather than a
  correction. Added in migration
  `20260330130000_add_user_confirmed_identification.sql`. Synced to the cloud in
  the same `ReviewSyncPayload` PATCH as `user_identification_override`.
- `confirmed_species_id` (UUID, nullable): The database dictionary ID
  corresponding to the final user-verified species identity. Populated upon both
  Confirmation (resolves the `scans.species_id` fallback) and Override (resolves
  through `InferenceReviewWorkflowCoordinator`'s displayed-species lookup).
  Owner-published Community Identification consensus also sets this column after
  materializing the resolved taxon into `species_dictionary`; that path does not
  imply `user_confirmed_identification = TRUE`, because it is a final
  owner-approved ID rather than positive feedback that the AI primary ID was
  correct. Serves as the authoritative source of truth for reference dataset
  extraction. Added in migration
  `20260330230000_add_confirmed_species_id_to_scans.sql`. Synced to the cloud in
  the same `ReviewSyncPayload` PATCH as `user_identification_override` and
  `user_confirmed_identification`.
- `user_review_state` (public.user_review_state enum, default `'unreviewed'`):
  The definitive typed state representing user feedback. Valid values:
  `unreviewed`, `ai_confirmed`, `user_overridden`. Added in migration
  `20260411000001_add_user_review_state.sql`. Resolves query complexities caused
  by dual-column boolean/string combinations. Synced to the cloud in the same
  owner-derived review RPC as the related legacy override columns.

Migration `20260728035237_harden_dwca_downloads_and_scan_finalization.sql`
revokes scan INSERT/DELETE and broad UPDATE from `PUBLIC`, `anon`, and
`authenticated`. It grants only the two owner-derived RPCs to `authenticated`.
For rolling compatibility with already-installed iOS versions, a temporary
column-level UPDATE grant remains for `custom_tags` and the four identification
review columns; RLS still requires the authenticated owner. No API role can
write scan identity, ownership, media, privacy, ingestion, or model-result
columns. Remove the compatibility grant only after the minimum supported app
version contains both RPC call sites.

- `image_quality_score` (SMALLINT, nullable): Gemini's overall image quality
  rating for the captured photo, on a 0–100 scale. Derived from three
  sub-dimensions evaluated in-memory by the model (`sharpness` 1–10, `framing`
  1–10, `diagnostic_utility` 1–10); only the aggregate `overall_score` is
  persisted here. A `CHECK (image_quality_score BETWEEN 0 AND 100)` constraint
  is enforced at the database level. Added in migration
  `20260330150000_add_image_quality_score_to_scans.sql`. `NULL` for all scans
  captured before this migration — no backfill is performed. Automatic reference
  curation uses this scale only when the recorded execution is compatible with
  its established Gemini interpretation, or provenance is historically absent.
  Species confirmation cannot qualify an unfamiliar photographic-quality score.
- `user_observation_context` (JSONB, nullable): Structured observation context
  staged by the user before submission. On the active multimodal path this is
  the first serialized iOS `ObservationContext` object, currently
  `{ "freeText": "..." }`. Legacy rows may still contain `addedAt`, `added_at`,
  or older shapes documented during earlier describe experiments; history
  hydration ignores those retired ordering values. `NULL` for image-only scans.
  Added in migration `20260414000000_add_user_observation_context.sql`. Never
  mutated after scan insertion.
- `pet_identification` (JSONB, nullable): Optional dog/cat display metadata
  added in migration `20260621120000_add_pet_identification_to_scans.sql`.
  Populated only when the primary taxon remains `Canis lupus familiaris` or
  `Felis catus`. Shape:
  `{"species_group":"dog|cat","label":"...","label_type":"breed|breed_mix|coat_pattern|body_type","confidence_score":0.0-1.0,"evidence":["..."]}`.
  The identify edge sanitizes this field before insert: labels are trimmed and
  length-capped, evidence is capped to three entries, confidence is clamped,
  generic labels such as "Dog", "Cat", "Domestic Dog", and "Domestic Cat" are
  dropped, labels below `0.70` confidence are dropped, and non-dog/cat taxa
  never receive this object. This field is not copied into `species_dictionary`;
  species identity remains keyed by `scientific_name`.

Processed or manufactured objects are not biological scan subjects even when
they are made from biological material. The identify edge demotes wool rugs,
kilims, leather goods, wooden furniture, paper/cardboard, cotton or linen
fabric, prepared food, toys, artwork, ornaments, and species depictions to
`is_biological_subject = false` before species lookup or dictionary writes.
These demotions retain the object display name when useful, clear source-species
scientific names and candidates, and do not trigger
`is_new_to_merian_dictionary`.

### `collections` and `collection_scans`

`collections` stores cloud-backed custom albums; `collection_scans` is their
many-to-many membership table. They were introduced by
`20260322161804_collections_sync.sql` and hardened by
`20260803180211_harden_collection_ownership_and_memberships.sql`, with
`20260803215309_fix_collection_owner_upsert_ordinality.sql` and
`20260803215310_grant_collection_sync_invoker_privileges.sql`, then
`20260804002819_fix_collection_membership_conflict_ambiguity.sql`, providing its
forward execution, invoker-privilege, and PL/pgSQL conflict-resolution repairs.

- `collections.id` (UUID): client-stable primary key.
- `collections.user_id` (UUID FK -> `auth.users.id`, cascade delete): immutable
  owner under normal table access. Ownership may be reparented only by the
  existing reviewed Ghost merge function.
- `collections.name` (TEXT) and `created_at` (TIMESTAMPTZ): the only mutable
  fields accepted by the synchronization upsert.
- `collection_scans.collection_id` (UUID FK -> `collections.id`, cascade delete)
  and `scan_id` (UUID FK -> `scans.id`, cascade delete): composite primary key.
  Every valid row must join parents with the same non-null owner.

The hardening migration removes historical rows whose two parent owners provably
differ, then installs `enforce_collection_scan_owner_match` before insert or
parent-ID update. The trigger is `SECURITY INVOKER`, has an empty search path,
and rejects missing or differently owned parents with SQLSTATE `23514`. It
protects direct service access in addition to RLS.

Authenticated `collection_scans` policies are operation-specific:

- select and delete require the parent collection owner to equal
  `(SELECT auth.uid())`;
- insert requires both the parent collection and parent scan owners to equal
  `(SELECT auth.uid())`; and
- update has no policy and is unsupported.

The route uses two service-only invoker RPCs rather than a privileged
SELECT-then-upsert preflight:

- `public.upsert_owned_collections(p_user_id UUID, p_collections JSONB)` accepts
  at most 200 rows and performs one atomic
  `INSERT ... ON CONFLICT ... DO
  UPDATE`. It updates only `name` and
  `created_at` when the existing owner matches, and returns
  `(collection_id, accepted)` for every deduplicated input. A foreign or
  concurrent UUID collision is rejected without mutation.
- `public.insert_owned_collection_scans(p_user_id UUID, p_rows JSONB)` accepts
  at most 1,000 rows, joins both parents to `p_user_id`, inserts the admitted
  deduplicated pairs, and returns inserted pairs. Missing or foreign parents are
  skipped for later offline ordering.

Both functions use empty search paths and schema-qualified objects. Execute is
revoked from `PUBLIC`, `anon`, and `authenticated`, then granted explicitly to
`service_role`. `service_role` has no table-level UPDATE on `collections`; its
direct column-level UPDATE grant is limited to `name` and `created_at`. RPC
errors remain failures and must never be interpreted as an empty accepted set.

### `insight_chat_conversations`, `insight_chat_messages`, `insight_chat_message_feedback`, `insight_chat_feature_feedback`

Private saved follow-up chat for completed biological Insight sheets. Chat
conversations/messages were added in migration
`20260626120000_add_insight_chat.sql`; answer feedback was added in
`20260628120000_add_insight_chat_feedback.sql`; sheet-level feature feedback was
added in `20260629100000_add_insight_chat_feature_feedback.sql`.

- `insight_chat_conversations.id` (UUID): Primary key.
- `scan_id` (UUID FK -> `scans.id`, cascade delete): The owned scan this chat is
  attached to. `scan_id` and `user_id` are unique together so each user has one
  saved Field chat per scan. A deferred composite foreign key requires every
  retained conversation to match the exact scan owner before commit.
- `user_id` (UUID FK -> `users.id`, cascade delete): Owner. RLS allows users to
  access only rows where `auth.uid() = user_id` if a future reviewed grant
  exposes the table. Direct `anon` and `authenticated` table privileges are
  revoked; current app access is exclusively through the authenticated Edge
  Function.
- `created_at`, `updated_at`: Conversation timestamps; `updated_at` is
  maintained by the shared timestamp trigger.
- `insight_chat_messages.id` (UUID): Primary key.
- `conversation_id` (UUID FK -> `insight_chat_conversations.id`, cascade
  delete): Parent conversation. Deleting a scan deletes its conversation and
  messages.
- `scan_id`, `user_id`: Denormalized owner bounds for indexes, RLS, analytics,
  and daily send limits. A deferred composite foreign key requires
  `(conversation_id, scan_id, user_id)` to match the exact parent conversation
  before commit.
- `role`: CHECK-constrained to `user` or `assistant`.
- `message_text`: Plain text message content. User messages are capped by the
  Edge Function at 600 characters.
- `client_message_id`: Optional client-generated UUID for idempotent user sends;
  unique per conversation when present.
- `model`, `llm_prompt_tokens`, `llm_candidate_tokens`, `llm_thinking_tokens`,
  `llm_total_tokens`, `llm_cached_tokens`: Gemini telemetry for assistant
  replies.
- `is_refusal`, `refusal_reason`, `safety_metadata`: Safety/refusal audit fields
  for local guardrail refusals and model-declared refusals.
- `insight_chat_message_feedback.id` (UUID): Primary key for private answer
  feedback.
- `message_id`, `conversation_id`, `scan_id`, `user_id`: Owner and
  cascade-delete bounds. Feedback is unique per `(message_id, user_id)` and
  deletes with the assistant message, conversation, scan, or user. A deferred
  composite foreign key requires all four copied identities to match the rated
  message.
- `rating`: CHECK-constrained to `helpful`, `not_helpful`, `wrong`, `unsafe`, or
  `other`.
- `note`: Optional short private feedback note, capped at 1000 characters.
- `created_at`, `updated_at`: Feedback timestamps maintained by trigger.
- `insight_chat_feature_feedback.id` (UUID): Primary key for private feedback on
  the Field chat experience itself.
- `conversation_id` (UUID FK -> `insight_chat_conversations.id`, set null):
  Optional chat thread context. The row remains useful if the thread is deleted;
  while present, a deferred composite foreign key requires its conversation,
  scan, and owner identities to agree.
- `scan_id`, `user_id`: Owner bounds. A deferred composite foreign key binds
  feature feedback to the exact scan owner even without conversation context.
  Feedback deletes with the scan or user and is RLS owner-only.
- `sentiment`: Optional CHECK-constrained `positive` / `negative` rating from
  the sheet-level feedback modal.
- `note`: Optional short private feature-feedback note, capped at 1000
  characters. Feature feedback requires either `sentiment` or `note`.
- `created_at`: Submission timestamp.

These tables are private scan data. They are not read by Explore, public species
dictionary endpoints, public web pages, or Darwin Core exports.

### `explore_post_chat_conversations`, `explore_post_chat_messages`, `explore_post_chat_message_feedback`

Private per-viewer Field chat for any active Explore post visible to the viewer,
including their own, added in `20260721141655_add_explore_post_chat.sql`.

- `explore_post_chat_conversations` is unique on `(post_id, user_id)`, so each
  viewer has one thread per post. `user_id` is the conversation owner and may
  also be the post author's ID.
- `species_dictionary_id` records the public species context used by the thread.
  A context change causes the Edge Function to replace the stale conversation.
- `explore_post_chat_messages` stores owner-bound user and assistant messages,
  optional idempotent `client_message_id` values, refusal metadata, and Gemini
  token telemetry. A deferred composite foreign key binds every row to its exact
  `(conversation_id, post_id, user_id)`.
- `explore_post_chat_message_feedback` stores one private rating per viewer and
  assistant message, with an optional note capped at 500 characters. Its copied
  message/conversation/post/viewer identity is a deferred composite child of the
  exact rated row.
- All three tables enable RLS with `auth.uid() = user_id` ownership checks and
  revoke direct `anon` and `authenticated` table privileges. Only the
  authenticated Edge Function uses service-role access. No other viewer can load
  the conversation.
- Foreign-key cascades remove messages and feedback with their conversation. An
  `explore_posts.unshared_at` trigger deletes every viewer conversation when the
  source post is unpublished.

These rows are private conversation data, not Explore comments, notifications,
public profile content, web post data, or Species Dictionary contributions.

### `species_dictionary_chat_conversations`, `species_dictionary_chat_messages`, `species_dictionary_chat_message_feedback`

Private per-viewer Field Chat for in-app canonical Species Dictionary subjects,
added by `20260821030027_add_species_dictionary_field_chat.sql`.

- Conversations are unique on `(species_dictionary_id, user_id)`, producing one
  saved thread per viewer and species while allowing many viewers to ask about
  the same public reference row.
- Messages copy `conversation_id`, `species_dictionary_id`, and `user_id`. Their
  validated deferred composite foreign key requires that exact parent identity
  at commit. User rows may carry one UUID `client_message_id` per conversation;
  assistant rows store refusal and Gemini token metadata.
- Feedback is unique per `(message_id, user_id)`, copies the exact conversation,
  species, and viewer identity, and is a deferred composite child of the rated
  assistant message. Notes are capped at 500 characters.
- All tables enable owner RLS as defense in depth, but direct `anon` and
  `authenticated` privileges are revoked. `service_role` receives only the
  select/insert/update/delete operations required by the authenticated Edge
  actions. Foreign-key cascades erase the complete thread with its species or
  viewer.
- The three table references are registered in the Ghost merge manifest.
  Duplicate viewer/species conversations are normalized before generic account
  reparenting, so an anonymous thread follows the permanent identity without
  violating uniqueness or composite bindings.

These rows are private application data. They are not Species Dictionary
contributions, public web data, Community sightings, observation aggregates, or
Explore post state.

Migration `20260729163616_reserve_field_chat_sends_atomically.sql` joins
admission for the original Insight and Explore chat families in service-only
`reserve_field_chat_send(uuid,uuid,text,uuid,text,uuid)`. Every new user row is
created in the same short transaction that takes the cross-table per-user lock,
then the per-conversation lock, verifies exact subject ownership, rejects a
different unanswered request, reserves two of the 30 conversation rows, and
enforces the original 20-send UTC-day cap across Insight and Explore. Exact
same-key/text replays return the original user row without consuming either cap;
contradictory same-key text is rejected. The migration explicitly reconstructs
least-privilege service-role table ACLs and removes direct browser-role access,
so app clients cannot bypass the serialized boundary.

The same migration adds service-only
`recover_stale_field_chat_quota(uuid,text,uuid,uuid,uuid)`. It may transition
only a ten-minute-stale committed `insight_chat_reply` or
`explore_post_chat_reply` reservation to `failed`, and only after proving the
exact subject-bound user row exists and its UUID-bound assistant does not. This
closes the otherwise permanent crash window after quota commit while preserving
the generic quota ledger's fail-closed semantics and charging any subsequent
provider attempt as a new metered attempt.

Migration `20260730180000_bind_field_chat_rows_to_subjects.sql` removes
impossible historical cross-owner Insight conversations and cross-bound
message/feedback rows before validating the composite identity constraints
described above. Every retained Insight conversation is structurally bound to
its exact scan owner, and each child remains bound to that exact conversation.
Conversation-optional feature feedback is independently bound to its exact scan
owner; the migration deletes only impossible cross-owner feedback and clears
only an unprovable optional conversation reference from otherwise valid scan
feedback. It also removes direct `anon` and `authenticated` privileges from all
private Field Chat feedback tables and grants the backend only the
select/insert/update operations its routes use. Exact relationship-based RLS
policies remain as defense in depth.

Migration `20260821030027_add_species_dictionary_field_chat.sql` replaces the
same admission and recovery signatures compatibly. It adds subject type
`species_dictionary` and operation `species_dictionary_chat_reply`, counts user
rows from all three message tables under the same user-first lock, and preserves
the 20-send UTC-day cap, 30-row per-conversation cap, exact replay/conflict, and
one-unanswered-request rules. Stale recovery requires an exact dictionary
conversation/species/viewer user row and no UUID-bound assistant. The new
operation receives explicit free, trial, complimentary, and paid quota-policy
rows using the same chat buckets and model as the existing families.

The daily cap's durable contract is independent of message retention: deleting a
private conversation must not erase the fact that its sends were admitted
earlier in the same UTC day. Migration
`20260824210544_preserve_field_chat_daily_usage.sql` adds
`internal.field_chat_daily_admissions`, one content-free aggregate per user and
UTC day. The reservation transaction increments it only for a new request and
returns its authoritative value; exact replay returns before consumption. The
service-only `get_field_chat_daily_usage(uuid)` RPC reads the same aggregate and
the Edge adapter fails closed on timeout, error, or malformed output. All three
conversation cascades continue erasing private messages without touching the
counter. Ghost merge sums source/destination counts and deletes the source only
after the destination upsert while taking the same two per-user advisory locks
as admission in UUID order. The migration adds `field_chat_daily_admissions` to
the effective Ghost handler allowlist and executes the complete policy-coverage
assertion before commit.

The same migration moves first-conversation creation into
`reserve_field_chat_send(...)`. The caller supplies a candidate UUID; under the
user and deterministic subject locks, PostgreSQL reuses an existing thread or
creates the subject-bound thread only after a daily slot succeeds, then inserts
the user row in that transaction. Quota, capacity, cutover, ownership, and
idempotency denials therefore leave no new conversation or message. The RPC
returns the authoritative conversation UUID. Explore also replaces a stale
species binding inside this serialized transaction.

Short cutover locks on the three conversation/message families remove historical
message-less threads and can lower-bound backfill only retained current-day
rows, so the migration also creates the singleton
`internal.field_chat_admission_cutover`. Its `not_before_utc` is the next exact
UTC boundary derived from `clock_timestamp()` in PostgreSQL. A shared insert
trigger blocks direct creation in all three conversation tables, and the
reservation routine allows an exact persisted replay but rejects every novel
send while the cutover is closed with `field_chat_admission_cutover_pending`.
Conversation `INSERT` is permanently revoked from all API roles, so only the
`SECURITY DEFINER` reservation routine can create a thread after activation;
load/touch/delete retain their narrower table privileges. This also prevents an
in-flight old bundle from leaving an orphan after the live-route cutover check.
The service-only `get_field_chat_admission_cutover_status()` returns only the
migration ID, database time, seed time, boundary, nullable activation time,
activation candidate SHA, activation migration SHA-256, three nullable
route-bundle SHA-256 values, and `pending`/`ready`/`active` state; browser roles
cannot read or mutate the internal state.

The September 19 immediate-beta forward migration may advance a still-pending
fence to database time. Private `beta_original_not_before_utc` and
`beta_early_activation_at` columns retain the original UTC boundary and the
one-time eligibility change. Both must be present together, with the original
boundary later and at exact UTC midnight. Deployment tooling verifies the new
eligibility time matches this evidence. The service RPC shape is unchanged.
Known daily counts are untouched; deleted pre-migration usage remains unknown
for this partial UTC day. Already-ready and active cutovers are not rewritten.
See the
[owner decision](../release-evidence/field-chat-immediate-beta-activation-2026-09-19.md).

Database time can make the cutover `ready`, but cannot open it. The service-only
`activate_field_chat_admission_cutover(text,text,text,text,text)` routine takes
the singleton row lock, rejects pre-boundary activation, is idempotent only for
the same candidate/migration/three-bundle identity set, and performs a one-way
transition after all three bundles deploy and their live routes return both
`X-Merian-Field-Chat-Contract: atomic-admission-v1` and the expected
`X-Merian-Field-Chat-Bundle-SHA256`. `assert_field_chat_admission_open()`
requires that activation record. A Function deployment failure, an unpropagated
old route, or UTC rollover during deployment therefore leaves older
create-before-admission bundles closed. The fixed header remains the
compatibility marker; the second header is a deterministic digest of each
route's transitive runtime graph, Deno configuration, and frozen lock. Database
activation persists the exact three live values. A database `ready` state also
force-selects all three routes in the final deployment plan after the migration
becomes the successful baseline.

Source fixtures now execute each public reservation branch, each
reserve-delete-fresh-reserve path, no-write quota denial, and the complete Ghost
merge orchestrator under a database-current-day race. They become release
evidence only when Candidate Validation executes them without a connection skip
against its fully migrated disposable PostgreSQL catalog.

### `flagged_reviews`

Captures user feedback disputing an identification or inference. It is not the
moderation queue for reports about public Explore post content.

`20260831120000_submit_owned_flag_issue_atomically.sql` introduces the
service-only `submit_owned_flag_issue` transaction, and
`20260901032158_repair_owned_flag_issue_insert_detection.sql` installs its final
definition without requiring `flagged_reviews` read access. It conditionally
admits the authenticated owner of a non-tombstoned row, detects the inserted row
through `ROW_COUNT`, lets the review trigger retain the Admin-compatible
review-case-before-scan lock order, then revalidates ownership under the scan
row lock. The review insert and updates to `scans.is_flagged` plus
`human_intervention_notes` commit together. Current Community-detail **Report
post** actions use `explore_post_reports`; the `/flag-issue` old-client bridge
also writes that post queue and never creates an identification flag.

- `id` (UUID): Primary key.
- `scan_id` (UUID - Foreign Key): References `scans`.
- `user_id` (UUID - Foreign Key): References `public.users(id)` for the user
  requesting identification review.
- `flag_reason` (Text): e.g. "Incorrect species" or "Inappropriate content".
- `user_suggestion` (Text): Optional custom text feedback.
- `status` (Text): Defaults to `PENDING_REVIEW`.

### `explore_post_reports`

Service-role-only moderation queue for complaints about public Explore post
content.

- `id` (UUID): Primary key.
- `post_id` (UUID - Foreign Key): References `explore_posts(id)` and cascades
  when the post is deleted.
- `reporter_user_id` (UUID - Foreign Key): References `public.users(id)` for the
  authenticated reporter.
- `post_author_user_id` (UUID - Foreign Key): Snapshots the reported post owner
  for moderation lookup and cascades with the user.
- `reason` (Text): CHECK-constrained to `Spam`, `Harassment`,
  `Inappropriate content`, or `Other`.
- `details` (Text): Optional context; the Edge Function trims and caps input at
  500 characters.
- `status` (Text): `PENDING_REVIEW`, `DISMISSED`, or `ACTIONED`.
- `created_at`, `updated_at` (Timestamptz): Queue timestamps.

`(post_id, reporter_user_id)` is unique so repeat submissions update one queue
item. RLS is enabled with no public policies; the authenticated
`/report-explore-post` Edge Function performs validated service-role writes. New
rows default to `PENDING_REVIEW`; repeat submissions preserve an existing
`DISMISSED` or `ACTIONED` status. This table never changes `scans.is_flagged`.

Rows also provide the durable per-reporter visibility preference, irrespective
of status. `idx_explore_post_reports_reporter_post` supports viewer-first
filtering; `internal.explore_post_is_reported` restricts canonical and
independent readers before aggregation/pagination.
`internal.explore_media_is_reported` matches scan, published-media and
provenance URLs; service-only viewer reference-image helpers and
`filter_reported_explore_media` apply the same preference to reused images. The
latter is a guarded, allowlisted SECURITY DEFINER routine; no report-table
access is granted to authenticated or anonymous clients. See the
[visibility contract](../features-and-hardware/30-reported-content-visibility.md).

### `internal.dwca_export_release_control`

Private singleton installed by
`20260728133835_disable_dwca_exports_for_launch.sql`. It contains `singleton`,
the canonical `enabled` Boolean, and `updated_at`. The row defaults to disabled;
missing state is also interpreted as disabled. RLS is enabled and
`PUBLIC`/`anon`/`authenticated`/`service_role` have no table privileges.

`internal.enforce_dwca_export_intake_gate()` runs from the alphabetically first
BEFORE INSERT trigger on `public.export_jobs`, before any expensive snapshot or
webhook trigger. It rejects every insertion with stable SQLSTATE `55000` and
`dwca_exports_disabled` while off, including inserts from an old Edge bundle or
an unexpected direct service-role path.

`public.get_dwca_export_release_state()` and
`public.request_dwca_export_job(uuid,text,boolean)` are allowlisted only for
`service_role`; both call `internal.require_service_role()` and use empty fixed
search paths. The request routine takes a transaction advisory lock keyed by
user, then atomically evaluates the release state, rolling 24-hour
successful/nonterminal window, and insertion. Only the exact pending-job unique
index maps to `already_pending`; unrelated uniqueness failures are rethrown. The
launch migration unschedules continuation, terminalizes pending/processing jobs,
revokes capabilities, queues known archives, and clears terminal work
manifests/leases. Archive-cleanup cron remains active.

### `export_jobs`

Stateful queueing table for asynchronous Darwin Core Archive (DwC-A) exports.

- `id` (UUID): Primary key.
- `user_id` (UUID - Foreign Key): References `auth.users`. Rate-limited to one
  successful/nonterminal request per rolling 24 hours inside the atomic
  service-only request RPC.
- `status` (ENUM): `'pending'` | `'processing'` | `'completed'` | `'failed'`.
- `export_scope` (Text): Default `'personal'`. Accepted values: `'personal'` |
  `'global'`. Validated at the Edge layer — values outside this set are rejected
  with `HTTP 400`. Defines whether to export only the requesting user's captures
  (`'personal'`) or all globally open data (`'global'`).
- `include_precise_coordinates` (Boolean): Access control flag.
- `pseudonym_key_version` (Smallint): Immutable key version pinned when the job
  is inserted. Version `n` selects `DWCA_PSEUDONYM_HMAC_KEY_V{n}`.
- `max_export_rows` (Integer): Immutable canonical budget, default 5,000 and
  constrained to 1...20,000.
- `max_archive_bytes` (Bigint): Immutable final archive budget, default 8 MiB
  and constrained to 1...16 MiB.
- `archive_object_key` (Text): Attempt-fenced R2 object key staged by the
  current worker before delivery.
- `archive_ready_at` (TIMESTAMPTZ): Time the archive and reusable application
  download capability were durably staged.
- `file_url` (Text): Owner-visible, 24-hour application capability URL. It
  points to `/functions/v1/download-dwca`, not directly to R2. A new transition
  to `completed` requires this and both archive fields.
- `failure_code` (Text): Stable machine-readable failure classification.
- `error_message` (Text): Public-safe failure copy, capped at 500 characters.
- `created_at`, `completed_at` (TIMESTAMPTZ): Lifecycle tracking metrics.

The request fields, budgets, and creation time are immutable after insert.
Direct `anon`/`authenticated` insertion is revoked; when the canonical release
gate is enabled, `request-export-dwca` queues only personal exports through the
atomic service-only request RPC. Global rows can be created only by a reviewed
internal administrative workflow. While the initial-launch gate is off, the
BEFORE INSERT trigger rejects both paths. A partial unique index permits at most
one pending/processing job per user, while the rolling-window predicate excludes
failures. Both the request RPC and legacy-insert trigger retain a shared lock on
the private singleton until transaction end; reviewed state changes take the
conflicting row lock and therefore cannot interleave with intake.

`internal.export_job_claims` stores the private claim UUID, short lease,
heartbeat, and bounded attempt count. It has RLS, no API-role table grants, and
is accessible only through service-authorized, empty-search-path definer RPCs.
Every worker state mutation checks the current unexpired token. The webhook
therefore treats only the opaque job UUID as authoritative; canonical user,
scope, precision, key version, budgets, and durable phase are loaded
transactionally by `claim_export_job_step(...)`.

`internal.export_worker_protocol` is a private singleton with the finite
`legacy_payload_until` deadline. Pre-existing nonterminal jobs and jobs created
in the first two hours after the migration are the finite compatibility cohort;
newly queued cohort jobs may carry canonical row-derived user/scope/precision
hints for the previous bundle and may finish without the new archive columns.
Jobs created after that deadline receive `job_id` only and the transition
trigger requires a private claim before `processing`. The hardened bundle
ignores rollout hints in all cases. Failure transitions always replace
caller-supplied text with a stable owner-safe message, including failures
written by the previous bundle. Once a hardened claim exists, a rollout-era
worker cannot fail that attempt or replace its staged archive; its redundant
`processing` write is rejected too. The new worker does not recover an unclaimed
cohort row that is already `processing`; the watchdog owns that 30-minute
failure path. Result fields become immutable at a terminal status. The
pre-existing atomic ghost-profile merge marker is normalized to `owner_changed`
so an identity merge can still terminate colliding active jobs. The protocol
table has RLS and no API-role table grants.

**Export jobs watchdog cron** (lease-aware definition in
`20260724230849_harden_dwca_export_jobs.sql`): A `pg_cron` job
(`expire-stuck-export-jobs`) runs every 5 minutes and tombstones any job stuck
pending beyond 30 minutes or processing without a live claim. It writes a stable
failure code/message so the user can request a new job. The watchdog is a plain
SQL function (`public.expire_stuck_export_jobs()`) run by the existing cron
schedule; no additional Edge Function is required.

Migration `20260725052339_bound_dwca_export_work.sql` adds two private tables:

- `internal.export_job_work`: one row per job containing phase (`occurrence`,
  `multimedia`, `assembling`, `delivering`, or `completed`), separate UUID
  keyset cursors, cumulative row/CSV-byte counts, chunk sequence, next-attempt
  time, and bounded retries.
- `internal.export_job_chunks`: an ordered manifest keyed by
  `(job_id, phase, sequence)` with a claim-token-fenced R2 object key and byte
  count plus an unsigned, range-constrained CRC-32 for each CSV page.

Each claim still owns exactly one phase. Data phases read at most 100 scans and
commit at most a 512 KiB chunk, cursor, manifest row, and cumulative budgets
transactionally. The expected object key includes the active claim token,
preventing a lease-expired writer from overwriting a replacement's chunk. A
minute-level cron calls the worker with an empty body; that invocation
sequentially drains five-job oldest-due waves until a 40-second soft cutoff or
40-step ceiling. `next_step_at` plus the partial `export_job_work_due_idx` makes
each successful job rotate behind older due work. The updated watchdog fails
only work with no live claim and no phase progress for two hours.

Migration `20260726235158_amortize_dwca_archive_crc.sql` makes the chunk CRC
non-null and bounded to `0...4294967295`, adds it to the fenced atomic advance
RPC and manifest result, and updates the service-role routine allowlist. Ordered
chunk CRCs are mathematically composable, so final ZIP assembly derives each
entry CRC from manifest metadata without rescanning the complete CSV in
JavaScript. Rollout fences and restarts only nonterminal preparation/assembly
work whose legacy manifest lacks CRCs; delivering jobs are unaffected. Canonical
job rows are locked in UUID order before manifest DDL so deployment cannot
invert the job→work→chunk lock order used by worker routines. A worker already
inside a database routine may commit before the fence; the migration then
re-evaluates that committed phase. A worker in an affected phase still
performing R2 I/O blocks on the canonical row and loses its obsolete claim at
migration commit, so it cannot append to the replacement manifest.

Migration `20260726230837_scale_dwca_export_continuations.sql` adds
`idx_export_jobs_nonterminal_created` for outstanding-job diagnosis and the
service-only `get_dwca_export_queue_health()` definer RPC. It returns aggregate
backlog, due-job, active/expired-claim, and oldest-due-age fields. The routine
uses an empty search path, calls `internal.require_service_role()`, is
explicitly revoked from `PUBLIC`/`anon`/`authenticated`, and is the only catalog
boundary used by dispatcher and scheduled queue-health alerts.

The backlog count includes all nonterminal work, including rows in bounded
backoff or under a live lease. Due count and oldest-due age include only rows
whose `next_step_at` has arrived and which have no unexpired claim. A zero due
count therefore means there is no currently claimable work; it does not imply
that the nonterminal backlog is empty.

Ordered migrations `20260725175312_bound_dwca_export_source_bytes.sql` and
`20260725180321_validate_dwca_export_source_bounds.sql` install and validate
three source-shape constraints, then initially add private
`internal.dwca_export_occurrence_source` and
`internal.dwca_export_multimedia_source` projections plus
`public.get_dwca_export_scan_batch(...)`. The definer RPC is allowlisted only
for `service_role`, verifies the active job claim and exact phase cursor, and
applies both a 100-row ceiling and a 256 KiB cumulative serialized-source
ceiling before returning payloads to Edge. API roles have no direct read grant
on either source projection.

Migration `20260726025103_snapshot_dwca_export_sources.sql` initially replaced
those two live phase projections with compact membership fingerprints. Migration
`20260727233841_add_public_web_explore_boundary_and_immutable_dwca_rows.sql`
replaces that representation with source snapshot version 2:

- `internal.export_job_source_state`: one private row recording snapshot
  version/time, the exact eligible scan count (or the canonical row budget plus
  one when known too large), exact projected-source byte count, immutable source
  budget, terminal purge time, and the early-too-large flag. Version 2 source
  bytes are capped at four times `max_archive_bytes`, never above 64 MiB.
- `internal.export_job_source_rows`: the immutable `(job_id, scan_id)` set, one
  32-byte scope-aware eligibility hash, bounded occurrence/multimedia JSON DTOs,
  and the exact UTF-8 byte count of each DTO. Each projection is limited to 256
  KiB. Exact GPS fields exist only in an opted-in, unprotected personal
  occurrence DTO; global and non-precise personal rows omit those keys. The
  table has RLS and no API-role grants.
- `internal.dwca_export_snapshot_source`: a private projection used once to
  create the DTOs and later only to recompute live eligibility. Its taxonomy
  join uses `COALESCE(confirmed_species_id, species_id)`. New occurrence DTOs
  freeze `ai_confidence_qualified` from the private Gemini metric compatibility
  predicate, without exposing full execution provenance. Existing immutable job
  rows are not rewritten. The matching export worker suppresses unqualified
  confidence-derived verification status and preserves legacy omitted-flag rows.

An insertion trigger materializes membership, both immutable DTOs, source
statistics, and eligibility hashes in one MVCC statement before the webhook can
run. The repaired routine first counts only UUIDs through the row-budget
lookahead, then projects, measures, and inserts one row at a time through a
parameterized lateral cursor. It stops at the first per-row or cumulative byte
violation and removes partial rows. The aggregate ceiling therefore bounds JSON
DTO memory and temporary-sort amplification during an oversized rejection.

There is intentionally no `scan_id` foreign key: deleting a scan should revoke
delivery rather than silently remove it from a later phase. The page RPC
keyset-paginates the source-row primary key and returns the stored phase DTO
after checking post-cursor scope-aware eligibility. A shared full-member
predicate separately checks snapshot version, exact count, durable invalidation,
current eligibility, and every hash before assembly, staging, email, completion,
and download. Scan/taxonomy triggers durably invalidate affected nonterminal
jobs. The additional monotonic trigger path does not filter by the job status
visible to the privacy statement, closing a statement-snapshot race with
concurrent delivery; it revokes any grant already present and enqueues the
current archive. Deletion, tombstoning, owner/live/ecology changes, global
geoprivacy changes, taxonomy identity changes, or protected-species policy
changes become terminal `source_snapshot_changed`.

`internal.export_job_work.delivery_file_url` holds the nullable constrained
application capability while processing. It is inaccessible to API roles.
Completion copies it to `public.export_jobs.file_url` and changes status in one
final-fence transaction, so no session can observe an owner-readable processing
URL. Pre-upgrade nonterminal jobs are fenced and restarted with prior manifests
discarded. Failed transitions delete DTO rows and retain only nonsensitive
source-state metadata with `purged_at`; completed DTOs remain only until grant
cleanup. Exact-SHA verification is tracked in
[`14-dwca-and-public-web-release-hold-2026-07-27.md`](./14-dwca-and-public-web-release-hold-2026-07-27.md).

Migration `20260728035237_harden_dwca_downloads_and_scan_finalization.sql` adds
three no-API-grant, RLS-enabled private tables:

- `internal.export_download_grants`: one grant per job with a unique SHA-256
  token index, expiry, revocation reason/time, and verified cleanup time. The
  random token is distributed through the owner/email capability URL; the grant
  authorization index stores only its hash.
- `internal.export_download_rate_windows`: distributed five-minute counters by
  daily/purpose-separated client-address HMAC.
- `internal.export_archive_cleanup_jobs`: unique archive-object deletion outbox
  with oldest-due scheduling, UUID claim token, bounded lease, attempt/backoff
  metadata, and completion time. Partial indexes support due claims and expired
  lease repair. Completion is fenced to the job's exact current
  `archive_object_key`; cleanup of an older attempt cannot revoke a replacement
  grant or purge source rows. Source DTOs are purged only for exact-current
  terminal cleanup.

`authorize_dwca_archive_download(...)` is service-only. It rate-limits first,
loads a capability by hash, and reruns the complete source-membership privacy
predicate on every click. Success returns only the canonical object key to the
Edge route, which creates a no-store read signature valid for at most 30
seconds. Any expired/revoked/privacy-invalid grant is terminally revoked and
enqueued for cleanup. Scan/species privacy triggers monotonically invalidate
unpurged snapshots and revoke any already-visible grant, while click
authorization repeats the full predicate as a fail-closed backstop.
Claim/complete/release/health cleanup RPCs are likewise service-only and use
empty search paths. The cleanup worker purges retained completed DTOs only after
exact-current R2 deletion (or idempotent `404`) succeeds.

All runtime transitions that combine the canonical export job with source state,
a grant, or cleanup outbox row call `internal.lock_dwca_export_generation(...)`.
The invariant is parent export-job row `FOR UPDATE` first, transaction advisory
generation lock second, and child rows afterward. Privacy triggers visit
affected jobs in UUID order. Delivery, privacy invalidation, job deletion, and
delayed cleanup therefore cannot invert locks or cross an archive/grant
generation.

### `failed_scan_ingestions`

Dead-letter table for background scan ingestion failures. Added in migration
`20260405000003`.

- `id` (UUID): Primary key.
- `scan_id` (TEXT): The `client_scan_id` that was being inserted when the
  failure occurred. TEXT (not UUID FK) because the scan row may not exist if the
  failure was a FK violation.
- `user_id` (UUID, NOT NULL): The user who submitted the scan. Enables per-user
  failure queries.
- `error_message` (TEXT, nullable): The error thrown by `insertScan()`.
- `failed_at` (TIMESTAMPTZ, DEFAULT NOW()): When the ingestion failed.
- `quota_reservation_id` (UUID, nullable): Exact quota reservation identity for
  structured post-result recovery evidence.
- `quota_request_id` (UUID, nullable): Exact normal/replay request identity for
  structured post-result recovery evidence.
- `failure_kind` (TEXT, nullable): For structured recovery evidence, exactly
  `post_result_scan_durability_failure`.
- `provider_result_validated` (BOOLEAN, nullable): `TRUE` only after provider
  finish-reason and response-schema validation.
- `identify_safety_evaluation_completed` (BOOLEAN, nullable): Whether required
  Identify media safety evaluation completed. Automatic recovery requires
  `TRUE`.

The five structured fields are either all absent (legacy/operational history) or
all present with the constrained failure kind and validated-provider flag.

**Context**: Older background ingestion originally wrote this row only after
`insertScan()` failed (FK violation, DB timeout, network partition) even though
the iOS client had already received a `200` with the AI result.
`/identify-multimodal` now treats insertion as part of its success boundary and
returns retryable `scan_persistence_failed` instead of delivering a new
local-only observation. Current scan-producing paths write `scan_ingestion_jobs`
plus sanitized `scan_ingestion_intents`; `/identify-multimodal` does this
natively and the compatibility endpoints (`/identify`, `/identify-describe`,
`/audio-spec`) use the shared compatibility ledger. `failed_scan_ingestions`
remains as legacy ops evidence and detailed insert-failure history, not the
primary recovery surface. Field Chat availability checks and Insight-originated
Explore or Ask the Community actions can still repair an already-affected
observation by recreating a validated minimal owned `public.scans` row from the
local record before media restore. A row in this table is never sufficient
authority by itself: media-abandonment recovery evaluates all deterministic
normal/replay quota keys, requires the dead letter to be no earlier than the
latest charged authority, rejects active reservations or invalid timestamp
lineage, and rejects both moderation-rejected and moderation-pipeline-failed
capture lifecycles. Pre-rollout unstructured rows are bounded by a private
database cutoff, the audited multimodal post-safety error lineage, and narrow
quota lineage; post-rollout rows must bind exact quota identity and completed
safety evaluation.

**Ops workflow**: Query by `user_id` and `failed_at` to identify affected users.
Prefer `scan_ingestion_jobs` plus `scan_ingestion_intents` for current rows and
let `replay-scan-ingestion` re-invoke `identify-multimodal` with the same
`client_scan_id` when the intent is resumable. Inline-media compatibility rows
are intentionally non-resumable because raw media bytes are redacted. The
`ignoreDuplicates: true` guard plus owner-scoped read-back in `insertScan` makes
replay safe without turning a no-op/cross-owner collision into success.
Compatibility recovery additionally evaluates the owner ingestion state,
duplicate-safe owner-row write, and complete recovery-ledger write in one
transaction serialized against ingestion claim creation. Row Level Security is
enabled; the table is never read by the client SDK—only the Edge Function
service role writes to it and ops queries it through restricted tooling.

**Indexes**: `idx_failed_scan_ingestions_user_id` on `(user_id, failed_at DESC)`
for per-user lookups; `idx_failed_scan_ingestions_failed_at` on
`(failed_at DESC)` for chronological monitoring sweeps; and
`failed_scan_ingestions_recovery_proof_idx` on
`(user_id, scan_id, failed_at DESC)` for both owner/scan compatibility lookups
and chronological proof evaluation. The hardened migration drops the redundant
two-column `failed_scan_ingestions_user_scan_idx` introduced by the immediately
preceding compatibility migration.

### `internal.scan_recovery_evidence_control`

Private singleton rollout boundary added by migration
`20260729200000_harden_media_abandoned_scan_recovery_proof.sql`.

- `singleton` (BOOLEAN, PRIMARY KEY, constrained `TRUE`): Enforces one control
  row.
- `legacy_unstructured_before` (TIMESTAMPTZ): Additional transaction-time
  cutoff. An unstructured dead letter at or after this value never authorizes
  automatic owner-row recovery, but an earlier timestamp is not sufficient
  authority by itself.
- `created_at` (TIMESTAMPTZ): Control-row creation time.

RLS is enabled and all table privileges are revoked from `PUBLIC`, `anon`,
`authenticated`, and `service_role`. Only the owner-executing private proof
routine reads it. `ON CONFLICT DO NOTHING` preserves the original cutoff and
prevents a later replay from expanding the paired legacy row snapshot.

### `internal.scan_recovery_legacy_dead_letters`

Private immutable row-identity snapshot added by migration
`20260729200000_harden_media_abandoned_scan_recovery_proof.sql`.

- `failed_scan_ingestion_id` (UUID, PRIMARY KEY, FK): Exact
  `failed_scan_ingestions.id` visible when the hardening migration first
  installed its control row. Deleting the dead letter cascades and removes its
  recovery authority.
- `captured_at` (TIMESTAMPTZ): The immutable rollout boundary returned by that
  same first control-row insert.

The migration already holds the failed-ingestion table lock when it captures
these IDs. An older producer insert blocked behind that lock is therefore not in
the snapshot after it resumes, even if its historical `failed_at DEFAULT now()`
uses a transaction-start timestamp earlier than the cutoff. Legacy proof
requires both snapshot membership and the timestamp bound. RLS is enabled and
all table privileges are revoked from `PUBLIC`, `anon`, `authenticated`, and
`service_role`; only owner-executing private proof code reads it.

### `scan_ingestion_jobs`

`identification_provenance` is the immutable server recovery copy of the same
scan configuration, populated in the scan-insert transaction. It is independent
of the expiring quota-attempt tables. Missing scan inserts restore it only by
exact owner/scan lookup, including the existing `recover_missing_owned_scan`
path; supplied client provenance is ignored. Old jobs remain null. Provenance
survives ordinary retries and owner merge without changing its contents. The
backup follows the job's existing access and Auth-owner cascade; retained
scientific scan tombstones keep their content-free value.

`primary_identification` is the nullable server-owned answer backup. The
existing `copy_scan_identification_provenance` trigger now copies both fields in
one update, avoiding an intermediate violation of their schema/snapshot pairing.
Missing-row recovery restores only the exact owner/scan backup, validates the
recovered biological flag and species association, and ignores client-supplied
primary JSON. A mismatch or missing required snapshot fails atomically. Existing
job retention, deletion and owner rules remain in effect. No current producer
writes this reserved contract.

`confirmed_species_review` is a nullable 8 KiB version-1 envelope containing the
revision, independent nullable identity and all four legacy review fields. Scan
creation and review mutations copy it atomically to the exact owner/job with
matching primary and provenance. Recovery restores that envelope in a BEFORE
INSERT trigger; absent backup clears client-supplied review fields. This
includes an explicit clear, so a stale device cannot resurrect confirmation. Job
writes must match the owned scan; account merge rebinds the backup, and deletion
requests, row deletion and owner removal clear its observation content. No new
index or retention job is introduced.

Durable server-side lifecycle ledger for accepted scan ingestion requests. Added
in migration `20260705120000_add_scan_ingestion_jobs.sql`.

- `scan_id` (TEXT): The client-generated scan id used for idempotent scan
  insertion and status polling. TEXT keeps failure rows representable even when
  a malformed legacy id never becomes a `public.scans.id`. Quota pruning keeps
  its UUID cast inside the same regex-guarded conditional expression, so one
  malformed historical row cannot abort hourly cleanup.
- `user_id` (UUID): The submitting auth user. This intentionally does not FK to
  `public.users`, because ghost-user upsert happens later in ingestion.
- `endpoint` (TEXT): Current writer, usually `identify-multimodal`.
- `status` (TEXT): `processing`, `finalizing`, `retrying`, `failed_retryable`,
  `failed_terminal`, or `complete`.
- `stage` (TEXT): Fine-grained state such as `ai_inference_started`,
  `video_promotion_started`, `scan_insert_started`, or `scan_inserted`.
- `attempt_count` (INT): Incremented by `public.claim_scan_ingestion_job(...)`
  each time the same user/scan id is accepted again, unless the job is already
  complete.
- `media_counts` (JSONB): Count metadata such as image/audio/video counts,
  required video count, video frame count, and description presence.
- `media_object_keys` (JSONB): Staged R2 object-key references only. Raw media
  bytes are never stored in this ledger.
- `upload_session_ids` (UUID[]): Upload-session ids created by
  `/generate-upload-urls` and recovered from `scan_media_assets` during
  ingestion.
- `manifest_checksum` (TEXT, added by
  `20260705130000_extend_scan_ingestion_jobs_media_manifest.sql`): SHA-256 of
  the normalized ingestion media manifest: expected media counts, staged object
  keys, and upload session ids. Used to distinguish true retries from accidental
  media-shape drift for the same `client_scan_id`.
- `locked_at`, `lock_expires_at`, `retry_after`, `last_error`, `completed_at`:
  Lease, retry, failure, and completion metadata for status polling and ops.
- `terminal_reason_code` (TEXT): Stable bounded machine outcome for terminal
  jobs. Current values include policy rejection, replay exhaustion, media
  reconciliation abandonment, and owner deletion. Compatibility recovery fails
  closed unless this is exactly `replay_exhausted`, or exact
  `media_reconciliation_abandoned` is paired with matching composite
  dead-letter/quota/media-lifecycle proof. `user_deleted` is permanently
  nonrecoverable.
- `response_envelope` (JSONB, added by
  `20260728220000_persist_idempotent_scan_responses.sql`): At most 256 KiB of
  validated canonical Identify success data for this exact `scan_id`. It stores
  no raw media bytes and lets an ambiguous/concurrent retry return success
  without a second AI provider call. Completed rows created before this value
  was populated are reconstructed from the exact owner scan and species rows
  through the executable Identify wire contract.

`identify-multimodal` claims the row after request/media validation and updates
it through AI inference, moderation, media promotion, scan insert, and failure
paths. `/check-scan-status` keeps returning `status: "found" | "not_found"` for
client compatibility, and includes optional `job_status`, `job_stage`,
`job_attempt_count`, `retry_after`, and failed-job `last_error` fields when a
scan row is not yet complete. It also exposes additive owner-scoped
`complimentary_state` (`held`, `consumed`, `released`, or null) through one bulk
service RPC. RLS allows owners to read their own job rows; service-role writers
own mutation, and the claim RPC is executable only by `service_role`.

Migration `20260715153946_reduce_identification_latency_round_trips.sql` adds
`public.begin_scan_ingestion(...)`. It performs upload-session lookup, job
claim, sanitized intent upsert, and the `ai_inference_started` stage transition
in one transaction. All four current scan-producing routes call it before
provider dispatch. Migration
`20260728035237_harden_dwca_downloads_and_scan_finalization.sql` makes it take a
transaction-scoped advisory lock derived from the scan UUID; atomic owner-row
recovery and the compatibility `claim_scan_ingestion_job(...)` routine take the
same lock. The compatibility claim is retained for rolling-deployment callers;
current compatibility routes do not split the job and intent writes. Scan UUID
text is normalized before storage and leases are bounded to one hour. After
resolving upload sessions, it canonicalizes the manifest and sanitized-payload
checksums against the exact stored JSON and returns those checksums with the
recovered upload-session ids, stage, and `already_complete`. The TypeScript
boundary validates every returned UUID, SHA-256 value, stage, and completion
flag. A malformed/error response fails closed before provider work and the route
refunds unused quota. The function validates and casts the text scan id to UUID
before querying UUID-backed media rows. Execute is revoked from `PUBLIC`,
`anon`, and `authenticated`; only `service_role` may call it.

Migration `20260728220000_persist_idempotent_scan_responses.sql` adds
`complete_scan_ingestion_finalization_with_response(...)`. The service-only
wrapper calls the existing scan/media finalizer and immutably stores the
validated envelope in the same transaction only after the owner row and complete
ledger boundary exist. The old finalizer remains available for rolling Edge
deployment compatibility. Owner deletion intake clears the response immediately
through a trigger on `internal.scan_deletion_tombstones`; owner change or final
row deletion clears it defensively through a separate `public.scans` trigger.

Migration `20260728230000_recover_inline_scan_ingestion_completions.sql` adds
service-only `recover_inline_scan_ingestion_completion(scan_id, user_id)`. It
repairs only an already-owned post-insert generation stranded by a historical
inline filename hint. Under the canonical scan-generation lock, it proves the
exact owner/job/intent/redaction/asset/upload-session/canonical-URL topology.
Redacted inline counts distinguish an unused hint from a genuine queued source:
an inline hint must have no capture row, while every real staged
image/audio/video key must have exactly one compatible owner row and
filename-matched canonical URL. Only rows already marked
`superseded_staging_registration` may be ignored. The routine recomputes both
checksummed ledgers and invokes the unchanged canonical finalizer atomically; it
does not dispatch a provider, alter committed quota, or weaken media
completeness.

Migration `20260728233000_recover_identity_merge_interrupted_scans.sql` installs
a pre-reparent scan fence in the current catalog definition of
`internal.perform_ghost_profile_merge(...)`. Private
`prepare_scan_ingestions_for_identity_merge(source, target)` visits unfinished
source generations deterministically, retires ambiguous source staging, refunds
only an unused reservation, preserves committed provider usage as failed, and
records `identity_merge_interrupted` before policy-driven ownership transfer can
delete the source profile. The migration aborts if it cannot install that call
at the exact expected catalog marker.

The same migration adds service-only
`recover_stranded_scan_ingestion_attempt(scan_id, user_id)`. It can make a
scanless retry coherent only when the exact target owner, completed merge
handoff, endpoint/quota operation, reservation, job, lease, tombstone, existing
scan, and staged-media topology agree. Its bounded outcomes are used internally
to distinguish already durable state, fresh media restaging, quota retry, and
not-applicable/deleted state; it never returns source identity through the
status API or reopens committed provider usage.

Migration `20260729012153_fix_video_scan_canonical_finalization.sql` adds
private `internal.scan_canonical_media_projection_complete(scan_id UUID)`. It is
a stable `SECURITY INVOKER` SQL validator with an empty search path and no
API-role execute grant. It projects the exact canonical media set refreshed for
the scan:

- valid image/playback references in nonempty structured `captured_media`, or
  the legacy standalone image prefix plus every video URL when no structured
  visual is usable;
- legacy standalone image count is
  `max(clean image URLs - clean video URLs × 5, 0)` for video rows and every
  clean image URL for image-only rows; and
- standalone audio references from both structured media and the compatibility
  audio array.

The function requires projected image/video counts to equal the exact job's
endpoint-normalized standalone-image count and validated `video_count`. Native
`identify-multimodal` counts already exclude video frames; the three
compatibility endpoints include them in `image_count`, so the validator
subtracts their separately validated `video_inference_frame_count`. Unknown
endpoint and malformed or impossible counts fail closed. It then returns true
only when every projected tuple has a `scan_media_assets` row matching scan id,
scan owner, kind, URL, and `status = ready`; a missing scan/job returns false.
The service-only finalizer calls it after `refresh_scan_media_assets`. Its
previous all-image-array check was incorrect for inference-only video frames.

The migration also adds private
`internal.scan_media_reference_is_video_inference_frame(scan_id UUID, user_id
UUID, url TEXT)`.
It permits a promoted image capture to omit a standalone ready image only when
the exact owner/job row declares a positive numeric video-frame count, its
endpoint-normalized image count equals the projected standalone-image count, the
complete classified-frame set has exactly the declared count, the URL occurs in
the scan's compatibility image array, and the URL is outside the structured
canonical image set for a proven video or inside the exact legacy frame suffix.
Both validators are stable security invokers with empty search paths and no
API-role execute grants.

The forward migration rewrites exactly two catalog fragments and leaves the
finalizer's manifest proof, captured-promotion requirement for every non-frame
item, completion fence, and complete-last invariants intact.

Migration `20260728035237_harden_dwca_downloads_and_scan_finalization.sql` also
adds `recover_missing_owned_scan(...)`, which validates the bounded non-media
DTO and writes the owner scan plus a `client_recovery_complete` ledger in one
locked transaction. Existing active, retryable, policy, unknown, and legacy
terminal states return `deferred`; explicit `replay_exhausted` is recoverable.
Forward migration `20260729173000_recover_media_abandoned_owned_scans.sql` also
admits exact `media_reconciliation_abandoned` as a candidate when an
owner/scan-matching `failed_scan_ingestions` row proves the service reached
post-result finalization. Follow-up migration
`20260729200000_harden_media_abandoned_scan_recovery_proof.sql` additionally
requires a dead letter no earlier than the latest charged exact normal/replay
attempt, no reserved attempt or invalid timestamp lineage, and no
moderation-rejected or moderation-pipeline-failed capture row. Modern evidence
must bind exact quota identity, validated provider output, and completed safety
evaluation. Legacy unstructured evidence must belong to the immutable exact-ID
snapshot taken by the migration, predate the private rollout cutoff, and either
follow a failed latest authority or match the vulnerable producer’s first
committed normal attempt with no charged replay. It must also match the audited
multimodal post-safety error lineage, excluding the known pre-safety
user-prerequisite and moderation failure messages. The exact-ID snapshot
prevents a lock-blocked post-migration insert from gaining legacy authority
through its backdated transaction timestamp. The chronological indexes keep this
proof bounded as dead-letter history grows. Unproven abandonment remains
deferred. A recovery-first winner makes the next ingestion claim return
`already_complete` before a provider call.

`internal.scan_deletion_tombstones` closes the opposite lifecycle boundary.
`request_scan_deletion(...)` writes this private, content-free owner/UUID fence
before R2 erasure and terminal-marks noncomplete ingestion. Scan mutation,
claim, finalization, replay, and recovery reject a tombstoned UUID;
`complete_scan_deletion(...)` removes the owner row only after storage cleanup
and records completion without deleting the tombstone. Pending rows carry
bounded lease/retry state (`attempt_count`, `next_attempt_at`, `claim_token`,
`lease_expires_at`, and `last_error_code`) for the independent
`reconcile-scan-deletions` worker. `claim_scan_deletion_jobs(...)` uses
oldest-due `FOR UPDATE SKIP LOCKED` leases; `release_scan_deletion_job(...)`
compare-before-releases a failed generation; and `get_scan_deletion_health()`
returns only aggregate SLA/backlog state. Successful completion immediately
nulls the owner UUID, retaining no observation content or user linkage. Account
detachment applies the same unlink-and-complete transition to any interrupted
individual deletion. Thus a completed ledger cannot be used by a stale device to
recreate a deliberately deleted scan.

`internal.capture_source_admissions` is a private, no-FK owner/scan admission
witness for complete staged capture observations. It retains canonical request,
asset/session proofs and checksums independently of mutable ingestion rows.
Exact retry reuses that document; source omission, alteration and legacy
in-place upgrade fail closed. Separate `capture_source_admission_stops` rows
make terminal completion/failure and non-resumable contraction irreversible
without reversing child/retirement locks. Scan/account retirement and settled
merge erase the recovery payload while preserving the minimal no-reuse marker.
Neither table grants direct API/service-role access. The existing service-only
begin RPC owns creation; insert/update triggers guard the public job/intent
projections. See the
[admission and erasure contract](16-scan-ingestion-reliability-and-recovery.md#november-20--durable-capture-source-admission).

`internal.capture_object_authorities` separately retains exact newly signed
staging keys, backend digest, owner/scan/asset/session binding, maximum issued
PUT expiry, permanent retirement and retry/absence observations. It has RLS and
no direct application or service-role table grants. Service-only registration,
claim, observation and aggregate health RPCs own access. It intentionally has no
cascade foreign keys or completed/GC transition: a negative HEAD and an expired
lease do not prove that an earlier PUT cannot finish later. The retained private
identifiers serve only unresolved exact-object erasure and permanent no-rebind
fencing; no credentials, signed URLs or source content are stored.

Capability registration takes a per-owner capture-account advisory lock before
its owner row and sorted existing scan locks. Account-deletion intake takes the
same advisory lock before its job upsert. This linearizes issuance versus
retirement without reversing the existing account-cleanup job/owner lock order.
Scan tombstone insertion, account-job insertion and owner deletion retire keys;
retirement remains discoverable after the underlying rows disappear. This
registry's account-merge exception is restricted to the existing private
schema-aware reparent boundary. An ungranted transaction marker binds the exact
old and new owners; only `user_id` and its update timestamp may change. The
wrapper retires the moved old-owner capability before returning and removes the
marker. Reclassifying the source, detaching a registered key, or rebinding its
scan/asset/session is rejected. Merge preserves metadata, not an old owner's
permission to upload or reuse a key. The registry covers new staging issuance
only; promotion/publication objects, legacy unknown capabilities and draft
abandonment remain unqualified.

The prepared `internal.capture_promotion_operations` authority reserves a
separate, immutable destination for each exact backend/source binding. The
closed binding includes operation, owner, scan, asset, upload session,
source/destination, MIME, length and SHA-256. Service-only registration rechecks
the staged capture asset and unretired source capability under account -> user
-> scan -> asset -> source locks. Every subsequent action repeats those checks.
Destination-write authorization is consumed once in the database; lease expiry,
an identical registration retry, or a lost response never resets it. The
registry has RLS, no direct API/service grants, no cascade foreign keys and no
completed/GC state.

Existing source-retirement updates propagate to matching promotion destinations
in the same transaction, including account intake, scan tombstones and merge.
Exact target abandonment also remains possible after asset/owner deletion and
does not retire the independent staging source. Direct asset deletion or a
status change alone does not retire the source or destination: future
draft-clear and failure owners must explicitly abandon the target.
Missing/non-staged assets already prevent further I/O authorization. Destination
claims and observations are separate from staging cleanup; point-in-time absence
schedules another check and retains the obligation for a late write. These are
prepared database RPCs, not an installed signer, physical destination reaper,
finalizer or publication path. See the
[promotion integration contract](16-scan-ingestion-reliability-and-recovery.md#prepared-capture-promotion-byte-transfer).

The prepared `internal.capture_promotion_cohorts` registry adds independent
immutable logical-request identity and complete ordered storage membership to
those operations. Its service-only registration atomically seals the exact
job/intent/checksums and asset roles/orders before any write. No cascading
identity foreign key can erase that seal. Fresh authorization checks all members
under the common owner/scan fence and all source locks; peer drift, job/intent
loss and replacement fail closed without resetting consumed writes. It does not
yet validate typed logical slots or bind destinations through finalization. See
[the cohort contract](16-scan-ingestion-reliability-and-recovery.md#november-20--prepared-immutable-promotion-cohorts)
for the projection-writer inventory and recovery boundary.

The retained verification successor adds monotonic destination observation time
and origin to promotion operations. Its separate service-only recovery and
receipt RPCs use the saved exact operation/cohort after mutable source or job
loss, while retirement still denies new observations. A narrow registration
wrapper resolves server job identity without direct ledger SELECT grants. See
[retained destination verification](16-scan-ingestion-reliability-and-recovery.md#november-20--retained-destination-verification)
for the exact authority and receipt limits; no finalizer or original release is
installed by these RPCs.

`complete_scan_ingestion_finalization(...)` is the canonical completion
boundary. It locks the ledger and scan, verifies that the submitted dispositions
belong to the claimed object-key manifest, permits deletion only for claimed
audio, transitions staged capture rows idempotently, rebuilds canonical media,
and proves every promoted capture URL has a matching ready image/video/audio
row. It then writes `media_finalization_complete` last. `identify-multimodal`,
server replay, media reconciliation, and all three compatibility scan-producing
routes cannot directly mark a nonterminal ledger complete. Storage deletion
dispositions are submitted only after R2 confirms 2xx or idempotent 404; every
other response preserves noncomplete state. Compatibility finalization failures
are explicitly moved to `failed_retryable / media_finalization_failed` and
propagated through the required task. A fresh provider-owning multimodal
invocation returns retryable 503 when this boundary fails. Its later same-UUID
retry may return a marked reconstructed response from the exact owner scan while
the ledger remains noncomplete; canonical reconciliation still finishes through
this finalizer without another provider call. A compatibility orchestrator may
also return its validated result immediately after a finalizer failure, but only
when the exact owner scan row has already committed.

Catalog trigger `enforce_scan_ingestion_completion_fence` makes completion-last
a database invariant rather than an Edge convention. The recovery and
finalization routines set a transaction-local value containing the exact owner
UUID and normalized scan UUID immediately before their `complete` write. Direct
service-key completion, reopening a completed row, or changing its scan identity
raises SQLSTATE `55000`. A completed owner may change only inside the atomic
ghost-profile merge transaction when its existing exact source, target, and
enabled reparent markers all match `OLD.user_id` and `NEW.user_id`; this
preserves catalog-driven foreign-key reparenting without creating a general
authorization bypass.

The media reconciliation worker also feeds back into this ledger. If a stale
capture-upload row still belongs to an active or future-retry job, the worker
leaves the media pending. If a surviving staged playback video repairs an
existing scan and satisfies the job's required video count, the job is marked
`complete` only through the same locked finalization verifier. If media is
abandoned after the TTL without a scan row, the job is marked `failed_terminal`
with a reconciliation stage for operator review.

### `scan_ingestion_intents`

Service-role-only sanitized request snapshots for accepted scan ingestion
attempts. Added in migration `20260705140000_add_scan_ingestion_intents.sql`.

- `scan_id` / `user_id` (TEXT / UUID): Same ownership key as
  `scan_ingestion_jobs`.
- `request_payload` (JSONB): Sanitized replay intent containing telemetry,
  observation context, media descriptors, staged object keys, media counts,
  upload-session ids, and manifest checksum. Current schema version 3 stores
  observation contexts as `{ "freeText": "..." }` only; capture-composition
  `addedAt` / `added_at` values are retired and are never copied into a new
  intent. Schema-v2 intents remain replay-readable during rolling compatibility,
  and multimodal normalization discards any legacy timestamp before scan or
  Captured Media persistence. Raw base64 media bytes and local device paths are
  never stored here.
- `media_counts`, `media_object_keys`, `upload_session_ids`,
  `manifest_checksum`: Duplicated from the job claim so replay workers and ops
  can recover the exact media shape without joining through logs.
- `payload_checksum` (TEXT): SHA-256 checksum of the exact sanitized replay
  payload after server-side upload-session resolution, used to detect
  request-intent drift separately from the media manifest.
- `resumable` (BOOLEAN): `true` when the intent contains enough staged/cloud
  references for server-side replay. Inline foreground base64 media is redacted,
  so those rows remain client-retry-only until the client stages media first.
- `inline_media_redacted` / `redacted_media_counts` (BOOLEAN / JSONB): Records
  that inline media existed and how many inline image/audio payloads were
  omitted.
- `last_replayed_at`, `replay_attempt_count`, `last_replay_error`: Control
  fields maintained by `replay-scan-ingestion` when it claims and dispatches a
  resumable staged media/audio/video or text-only retry. Server replay is capped
  at 10 automatic claims per sanitized intent before the paired ingestion job is
  marked `failed_terminal`.

The table has RLS enabled with no client read policy; only service-role Edge
code and operators should read the sanitized intent. The
`public.record_scan_ingestion_intent(...)` RPC is executable only by
`service_role` and upserts by `(user_id, scan_id)`.

`20260705150000_schedule_scan_ingestion_replay.sql` adds
`public.claim_replayable_scan_ingestion_jobs(...)`, also service-role-only. The
RPC atomically claims due retryable or lease-expired jobs whose paired intent is
resumable and not inline-redacted, moves the job to
`stage = 'server_replay_claimed'`, increments the intent replay counter, and
returns the sanitized request payload to the scheduled replay dispatcher. The
follow-up migration `20260707143157_cap_scan_ingestion_replay_attempts.sql`
keeps the same RPC signature but excludes over-budget intents from new claims
and marks them terminal at `server_replay_limit_reached`.

### Identification dictionary hydration RPC

Migration `20260715153946_reduce_identification_latency_round_trips.sql` also
adds `public.hydrate_identification_dictionary(...)`. One service-role call
returns a JSON object containing:

- `primary`: the cached primary `species_dictionary` row, or `null`.
- `candidate_common_names`: a scientific-name-to-English-common-name object for
  cached candidate rows.

Blank primary names and empty candidate arrays are valid. Like the ingestion
setup RPC, execute is revoked from `PUBLIC`, `anon`, and `authenticated` and
granted only to `service_role`. Cache-miss external enrichment is not performed
inside this SQL function.

### `scan_deferred_context_updates`

Owner-scoped staging for WeatherKit/geocoding data that arrives after inference
has started but before `public.scans` is inserted. Added in migration
`20260715153946_reduce_identification_latency_round_trips.sql`.

- `user_id` (UUID) and `scan_id` (UUID): Composite primary key. `user_id`
  intentionally has no foreign key to `public.users`, because a first anonymous
  scan can be claimed before background ghost-user creation completes.
- `context` (JSONB): JSON object populated by the Edge endpoint with normalized
  deferred fields accepted by `/update-scan-context`: `gps_elevation`,
  `weather_temperature_f`, `weather_condition`, and `semantic_location`.
- `created_at` / `updated_at` (TIMESTAMPTZ): Initial and most recent staged
  update. `idx_scan_deferred_context_updates_created` supports bounded stale row
  inspection or cleanup.

RLS is enabled with no client policy, and direct table privileges are revoked
from `PUBLIC`, `anon`, and `authenticated`. `service_role` receives only the
table access required by the Edge RPC.

`public.apply_or_stage_scan_context(p_scan_id, p_user_id, p_context)` updates
the matching owner scan when it already exists. Otherwise it requires a matching
owner `scan_ingestion_jobs` row and upserts the staged context. The
service-role-only function returns `true` for an immediate scan update and
`false` for a staged update. A `BEFORE INSERT` trigger on `public.scans` merges
any staged context into the new owner row and deletes the staging record in the
same transaction. Late context never initiates AI inference or changes ingestion
job ownership.

### `user_blocks`

Registers blocked users so they are excluded from Discovery and Explore
surfaces.

- `blocker_id` (UUID - Foreign Key): The user executing the block.
- `blocked_id` (UUID - Foreign Key): The UUID of the blocked user.

Blocking also removes Explore follow relationships in both directions. Migration
`20260511161000_add_explore_following.sql` adds an `AFTER INSERT` trigger on
`user_blocks` so stale `user_follows` rows and follow notifications are removed
even when the block is inserted outside the `/block-user` Edge Function.

### `user_follows`

Asymmetric Follow relationships for public Explore author profiles. Added in
migration `20260511161000_add_explore_following.sql`.

- `follower_user_id` (UUID FK -> `users.id`, CASCADE DELETE): The viewer who
  followed an author.
- `followee_user_id` (UUID FK -> `users.id`, CASCADE DELETE): The followed
  Explore author.
- `created_at` (TIMESTAMPTZ): Relationship creation time.
- Composite primary key: `(follower_user_id, followee_user_id)` for idempotent
  follow writes.
- Check constraint: `follower_user_id <> followee_user_id` rejects self-follows.

Indexes:

- `idx_user_follows_follower_created_at` on
  `(follower_user_id, created_at DESC, followee_user_id)` supports the Following
  feed and viewer follow-state checks.
- `idx_user_follows_followee_created_at` on
  `(followee_user_id, created_at DESC, follower_user_id)` supports
  follower-count lookups.

RLS:

- Users can insert their own follows.
- Users can delete their own follows.
- Users can select only their own following relationships.

Follower/following counts are exposed only as aggregate fields on visible
Explore author profiles. No v1 endpoint exposes browsable follower or following
identities.

### `explore_posts`

Manual-share public feed wrapper around `scans`. Added in migration
`20260425000000_add_explore_posts.sql`.

- `id` (UUID): Primary key.
- `user_id` (UUID FK → `users.id`, CASCADE DELETE): The post author.
- `scan_id` (UUID FK → `scans.id`, CASCADE DELETE, UNIQUE): The backing scan. V1
  enforces one active Explore post per scan.
- `shared_at` (TIMESTAMPTZ): Reverse-chronological feed ordering key.
- `unshared_at` (TIMESTAMPTZ, nullable): Soft-removes the post from the public
  feed without deleting the scan.
- `moderated_at` (TIMESTAMPTZ, nullable): Reversible internal-admin hide marker.
  Every public feed, map, profile, detail, notification, and web projection
  requires this value to be `NULL`.
- `moderated_by_user_id` (UUID FK → `auth.users.id`, nullable): Admin Auth user
  who most recently hid the post. Restore clears this together with
  `moderated_at`.
- `species_common_name` (TEXT, nullable): Author-selected public common-name
  snapshot for the post. Added by
  `20260614120000_snapshot_explore_species_common_name.sql`. Share/edit Edge
  Functions trim, collapse whitespace, and cap this value at 200 characters.
  Read RPCs prefer it over `species_dictionary.common_names`; omitted or null
  values preserve the legacy dictionary/common-name fallback.
- `location_sharing` (TEXT): Post-level geoprivacy override with `open`,
  `obscured`, or `private`. The global/user scan geoprivacy seeds the composer,
  but editing a shared post changes only this post-owned value.
- `public_latitude` / `public_longitude` / `public_coordinate_visibility`
  (nullable): Post-owned spatial projection populated only when
  `location_sharing = 'open'`. Explore Map and non-owned Nearby matching read
  these fields rather than scan GPS. Protected-species and uncertainty rules can
  store rounded coordinates with `public_coordinate_visibility = 'obscured'`.
- `public_location_label` (TEXT, nullable): Scrubbed post-owned location label.
  `private` posts clear it; `obscured` posts may keep the label but stay off the
  map.
- `like_count` / `comment_count` (INT): Denormalized counters maintained by
  triggers.
- `media_health_status` (TEXT): System-owned aggregate: `healthy`, `degraded`,
  or `quarantined`. It never overwrites `unshared_at` or `moderated_at`.
- `missing_media_count` / `total_media_count` (INT): Trigger-maintained media
  health counts.
- `media_health_updated_at` / `media_quarantined_at` / `media_last_recovered_at`
  (TIMESTAMPTZ, nullable where applicable): Incident and automatic-recovery
  audit timestamps.

The unique `scan_id` foreign key makes the PostgREST `scans` → `explore_posts`
embed to-one: authenticated owner history reads receive one object or explicit
`null`, never an array. Owner RLS and the explicit authenticated `SELECT` grant
permit that nested projection only for the caller's scans. The iOS history
contract requires the relation key so projection drift cannot be mistaken for
proof that a locally cached post was unshared.

**Post media rule**: Explore no longer reads media directly from
`scans.image_storage_urls` at response time. Sharing snapshots safe public image
and video URLs into `explore_post_media`, while `hero_image_url` remains the
backward-compatible cover thumbnail on `explore_posts`. If the scan is
tombstoned, unshared, auto-purged, or moderated unsafe, existing lifecycle rules
remove or hide it. Unexpected object loss does not delete or unpublish it:
confirmed-missing items are omitted and an all-missing post is reversibly
quarantined while engagement remains. Scan geoprivacy no longer hides the post
itself; post-level `location_sharing` controls public location output.
Share-state reads also require at least one usable `explore_post_media` row
before returning a post as feed-visible. Migration
`20260729024157_atomic_explore_scan_publication.sql` goes further for initial
publication: service-role-only invoker RPC
`publish_scan_to_explore_atomically(...)` revalidates and locks the exact owner
scan, then commits the post metadata, complete media snapshot, hashtags, and
resolved-community publication state together. An existing community request is
locked before its scan, matching the helper’s request-to-scan order and
preventing a publication/consensus deadlock cycle. An omitted post privacy
choice is resolved from the scan after that lock, so a concurrent geoprivacy
change cannot leave a stale default. Any late failure restores the previous post
and media snapshot rather than relying on read-time hiding of a partial write.

Ask the Community creation uses the companion forward migration
`20260729033000_atomic_community_identification_requests.sql`. Its service-only
invoker RPC calls the validated publication boundary and creates or reopens the
`needs_id` request in the same PostgreSQL transaction, so failed taxonomy,
projection, or request state cannot leave a normal post visible. A
`BEFORE UPDATE OF shared_at` trigger rechecks committed `needs_id` state at the
actual post write and closes the absent-request concurrency race.

Because these two RPCs are `SECURITY INVOKER`, their execution allowlist alone
is not enough under the hardened public-schema defaults. Migration
`20260729044500_grant_atomic_explore_service_privileges.sql` grants
`service_role` only the operation classes actually used on `scans`,
`taxon_nodes`, `species_dictionary`, `explore_posts`,
`explore_community_requests`, `explore_post_media`, `explore_post_hashtags`,
`explore_identifications`, and `community_consensus_jobs`. It grants no
browser-role writes and no `ALL`, `TRUNCATE`, `REFERENCES`, `TRIGGER`, or
`MAINTAIN` capability.

### `scan_media_assets`

Normalized scan media lifecycle assets. Added in migration
`20260705100000_add_scan_media_assets.sql`. Migration
`20260706100000_allow_staged_scan_media_without_scan_id.sql` repairs early
deployed tables by dropping any lingering `NOT NULL` requirement from `scan_id`.
Migration `20260707020956_allow_staged_scan_media_without_url.sql` does the same
for `url`, because staged upload rows exist before a public media URL is
available. Migration
`20260706193954_fix_scan_media_refresh_image_url_ambiguity.sql` replaces the
refresh helper after an early deployment exposed an ambiguous PL/pgSQL
`image_url` reference in the legacy-array fallback path. Migration
`20260707041259_fix_video_has_audio_metadata.sql` corrected the legacy video
`has_audio` derivation so generated media rows and Explore snapshots did not
infer audio from video kind alone. Historical compatibility manifests may still
carry a nested video-audio reference as read evidence. Captured Media Wire V1
does not: canonical rewrites drop that field, so current writers/rebuilders must
carry a verified value through normalized or other durable playback metadata and
otherwise use `false`. Migration
`20260710120000_add_explore_audio_moderation.sql` adds durable standalone-audio
URLs and permits approved audio snapshots in Explore post media. Migration
`20260711055524_add_explore_audio_moderation_attestations.sql` adds the
service-only `explore_audio_moderation_attestations` cache. Its composite key is
`(checksum_sha256, policy_version, model)`, so unchanged bytes can reuse a
decision while policy/model upgrades automatically require re-moderation. It
stores no transcript, URL, filename, user identity, or media bytes; RLS is
enabled and client roles have no table grants. Migration
`20260711143348_repair_scan_media_assets_audio_constraints.sql` repairs early
production tables whose existing `kind`, `role`, kind/role, ready URL, and
ready-order index definitions predated standalone audio. This explicit
replacement is required because the original `CREATE TABLE IF NOT EXISTS`
migration cannot alter constraints on an already-existing table. Migration
`20260720230648_repair_scan_media_asset_uniqueness.sql` removes an early global
`UNIQUE (scan_id, order_index)` constraint that prevented promoted
capture-upload lifecycle rows from coexisting with generated ready rows. It
restores the intended partial unique indexes: generated rows are unique by
`(scan_id, source, role, order_index)` within `scan_refresh`/`backfill`, and
staged upload rows are unique by `(upload_session_id, order_index)` when the
session exists.

Migration `20260728231000_make_staged_scan_media_registration_idempotent.sql`
repairs signing-response retry duplicates without deleting their audit evidence.
For each owner/client-scan/storage-key lifecycle identity it keeps one canonical
row and marks extras failed with
`failure_reason = superseded_staging_registration` plus bounded prior-state
metadata. Partial unique index `idx_scan_media_assets_active_staging_key_unique`
then permits at most one active staged `capture_upload` row for that identity.

Identical-key uniqueness alone cannot constrain two concurrent signing requests
that add different keys to the same scan. BEFORE INSERT/UPDATE trigger
`enforce_staged_scan_media_budget` therefore takes an owner-scoped transaction
advisory lock. Forward migration
`20260921160739_align_video_staging_media_budget.sql` raises the cap to eight
active staged sources and rejects a ninth with SQLSTATE `54000`, preserving the
original serialization and privilege rules. Requested signing subsets remain
composable with existing unrequested rows, but their combined active staged
capture-key set cannot exceed eight. Historical promoted rows remain audit
evidence and do not consume this trigger budget.

- `scan_id` (UUID FK -> `scans.id`, CASCADE DELETE, nullable): The owning scan
  once the scan row exists. Pre-scan upload-session rows keep this null until
  finalization.
- `client_scan_id` (UUID, nullable): Client-generated scan UUID used to
  correlate staged uploads before the `scans` row is inserted.
- `upload_session_id` (UUID, nullable): Server-generated upload session UUID
  shared by media assets signed for one scan in a `/generate-upload-urls`
  request.
- `user_id` (UUID FK -> `users.id`, CASCADE DELETE): Denormalized owner for RLS
  and efficient owner-scoped media reads.
- `kind` (TEXT): `image`, `video`, or `audio`. Standalone audio can be durable
  user media; extracted `video_audio` remains inference-only.
- `role` (TEXT): Lifecycle role. Current user-visible rows use `display` for
  still images, `playback` for playable video clips, and `audio` for standalone
  clips; reserved roles include `thumbnail` and `inference_frame`.
- `status` (TEXT): Lifecycle state: `staged`, `promoted`, `processing`, `ready`,
  `failed`, or `deleted`. Explore/composer/status readers only surface `ready`
  rows whose role is `display`, `playback`, or `audio`.
- `source` (TEXT): Writer that created the row, such as `scan_refresh`,
  `capture_upload`, `repair`, `backfill`, or `manual`.
- `url` (TEXT, nullable): Current public CDN URL. Required for ready
  display/playback rows; staged and failed rows may only have `storage_key` or
  diagnostics.
- `storage_key` (TEXT, nullable): Durable storage object key when known.
  Legacy/backfilled rows may only have a public URL.
- `thumbnail_url` (TEXT, nullable): Public image thumbnail for compact previews,
  video poster frames, and reusable standalone-audio spectrogram artwork.
- `order_index` (INT): Stable media order within the scan's captured-media
  timeline for ready display/playback rows.
- `duration_seconds` (DOUBLE PRECISION, nullable): Reserved for video playback
  metadata.
- `has_audio` (BOOLEAN): Whether the playback video has a persisted audio
  companion. Current values must come from normalized or other durable playback
  metadata, not merely from `kind = 'video'`. A nested video-audio reference is
  read-only historical evidence; strict Captured Media Wire V1 writes and
  canonical rewrites do not retain that field.
- `content_type`, `byte_size`, `checksum_sha256`, `width`, `height` (nullable):
  Optional durability, integrity, and presentation metadata.
- `failure_reason`, `ready_at`, `deleted_at` (nullable): Lifecycle diagnostics
  for failed, ready, and deleted assets.
- `metadata` (JSONB): Reserved structured metadata for codecs, processing
  details, repair context, and future media-specific fields.
- `created_at` / `updated_at` (TIMESTAMPTZ): Asset lifecycle timestamps.

`public.refresh_scan_media_assets(scan_id)` rebuilds generated
`scan_refresh`/`backfill` rows from a nonempty `scans.captured_media` manifest
first. Historical nested video-audio references can prove legacy audio during a
compatibility refresh, but strict V1 manifests contain no such field. Current
writers must therefore preserve independently verified playback metadata or
default the rebuilt row to `has_audio = false`. If the manifest is absent or
empty, the helper falls back to `image_storage_urls` / `video_storage_urls` and
collapses legacy sampled video frames behind a single ready playback video asset
whose `has_audio` is false because legacy URL arrays cannot prove that an audio
companion was persisted. The fallback query uses qualified aliases such as
`media_images.raw_image_url` and `media_videos.raw_video_url`; avoid unqualified
names that match PL/pgSQL variables, because scan inserts execute this helper
through the `scans` trigger. A trigger keeps generated rows synchronized after
scan media inserts, updates, and deletes; Edge write paths also make best-effort
refresh RPC calls after critical scan inserts and video-repair updates, but
existing manifest/array fallbacks remain available if refresh fails. RLS lets
owners read their lifecycle rows; public open-scan reads are limited to ready
display/playback rows so staged/failed diagnostics stay private. The refresh
helpers are service-role-only RPC surfaces; app roles should read
`scan_media_assets`, not call refresh functions directly.

Migration `20260815145546_preserve_canonical_scan_media_order.sql` aligns each
generated ready image/audio/video row's `order_index` to its matching
`captured_media` ordinal. Description entries deliberately leave index gaps, and
unmatched legacy extras are retained after the canonical timeline. The internal
alignment helper is `SECURITY INVOKER` with no API-role execute grant; the
public wrapper remains service-role-only and enforces
`internal.require_service_role()`.

Forward migration
`20260819194047_repair_canonical_scan_media_order_alignment.sql` makes that
alignment collision-safe for every lifecycle state covered by the generated
partial unique index. It first moves all `scan_refresh`/`backfill` rows—not only
`ready` rows—into temporary space above both the current generated maximum and
the complete final allocation. It then restores matched and unmatched ready
media to the canonical timeline and compacts staged, processing, failed, and
deleted lifecycle evidence after the ready rows in each source/role partition.
This prevents either a temporary-key collision or a non-ready row occupying a
ready row's final canonical position. The repair replaces only the private
helper, preserves its invoker/search-path/ACL boundary, and is authoritative for
both fresh replay and catalogs that recorded the earlier definition.

`/generate-upload-urls` creates `capture_upload` rows with `status = 'staged'`
when structured scan uploads include `clientScanId` and `mediaRole`.
Capture-upload rows must keep a client scan id and storage key; promoted
capture-upload rows must also have a final `scan_id` and public URL.
`identify-multimodal` links those rows to `scan_id` during finalization:
promoted image/video/standalone-audio rows become durable media, while extracted
video-audio rows become `deleted`; failed moderation/promotion/insert paths mark
remaining staged rows as `failed`. The scheduled `reconcile-scan-media-assets`
worker revisits old staged rows: existing scan rows can be repaired from
surviving staged playback videos, while abandoned upload sessions are failed and
garbage collected after their TTL. A generated row and its promoted
capture-upload audit row may share the same scan position; consumers should
select by lifecycle source/status rather than assuming `(scan_id, order_index)`
identifies one row.

Migration `20260726041338_repair_owned_scan_image_references.sql` adds
service-only
`public.repair_owned_scan_image_reference(user_id, source_url,
replacement_url)`.
After the Edge layer verifies R2 state, one transaction replaces only the exact
missing URL across:

- active owned `scans.image_storage_urls`;
- recursively nested string values in `scans.captured_media`;
- owner-scoped `scan_media_assets.url` and `thumbnail_url`, including the new
  durable `storage_key` and repair metadata; and
- `explore_post_media.url` and `thumbnail_url` for posts owned by the same user.

The RPC rejects invalid/non-canonical URLs, replacement keys outside the owner's
durable free/Pro prefixes, and sources with no owned scan or Explore reference.
It calls `internal.require_service_role()`, has an empty search path, and grants
execution only through the central service-role routine allowlist. The
owner-authenticated `/repair-scan-image` function is the only app-facing caller;
clients cannot invoke this RPC directly.

The Edge persistence adapter treats the RPC response as remote evidence, not
transaction truth. If the response is lost or malformed it rereads exact active
owner references for source and replacement. Source-absent plus
replacement-present proves commit. Deletion of the promoted replacement is
authorized only by a returned rejection plus source-present and
replacement-absent evidence. An unreadable or contradictory topology preserves
the object and returns retryable `scan_image_repair_persistence_unknown`.

Operational note: `20260705110000_schedule_scan_media_asset_reconciliation.sql`
also repairs early deployed `scan_media_assets` tables that were created before
the final lifecycle columns existed. It backfills `source` before creating the
staged capture-upload index so remote deploys do not fail on older table shape.

### `scan_media_reconciliation_runs`

Service-role audit log for the scheduled scan-media reconciliation worker. Added
in migration `20260705110000_schedule_scan_media_asset_reconciliation.sql`.

- `started_at` / `finished_at` (TIMESTAMPTZ): Worker execution window.
- `status` (TEXT): `success`, `partial_failure`, `failed`, or `dry_run`.
- `scanned_count`, `promoted_count`, `repaired_video_scan_count`,
  `deleted_staging_object_count`, `failed_asset_count`, `missing_object_count`,
  `still_pending_count`, `error_count` (INT): Bounded operational counters for
  media lifecycle drift.
- `errors` (JSONB): Truncated structured error list for rows that could not be
  reconciled in that run.

The table is RLS-enabled without client policies. It is written by the
service-role worker and intended for operations/monitoring queries, not app
payloads.

### `explore_post_media`

Post-owned public media snapshots for Explore and Community ID posts. Added in
migration `20260703130000_add_explore_post_media.sql`.

- `post_id` (UUID FK -> `explore_posts.id`, CASCADE DELETE): The owning public
  post.
- `kind` (TEXT): `image`, `video`, or `audio`.
- `url` (TEXT): Public CDN URL for the image, playback video, or standalone
  audio object.
- `thumbnail_url` (TEXT, nullable): Public image thumbnail for video playback,
  compact previews, or a standalone-audio spectrogram. Video posts require a
  thumbnail when shared. Approved WAV shares generate a deterministic PNG in the
  recording's durable `public_uploads/{tier}/{userId}/` directory and copy that
  URL into both the post snapshot and matching scan media asset.
- `order_index` (INT): Stable carousel ordering within the post.
- `duration_seconds` (DOUBLE PRECISION, nullable): Reserved for video playback
  or audio metadata.
- `has_audio` (BOOLEAN): Whether the video has a persisted audio companion.
  Public playback starts muted; audio requires explicit viewer action. Snapshot
  writers copy this from verified ready playback metadata. Historical nested
  captured-media audio may be compatibility evidence, but strict V1 and legacy
  URL-array sources default false without independent durable proof.
- `health_status` (TEXT): `healthy`, `suspected_missing`, or `missing`.
  `missing` requires two service-recorded direct R2-origin `404` observations at
  least five minutes apart.
- `health_checked_at`, `missing_first_observed_at`, `missing_confirmed_at`,
  `recovered_at` (TIMESTAMPTZ, nullable): Origin-check lifecycle evidence.
- `consecutive_missing_checks` (INT): Bounded non-negative observation count.
- `next_health_check_at` (TIMESTAMPTZ): Indexed due time for the service lease
  queue.
- `last_health_http_status` / `last_thumbnail_health_http_status` (INT,
  nullable): Last direct primary and auxiliary-object response. A thumbnail
  `404` removes the poster from public JSON but does not hide a playable primary
  media object.
- `created_at` / `updated_at` (TIMESTAMPTZ): Snapshot lifecycle timestamps.

`public.explore_post_media_items(post_id)` returns ordered media JSON for feed,
detail, author, hashtag, map, and Community ID read paths, excluding only
confirmed-missing primary objects and confirmed-missing auxiliary thumbnails.
Map, widget, profile grid, and compact surfaces normally use `hero_image_url`.
The author-post RPC also projects `reference_thumbnail_url` from
normalized/legacy species imagery; iOS profile and other compact Explore grids
prefer it for audio-backed posts and add a waveform badge. Feed/detail playback
remains media-item-driven. In-app compact previews add a play indicator for
video, while Home Screen widgets intentionally show clean still thumbnails
without a video badge. Scan media source resolution prefers ready
display/playback/audio `scan_media_assets` rows, then `captured_media`, and
finally legacy URL arrays so playback video URLs and poster thumbnails remain
paired. Audio approval is checked before the Explore post/media write, so the
database contains no pending audio post. The final post/media/hashtag write is
one owner-checked transaction, so successful rows are normal shared posts and
rejected/failed attempts restore prior public state. Spectrogram generation is
deliberately non-blocking after approval: unsupported legacy codecs or thumbnail
failures keep the audio post playable with its existing fallback instead of
weakening moderation or blocking publication.
`backfill-explore-audio-spectrograms` repairs blank historical WAV thumbnails in
bounded service-role-only batches.

Generated spectrogram objects remain scan-owned lifecycle media even though the
post snapshot also references them. `delete-scan` reads thumbnail URLs from both
`scan_media_assets` and linked `explore_post_media` before cascade deletion,
deduplicates them with source media, and deletes only approved
`public_uploads/free/` or `public_uploads/pro/` R2 keys. This prevents a partial
thumbnail-row update from orphaning the deterministic PNG.

### Explore media-health internals and reconciliation audit

Migration `20260726144754_implement_explore_media_quarantine_state_machine.sql`
adds:

- `internal.explore_media_health_check_claims`: private short leases keyed by
  media row and UUID claim token. API roles have no direct table privileges.
- `internal.explore_media_health_history`: private continuity rows keyed by
  `(post_id, kind, url)`. Before-delete and before-insert triggers preserve
  health when `refresh_explore_post_media` rebuilds a snapshot.
- `public.explore_media_health_reconciliation_runs`: service-written audit rows
  with run status, claimed/healthy/missing/retryable/error counts, timestamps,
  and bounded structured errors.

The five-minute cron command skips idle alternate ticks, with unconditional
heartbeats at fixed ten-minute clock boundaries. Its read-only eligibility check
mirrors the claim predicates and runs before credential lookup; it does not
create leases. Every actual invocation still attempts one audit row, and the
15-minute missing-success alert remains. The command-only forward migration
preserves paused state; it does not change tables or expose a new RPC.

Service-only RPCs:

- `claim_explore_media_health_checks(limit, lease_seconds)` leases due media
  from active posts with `FOR UPDATE SKIP LOCKED`.
- `record_explore_media_health_check(media_id, claim_token, outcome, ...)`
  validates the live lease and applies the health state machine.
- `expedite_explore_media_health_checks(object_keys)` accepts authenticated R2
  event hints and makes matching rows due without treating the event as proof.

`get_owned_explore_media_incidents(self_id)` is executable by authenticated and
service roles, but its definer body requires `auth.uid() = self_id` for ordinary
callers. It returns only the owner's active degraded/quarantined posts. The Edge
boundary derives `self_id` from the verified JWT.

Migration `20260726174555_align_explore_author_publication_contract.sql` adds:

- `get_owned_explore_publication_summary(self_id)`: owner-only preserved
  publication intent, canonical visible count, and active degraded/quarantined
  recovery totals; and
- `get_explore_publication_health_summary()`: service-only aggregate active,
  healthy, degraded, quarantined, affected-author, and missing-item totals
  without owner identifiers or object keys.

The same migration moves the author-profile visible count onto
`explore_projected_post_cards(self_id)`, matching preview and grid visibility.

Migration `20260729120000_align_explore_share_state_media_health.sql` aligns
`get_scan_explore_share_state(self_id, target_scan_id)` with that canonical
projection. It preserves the active post UUID and share timestamp for owner
recovery while returning `is_explore_feed_visible = false` for moderated,
quarantined, or all-missing-media posts. A degraded post remains visible when at
least one non-missing item survives. The routine remains owner-scoped,
`SECURITY INVOKER`, and service-role-only; `PUBLIC`, `anon`, and `authenticated`
cannot invoke it with a substituted `self_id`. The JWT-authenticated Edge
wrapper supplies the owner identity. The read does not change publication,
moderation, health, or engagement state.

`internal.refresh_explore_post_media_health` maintains aggregate post state. Its
triggers create one `media_missing` notification when an incident begins,
replace it with `media_restored` after full recovery, and preserve author,
moderation, and engagement state.

The full visibility, recovery, security, and operations contract is
[Explore Media Health and Quarantine](./12-explore-media-health-and-quarantine.md).

### `explore_post_hashtags`

Normalized public tag edges for Explore posts. Added in migration
`20260521190000_add_explore_post_hashtags.sql`.

- `post_id` (UUID FK -> `explore_posts.id`, CASCADE DELETE): The tagged post.
- `tag` (TEXT): Lowercase hashtag text without the leading `#`. Two to forty
  letters, digits, or underscores. `share-scan-to-explore` accepts display input
  with or without `#` and persists only this normalized text.
- `created_at` (TIMESTAMPTZ): Edge creation time.
- Composite primary key: `(post_id, tag)` keeps post tags idempotent.

The `(tag, post_id)` lookup index powers `public.get_explore_hashtag_posts(...)`
for the in-app tagged-post collection and is also intended for future event and
BioBlitz matching without extracting tags from field notes or comments.

**Current map-coordinate note**: The shipped Explore map reads post-owned public
coordinates on `explore_posts`. Spatial reads only return posts whose
`location_sharing` is `open`; `obscured` and `private` posts remain off-map and
out of non-owned Nearby matches.

### `explore_post_likes`

Like edge table for Explore posts. Added in migration
`20260425000000_add_explore_posts.sql`.

- `post_id` (UUID FK → `explore_posts.id`, CASCADE DELETE)
- `user_id` (UUID FK → `users.id`, CASCADE DELETE)
- `created_at` (TIMESTAMPTZ)
- Composite primary key: `(post_id, user_id)` for idempotent likes.

**Trending support index**: Migration
`20260505120000_add_explore_feed_filters.sql` adds
`idx_explore_post_likes_created_at_post_id` on `(created_at DESC, post_id)` so
the 30-day trending feed can aggregate recent like activity without full-table
scans over the like edge table.

**Liked-feed index**: `idx_explore_post_likes_user_id_post_id` on
`(user_id, post_id)` supports viewer-scoped like membership lookups.

### `explore_post_comments`

Comment table for Explore posts. Added in migration
`20260425000000_add_explore_posts.sql`.

- `id` (UUID): Primary key.
- `post_id` (UUID FK → `explore_posts.id`, CASCADE DELETE)
- `user_id` (UUID FK → `users.id`, CASCADE DELETE)
- `body` (TEXT): Server-capped and non-blank.
- `created_at` (TIMESTAMPTZ)
- `deleted_at` (TIMESTAMPTZ, nullable): Soft delete marker for author-initiated
  comment deletion.
- `moderated_at` (TIMESTAMPTZ, nullable): Soft removal marker when a post owner
  removes someone else's comment from their post.
- `moderated_by_user_id` (UUID FK → `users.id`, nullable): Which post owner
  performed the moderation action.

Only comments where both `deleted_at` and `moderated_at` are `NULL` are visible
in Explore reads and counted in `explore_posts.comment_count`. Comment author
names, usernames, and avatars are not copied into `explore_post_comments`;
`get_explore_comments` joins `public.users` at read time and returns
`public_author_name`, `public_username`, and `public_avatar_url` as
`author_name`, `author_username`, and `author_avatar_url`.

### `explore_comment_mentions`

Durable identity edges for resolved `@username` tokens in Explore comment and
reply bodies. Added in migration
`20260615100000_add_explore_comment_mentions.sql`; the snapshot constraint is
separated from the current profile policy by
`20260808144244_expand_reserved_public_username_policy.sql`.

- `comment_id` (UUID FK → `explore_post_comments.id`, CASCADE DELETE): The
  immutable plain-text body containing the token.
- `mentioned_user_id` (UUID FK → `users.id`, CASCADE DELETE): Durable profile
  and notification target.
- `mention_username` (TEXT): Historical lowercase token copied from the
  mentioned user's valid current handle when the comment is created. It remains
  unchanged if that user later renames their handle or the token later becomes
  reserved.
- `created_at` (TIMESTAMPTZ): Resolution time.
- Composite primary key: `(comment_id, mentioned_user_id)` deduplicates repeated
  tokens for the same user in one comment.

`explore_comment_mentions_username_valid_check` is intentionally structural: the
token must be 3–24 lowercase ASCII username characters, start with a letter, end
with an alphanumeric character, and contain no repeated underscore. It does not
call `is_valid_public_username(...)`, because that function includes the current
reservation list and PostgreSQL does not rewrite the immutable comment body when
policy changes. Current profile handles remain policy-aware through
`users_public_username_valid_check`, so the resolver cannot create a new mention
for a currently reserved handle.

The table has RLS enabled and its direct SELECT policy is deny-all. Comment
creation resolves eligible current handles through
`insert_explore_comment_mentions_from_body(...)`; comment/reply projections
return `mention_username` for span matching, `mentioned_user_id` for routing,
and the current public display name/avatar from `users`. A username-policy
migration must never rewrite only `mention_username`, because that would
desynchronize tappable metadata from the plain-text `@token` in `body`.

### `explore_comment_reactions`

Emoji reactions for Explore comments. Added in migration
`20260505000000_add_explore_comment_reactions.sql`.

- `id` (UUID): Primary key.
- `comment_id` (UUID FK → `explore_post_comments.id`, CASCADE DELETE)
- `user_id` (UUID FK → `users.id`, CASCADE DELETE)
- `emoji` (TEXT): The selected reaction emoji.
- `created_at` (TIMESTAMPTZ)
- Unique constraint: `(comment_id, user_id, emoji)` prevents a single user from
  casting the same reaction twice on a single comment.
- Migration `20260727190637_secure_explore_comment_reactions_and_defaults.sql`
  enables RLS with no direct client policy, revokes every table privilege from
  `PUBLIC`, `anon`, `authenticated`, and `service_role`, then grants
  `service_role` only `SELECT`, `INSERT`, and `DELETE`. Authenticated clients
  mutate reactions only through the ownership-validating Edge action's
  privileged SDK client.
- The same corrective migration removes unsafe global and `public`-schema
  default table/sequence privileges for the `postgres` migration role, including
  PostgreSQL 17 `MAINTAIN`. Future objects require an explicit, reviewed grant.

### `explore_comment_reports`

Moderation queue ingress for abusive Explore comments. Added in migration
`20260427113000_add_explore_comment_moderation.sql`.

- `id` (UUID): Primary key.
- `comment_id` (UUID FK → `explore_post_comments.id`, CASCADE DELETE)
- `post_id` (UUID FK → `explore_posts.id`, CASCADE DELETE)
- `reporter_user_id` (UUID FK → `users.id`, CASCADE DELETE)
- `comment_author_user_id` (UUID FK → `users.id`, CASCADE DELETE)
- `reason` (TEXT): Current client values are `Spam`, `Harassment`,
  `Inappropriate content`, or `Other`.
- `details` (TEXT, nullable): Optional freeform context from the caller.
- `created_at` (TIMESTAMPTZ): Report creation time.

Uniqueness is enforced on `(comment_id, reporter_user_id)` so repeat reports
from the same viewer update the existing row instead of creating duplicates.

### `explore_post_notifications`

In-app Explore activity feed for Explore post owners and comment authors. Added
in migration `20260427010000_add_explore_notifications.sql`.

- `id` (UUID): Primary key.
- `user_id` (UUID FK → `users.id`, CASCADE DELETE): Notification recipient.
  Post-like, post-reaction, and post-comment rows target the Explore post owner;
  comment-reaction rows target the comment author; follow rows target the
  followed user.
- `post_id` (UUID FK → `explore_posts.id`, CASCADE DELETE, nullable): The post
  the activity belongs to. `NULL` for follow notifications because they are not
  post-backed.
- `community_request_id` (UUID FK → `explore_community_requests.id`, nullable):
  Present for Community Identification notifications.
- `type` (`public.explore_notification_type`): `'like_aggregated'` | `'comment'`
  | `'post_reaction'` | `'comment_reaction'` | `'comment_reply'` |
  `'comment_mention'` | `'follow'` | `'community_identification_added'` |
  `'community_request_resolved'` | `'community_identification_helped'`.
- `comment_id` (UUID FK → `explore_post_comments.id`, nullable): Present for
  comment and comment-reaction notifications; always `NULL` for post reactions.
- `reaction_emoji` (TEXT, nullable): Present for `'post_reaction'` and
  `'comment_reaction'` rows so the client and push layer can render the reacted
  emoji.
- `triggering_user_id` (UUID FK → `users.id`, nullable): The latest actor for
  aggregated likes and post/comment reactions, the comment author for plain
  comment rows, or the follower for follow rows.
- `recent_actor_ids` (UUID array): Latest actor IDs for aggregated-like and
  aggregated post/comment-reaction rows, capped at 3 entries. Post-reaction
  reads recompute visible actors for the requesting viewer.
- `action_count` (INT): Aggregate like count for `'like_aggregated'`, aggregate
  reactor count for `'post_reaction'` and `'comment_reaction'`, and always `1`
  for plain comment and follow notifications.
- `is_read` (BOOLEAN): Client-controlled read state for the in-app bell badge
  and notifications sheet.
- `created_at` / `updated_at` (TIMESTAMPTZ): Ordering keys for the notifications
  feed.

**Uniqueness + RLS**:

- Partial unique index on `(user_id, post_id, type)` where
  `type = 'like_aggregated'` guarantees a single aggregated like row per
  owner/post.
- Partial unique index on `(user_id, post_id, reaction_emoji)` where
  `type = 'post_reaction'` guarantees one group per recipient/post/emoji.
- Partial unique index on `comment_id` where `type = 'comment'` guarantees one
  notification row per comment.
- Partial unique index on `(user_id, comment_id, reaction_emoji)` where
  `type = 'comment_reaction'` guarantees one aggregated reaction row per
  recipient/comment/emoji.
- Partial unique index on `(user_id, triggering_user_id, type)` where
  `type = 'follow'` guarantees one follow notification row per follower/followee
  pair.
- Partial unique indexes on `(user_id, community_request_id, type)` guarantee
  one active notification row per recipient/request for each Community
  notification type.
- Partial unique indexes on `(user_id, post_id, type)` for `media_missing` and
  `media_restored` guarantee one lifecycle row per owner/post/type.
- Row Level Security allows users to `SELECT` and `UPDATE` only their own
  notification rows.

**Lifecycle triggers**:

- `internal.sync_explore_post_reaction_notification()` recomputes post emoji
  activity after insert/delete under the mutation's post-row lock. Non-self
  additions reset unread state and advance activity; removals preserve read/time
  state while recomputing or deleting empty groups. Reads apply current
  blocking, shadowban, and target-visibility filters. Post ❤️ uses the existing
  like path.

- `sync_like_notification_for_post(target_post_id)` recomputes aggregated like
  notifications from the authoritative `explore_post_likes` table after every
  insert/delete, excludes self-likes, refreshes `recent_actor_ids`, resets
  `is_read = false`, and deletes the row when the non-self like count reaches
  `0`.
- Comment notification triggers suppress self-comments, create a notification
  row on insert, delete the row when the comment is soft-deleted, and recreate
  it if the comment is restored.
- `sync_comment_reaction_notification_for_comment(target_comment_id, target_emoji)`
  recomputes aggregated comment-reaction notifications from
  `explore_comment_reactions`, excludes self-reactions by the comment author,
  tracks the latest reactor plus up to three recent actors, and deletes the row
  when no non-self reactions remain for that emoji.
- Follow notification triggers create a postless `follow` row after a follow
  insert when the follower is not shadowbanned and the users do not block each
  other. The row is deleted when the follow is removed.
- Community identification triggers aggregate new active IDs for the request
  owner, create an owner notification when consensus resolves, and create helper
  notifications for active compatible identifiers.
- A post-level trigger deletes Explore notifications when
  `explore_posts.unshared_at` is set, keeping the activity feed aligned with the
  existing soft-unshare model.
- A block trigger removes follow notification rows when either user blocks the
  other.
- A push-delivery trigger invokes the `send-push-notification` Edge Function for
  newly inserted visible post-backed rows and for
  like/post-reaction/comment-reaction aggregate updates where `action_count`
  increased. It also dispatches Community request notifications and Community
  aggregate updates where `action_count` increased. It dispatches
  `media_missing` on incident insertion and intentionally skips
  `type IN ('follow', 'media_restored')`.

### `user_push_devices`

Remote push device registry for Explore activity delivery. Added in migration
`20260427010002_add_explore_push_delivery.sql`.

- `id` (UUID): Primary key.
- `user_id` (UUID FK → `users.id`, CASCADE DELETE): Owning Merian user.
- `device_token` (TEXT): Lowercase APNs token, unique per
  `(device_token, platform, environment)`. Migration
  `20260720174209_fix_push_device_token_constraint.sql` validates the 32...512
  character length separately from the hex-only regex. Do not combine that range
  into a PostgreSQL `{32,512}` regex bound: PostgreSQL rejects repetition bounds
  above 255 and registration fails before the row is written. The active
  validated constraints are `user_push_devices_device_token_format_check` and
  `user_push_devices_device_token_length_check`.
- `platform` (TEXT): Currently `'ios'`.
- `environment` (TEXT): `'sandbox'` or `'production'` so debug and release
  tokens are routed to the correct APNs host.
- `explore_enabled` (BOOLEAN, default `TRUE`): Whether this device should
  receive remote Explore activity pushes.
- `comment_mentions_enabled` (BOOLEAN): Whether this device should receive
  remote pushes for `comment_mention` Explore notifications. Defaults to `TRUE`
  and is independent from `explore_enabled`, which controls
  likes/comments/replies on the viewer's own Explore activity.
- `community_identifications_enabled` (BOOLEAN): Whether this device should
  receive remote pushes for Community Identification updates. Defaults to `TRUE`
  and is independent from regular Explore activity pushes.
- `supports_post_reactions` (BOOLEAN NOT NULL, default `FALSE`): Registration
  capability for decoding `post_reaction`. These pushes require this capability
  and `explore_enabled`; it does not opt a device into pushes. Badge counts use
  the same capability-specific notification view.
- `is_active` (BOOLEAN): Disabled when APNs reports a terminal token failure.
- `last_registered_at` (TIMESTAMPTZ): Last successful registration heartbeat
  from the app.
- `last_error_at` / `last_error_reason` (TIMESTAMPTZ / TEXT, nullable): Most
  recent push delivery failure metadata.
- `created_at` / `updated_at` (TIMESTAMPTZ): Auditing fields.

### Explore read RPCs

Explore uses SQL RPCs to project a privacy-safe public read model out of
`explore_posts`, `scans`, `users`, and `species_dictionary`.

`public.explore_post_species_common_name(snapshot_common_name, common_names,
scientific_name)`
centralizes post-name fallback. Feed, detail, author, map, and hashtag post
projections call this helper so an Explore post shows the author-selected
`explore_posts.species_common_name` snapshot when one exists and falls back to
dictionary English common names or the scientific name for legacy posts.

The same Explore projections also expose `scans.pet_identification` when
present. Clients may use `pet_identification.label` as the visible dog/cat card
title, but the projected `species_common_name` and `species_scientific_name`
remain unchanged for dictionary navigation, species statistics, and taxonomy
surfaces.

Migration `20260505120000_add_explore_feed_filters.sql` also added
`public.haversine_distance_meters(...)`, which the nearby feed uses to
radius-filter post-owned public coordinates without exposing raw scan
coordinates to the client contract.

- `public.get_explore_feed(self_id UUID, max_limit INTEGER, before_shared_at TIMESTAMPTZ, before_post_id UUID)`:
  The shipped `recent` feed projection. It returns reverse-chronological feed
  rows with public author identity, canonical `hero_image_url`, the compact
  `reference_thumbnail_url`, ordered `media_items`, coarse location, optional
  public telemetry (`time_of_day`, `current_month`, `weather_condition`,
  `weather_temperature_f`), denormalized like/comment counts, viewer-specific
  flags (`viewer_has_liked`, `is_owned_by_viewer`), and a compatibility
  `ranking_value` column that is `NULL` for this mode. `author_avatar_url` is
  sourced from `public.users.public_avatar_url`, never directly from
  `auth.users`. Paging is stable on `(shared_at DESC, post_id DESC)` so new
  posts inserted above the viewer do not cause skips or duplicates while
  scrolling.
- `public.get_explore_feed_liked(self_id UUID, max_limit INTEGER, before_shared_at TIMESTAMPTZ, before_post_id UUID, requested_species_categories TEXT[], requested_media_types TEXT[], shared_since TIMESTAMPTZ)`:
  Service-role-only, security-invoker feed joining the viewer’s likes to the
  canonical public post projection. Returns standard cards with null
  `ranking_value`, applies advanced filters before limits, and paginates by
  `(shared_at DESC, post_id DESC)`. Likes do not bypass visibility rules.
  Migration `20260912045555_restore_explore_liked_feed_source_reads.sql`
  supplies the missing `service_role` `SELECT` grants on `explore_post_likes`,
  `explore_observation_projection`, and `user_blocks` used by the invoker chain.
  Migration `20260912141817_restore_explore_liked_feed_reference_reads.sql` adds
  the nested thumbnail helper's `species_reference_images` read. Both add no
  write privileges or client RPC access and preserve RLS and pre-existing grants
  used by other flows. A populated catalog fixture exercises reference imagery;
  an empty liked-feed result cannot prove the helper's read access.
- `public.get_explore_feed_following(self_id UUID, max_limit INTEGER, before_shared_at TIMESTAMPTZ, before_post_id UUID)`:
  The shipped `following` feed projection. It returns the same card-shaped rows
  as `get_explore_feed`, but joins `public.user_follows` so only followed
  authors' currently visible posts survive. It preserves all standard Explore
  filters for unshared, tombstoned, media-less, shadowbanned, blocked, and
  non-species-backed content. Post `location_sharing` controls public location
  output rather than post visibility. Paging is stable on
  `(shared_at DESC, post_id DESC)`.
- `public.get_explore_feed_trending(self_id UUID, max_limit INTEGER, before_ranking_value DOUBLE PRECISION, before_shared_at TIMESTAMPTZ, before_post_id UUID)`:
  The shipped `trending` feed projection. It ranks posts by trailing-30-day like
  activity, then breaks ties on `(shared_at DESC, post_id DESC)`. The response
  populates `ranking_value` with the recent-like count used for pagination, and
  the cursor is stable on `(ranking_value DESC, shared_at DESC, post_id DESC)`.
- `public.get_explore_feed_nearby(self_id UUID, viewer_latitude DOUBLE PRECISION, viewer_longitude DOUBLE PRECISION, max_limit INTEGER, before_shared_at TIMESTAMPTZ, before_post_id UUID, nearby_radius_miles DOUBLE PRECISION, requested_species_categories TEXT[], requested_media_types TEXT[], shared_since TIMESTAMPTZ)`:
  The shipped `nearby` feed projection. It reads `explore_posts.public_latitude`
  / `public_longitude`, which are populated only from the post's saved
  `location_sharing` and the protected-species / uncertainty safety rules.
  Non-owned posts therefore need post-level `location_sharing = 'open'` and a
  stored public coordinate to match the radius query; `obscured` and `private`
  posts remain visible in non-spatial Explore feeds but cannot be discovered by
  Nearby. The RPC filters matches to the requested 1–100-mile radius (50 miles
  by default), then sorts surviving rows by `(shared_at DESC, post_id DESC)`.
  Species, media, and shared-date filters run before ordering and `LIMIT`, as
  they do in the other three feed RPCs. This keeps the client feed feeling like
  Explore rather than a pure nearest-neighbor list while preserving the same
  coordinate boundary used by the map.
- `public.get_explore_post(self_id UUID, target_post_id UUID)`: Returns the same
  public card projection for a single post, including canonical ordered
  `media_items`. This is used by native routing so video/audio playback does not
  query private scan tables or depend on an already-loaded feed row.
- `public.get_explore_post_detail(self_id UUID, target_post_id UUID)`: Returns a
  single public species-detail projection for the Explore detail page. Fields
  currently include `field_notes`, `species_dictionary_id`,
  `alternative_common_names`, taxonomy ranks (`kingdom`, `phylum`, `class`,
  `order`, `family`, `genus`), public `ai_reasoning` unless the user has
  overridden the AI identification (report flags do not suppress it),
  `habitat_description`, `gbif_taxon_key`, `iucn_red_list_status`,
  `wikipedia_url`, `reference_image_url`, `wikipedia_overview`, and
  `similar_species` JSONB hydrated from `species_lookalikes`. The optional
  `map_point` JSONB contains `latitude`, `longitude`, and
  `coordinate_visibility` only while the saved post-level
  `location_sharing = 'open'` and the post-owned public projection is complete.
  It reads exclusively from `explore_posts.public_latitude`, `public_longitude`,
  and `public_coordinate_visibility`; protected or uncertain observations retain
  their already-sanitized coordinate with `obscured` visibility, while
  post-level `obscured` and `private` settings return `null`.
  `reference_image_url` is still a comma-separated compatibility string, but the
  RPC composes it through `public.public_species_reference_image_urls(...)` from
  `species_reference_images` first and falls back to
  `species_dictionary.reference_image_url`. `similar_species` is projected
  through `public.public_species_similar_species(...)` so common-name, thumbnail
  fallback, relation ordering, rejection filtering, and optional explanation
  metadata match `/species-dictionary`. It enforces the same unshared, media,
  shadowban, and block filters as the feed. Post `location_sharing` is returned
  so edit surfaces can hydrate the saved post-level location choice, but it does
  not hide an otherwise visible detail page.
- `public.get_public_web_explore_visibility(p_post_ids UUID[])`: Service-only
  eligibility recheck for 1–128 non-null public post IDs. Returns only IDs that
  pass canonical anonymous visibility and the website review quarantine. The
  private `internal.public_web_explore_review_clear(post_id, scan_id)` checks
  open/in-review post and identification cases plus the scan flag. All three web
  card/pagination/detail wrappers apply it; the combined page inherits it. Case
  dismissal/resolution permits restoration only after every other visibility
  rule passes. Native projections remain unchanged. The additive migration is
  `20261113222835_quarantine_public_web_explore.sql`; it must precede frontend
  release. No new tables, client table grants, or Realtime publication are
  added.
- `public.get_public_web_explore_posts(target_post_id UUID, max_limit INTEGER)`:
  Service-only, fixed-anonymous web projection over
  `explore_projected_post_cards(NULL)`. It returns one post or a
  reverse-chronological page of at most 48 cards, includes copied public
  username/Pro state, and forces engagement counts to zero plus viewer/ownership
  flags to false. It is revoked from `PUBLIC`, `anon`, and `authenticated`.
- `public.get_public_web_explore_posts_page(p_max_limit INTEGER,
  p_before_shared_at TIMESTAMPTZ, p_before_post_id UUID)`:
  Additive service-only keyset reader for the Explore homepage. Reuses the
  fixed-anonymous canonical projection and existing card shape, accepts limits
  1–48 and a paired finite timestamp/UUID cursor, orders by
  `(shared_at, post_id)` descending, and returns at most `limit + 1` rows for
  server-side lookahead. Browser roles remain denied; the prior card/detail/page
  signatures remain unchanged. Migration
  `20261113222833_public_web_explore_pagination.sql` also records its exact
  service-role signature in the privileged routine allowlist.
- `public.get_public_web_explore_post_detail(target_post_id UUID)`:
  Service-only, fixed-anonymous wrapper over
  `get_explore_post_detail(NULL, target_post_id)` that independently inner-joins
  `explore_projected_post_cards(NULL)`. It returns no detail unless canonical
  anonymous moderation/publication/media-health visibility also exists. Its
  explicit projection remains coordinate-free and does not expose the native
  detail RPC's `map_point`.
- `public.get_public_web_explore_post_page(target_post_id UUID)`: Service-only
  atomic page projection returning canonical `post_payload` and independently
  gated `detail_payload` from one statement/MVCC snapshot. It is the only
  Explore database read used for a Next.js detail page; browser roles remain
  denied and receive no source-relation grants.
- `public.get_species_content_refresh_queue(max_rows INTEGER DEFAULT 100, as_of TIMESTAMPTZ DEFAULT NOW())`:
  Internal service-role queue query over `species_content_provenance`. It
  returns stale or low-confidence species content rows with `species_id`,
  `scientific_name`, `content_key`, source metadata, timestamps, and a `reason`
  of `low_confidence` or `stale`. The function clamps `max_rows` to `1..500` and
  is not callable by public client roles.
- `public.replace_species_reference_images(p_species_id UUID, p_images JSONB)`:
  Internal service-role helper used by `refresh-species-content` after
  GBIF/Wikipedia image refreshes. It upserts refreshed image rows, removes stale
  unlicensed rows, preserves existing license/attribution/size metadata for
  matching URLs, demotes curated licensed extras behind freshly verified rows,
  and never deletes, recategorizes, or demotes `source = 'merian'` rows.
- `public.community_materialize_resolved_species(target_taxon_node_id UUID)`:
  Internal service-role helper used by Community Identification publish. It
  turns a resolved species-level `taxon_nodes` row into a minimal
  `species_dictionary` row when the species is new to Merian, records GBIF
  provenance, links the taxon node back to the dictionary row, and queues
  species-content hydration/provenance keys for alternate names, Wikipedia,
  habitat, reference images, lookalikes, and group tags. The scheduled
  `refresh-species-content` worker fills its supported GBIF/Wikipedia-backed
  subset, while `refresh-species-model-content` fills habitat, lookalikes, and
  group tags through the same species-level biology primitives used by
  `enrich-scan`.
- `public.publish_resolved_community_request_to_explore(target_post_id UUID, self_id UUID)`:
  Internal service-role helper used by `/share-scan-to-explore` when the owner
  accepts a resolved Identify request. It materializes the resolved species,
  sets `scans.confirmed_species_id`, and stamps `explore_published_at`.
- `public.publish_scan_to_explore_atomically(p_scan_id UUID, p_user_id UUID, p_species_common_name TEXT, p_field_notes TEXT, p_location_sharing TEXT, p_media_rows JSONB, p_hashtags TEXT[])`:
  Service-role-only `SECURITY INVOKER` final-publication boundary. It locks an
  existing community request before its exact owned, non-tombstoned biological
  scan; validates bounded media, contiguous order, hashtags, and source-array
  membership; resolves an omitted location choice from the locked scan; then
  replaces post metadata, media, hashtags, and resolved-community publication
  state in one statement transaction. The calling Edge boundary separately
  requires resolved non-Human taxonomy and rejects Human/unresolved overrides
  before invoking this relational transaction. `PUBLIC`, `anon`, and
  `authenticated` cannot execute it. Any error rolls the prior complete post
  snapshot back.
- `public.request_community_identification_atomically(p_scan_id UUID, p_user_id UUID, p_note TEXT, p_location_sharing TEXT, p_species_common_name TEXT, p_media_rows JSONB, p_initial_taxon_node_id UUID, p_taxonomy_version_id UUID)`:
  Service-role-only `SECURITY INVOKER` Ask the Community boundary. It preserves
  request-before-scan lock order, verifies the initial taxon belongs to the
  locked owner scan and pinned version, commits one complete Explore media
  snapshot and `needs_id` request, and returns the authoritative request row.
  Reopening withdrawn state clears stale publication/consensus/worker state and
  withdraws old active votes without deleting their audit rows. Forward
  migration `20260729044500_grant_atomic_explore_service_privileges.sql`
  supplies the narrow relational privileges needed by this routine and the
  companion publication routine without changing either to definer rights.
- `public.refresh_merian_reference_images(p_quality_threshold INTEGER DEFAULT 80, p_per_species_limit INTEGER DEFAULT 8, p_dry_run BOOLEAN DEFAULT FALSE, p_species_confidence_threshold DOUBLE PRECISION DEFAULT 0.95)`:
  Internal service-role helper used by `/refresh-merian-reference-images`. It
  selects currently visible Explore posts, unnests all non-empty
  `scans.image_storage_urls`, requires compatible recorded Gemini metrics (or
  historical SQL-null provenance), and requires `image_quality_score >= 80` by
  default. It requires `ai_confidence_score >= 0.95` unless
  `confirmed_species_id` is present; confirmation cannot bypass image-quality
  compatibility. It resolves species via
  `COALESCE(confirmed_species_id, species_id)`, dedupes by
  `(species_id, image_url)`, promotes up to 8 Merian images per species, and
  removes Merian public rows whose source content is no longer visible. Public
  video clips are excluded from Dictionary/reference galleries.
- `public.can_view_explore_author_profile(self_id UUID, target_author_user_id UUID)`:
  Returns whether the target author has a visible Explore profile for the
  requester through either a currently visible Explore post or a visible Field
  Trip profile surface. `set-user-follow` uses this before inserting follows so
  only profile-visible accounts can be followed. Automatic profile-visible
  Backyard Safari enrollment means a known account ID normally passes this gate
  until the unfinished starter is stopped or reset; no endpoint enumerates
  account IDs.
- `public.get_user_follow_state(self_id UUID, target_author_user_id UUID)`:
  Returns `author_user_id`, aggregate `follower_count`, aggregate
  `following_count`, and requester-specific `viewer_is_following`. Counts ignore
  shadowbanned counterpart users and do not expose identities.
- `public.get_explore_author_profile(self_id UUID, target_author_user_id UUID, preview_limit INTEGER)`:
  Returns another author's public profile row only when the target has at least
  one currently visible Explore post or visible Field trip profile surface for
  the requester. The owner may retrieve their own row with zero visible posts so
  recovery status can be presented. It emits public author identity, species
  count, current streak, 52-week heatmap JSON, achievement-progress JSON,
  canonical visible published post count, follower/following counts, requester
  follow state, up to `preview_limit` preview posts, and Field trip summaries.
  Aggregate scan stats are computed from all non-tombstoned scans; follow counts
  are computed from `user_follows`; count and preview both use
  `explore_projected_post_cards(self_id)` and never include unshared,
  tombstoned, media-less, system-quarantined, or non-species-backed posts.
  Backing-scan geoprivacy does not hide an explicitly shared post; the
  post-owned location setting controls public location output. Active Field trip
  summaries include checklist status only and never return scan IDs, media URLs,
  field notes, exact coordinates, public location labels, or private evidence.
  Achievement progress never returns qualifying scan IDs.
- `public.get_explore_author_posts(self_id UUID, target_author_user_id UUID, max_limit INTEGER, before_shared_at TIMESTAMPTZ, before_post_id UUID)`:
  Returns the author's currently visible published Explore posts for the full
  profile library. Rows share the same card projection as the feed, use the same
  visibility filters as `get_explore_author_profile.preview_posts`, and page
  stably on `(shared_at DESC, post_id DESC)`. Each row additionally includes
  nullable `reference_thumbnail_url`, resolved through
  `public_species_first_reference_image_url`, for nonvisual-media thumbnails.
- `public.get_owned_explore_publication_summary(self_id UUID)`: Owner-only
  totals separating active publication intent from canonical visible posts and
  active media recovery. Ordinary callers must have `auth.uid() = self_id`; the
  Edge function derives this ID from the verified session.
- `public.get_explore_publication_health_summary()`: Service-only aggregate
  publication/media-health scope used by deploy smoke tests and monitoring. It
  returns no owner identity or object key.
- `public.field_trip_templates`: Curated Field trip definitions with slug,
  title, region/season/habitat tags, difficulty, Pro/rotating-free access flags,
  active state, optional cover image, estimated duration, and curated guide
  sections.
- `public.field_trip_levels`: Sequential levels for a template. Levels unlock in
  `level_number` order.
- `public.field_trip_checklist_items`: Curated checklist prompts for each level.
  Items support species, scientific-name, taxonomy/group,
  taxonomy-with-one-excluded-family, taxonomy combined with
  ecology/habitat/semantic evidence, habitat/ecology, prompt-text matching, and
  optional curated item-level tips. `taxonomy_excluding_family` treats
  `taxonomy_family` as the excluded family while the remaining populated
  taxonomy ranks stay positive constraints. It was introduced to reject
  `Formicidae` (ants) from Park Pollinators before the active goal was narrowed
  further. `taxonomy_and_signal` requires at least one taxonomy rank, at least
  one ecology/habitat/semantic signal, and all populated constraints to match. A
  compound semantic signal can contain `|`-separated accepted alternatives;
  **Bee or wasp** uses `bee|wasp` together with order `Hymenoptera`. Structured
  guides may provide Where to look, Best conditions, What to notice, and Scan
  safely sections.
- `public.user_field_trips`: Per-user progress rows with start time, current
  level, profile visibility, completion time, and denormalized progress counts.
  Every account receives an active Backyard Safari Level 1 row at profile
  creation; the rollout backfills only accounts without prior state. The
  enrollment row uses the existing profile-visible status, so it can appear in
  the status-only public Field trip summary and satisfy author-profile
  visibility without exposing its private evidence.
- `public.user_field_trip_item_completions`: Idempotent item completion rows
  linking a Field trip item to the saved scan that completed it. Rows are
  written only for caller-owned scans whose capture timestamp belongs to an
  eligible persisted activity period. A unique `(user_field_trip_id, scan_id)`
  index limits the scan to one credit in that outing, while a scan-first
  `(scan_id, user_field_trip_id)` index supports Insight lookup. The same scan
  may still link to one item in several outings.
- `public.field_trip_scan_goal_preferences`: Private scan-keyed live-Capture
  preference with owner, standard outing, and checklist item IDs. It contains no
  media, coordinates, notes, or public evidence. RLS is enabled, all access is
  revoked from `PUBLIC`, `anon`, and `authenticated`, and only `service_role`
  may read or mutate it.
- `public.field_trip_scan_progress_receipts`: Private scan-keyed idempotency
  receipt for the last processed identification revision. It retains the
  validated preference IDs and the complete atomic progress/achievement result
  so post-ingestion retries can recover the original unlock payload after client
  termination. RLS is enabled and only `service_role` may access it.
- `public.field_trip_publications`: Published Field trip snapshot headers with
  user-editable title, optional description, optional AI summary, counts,
  author/template linkage, and optional profile pin position metadata capped at
  3 per author.
- `public.field_trip_publication_items`: Snapshot item rows for published pages.
  These can include species/taxonomy labels and selected snapshot media, but
  they do not make the underlying scans Explore posts.
- `public.field_trip_publication_likes`: Field trip publication likes, separate
  from `explore_post_likes`.
- `public.field_trip_publication_comments`: Field trip publication comments and
  one-level replies, separate from `explore_post_comments`.
- `public.field_trip_activity_notifications`: Field trip-only in-app activity
  rows for publication comments, replies, and followed-author publications.
  These rows are separate from `explore_post_notifications` and never trigger
  APNs, widgets, feed cards, map rows, or `explore_posts`. `type` is checked
  text (`field_trip_comment`, `field_trip_reply`, or
  `field_trip_followed_publication`) rather than a new
  `explore_notification_type` enum value, so the migration can deploy in one
  transaction while keeping Field trip activity separate from push-backed
  Explore notifications.
- `public.field_trip_challenges`: Curated/admin-created seasonal challenge
  definitions linked to a Field trip template. Rows store title, description,
  cover image, start/end timestamps, region/season/habitat tags, normalized
  suggested hashtags, access flags, active state, and sort order.
- `public.field_trip_challenge_participants`: Explicit per-user challenge joins
  with `joined_at`, linked `user_field_trip_id`, current level, completion time,
  badge timestamp, and private/profile visibility flags.
- `public.field_trip_challenge_item_completions`: Challenge-specific item
  completions keyed by participation and checklist item. Rows link to
  caller-owned scans made after `joined_at` and before the challenge `ends_at`;
  they do not retroactively satisfy normal Field trip progress. A unique
  `(participation_id, scan_id)` index limits the scan to one Event credit, with
  a scan-first lookup index for Insight contributions.
- `public.field_trip_challenge_badges`: Completion badge rows for
  non-competitive challenges. Profile-visible badges expose no scan IDs, media,
  exact locations, notes, or private evidence.
- `public.field_trip_challenge_entries`: Published challenge completion
  snapshots. These are distinct from `field_trip_publications` so repeat
  seasonal challenges on the same template do not overwrite normal Field trip
  publication history.
- `public.field_trip_challenge_entry_items`: Snapshot item rows for challenge
  entries, including species/taxonomy labels and selected snapshot media without
  creating Explore posts.
- `public.field_trip_challenge_entry_likes`: Challenge entry likes, separate
  from Explore post likes and normal Field trip publication likes.
- `public.field_trip_challenge_entry_comments`: Challenge entry comments and
  one-level replies, separate from Explore post comments and normal Field trip
  publication comments.
- `public.get_field_trip_catalog(self_id UUID, user_region TEXT, max_limit INTEGER)`:
  Returns active templates with access state, levels, checklist items, and the
  requester's progress. Completed items include their exact private
  `completed_scan_id`; incomplete items return a null evidence link. The
  response includes no media URL.
- `public.get_field_trip_template_detail(self_id UUID, target_template_id UUID, target_slug TEXT)`:
  Returns one catalog-shaped template payload with guide fields, item tips,
  access state, viewer progress, and the same private completion scan link. The
  detail-only progress object also returns the requesting owner's active,
  non-deleted publication ID/timestamp so iOS can distinguish **Private** from
  **Published** without inferring from completion or Community results. Both
  catalog/detail functions are restricted to `service_role`; authenticated
  callers reach them through `/field-trips`, which supplies the verified user
  ID. `20260718043218_expose_field_trip_completion_scan_ids.sql` defines this
  evidence-link contract;
  `20260718051748_expose_field_trip_publication_status.sql` adds the detail-only
  publication status while preserving the same role grants.
- `public.get_field_trip_capture_context(self_id UUID)`: Private service-role
  read model for the visual Scan indicator. Returns only accessible active,
  incomplete, non-hidden standard field trips and unfinished targets from each
  current unlocked level. Field trips order by latest start or item completion,
  and targets use curated checklist order. It reads standard Field trip
  completions only; Seasonal labels and challenge-specific completions are
  excluded, but joining a challenge does not hide the shared underlying standard
  field trip. The payload contains aggregate progress and prompt metadata
  only—never scan IDs, media, location, notes, completed species labels, or
  evidence. Execute is revoked from `PUBLIC`, `anon`, and `authenticated` and
  granted only to `service_role`; the authenticated `/field-trips` Edge action
  supplies the verified user ID. The function uses an empty search path with
  fully qualified objects. Its functional-Pro gate is the private
  `internal.user_has_effective_pro(uuid)` definer. Because the public projection
  remains `SECURITY INVOKER`, migration
  `20260808215410_restore_field_trip_capture_entitlement_helper_access.sql`
  grants that one transitive helper only to `service_role`; `PUBLIC`, `anon`,
  and `authenticated` remain denied. Migration
  `20260808230028_restore_field_trip_capture_context_source_reads.sql` grants
  the same invoker `SELECT` on only its six source relations: `users`,
  `user_field_trips`, `field_trip_templates`, `field_trip_levels`,
  `user_field_trip_item_completions`, and `field_trip_checklist_items`. It adds
  no mutation privilege. The response behavior is defined by
  `20260717213641_preserve_standard_outings_in_capture_context.sql`.
  `20260717224544_retire_forest_edges_outing.sql` deactivates the placeholder
  Forest Edges template, so this read model and other active-template RPCs omit
  it without deleting historical user rows.
- `public.start_field_trip(self_id UUID, target_template_id UUID)`: Explicitly
  starts or unhides the caller's progress row for an accessible Field trip
  template. Backyard Safari is already started for a new account; this routine
  starts other outings and resumes stopped/reset state.
- `internal.auto_enroll_backyard_safari_level_one()`: Deny-by-default
  `public.users` insert trigger that creates Backyard Safari Level 1 and its
  initial private activity period for future signed-in and ghost accounts. It is
  `SECURITY DEFINER` with an empty search path; execute is revoked from
  `PUBLIC`, `anon`, `authenticated`, and `service_role`. The migration preflight
  requires an active accessible Level 1 with at least one checklist item, then
  backfills only users missing a Backyard Safari row. The trigger is named
  `auto_enroll_backyard_safari_level_one_on_user_insert`, and it safely no-ops
  if the curated starter is retired later. Existing stopped, reset, and
  completed rows are never updated or resumed.
- `public.get_field_trip_community_publications(self_id UUID, mode TEXT, target_template_id UUID, user_region TEXT, viewer_habitat_tags TEXT[], viewer_season_tags TEXT[], max_limit INTEGER, before_rank_bucket INTEGER, before_published_at TIMESTAMPTZ, before_publication_id UUID)`:
  Returns visible published completed trips for the Field trips `Community`
  surface. `smart` ranks by followed-author and coarse region/habitat/season or
  template relevance buckets, `following` filters to `user_follows`, and
  `recent` orders reverse chronologically. Pagination is stable on
  `(rank_bucket ASC, published_at DESC, publication_id DESC)`.
- `public.get_recent_field_trip_publications(self_id UUID, user_region TEXT, viewer_habitat_tags TEXT[], max_limit INTEGER, before_published_at TIMESTAMPTZ, before_publication_id UUID)`:
  Compatibility wrapper for `get_field_trip_community_publications(...)` with
  `mode = 'recent'`.
- `public.field_trip_item_matches_scan(...)`: Internal matcher used by progress
  application. It checks species, scientific-name, positive taxonomy/group
  constraints, optional excluded taxonomy family, conjunctive
  taxonomy-plus-signal rules, habitat/ecology, and prompt-text signals against
  the saved scan. An excluded-family match requires a populated scan family so
  missing lineage cannot produce a false positive. A conjunctive match fails
  closed unless it has both kinds of configured evidence and every configured
  constraint matches.
- `public.apply_field_trip_scan_progress_v2(self_id UUID, target_scan_id UUID, preferred_user_field_trip_id UUID, preferred_item_id UUID)`:
  Applies server-authoritative progress for one caller-owned saved biological
  scan. Standard outings must already exist and the scan timestamp must belong
  to an activity period; joined Events use `joined_at` through `ends_at`. An
  unreviewed AI identification must meet its inference tier's Possible-match
  boundary (`Flash >= 0.75`, `Pro >= 0.65`), while an explicit confirmation or
  confirmed correction/resolution overrides the original model score. Exactly
  one current-level match can be credited per outing/Event. A valid visible
  Capture preference wins inside its own standard outing. Otherwise the matcher
  ranks exact species, scientific name, taxonomy from genus through kingdom
  (including excluded-family and taxonomy-plus-signal variants), semantic tag,
  ecology, habitat, curated checklist order, then item ID. The exact active
  objective criteria are maintained in the
  [Field Trips matching contract](../features-and-hardware/25-field-trips.md#active-objective-matching-contract).
  The same scan may still advance several eligible experiences. Reapplication is
  idempotent. While an experience remains unfinished, identification correction
  can move or remove credit in the original credited level and recompute the
  earliest incomplete level; completed experiences are immutable for normal
  identification corrections. Evidence-policy invalidation is the exception.
  Migration `20260722195453_exclude_ants_from_bee_wasp_goal.sql` performs a
  one-time correction of ant-backed **Bee or wasp** completions, reopens
  affected standard/Event progress, clears derived receipts/preferences and
  badges, and hides any now-invalid completion publication until the goal is
  legitimately completed again.
  `20260722211636_tighten_field_trip_goal_matching.sql` performs the equivalent
  repair for other corrected active goals, including Butterfly, Spider,
  flowering/fruiting plants, animal ecology goals, wild plants, and Meadow
  plant. `20260730023042_gate_field_trip_progress_by_confidence.sql` removes
  prior weak-unreviewed credit and repairs its derived progress/publication
  state while retaining selected-goal preferences for later confirmation. Future
  confidence, inference-tier, or confirmation downgrades run the same repair
  even after completion: affected standard/Event progress reopens, Event badges
  are cleared, and completion publications/entries are soft-deleted. Its
  migration-time repair is bounded by a ten-second lock timeout and five-minute
  statement timeout. Responses preserve current and credited-level counts and
  may add `removed_item_ids`.
- `public.field_trip_scan_identification_is_eligible(ai_confidence_score DOUBLE PRECISION, inference_tier TEXT, confirmed_species_id UUID, user_confirmed_identification BOOLEAN)`:
  Internal immutable evidence-policy helper. It accepts a resolved or explicitly
  confirmed identification, Flash confidence at or above `0.75`, or Pro
  confidence at or above `0.65`; a missing/unknown tier uses the stricter Flash
  boundary. Null and out-of-range scores fail unless confirmation overrides
  them. Execute is denied to `PUBLIC`, `anon`, `authenticated`, and
  `service_role`.
- `public.field_trip_scan_evidence_is_eligible(candidate public.scans)`: Private
  stable invoker used by both progress wrappers. Requires a non-tombstoned,
  non-explicitly-non-biological scan with resolved effective taxonomy, excludes
  Human taxonomy/overrides and unresolved names. Automatic score credit also
  requires `internal.identification_metrics_are_gemini_compatible`; explicit
  confirmation bypasses that metric gate and the scalar confidence threshold,
  but cannot override the subject guard. Execute is denied to all API roles.
  Migration `20260924062640_gate_field_trip_progress_by_subject.sql` adds the
  override to the atomic revision/update trigger and repairs affected historical
  credit/receipts using the existing reconciliation helpers with ten-second lock
  and five-minute statement timeouts. Valid receipts and selected-goal
  preferences are preserved. The later
  `20260927004054_qualify_identification_metrics_by_provenance.sql` migration
  adds provenance-aware eligibility, includes provenance changes in the update
  trigger, and reconciles newly ineligible credit and receipts through the same
  locked atomic path with five-second lock and five-minute statement timeouts.
- `public.remove_ineligible_field_trip_scan_progress(self_id UUID, target_scan_id UUID)`
  and
  `public.remove_ineligible_field_trip_challenge_scan_progress(self_id UUID, target_scan_id UUID)`:
  Internal reconciliation helpers called only from the database-owned progress
  wrappers. They delete ineligible completion rows, reopen the earliest
  incomplete level, and withdraw completion-derived publication/Event artifacts.
  Execute is denied to every API role, including `service_role`.
- `public.apply_field_trip_scan_progress(self_id UUID, target_scan_id UUID)`:
  Compatibility wrapper that calls V2 without a preference, preserving older
  Edge/client behavior.
- `public.apply_field_trip_scan_progress_atomic(self_id UUID, target_scan_id UUID, preferred_user_field_trip_id UUID, preferred_item_id UUID)`:
  Transactional Edge-owned entry point. It locks the caller-owned scan, returns
  a matching scan-revision receipt when available, otherwise applies standard
  outing and joined Event progress, persists the validated preference, evaluates
  the first Field trip achievement, and writes the receipt in the same
  transaction. Confidence, inference tier, and explicit confirmation are part of
  the scan revision, along with `user_identification_override` and the derived
  metric-compatibility decision. Any error rolls back every component.
  Scan-ingestion and evidence-changing correction triggers call this function;
  the Edge progress action calls it again to retrieve the response for
  notifications.
- `public.get_first_field_trip_achievement_progress(self_id UUID)`: Private
  `SECURITY INVOKER` achievement projection executable only by `service_role`.
  The repair migration adds that role's missing read access to
  `user_field_trips`, `field_trip_templates`, and
  `field_trip_challenge_participants`, the three source tables required by this
  function. Existing client-table access remains governed by each table's
  original grants and RLS policies; API roles cannot execute this projection.
- `public.get_field_trip_scan_contributions(self_id UUID, target_scan_id UUID)`:
  Private service-role-only read model returning every standard outing/Event
  credit owned by one saved biological scan. Rows contain source and routing
  IDs, labels, credited item/level counts, completion state, and artwork inputs;
  they exclude media, storage URLs, coordinates, place labels, and notes.
  Execute is revoked from `PUBLIC`, `anon`, and `authenticated`.
- `public.get_field_trip_profile_summaries(self_id UUID, target_author_user_id UUID, max_limit INTEGER)`:
  Returns active status-only, pinned published, and general published Field trip
  summaries visible to the requester. Pinned publications are omitted from the
  general published list.
- `public.set_field_trip_pinned_publications(self_id UUID, publication_ids UUID[])`:
  Replaces the caller's pinned published Field trips, preserving supplied order
  and rejecting more than 3 publication IDs.
- `public.can_view_field_trip_publication(self_id UUID, target_publication_id UUID)`:
  Returns whether the requester may view a published Field trip after
  publication state, shadowban, and block checks.
- `public.publish_field_trip(self_id UUID, target_user_field_trip_id UUID, title TEXT, description TEXT, ai_summary TEXT)`:
  Publishes a completed trip into Field trip publication tables without writing
  `explore_posts`, map points, APNs, widgets, or normal Explore post
  notifications. Publication item materialization uses the ID returned by the
  publication upsert. V3 followed-author publication activity is stored only in
  `field_trip_activity_notifications`.
- `public.get_field_trip_publication_detail(self_id UUID, target_publication_id UUID)`:
  Returns a visible Field trip publication detail payload.
- `public.get_field_trip_comments(self_id UUID, target_publication_id UUID, max_limit INTEGER, after_created_at TIMESTAMPTZ, after_comment_id UUID)`:
  Returns paginated Field trip comments using the Explore comment-shaped client
  DTO.
- `public.get_field_trip_challenges_catalog(self_id UUID, user_region TEXT, max_limit INTEGER)`:
  Returns curated seasonal challenges with schedule status, access state,
  suggested hashtags, aggregate counts, and the requester's participation
  summary.
- `public.get_field_trip_challenge_detail(self_id UUID, target_challenge_id UUID, target_slug TEXT, entries_limit INTEGER)`:
  Returns one challenge with linked template guide context, schedule, counts,
  viewer progress, badge state, and initial published challenge entries.
- `public.join_field_trip_challenge(self_id UUID, target_challenge_id UUID)`:
  Idempotently joins a live accessible challenge, starts or continues the linked
  Field trip, and creates/returns the separate participant row.
- `public.apply_field_trip_challenge_scan_progress(self_id UUID, target_scan_id UUID)`:
  Applies challenge progress for a caller-owned scan when the user joined the
  live challenge before the scan and the scan falls before the challenge ends.
  It returns `challenge_updates` payloads for V4 clients and the same optional
  credited-level/count fields as standard progress. Its signature, security
  context, and execute permissions remain unchanged by the credited-progress
  migrations.
- `public.get_field_trip_challenge_hashtags_for_scan(self_id UUID, target_scan_id UUID)`:
  Returns normalized suggested hashtags for challenge items completed by a scan,
  for optional Explore composer suggestions only.
- `public.get_field_trip_challenge_publications(self_id UUID, target_challenge_id UUID, max_limit INTEGER, before_published_at TIMESTAMPTZ, before_entry_id UUID)`:
  Returns visible published challenge entries with stable
  `(published_at DESC, entry_id DESC)` pagination and Field trip block/shadowban
  checks.
- `public.publish_field_trip_challenge_entry(self_id UUID, target_participation_id UUID, entry_title TEXT, entry_description TEXT)`:
  Publishes or updates a completed challenge participation into challenge entry
  snapshot tables without writing Explore posts, maps, widgets, APNs, prizes,
  leaderboards, or automatic hashtags.
- `public.get_field_trip_challenge_entry_detail(self_id UUID, target_entry_id UUID)`:
  Returns a visible challenge entry detail payload.
- `public.get_field_trip_challenge_entry_comments(self_id UUID, target_entry_id UUID, max_limit INTEGER, after_created_at TIMESTAMPTZ, after_comment_id UUID)`:
  Returns paginated challenge entry comments using the compact Explore
  comment-shaped client DTO.
- `public.get_field_trip_challenge_badges(self_id UUID, target_author_user_id UUID, max_limit INTEGER)`:
  Returns profile-visible completion badges for public profile modules.

All public-schema `SECURITY DEFINER` functions whose names contain `field_trip`
or `challenge` are Edge-owned. Execute is revoked from `PUBLIC`, `anon`, and
`authenticated` and granted only to `service_role`; the Edge handler derives
`self_id` from its verified session rather than accepting client-owned identity.
Trigger functions use the same least-privilege ACL and are invoked by
PostgreSQL, not direct RPC callers.

- `public.get_explore_comments(self_id UUID, target_post_id UUID, max_limit INTEGER, after_created_at TIMESTAMPTZ, after_comment_id UUID)`:
  Returns visible public comments for one Explore post. Rows are ordered on
  `(created_at ASC, comment_id ASC)`, filter soft-deleted, moderated, hidden, or
  blocked authors, expose viewer capability flags for delete/moderate/report
  actions, and include `author_avatar_url` from
  `public.users.public_avatar_url`. Paging is cursor-based so long threads do
  not skip or duplicate comments while loading more.
- `public.get_explore_map_posts(self_id UUID, north_latitude DOUBLE PRECISION, south_latitude DOUBLE PRECISION, east_longitude DOUBLE PRECISION, west_longitude DOUBLE PRECISION, max_limit INTEGER)`:
  Returns privacy-safe map rows for the current visible bounds. The projection
  joins `explore_posts`, `scans`, `users`, and `species_dictionary`, emits
  `coordinate_visibility = exact|obscured`, filters unshared posts,
  media-cleared scans, shadowbanned authors, both directions of blocking, and
  any non-open post `location_sharing`. It reads post-owned public coordinates
  from `explore_posts.public_latitude` / `public_longitude` and returns the
  scrubbed `explore_posts.public_location_label`; it does not derive map output
  from exact GPS or raw semantic location fields at read time.
- `public.get_explore_notifications(self_id UUID, max_limit INTEGER, before_updated_at TIMESTAMPTZ, before_notification_id UUID)`:
  Returns the owner's in-app Explore activity feed. Like rows are aggregated,
  comment rows are filtered against comment soft deletes and both-direction user
  blocks, follow rows are validated against the active `user_follows`
  relationship, Community rows include `community_request_id` and request/taxon
  display fields, and `recent_actor_names` preserves the server-side actor order
  from `recent_actor_ids`. Follow rows have `post_id = NULL` and are
  informational only; Field trip rows have `field_trip_publication_id` and route
  to Field trip publication detail. Paging is stable on
  `(updated_at DESC, notification_id DESC)` so new activity does not cause
  duplicates while the sheet paginates.
- `public.get_unread_explore_notification_count(self_id UUID)`: Returns the
  unread bell badge count for visible Explore notifications and Field trip
  in-app activity rows.
- `public.mark_explore_notifications_read(self_id UUID)`: Marks all of the
  viewer's Explore notification and Field trip activity rows as read. The iOS
  client calls this only after a successful notifications fetch.
- `public.get_explore_push_notification_payload(target_notification_id UUID)`:
  Internal push-delivery projection used by `send-push-notification`. It filters
  hidden/unshared/blocked activity the same way the in-app feed does and returns
  APNs-safe actor names plus comment body text or Community request/taxon
  display fields for one pushable notification row. Follow notifications are
  skipped before push dispatch and have no post payload.
- `public.reparent_user_follows(ghost_id UUID, target_user_id UUID)`: Legacy
  service-role-only helper retained for deployment compatibility. Authenticated
  execution is revoked; the atomic Ghost merge now resolves follow conflicts
  inside its private transaction.
- `public.repair_community_request_ownership_for_user(target_user_id UUID)`:
  Repairs existing Ask the Community rows whose `requested_by` no longer matches
  the owner of their backing `scans` row. This keeps the Identify Yours filter,
  owner-only actions, and account-merge cleanup aligned after legacy ghost
  ownership drift.

These RPCs intentionally avoid raw auth metadata and private scan-only fields.
Feed/detail/notification reads avoid coordinates entirely, while
`public.get_explore_map_posts(...)` and non-owned Nearby matching read only
post-owned public coordinates from `explore_posts`. Spatial result sets require
post-level `location_sharing = 'open'`; `coordinate_visibility = obscured` is
reserved for open posts whose public coordinates are rounded by species-safety
or uncertainty rules. Together these RPCs allow Explore to reuse safe species
visuals such as taxonomy and habitat/distribution cards without mounting the
private Insight `InferenceEngine`.

### `00007_auto_purge_nonbio_cron.sql` (Lifecycle Sync)

Configures the automated garbage collection pipeline using `pg_cron` and
`pg_net`. Schedules an HTTP POST to the `/functions/v1/auto-purge-nonbio` Deno
node at 03:00 UTC, authenticating with the effective server key from
`vault.decrypted_secrets`. Migration
`20260727013416_future_proof_server_key_boundaries.sql` upgrades the persisted
job to key-format-aware headers: current opaque keys use `apikey` only and
legacy service-role JWTs use matching `apikey` and Bearer transport. The job
invokes the bounded retention selector. The selector generation-locks and
revalidates expired `is_biological_subject = false` rows before inserting
private permanent deletion fences; the independent five-minute
`reconcile-scan-deletions` worker owns all Cloudflare R2 and row erasure.
`public.request_nonbiological_scan_retention_deletions(integer)` is a
fixed-empty-search-path `SECURITY DEFINER` routine executable only by
`service_role`; it performs its own service-role authorization and has no API
role grant.

### `20260513070000_add_species_content_refresh_worker_schedule.sql`

Adds `public.replace_species_reference_images(...)` and schedules the
`refresh_species_content_hourly` `pg_cron` job. The job posts to
`/functions/v1/refresh-species-content` at minute 17 every hour using the
effective server key from the compatibility-named Vault/current-setting slot and
a small `{ "limit": 25 }` body. The Edge worker consumes
`get_species_content_refresh_queue(...)`, refreshes externally authoritative
species fields, and leaves model/curation-backed fields untouched until
dedicated tooling exists.

### `20260513080000_add_merian_reference_image_refresh.sql`

Adds `merian` as a reference-image source, the private
`species_reference_image_merian_sources` provenance table,
`public.refresh_merian_reference_images(...)`, Merian-first public ordering, and
the `refresh_merian_reference_images_hourly` cron job. The job posts to
`/functions/v1/refresh-merian-reference-images` at minute 37 every hour with
`{ "quality_threshold": 90, "per_species_limit": 8 }`.

### `20260514110000_add_species_confidence_gate_to_merian_reference_images.sql`

Adds private species-confidence provenance fields to
`species_reference_image_merian_sources`, replaces
`public.refresh_merian_reference_images(...)` with a confidence-aware helper,
and reschedules the hourly cron payload with
`{ "quality_threshold": 90, "species_confidence_threshold": 0.95, "per_species_limit": 8 }`.
AI-resolved scans must meet both the image-quality and species-confidence gates;
confirmed-species scans may qualify through `confirmed_species_id` while still
recording their raw AI confidence privately.

### `20260617120000_lower_merian_reference_image_quality_threshold.sql`

Lowers the current Merian reference-image quality threshold to
`image_quality_score >= 80`, updates the SQL helper default, and reschedules the
hourly cron payload with
`{ "quality_threshold": 80, "species_confidence_threshold": 0.95, "per_species_limit": 8 }`.

### `20260719023147_suppress_european_wildcat_roadkill_image.sql`

Suppresses iNaturalist media `605615444`, surfaced through GBIF occurrence
`5938154750`, without removing the European wildcat species row. The migration:

- deletes matching `species_reference_images` rows;
- removes matching entries from `species_dictionary.reference_image_url` while
  preserving permitted source order;
- replaces `public.public_species_reference_image_urls(...)` and
  `public.public_species_first_reference_image_url(...)` with filtered versions
  so normalized and legacy projections promote the next permitted image; and
- installs `public.suppress_blocked_species_reference_image()` plus its
  normalized-table trigger to silently reject future exact-path writes.

The Edge and iOS helpers intentionally mirror this migration. This is not a
general media classifier or a taxon-wide block. A future outlier requires a new
forward migration and matching server/iOS policy tests; never edit this applied
migration to add another ID.

## Internal administration, reporting, and AI usage

Migration `20260719161112_add_internal_admin_foundation.sql` introduces a
private, non-exposed `internal` schema plus two service-owned public tables.
`PUBLIC`, `anon`, and `authenticated` have no direct access to the internal
schema, `user_reports`, or `ai_usage_events`. Browser access is limited to the
explicitly granted admin RPC wrappers documented in
[`05-api-contracts.md`](./05-api-contracts.md).

### `user_reports`

One intake row is retained per reporter/target pair:

- `id UUID PRIMARY KEY`
- `reporter_user_id UUID NOT NULL` → `public.users(id)` with cascade delete
- `reported_user_id UUID NOT NULL` → `public.users(id)` with cascade delete
- `reason TEXT NOT NULL`: `Spam`, `Harassment`, `Impersonation`,
  `Inappropriate profile`, or `Other`
- `details TEXT`: optional, at most 1,000 characters
- `status TEXT NOT NULL`: `PENDING_REVIEW`, `DISMISSED`, or `ACTIONED`
- `created_at`, `updated_at TIMESTAMPTZ NOT NULL`

The table rejects self-reports and has a unique constraint on
`(reporter_user_id, reported_user_id)`. `/report-user` upserts evidence without
writing `status`, preserving terminal moderation state. An insert trigger
attaches the row to a grouped private `user` review case.

### `ai_usage_events`

Append-only source of truth for internal AI analytics:

- Identity/time: `id`, `occurred_at`, nullable `user_id`, `created_at`
- Classification: `operation`, `model`, `effective_plan`, `input_modality`,
  `outcome`
- Tokens: `prompt_tokens`, `cached_tokens`, `candidate_tokens`,
  `thinking_tokens`, `tool_tokens`, `total_tokens`
- Modality detail: `prompt_tokens_by_modality JSONB`
- Durable linkage: nullable `scan_id`, `conversation_id`, `message_id`,
  `source_type`, and `source_id`
- Coverage: `is_backfilled`, `coverage_scope` (`complete`, `primary_only`, or
  `partial`)
- Estimate: `estimated_cost_microusd`, `pricing_version`
- Non-content extension data: `metadata JSONB`

`effective_plan` is `free`, `pro_paid`, `pro_complimentary`, historical
`pro_trial`, or `unknown`; `input_modality` is `text`, `image`, `audio`,
`video`, `mixed`, or `unknown`; `outcome` is `success`, `refusal`, `error`, or
`unknown`. Token/cost values are nullable but cannot be negative.

Despite its legacy column name, `prompt_tokens_by_modality` stores the complete
normalized modality breakdown:

```json
{
  "prompt": { "text": 120, "image": 258 },
  "cached": { "text": 40 },
  "candidates": { "text": 80 },
  "tool": {}
}
```

Missing Gemini detail arrays normalize to empty objects; no prompt or response
content belongs in this field. New primary scan events copy model/provider and
bounded execution references from saved `identification_provenance` into the
existing model/metadata fields; only absent legacy provenance infers Gemini from
tier. `ai_attribution` distinguishes recorded provenance from that fallback.
Historical rows remain unchanged. The legacy pricing writer requires the Gemini
usage contract, a known modality, prompt/candidate counts and consistent cached
counts. An unsupported provider (even with a Gemini model name), usage mapping
or tariff retains a null estimate/version. Provider attribution survives account
anonymization without identifying linkage.

The unique key `(source_type, source_id, operation)` makes durable retries and
backfills idempotent. Indexes cover event time, operation/time, scan, and
user/time. An append-only trigger rejects arbitrary updates/deletes; the account
deletion trigger may clear identifying linkage while preserving anonymous
aggregates. Ghost-profile merge is the other narrowly authorized ownership
rewrite: transaction-local source/target settings permit changing only
`user_id`, and the migration updates this ledger explicitly. The table
intentionally has no `auth.users` foreign key; an `ON DELETE SET NULL` action
would reach the append-only trigger outside the account-deletion trigger's
authorized anonymization context.

### Primary identification attempt accounting

Migration `20260927230801_account_identification_invocations.sql` adds
`internal.identification_invocations` and `internal.ai_native_token_prices`.
Both have RLS and no direct API-role grants. The current primary
`identify-multimodal` route uses this owner for every supported input and
provider; compatibility routes and other AI operations keep their previous
writers and coverage limits.

`commit_identification_invocation(uuid,uuid,uuid,integer,jsonb)` is
service-only. It checks the owner, current quota lease/generation, immutable
input assignment and bounded V1/V2 execution provenance. In one transaction it
commits quota and creates one witness per reservation/generation. Only the first
call returns `may_dispatch=true`; a duplicate returns the existing UUID with
false. An ambiguous response grants no dispatch authority. The witness means a
call **may have been dispatched**, since a worker can stop between commitment
and network execution. No accounting routine grants retries or refunds.

`complete_identification_invocation(uuid,uuid,uuid,text,jsonb)` validates the
owner and hashed lease, then appends one `ai_usage_events` record with source
type `identification_invocation`. It accepts only bounded native counters and
processing-tier facts. It retains the admitted provider/model/binding, exact
execution configuration, input profile, tier and original commitment time.
`success` means a provider draft was returned; it does not prove that downstream
validation or observation persistence succeeded. Refusals, invalid output,
operational failure and unknown execution are recorded independently of scan
persistence. Missing units and prices remain null.

The private minute cron `reconcile_identification_usage` processes at most 1,000
witnesses per pass using `FOR UPDATE SKIP LOCKED`. After five minutes without a
report it appends one `unknown`, unpriced event at the original commitment time.
A late callback returns that existing event without replacing it or dispatching
another call. This bounds accounting lag but cannot recover missing provider
usage. Quota pruning never cascades into these records. Completed witnesses are
pruned in batches after 30 days; usage events retain the existing ledger policy.

New scan writes set only the content-free
`llm_usage_metadata.accounting_contract=identification_invocation_v1` marker.
The scan trigger requires a matching witness or invocation event and skips its
legacy success write. This remains idempotent after witness retention. Older
bundles omit the marker and retain their previous scan-trigger accounting.
Account deletion locks/settles pending witnesses before the existing event
anonymizer, then clears user, scan, reservation and lease-hash linkage. The
controlled Ghost merge reparents witnesses with usage events.

Native tariffs are scoped by provider, model, usage contract, actual service
tier, endpoint profile, modality and input ceiling. Database range exclusion
prevents overlapping effective periods. The exact tariff is frozen before OpenAI
dispatch; no effective tariff means no commitment or provider call. The initial
photo tariff uses Standard global `gpt-6-sol`, at most 272,000 input tokens,
effective 2026-09-27 23:08:01 UTC: $2 input, $0.20 cached read, $2.50 cache
write and $10 output per million tokens. Cache read/write are disjoint parts of
input; output already includes reasoning. Sources reviewed September 27:
[OpenAI model pricing](https://developers.openai.com/api/docs/models/gpt-6-sol)
and
[cache semantics](https://developers.openai.com/api/docs/guides/prompt-caching).

Pricing requires reported input/read/write/output counts, zero tool usage,
consistent counts, the exact returned model and actual `default` service tier.
Unsupported context, tiers, tools or unknown counts stay unpriced. Regional,
Batch/Flex/Fast, taxes, credits and discounts are outside this tariff. Existing
Gemini estimate semantics and historical estimates are unchanged. This is cost
estimation, not invoice reconciliation.

### `internal.ai_quota_policies`, counters, and reservations

Migration `20260723160229_enforce_server_ai_quotas.sql` adds four private
tables. `PUBLIC`, `anon`, `authenticated`, and `service_role` have no direct
table privileges; Edge code reaches them only through reviewed service-role
definer RPCs.

- `internal.ai_quota_policies`: one row per `(operation, effective_plan)`.
  Stores enabled/allowed state, allowlisted model, policy version, daily bucket
  and limit, plus shared per-user and per-IP rate bucket/window/limit.
- `internal.ai_quota_counters`: atomic counter keyed by scope, HMAC/user key,
  logical bucket, and fixed window start. Conditional UPSERT prevents a
  read-then-increment race at the limit.
- `internal.ai_quota_reservations`: one idempotent row per
  `(user_id, operation, request_id)`. Captures `reserved`, `committed`,
  `failed`, or `refunded` state; attempt/refund/stale-recovery counts;
  `lease_token` and `lease_expires_at`; effective/raw tier; entitlement and
  policy versions; selected model; and daily remaining after reservation. The
  complimentary extension adds nullable `original_analysis_id`, nullable
  `complimentary_client_scan_id`, nullable `client_protocol`, and
  `flash_fallback_used`. A complimentary link must equal the original analysis
  UUID; Flash fallback is valid only for a free primary scan operation.
- `internal.ai_quota_reservation_counters`: temporary links from a live
  reservation to each counter it consumed. Refund locks the reservation,
  decrements these counters once in the same daily/user/IP lock order used by
  reservation, removes zero rows, then removes the links.

Migration `20260926142824_bind_identification_quota_to_provider.sql` adds two
private, RLS-enabled tables with no direct API-role grants:

- `internal.identification_provider_bindings`: one reviewed assignment per exact
  `(operation, effective_plan, model, policy_version, input_profile)` after
  migration `20260926174645_add_identification_input_routing.sql`. Only enabled,
  allowed existing identification policies seed
  Gemini/baseline/Gemini-permission rows. A new policy version or assignment
  requires an explicit matching catalog row. The quota-model constraints remain
  Gemini-only; the dormant connection adds a separately constrained execution
  model. Migration `20260926200227_add_identification_client_compatibility.sql`
  adds a bounded `minimum_client_protocol`, defaulting to zero for every current
  Gemini row. Zero adds no route-specific cutoff to the existing global
  entitlement gate.
- `internal.identification_provider_attempts`: one insert-only application
  snapshot per `(reservation_id, attempt_count)`, including operation, plan,
  model, policy version, provider, binding and processor permission. The later
  routing migration adds a nullable complete-input profile; historical snapshots
  stay null. The compatibility migration adds nullable `minimum_client_protocol`
  and `accepted_client_protocol` snapshots; historical values remain unknown.
  Recognized original-client protocols are currently limited to 1–3. A fresh
  metered retry adds a generation instead of rewriting previous evidence. The
  reservation foreign key cascades deletion under its existing retention and
  account-cleanup rules. This is quota-attempt evidence, not permanent scan
  provenance or a complete prompt/generation fingerprint.

`reserve_identification_quota` has compatible eight-argument legacy admission,
nine-argument complete-input admission, and a ten-argument recipient-expectation
overload added by `20260926213316_add_identification_recipient_preflight.sql`.
The complete-input paths choose the private profile binding and save its
assignment in the quota transaction. The tenth argument can only deny a fresh
assignment that differs from the expected recipient; `recovery_only` always
denies fresh inference. A mismatch raises `ai_identification_preflight_changed`
and rolls back the complete transaction. Live/committed duplicates remain
non-dispatchable and do not apply the expectation to a new catalog row. All
three overloads are allowlisted only to `service_role`; the earlier signatures
and return shapes are preserved. Every current route is Gemini. Legacy catalog
rows use `legacy_v1`; new rows distinguish the three compatibility
representations plus six primary text/photo/audio/video combinations. No API
role can read or write either table directly.

The prepared
[3 October photo return](../rfcs/identification-gemini-photo-return-2026-10-03.md)
restores only new still-photo catalog assignments to Gemini, with
`provider_model = NULL` and identification minimum zero. Existing quota-model
selection, entitlement minima and immutable attempt/result snapshots remain
unchanged. This source migration is not evidence of hosted application.

Migration `20260927175708_prepare_openai_photo_routing.sql` adds nullable
`provider_model` to bindings and attempts. NULL is valid only for the exact
Gemini tuple and uses that saved quota `model`. The exact OpenAI photo tuple
requires `gpt-6-sol`, its OpenAI recipient and minimum identification capability
4 (accepted readers 4 or 5 after the primary-resolution migration). Binding
keys, quota policies and current assignments remain unchanged. Photo-only model
selection therefore does not change audio/video/content quota policy.

The same migration adds binding `minimum_identification_protocol` (0 or 4), and
attempt minimum/accepted capability snapshots (historical NULL remains unknown).
The primary-resolution forward migration recognizes accepted claims 4 and 5
while retaining all binding minima and the exact existing OpenAI tuple at
minimum 4. It neither rewrites prior attempts nor admits a new minimum-5
producer. The new eleven-argument service reservation snapshots the selected
execution model and capability atomically, returns the saved execution model,
and retains all quota-model/policy invariants. The new six-argument
authenticated preflight returns the separate capability minimum. Old ABIs cannot
freshly admit an alternate provider. Private `require_identification_capability`
scopes internal replay proof to the original
owner/operation/observation/profile/current attempt; worker headers cannot
upgrade missing proof. Entitlement protocol stays 1–3.

The scan usage trigger remains the single successful primary ledger writer.
OpenAI uses `openai_responses_tokens_v1` and retains bounded native output and
cache-write counts in event metadata from `llm_usage_metadata`. Reported cached
counts are stored in `llm_cached_tokens`; absent units remain NULL. Even
entirely missing OpenAI usage creates one unpriced event. No new tariff,
historical rewrite, or failed-attempt ledger owner is introduced.

The routing migration extracts the established four- and eight-argument quota
algorithms into ungranted `internal.reserve_ai_quota_core` invoker overloads.
They retain service-role guards, entitlement/user/reservation/counter locking,
lease fencing and accounting; they do not choose a processor or grant consent.
Both public `reserve_ai_quota` signatures remain service-only, preserve their
Gemini gate and delegate to these cores. The new identification overload selects
an exact binding, checks its client compatibility, and calls
`internal.require_identification_processor_consent(uuid,text)` in the same
transaction. The recipient wrapper delegates to the consent ledger and preserves
OpenAI's distinct denial code. Missing binding, incompatible client or denied
recipient rolls back all quota and complimentary-hold effects. Consent never
changes the selected assignment.

The ungranted invoker `internal.require_identification_client_protocol` accepts
only recognized original-client capability claims as evidence. A nonzero binding
minimum rejects missing, older or unsupported proof with
`client_update_required`. An internal worker header is never proof: fresh
internal replay requires the original reservation for the same owner, operation,
request/original-analysis UUID and current attempt, with the same saved input
profile. Its immutable accepted protocol must satisfy the new binding. The
reservation-level `client_protocol` field cannot substitute for this attempt
evidence. Unknown legacy proof remains admissible only where the binding minimum
is zero. This gate neither authenticates a binary nor grants processing
permission.

The recipient helper preserves Gemini's causal stream-head behavior. Since
`20260926150509_add_independent_openai_consent_stream.sql`, OpenAI proof
requires its all-version latest event to grant disclosure `2026-09-26`, with
adult and Terms `2026-08-03` receipts. It ignores Gemini grants and legacy
rollout compatibility, and denies unknown recipients. This helper does not widen
the Gemini-only model or binding constraints.

A live or committed replay keeps its saved assignment and never consults a new
binding. If the old reservation has no snapshot, assignment fields remain null
and Edge returns the existing non-dispatchable replay. New metered attempts may
use current model/policy but cannot change an already recorded complete-input
profile under the same reservation. Missing historical profiles are never
backfilled. Live/committed quota replays do not apply a new compatibility
minimum; completed result and status recovery remain outside fresh admission.
Old workers remain compatible through their legacy routing lane. Future protocol
expansion must coordinate accepted maxima in Edge, SQL and the attempt
constraint before a new app advertises it. Do not raise the global entitlement
minimum to activate a provider; doing so could block older clients'
completed-result replay. See the
[compatibility implementation record](../rfcs/identification-provider-client-compatibility-2026-09-26.md)
for the remaining activation requirements.

Migration `20260809155517_add_scan_admission_preview.sql` exposes one narrow
authenticated RPC, `public.get_my_scan_admission_preview(boolean)`, over this
private state. It binds the lookup to `auth.uid()`, resolves the prospective
paid → complimentary → Flash plan, and returns `allowed`,
`daily_quota_exhausted`, or `pro_required` plus the applicable daily limit and
remaining count. It is intentionally read-only and does not create a hold,
counter increment, or reservation. Only `authenticated` has execute privilege;
the later service-only reservation remains authoritative.

Migration `20260926213316_add_identification_recipient_preflight.sql` adds
`get_my_identification_preflight(text,text,boolean,uuid,integer)`, executable
only by `authenticated`. It uses `auth.uid()` with no target-account argument.
This separate read-only recipient preview first applies the global protocol
gate, then identifies caller-owned live/committed recovery. For fresh work it
resolves the complete-input binding using the prospective plan, including
held/consumed funding for that exact scan. It reports recipient, compatibility
and permission readiness; it never creates or modifies admission, consent or
usage state. It is not a quota-availability check. Profile/Flash hints are not
trusted dispatch evidence. The final Edge request independently derives its
shape. An expectation alone uses the denial-capable ten-argument reservation;
capability-aware requests and internal retries use the eleven-argument ABI.
Headerless internal retries supply no capability claim or recipient expectation;
only the original saved attempt can establish capability. The native preflight
caller uses the capability-aware six-argument overload; legacy clients retain
this five-argument contract. The
[API contract](./05-api-contracts.md#assigned-recipient-preflight) defines the
closed result and header shapes.

The database shape is intentionally independent from iOS reachability. The
client gives this advisory read a two-second, no-wait/no-retry transport bound.
Only a classified URL transport failure may select a locally eligible queue-only
route, which creates no foreground provider attempt; malformed,
authentication/TLS, and server failures stay blocked. Replay still reaches the
service-only reservation below, so a local connectivity fallback cannot grant or
spend quota.

`reserve_ai_quota(uuid,text,uuid,text,uuid,boolean,integer,boolean)` locks the
user before quota or ledger rows, serializes an identical request key, resolves
paid Pro → complimentary Pro → free under the rollout fence, and consumes all
applicable counters atomically. The final boolean is true only for authenticated
internal replay; it bypasses the public protocol fence but does not bypass
ownership, analysis linkage, entitlement, quota, or settlement.
`finalize_ai_quota_reservation(...)` requires the current per-attempt fencing
token and performs an idempotent commit/fail/refund transition. Committed
provider failures retain their consumed counters but may be reserved as a newly
metered retry; stale callbacks with an older token are rejected. Both public
RPCs use `SECURITY DEFINER SET search_path = ''`, call
`internal.require_service_role()`, and are allowlisted only to `service_role`.
`internal.refund_expired_ai_quota_reservations()` uses `FOR UPDATE SKIP LOCKED`
every five minutes to refund abandoned `reserved` attempts after their
ten-minute lease without racing an active finalizer.
`internal.prune_ai_quota_state()` runs hourly and uses cleanup indexes on
terminal reservation update time and counter window start to delete bounded
batches of old state and unreferenced counters; it never drops a live
reservation without first releasing its counters. Migration
`20260729200000_harden_media_abandoned_scan_recovery_proof.sql` exempts only
exact failed/committed normal and replay scan-identification reservations while
their owner/scan job remains unresolved
`failed_terminal / media_reconciliation_abandoned`. These rows are durable
chronological recovery/security authority for older library items: the latest
row can support or veto recovery according to matching dead-letter lineage.
Refunded attempts and unrelated terminal reservations retain the ordinary 30-day
limit; recovery or explicit operator resolution also returns the exact authority
rows to normal pruning.

### Complimentary entitlement rollout and lifetime usage

Migrations `20260802235833_three_complimentary_pro_scans.sql` and
`20260803181936_add_reservation_safe_entitlement_protocol.sql` add the following
current entitlement state:

- `public.users.complimentary_entitlement_epoch`: protected mutation epoch.
  Hold, settlement, and merge routines increment it; the existing trigger then
  advances the account's monotonic `entitlement_version`. Browser roles cannot
  update it.
- `internal.entitlement_rollout_config`: one owner-only `current` row containing
  `legacy_trial`/protocol `0` or `complimentary`/protocol `2` or `3`, fixed
  grant `3`, and monotonic `mode_version`. Protocol 2 is the dual-mode rollout
  state; protocol 3 requires reservation-safe clients. The migration inserts
  legacy mode so schema deployment alone cannot strand older clients.
- `internal.complimentary_scan_usage`: private ledger keyed by
  `(user_id, client_scan_id)`, with `held`, `consumed`, or `released` state;
  hold/settlement times; validated `settlement_reason`; and reacquisition count.
  A partial `(held_at, user_id, client_scan_id)` index supports stale-hold
  operations; a partial state/reason/time index supports aggregate telemetry.

No balance is stored. The fixed grant minus consumed rows is `scans_remaining`;
subtracting held rows also produces `scans_available_to_start`; held rows
produce `in_flight_count`. Paid accounts retain their derived balance, but paid
scans do not create or settle ledger rows.

`public.get_my_entitlement()` is the sole authenticated own-account read and
derives identity from `auth.uid()`. Service-only reads use
`get_user_entitlement_service(uuid)` and `get_entitlement_rollout_service()`.
Completion and terminal settlement use
`complete_scan_ingestion_with_entitlement(...)` and
`fail_scan_ingestion_terminal(...)`; both acquire the user lock before existing
ingestion/scan/media locks. Completion/terminal trigger fences prevent direct
lower-level state transitions after cutover.

All rollout and ledger tables have RLS enabled and revoke direct access from
`PUBLIC`, `anon`, `authenticated`, and `service_role`. Definer RPCs use empty
search paths, in-body role checks where applicable, explicit minimum grants, and
privileged-routine catalog entries. The full state machine and merge cap are
normative in [`18-complimentary-pro-scans.md`](./18-complimentary-pro-scans.md).

### `internal.revenuecat_webhook_events` and customer state

Migration `20260723201500_secure_revenuecat_webhook_delivery.sql` adds the
private RevenueCat synchronization ledger:

- `internal.revenuecat_webhook_events`: one row per provider `event_id`,
  enforced by the primary key. It stores provider event metadata, raw-payload
  SHA-256 digest, signature timestamp, aggregate `applied` / `stale` / `mixed` /
  `ignored` outcome and counts, and receipt time. Raw webhook JSON and
  RevenueCat secret values are not stored.
- `internal.revenuecat_webhook_event_subjects`: zero to two rows per event. Each
  row stores a resolved Merian user,
  customer/transfer-source/transfer-destination kind, authoritative snapshot
  timestamp, projected tier/expiry, per-user outcome, and entitlement version.
  Separating event identity from subjects allows one `TRANSFER` event to own
  both sides of the move.
- `internal.revenuecat_customer_state`: one row per Merian user containing the
  last accepted event ID, provider event timestamp, authoritative CustomerInfo
  timestamp, and update time.

All three tables have RLS enabled and revoke all direct access from `PUBLIC`,
`anon`, `authenticated`, and `service_role`. Current Edge code mutates them
through `public.apply_revenuecat_identity_state(...)`; the immediately previous
bundle's exact `public.apply_revenuecat_customer_state(...)` and
`public.schedule_revenuecat_reconciliation(...)` signatures are temporary
compatibility adapters that delegate only legacy UUID subjects into the identity
ledger and scheduler. They share a cutover advisory lock with stable completion
before locking related principals and users, then recheck under lock, rejecting
an activation that wins either race. All are service-role-allowlisted
`SECURITY DEFINER` routines with empty search paths and in-function caller
checks. The identically protected
`public.get_revenuecat_webhook_event_result(...)` returns an existing committed
receipt without granting direct ledger access, avoiding another RevenueCat API
call for ordinary at-least-once retries.

The routine requires each RevenueCat identity group to resolve to exactly one
existing `public.users` row; it never creates one and rejects multiple live UUID
matches as ambiguous. It takes all affected user locks in sorted UUID order, so
a transfer cannot deadlock another transfer or commit only one side. The event
can omit a transfer source that has already been deleted, because no Merian
entitlement remains to revoke; a missing normal or destination profile remains
retryable. The event primary key makes repeated delivery idempotent. Migration
`20260725052338_reconcile_revenuecat_subscribers.sql` makes authoritative
CustomerInfo snapshot time the primary per-user version; provider event
timestamp and event ID break only exact snapshot ties. A newer version updates
tier/expiry, its subject row, and the watermark in the same transaction. A
duplicate returns aggregate counts without another write; an older version is
retained as `stale`. Reusing an event ID with a different timestamp, type, or
payload digest raises a unique-conflict error. Normal events can contain at most
one `customer` subject; transfers can contain at most one source and one
destination, enforced in both the RPC and a per-event subject-kind uniqueness
constraint. Indexes cover event receipt time, subject user foreign keys, and the
watermark's event foreign key so account deletion and operational joins do not
scan the private tables.

`internal.revenuecat_reconciliation_queue` holds one durable repair row per
linked Merian user. It stores the RevenueCat lookup ID, next due time, bounded
attempt/backoff state, a two-minute claim token/lease, last provider snapshot,
and last successful reconciliation. The 15-minute cron invokes the service-only
worker, which repeatedly claims six-row `FOR UPDATE SKIP LOCKED` waves until
empty or its runtime start-work cutoff and limits CustomerInfo concurrency to
three. The due-row partial index supports unclaimed selection; a second partial
index led by `claim_expires_at` supports expired-lease cleanup without scanning
future or unclaimed rows. Pro users are rescheduled for six hours and free users
for 24 hours. Only a snapshot newer than `internal.revenuecat_customer_state`
can change access. Webhook processing schedules affected subjects
transactionally. Background reconciliation never newly grants a historical
seven-day pass. Database-generated lookups use
`internal.canonical_revenuecat_app_user_id(...)`; webhook-provided aliases stay
byte-for-byte unchanged. Because RevenueCat subscriber GET is get-or-create,
this case contract prevents a lowercase UUID customer from being manufactured
beside the uppercase iOS customer. The GET can successfully return `200` for an
existing customer or `201` for a newly created empty customer. Either status is
transport success; only parsed CustomerInfo determines entitlement.

Accounts that have never received a webhook still reconcile repeatedly.
Migration
`20260921160147_fix_revenuecat_reconciliation_without_webhook_event.sql` creates
or reuses the existing `reconcile-seed:` event whenever the input state's
`last_event_id` is null, including after an earlier free snapshot. The synthetic
event remains `ignored`, with zero subjects and zero applied counts; it supplies
the required customer-watermark foreign key without representing a purchase or
grant. The migration replaces the routine only, with no account backfill or
payment-history conversion. Normal claim-fenced retries recover failed rows.

The canonicalization migration makes repaired UUID queue rows immediately due.
That is desirable for ordinary repair but creates a release-order boundary when
the same users need beta promotions: the named reconciler must not run between
the migration and approved grants. The supervised hold, explicit cohort, and
schedule-restoration evidence are defined in the
[RevenueCat customer identity incident](../incidents/2026-08-revenuecat-customer-identity-drift.md).

`public.get_revenuecat_reconciliation_health()` is a service-role-only
`SECURITY DEFINER` routine with an empty search path and an in-body caller
check. It reports due/expired queue counts and oldest due age through the two
queue partial indexes. The sign-out handoff migration extends the same aggregate
row with unexpired prepared and all bound handoff counts plus oldest pending age
through the pending-age partial index. API roles retain no direct queue or proof
access, and the monitor receives no user or handoff IDs.

### `internal.signout_purchase_handoffs`

Migration `20260812011914_add_signout_purchase_handoffs.sql` adds the private
purchase-continuity capability used only by explicit linked-account sign-out. It
does not reparent application data, merge profiles, delete Auth users, or mirror
account-issued promotional access.

Each row stores the linked `source_user_id`, one nullable anonymous
`destination_user_id`, a unique SHA-256 `secret_hash`, the authoritative source
snapshot time, the exact expected StoreKit tier/expiry, status and transition
timestamps, and—after completion—the exact verified destination StoreKit
tier/expiry alongside its provider snapshot time. Status is `prepared`, `bound`,
`completed`, `superseded`, or `expired`. Partial unique indexes permit one
active source proof and one bound or completed receipt per destination. The
30-day expiry limits only an unbound capability; after bind, completion remains
retryable because receipt ownership may already have changed.

The table has RLS enabled and no direct privilege for `PUBLIC`, `anon`,
`authenticated`, or `service_role`. Public-schema RPC names are Data API
entrypoints with `SECURITY DEFINER`, an empty search path, finite statement
timeouts, explicit grants, and privileged-routine catalog entries:

- `issue_signout_purchase_handoff(...)` is service-role-only. The authenticated
  Edge boundary supplies its already-derived linked source and authoritative
  RevenueCat snapshot; the client cannot forge either.
- `bind_signout_purchase_handoff(uuid,text)` and
  `cancel_signout_purchase_handoff(uuid,text)` are authenticated. Bind derives
  its anonymous destination from `auth.uid()`; cancel derives and verifies the
  restored linked source and works only before bind.
- `complete_signout_purchase_handoff(uuid,text,uuid,bigint,text,timestamptz)` is
  service-role-only. The authenticated Edge boundary supplies its
  live-user-derived destination and authoritative RevenueCat snapshot plus exact
  verified StoreKit tier and expiry. For an active prepared horizon, Edge caps
  this attestation to that horizon. If a finite prepared horizon has already
  elapsed, Edge first refreshes the source and requires the destination to cover
  its current state, allowing either a verified renewal or natural expiry to
  free. Detached pass history is excluded from this post-expiry comparison
  because passes cannot renew while purchase mutations are fenced. The RPC locks
  both surviving `public.users` parents before RevenueCat queue rows in sorted
  UUID order, records that immutable attestation in an idempotent receipt, and
  resets canonical source/destination reconciliation rows to immediately due. It
  never grants entitlement itself.
- `claim_revenuecat_reconciliation_for_user(uuid)` is service-role-only and
  leases exactly one due customer for the foreground Edge completion. The
  existing claim-token-fenced apply/fail routines remain the only entitlement
  mutation boundary.

Issue, bind/cancel, and complete serialize on the same per-source advisory key.
Bind additionally locks both Auth identities in UUID order and requires the
anonymous destination's Auth creation timestamp to be no earlier than the proof.
External RevenueCat calls and StoreKit synchronization occur outside these
database transactions.

Forward migration
`20260812032543_harden_signout_purchase_handoff_interlocks.sql` serializes bind
against durable account deletion on the same Auth rows. Either side of a bound
handoff is not a deletion candidate. Before binding, deletion may win without
stranding a device-lost proof; bind then observes the active deletion job and
performs no RevenueCat identity mutation. The bound destination is also an
explicit `signout_purchase_handoff_active` blocker for empty-anonymous
inspection, and a database trigger rejects guest-profile merge preparation or
consumption until handoff completion. These interlocks do not delete, reparent,
or grant data.

### Stable purchase principals and account grants

Migration `20260812144948_introduce_stable_purchase_principals.sql` adds the
disabled-by-default replacement for Auth-UUID-keyed RevenueCat ownership. It is
additive: `internal.purchase_identity_rollout_config` starts at
`principal_mode = legacy` and `account_grant_mode = dual_read`, so applying the
migration does not itself switch released clients or retire the sign-out
handoff. `legacy` disables new principal adoption; an already `active`
capability still resolves and rebinds its exact stable principal so rollback
cannot rotate a RevenueCat customer back to an Auth-UUID identity.

The private identity boundary consists of:

- `internal.purchase_principals`: one immutable RevenueCat App User ID and one
  unique SHA-256 installation-capability digest. Raw capabilities are never
  stored. `latest_binding_intent_generation` is monotonic and completion must
  match it, preventing late older Auth requests from winning by response order.
  Lifecycle is `pending`, `active`, or `revoked`. Its nullable fixed grant-owner
  foreign key has a non-partial leading index so account deletion does not scan
  the principal table.
- `internal.purchase_principal_bindings`: one current Auth user per purchase
  principal, with a monotonically increasing binding generation. Multiple
  installation principals may be bound to one account; an Auth UUID is not a
  purchase-identity selector.
- `internal.purchase_principal_binding_history`: append-only binding-change
  evidence with no provider body or capability. A `public.users` before-delete
  trigger nulls either Auth UUID reference (and any webhook projection UUID)
  while retaining non-identifying operational evidence. The same trigger
  permanently freezes provider-promotion import for a deleted grant owner.
- `internal.purchase_principal_signout_rotations`: protocol-3, server-owned
  one-use authorization for stable sign-out. Each row contains one client UUID,
  principal ID, source/destination Auth references, SHA-256 proof digest,
  binding generations, `binding_intent_generation_fence` as the highest
  two-phase resolver intent issued before preparation, expiry, and `prepared`,
  `completed`, `cancelled`, or `expired` state. A partial unique index permits
  only one prepared rotation per principal; the same account may still own
  multiple installation principals. The preparation lifetime is 30 days. Raw
  proofs never enter Postgres. Terminal rows remain private replay/audit
  tombstones; they retain the principal and proof hash needed for exact replay
  defense, while the profile-deletion trigger scrubs their Auth references
  without erasing the remaining operational evidence. The service-only
  `get_purchase_principal_signout_rotation_health()` routine atomically marks
  overdue prepared rows expired, then exposes only the count newly terminalized
  by that invocation, the remaining prepared count and oldest age, and recent
  terminal throughput for the scheduled identity monitor. It retains every
  terminal tombstone and exposes no identity or proof.
- `internal.purchase_principal_store_state`: StoreKit-only tier/expiry,
  authoritative provider watermarks, and the durable
  `allow_non_subscription_pass_grant` policy. That policy is the signed-event
  authority for whether retained non-renewing `pro_week` history may contribute
  access; a periodic CustomerInfo read cannot enable it by itself.
- `internal.legacy_revenuecat_entitlement_state`: compatibility input for an
  existing Auth-UUID customer while old apps remain supported.
- `internal.account_access_grants` and `internal.account_access_grant_audit`:
  account-owned beta, promotion, and support access, including
  start/expiry/revocation and hashed operator or migration provenance. Account
  deletion cascades the grant and its identifying audit evidence;
  purchase-principal StoreKit history remains independent. A full leading
  account-user index supports that foreign key, while the separate partial
  `(account_user_id, expires_at)` index serves active-grant projection.
- `internal.account_access_grant_operations`: one immutable, database-owner-only
  receipt for a dry-run-approved cohort issuance. It stores the clean source
  SHA, target database identity, approval/plan/input-set digests, aggregate
  count, grant kind/expiry, and rollout modes, but no account UUID or source
  artifact. RLS is forced, API roles have no table privilege, and a trigger
  rejects receipt update or deletion. The operation row commits in the same
  serializable transaction as calls to `record_account_access_grant(...)`, so a
  lost response is replayable without reissuing or changing the cohort.

`internal.recompute_purchase_principal_entitlement(uuid)` is the only common
projection helper. It takes the exact `public.users` lock and combines active
legacy state, every StoreKit state currently bound to the account, and active
account grants. Moving a binding recomputes both old and new Auth users; it does
not move the grant owner.

Resolution is split into two service-role-only transactions invoked by the
authenticated Edge route. `begin_purchase_principal_resolution(...)` serializes
the capability, validates the supplied Edge-derived Auth user against
`auth.users` and `public.users`, and returns either explicit `legacy` mode or a
server-selected stable principal. The first unclaimed installation may adopt the
existing uppercase UUID customer; collisions receive an opaque `MERIAN_PP_…` ID.
`complete_purchase_principal_resolution(...)` revalidates the rollout,
capability, principal, and Auth user, locks principal then every affected user
in deterministic order, stores the authoritative StoreKit and dual-read
promotion snapshot, advances the binding, and schedules principal
reconciliation. A rollback refuses completion for a merely pending principal but
continues completion for an already active one. Callers cannot select a provider
ID or write these tables. First adoption enables detached-pass history only when
the current Supabase Pro expiry exactly matches the StoreKit pass horizon, and
completion repeats that comparison while holding the user row lock. An active
principal returns its existing pass policy during begin; re-resolution cannot
infer or overwrite it from historical CustomerInfo.

Migration `20260816033107_add_stable_purchase_principal_signout_rotations.sql`
makes stable sign-out a separate service-role-only transition. Preparation
validates the exact active capability, current non-anonymous binding, binding
generation, and deletion state before reserving the principal. Claim takes the
shared legacy compatibility advisory lock, then the principal lock and row,
rotation row, and all source/destination Auth and public rows in UUID order. It
accepts only a different anonymous destination created no earlier than
preparation, rejects deletion and Ghost-merge interlocks, advances the binding
atomically, and marks the matching audit row `stable_signout_rotation`. Exact
replay is allowed only for the recorded destination with the same proof.
Cancellation is available only to the exact still-linked source and can create a
cancelled tombstone for a write-ahead request whose preparation response was
lost.

Prepared rotations are exclusive: triggers reject ordinary resolver-intent
advancement and every binding mutation unless the exact claim transaction sets
its local rotation authorization. Every terminal row keeps its captured intent
fence, so a phase-two completion begun before preparation remains stale after
claim, cancellation, or expiry; a later normal begin advances above the fence.
Resolver/claim/cancel expiry paths terminalize the row while holding the
principal transition lock before normal resolution resumes. The aggregate health
RPC may independently terminalize already-overdue rows by updating only the
rotation rows; it never acquires a principal after taking a rotation lock.
Account-deletion intake and recovery preparation reject a live source rotation;
claim independently checks both source and destination plus Ghost-merge state.
The table has RLS enabled and no API-role or `service_role` table privileges.
Only `prepare_purchase_principal_signout_rotation(...)`,
`claim_purchase_principal_signout_rotation(...)`,
`cancel_purchase_principal_signout_rotation(...)`, and the identity-free
aggregate health RPC are executable by `service_role`. Stable rollout is
database-rejected below minimum client protocol 3.

Forward migration
`20260819194315_repair_stable_signout_rotation_routine_definitions.sql`
reinstalls the final prepare, claim, and cancel definitions without changing
their signatures or caller grants. It carries the unambiguous
`rotation_prepared_at` preparation timestamp and proof-bound replay of
health-terminalized expiry receipts into any persistent catalog that recorded
the first sign-out migration definition. Fresh replay applies the same repair,
so release evidence never depends on an in-place historical-file correction.

An active account-deletion job rejects both resolver phases before a binding can
move. `complete_account_deletion_cleanup` first locks related principals in the
same principal-then-user order as resolver completion, detaches the deleting
Auth binding, clears its fixed grant owner, and permanently freezes provider
promotion import. Account-owned grant rows then cascade with the account, while
the non-identifying StoreKit principal remains available to the same
installation after signed-out resolution. This prevents a later account from
claiming a deleted account's provider promotion and prevents cleanup/resolution
deadlocks.

Stable RevenueCat delivery uses `resolve_revenuecat_identity_subjects(jsonb)`
before legacy UUID fallback and commits with
`apply_revenuecat_identity_state(...)`. The latter locks every stable principal
in UUID order before affected user rows, so a two-sided `TRANSFER`, resolver
completion, and reconciliation cannot acquire the same objects in opposite
order. Stable webhook evidence is stored in
`internal.purchase_principal_webhook_event_subjects`; old event receipts remain
the global idempotency boundary. A signed pass purchase may enable detached-pass
inference directly. A transfer destination may inherit it only from a resolved
stable source whose durable policy is enabled and only after its authoritative
snapshot contains an active App Store pass; destination history alone cannot
enable it. Refund/revocation or transfer source disables it. Unrelated events
persist a null policy decision and preserve the existing flag. Each stable
subject also records `account_grant_update_applied`. It is true only when a
newer, non-transfer snapshot actually updates the temporary dual-read provider
grant. It is false for every `TRANSFER`, stale event, authoritative-mode
snapshot, and post-transfer frozen principal: promotional CustomerInfo observed
on either side cannot create, extend, revoke, or move the private account-owned
grant. Unfrozen non-transfer webhook and reconciliation snapshots retain the
reviewed dual-read behavior until the account-grant ledger becomes
authoritative. The transfer also sets
`purchase_principals.provider_account_grant_frozen` on every resolved stable
side, so later resolver/reconciliation reads cannot import the provider-moved
promotion; StoreKit reconciliation continues normally.

`internal.purchase_principal_reconciliation_queue` is a separate two-minute,
claim-token-fenced queue keyed by purchase principal. Service-only claim, apply,
fail, and health RPCs mirror the legacy worker boundary without reinterpreting a
principal ID as a user UUID. Each claim carries the durable pass-policy flag,
and reconciliation preserves rather than derives that flag, so retained refunded
transaction history cannot restore access. Provider snapshots outside the
15-minute-past/five-minute-future window fail without mutation. A claim also
deletes at most 100 unbound, state-free pending principals with no activity for
24 hours. A begin retry refreshes `updated_at` while holding the principal lock,
so cleanup cannot delete live work between begin and completion. Those abandoned
preparations never mutated RevenueCat and cannot reserve an identity or alert
indefinitely. The aggregate health row reports active, pending,
unbound-active-with-current-StoreKit-access, due, expired-claim, oldest-due, and
oldest-pending values and exposes no identities. It is exposed only through the
service-role-only `public.get_purchase_principal_health()` routine; API roles
have no table access and no execute grant. Stable-principal reconciliation locks
a live claim with a lock-only `PERFORM 1 ... FOR UPDATE`; an absent or expired
claim returns stable SQLSTATE `55000` before any snapshot mutation. The stable
identity ledger uses the integer `FOR` loop's implicit index so strict database
lint remains clean.

Free abandoned principals do not create permanent operational alerts. In
`account_grant_mode = authoritative`, provider promotional records are observed
but forced to free; the private grant ledger is the only account-grant
authority. That flag may be changed only after the runbook's migration and
dual-read gates.

### Purchase identity rollout operations

Forward migration `20260813040000_add_purchase_identity_rollout_control.sql`
adds `internal.purchase_identity_rollout_operations`, an RLS-enabled private
ledger with no API-role or `service_role` grants. Each row records version 1,
target environment, fixed production project reference, live PostgreSQL system
identifier, one action, reviewed source SHA, evidence/approval/approved-plan
SHA-256 digests, exact before/after modes and protocol, optional rollback
source, and database-owner application time. It stores no account, Auth,
RevenueCat customer, purchase principal, capability, or provider payload. A
unique approved plan prevents one approval from naming multiple operations; a
unique `rollback_of` makes each enabling operation reversible at most once.

`internal.apply_purchase_identity_rollout_operation(...)` is `SECURITY
INVOKER`,
empty-search-path, database-owner-only, and executable by none of `PUBLIC`,
`anon`, `authenticated`, or `service_role`. It takes one global advisory lock
followed by the singleton rollout-row lock, rejects state drift, changes exactly
one axis, and inserts the receipt atomically. The allowed sequence is
`legacy/dual_read → stable/dual_read`, then optionally `stable/authoritative`;
rollbacks reverse those operations separately without lowering the stable
minimum client protocol or deleting any principal/binding state.
Candidate/deploy workflows never call this routine.

During coexistence, the legacy reconciliation apply routine remains claim-token
fenced. It locks the exact live lease without retaining a lint-only row value,
returns stable SQLSTATE `55000` when the claim is absent or expired, and
represents a synthetic zero-subject reconciliation seed with event outcome
`ignored` so the immutable event-ledger CHECK remains valid.

Forward migration
`20260813012852_fence_empty_legacy_revenuecat_queue_after_stable_binding.sql`
closes the empty target-UUID lane exposed by a stable rebind. Binding creation
atomically removes the target's legacy reconciliation row when no durable
`legacy_revenuecat_entitlement_state` exists, and a private queue trigger
suppresses later inserts or updates for any active binding, fixed grant owner,
or adopted provider UUID that still lacks such evidence. This prevents the
legacy worker's RevenueCat subscriber GET from creating a redundant UUID
customer. A durable legacy snapshot remains a valid separate projection input
and keeps its queue during the old-client compatibility window. A worker that
claimed the row before the binding transaction may finish its already-started
provider read; user-before-queue locking makes either its durable legacy apply
or the evidence-free binding cleanup win atomically, and no losing claim can
write state.

Purchase-principal capability, new-principal-per-account, and completion
serialization use PostgreSQL's exact `hashtextextended(text,bigint)` overload;
the seed is explicitly `0::BIGINT`. Catalog fixtures execute both resolver
phases, and the privileged-routine gate statically validates every installed
definer body, so a misspelled catalog routine cannot pass candidate validation.

Every new table has RLS enabled and revokes all direct access from `PUBLIC`,
`anon`, `authenticated`, and `service_role`. Every public RPC has an empty
search path, finite statement timeout, in-body service-role check, exact grant,
and `internal.privileged_routine_grants` entry. Ghost-profile merge policy rows
explicitly cover the legacy state, binding, fixed account-grant owner, and grant
foreign keys. Its consumer pre-locks every principal related to the source or
destination before the existing Auth/public user locks, matching resolver,
webhook, reconciliation, and deletion order. The migration re-runs the catalog
coverage assertion before it can commit.

### Guarded empty-Ghost deletion intake

Migration `20260810034953_guard_empty_ghost_account_cleanup.sql` adds a narrow
operator intake into the ordinary account-deletion state machine. It does not
add an Auth-delete shortcut.

`internal.empty_ghost_cleanup_blockers(uuid,integer)` requires an old anonymous
Auth identity with no email, phone, non-anonymous provider, or recent Auth
session; a free, expiry-free default public profile; and no active merge or
deletion. It first asserts complete coverage of
`internal.ghost_profile_merge_reference_policies`, then treats every reviewed
current or future user foreign key as a blocker except `public.users.id`, the
provider reconciliation queue/ordering watermark, and the exact automatically
created untouched Backyard Safari Level 1 trip. The free public projection and
recent live provider proof govern the watermark exception; webhook subject
history still blocks. It separately checks logical references without foreign
keys. Any changed trip/period, application activity, legal receipt, custom
identity, provider event history, or schema-policy drift preserves the account.

The service-only RPCs are:

- `inspect_empty_ghost_cleanup_candidate(uuid,integer)`, a read of the exact
  live blocker function; and
- `request_empty_ghost_account_deletion(uuid,uuid,integer,text,text,timestamptz,integer)`,
  which requires a live Ghost-cleanup reservation, reviewed plan SHA-256,
  RevenueCat project, verification no more than ten minutes old, and bounded
  checked-customer count.

The intake takes the Ghost-merge advisory lock, locks Auth/profile rows, reruns
all blockers, creates and claims the durable account-deletion job, and completes
the relational phase in the same transaction. Success must be `storage_pending`;
Auth is intentionally retained for delayed R2 verification.
`internal.empty_ghost_account_deletion_receipts` stores only the deletion job,
plan hash, provider project, verification timestamp, checked count, and request
time. It has RLS and no direct API-role access. A merge-handoff trigger rejects
new prepared/merged handoffs while deletion is active.

### `internal.account_deletion_jobs`

Migration `20260725030308_durable_account_deletion.sql` adds durable intake;
migration `20260725052337_enforce_account_storage_erasure.sql` completes the
private account-deletion state machine. Migration
`20260806203700_durable_apple_provider_revocation.sql` adds the provider
revocation substage required for Sign in with Apple. The job table has RLS
enabled and revokes direct table access from `PUBLIC`, `anon`, `authenticated`,
and `service_role`.

Important columns and invariants:

- `status`: `pending`, `storage_pending`, `auth_pending`, or `completed`
- nullable `user_id`, with one active job per UUID; terminal completion sets it
  to `NULL` for data minimization
- `cleanup_completed_at`, `storage_completed_at`, `auth_deleted_at`, and
  `completed_at`, constrained to match the state
- `provider_revocation_status`: `pending`, `completed`, `manual_required`, or
  `not_required`; its resolved timestamp and
  `manual_provider_revocation_required` boolean are constrained as one coherent
  disposition
- `claim_token`, `claimed_at`, and `claim_expires_at`, which are either all
  present or all absent
- `attempt_count`, `next_attempt_at`, and a bounded `last_error_code`

Partial indexes cover due active work and expired claims. The service-only state
transitions are:

- `request_account_deletion(uuid)` — idempotent durable intake returning the job
  ID/status and legacy manual-provider disposition
- `request_account_deletion_with_recovery(uuid,text)` — the supporting-client
  intake wrapper that atomically binds a SHA-256 recovery-capability hash to
  that same job and returns its expiry
- `claim_account_deletion_jobs(integer,uuid)` — bounded `SKIP LOCKED` leasing;
  the optional UUID is only for the initiating authenticated route's fast path
- `complete_account_deletion_cleanup(uuid,uuid)` — claim-fenced storage-job
  insert, idempotent tombstone, and relational verification; returns
  `storage_pending` until delayed storage verification permits `auth_pending`,
  then returns `provider_revocation_pending` when a stored credential remains
- `get_account_deletion_provider_token(uuid,uuid)` — reads the Vault token only
  for the active, unexpired `auth_pending` claim
- `complete_account_deletion_provider_revocation(uuid,uuid)` — deletes the
  private mapping, idempotency receipts, and Vault secret before committing
  provider success
- `finish_account_deletion_attempt(uuid,uuid,boolean,text)` — terminal Auth
  receipt or database-calculated retry; success verifies completed storage,
  resolved provider state, and credential absence again

### `internal.account_deletion_recovery_capabilities`

Migration `20260813053000_add_account_deletion_recovery_capabilities.sql` adds a
private recovery ledger for the HTTP intake/receipt crash boundary. Each row
contains a UUID primary key, restrictive deletion-job foreign key, unique
lowercase SHA-256 `secret_hash`, `issued_at`, `expires_at`, optional
`last_recovered_at`, and optional `acknowledged_at`. It never stores the raw
capability or an account, provider, purchase-principal, request, or device
identifier. RLS is enabled and every table privilege is revoked, including from
`service_role`. Indexes cover job/cardinality checks, active-expiry health, and
acknowledged receipt counts. At most eight total proofs, including acknowledged
receipts, may exist for one job.

The service-only routines are:

- `recover_account_deletion(text,boolean)` — derives the job only from the hash,
  takes the same hash advisory lock used by issue, returns only
  pending/completed state, manual-provider disposition, expiry, and
  acknowledgement, and records acknowledgement when requested;
- `get_account_deletion_recovery_health()` — returns aggregate active,
  acknowledged-retained, expired-unacknowledged, oldest-age, and maximum
  per-job-cardinality state without identifiers.

All three recovery routines, including the intake wrapper, are empty-search-path
`SECURITY DEFINER`, call `internal.require_service_role()`, are present in
`internal.privileged_routine_grants`, and grant execute only to `service_role`.
A hash match after the 180-day inspection window raises the distinctive
`account_deletion_recovery_expired` code; a missing hash remains ambiguous and
cannot authorize client cleanup. Acknowledged hashes remain replayable even
after that window. No recovery receipt is age-pruned: the acknowledgement
response may itself be lost, so deletion would reintroduce the same ambiguity
this ledger exists to close. The total eight-row-per-job issue bound includes
acknowledged receipts, and the restrictive parent foreign key prevents an
operator or future cleanup from deleting their minimized terminal job underneath
a still-offline device. Expiry blocks ordinary inspection only. The same expired
matched proof may acknowledge completed local cleanup, after which every replay
returns the permanent acknowledged receipt.

Migration `20260813142638_prepare_account_deletion_recovery_v2.sql` extends the
ledger with `protocol_version` and an independent `acknowledgement_secret_hash`,
then adds the private/RLS-enabled
`internal.account_deletion_recovery_preparations` table. A preparation contains
only its exact Auth-user foreign key, two distinct lowercase SHA-256 hashes, and
a 24-hour expiry. Edge derives those hashes with separate protocol-v2 recovery
and acknowledgement domain prefixes, so an acknowledgement value cannot match a
legacy or v2 recovery digest. Multiple devices may prepare independently, up to
the same eight-proof account bound; one device never supersedes another device's
proof. The table has non-partial user and expiry indexes, no API-role table
grants, and a reviewed `preserve` Ghost-merge policy so an Auth identity cannot
be merged while deletion intent is unresolved.

Forward repair
`20260813162506_reject_expired_account_deletion_preparation_promotion.sql` adds
the private, RLS-enabled `internal.account_deletion_expired_preparation_proofs`
table. It retains only a lowercase SHA-256 proof hash, proof kind, the
preparation expiry, recorded time, and whether a deletion had already committed
when the proof was retired. It has no account, job, provider,
purchase-principal, request, or device identifier and no API-role privileges,
including `service_role`. These permanent, identity-free tombstones prevent an
old client from later treating a discarded proof as unknown or reusing the hash
in a fresh preparation.

Protocol v2 is a two-stage state machine:

- `prepare_account_deletion_recovery_v2(uuid,text,text)` writes only a
  non-destructive preparation. If deletion already exists, it binds the two
  proofs to that existing job without creating new destructive intent.
- `request_account_deletion_with_recovery_v2(uuid,text)` requires the matching
  authenticated preparation before it may invoke deletion intake. The deletion
  job's insert trigger locks every device preparation, tombstones expired proof
  hashes as committed, and atomically converts only still-live preparations for
  that user into protocol-v2 receipts before cleanup can run.
- `recover_account_deletion_v2(text)` cancels only a still-uncommitted live
  preparation and returns `not_committed`. An expired preparation is retired to
  the tombstone table while holding the Auth-user lock: it returns
  `not_committed` when no deletion exists and the non-authorizing
  `preparation_expired` state when another device committed. It never promotes
  an expired preparation into a 180-day capability. A live preparation that was
  converted by another device returns that job's pending/completed receipt.
- `acknowledge_account_deletion_recovery_v2(text)` accepts only the independent
  acknowledgement proof. Recovery and acknowledgement hashes are
  domain-separated and deliberately non-interchangeable.
- `prune_account_deletion_recovery_preparations(integer)` first writes both
  hashes from a bounded set of expired, non-destructive preparations to the
  identity-free tombstone table with `deletion_committed = false`, then removes
  those preparations. Its outer Auth-user set and inner preparation set are both
  bounded by the requested batch size. It locks candidate Auth users in UUID
  order before any preparation row and skips users already locked by deletion or
  recovery, so a cleanup batch neither waits behind an account nor retires its
  proof before the lock owner commits classification. Committed receipts remain
  subject to the permanent v1 retention rule above.
- `get_account_deletion_recovery_preparation_health()` returns only aggregate
  active/expired counts and oldest ages.

All six routines are empty-search-path, in-body-authorized, service-role-only
entries in `internal.privileged_routine_grants`. Capability hashes are locked in
lexical order before any row lock. Account operations serialize first on the
Auth user, then the deletion job/preparation rows, so prepare, commit, public
recovery, pruning, and multi-device intake cannot deadlock or cross-bind proofs.
New preparation rejects any hash already present in the expired-proof ledger.
Only `account_deletion_recovery_expired`, returned after a positive match to an
actual committed capability whose 180-day window elapsed, authorizes the
client's conservative cleanup path. Preparation expiry is deliberately a
different, non-authorizing terminal state.

### Apple revocation credential tables

`internal.apple_sign_in_revocation_credentials` maps one Auth user to one
`vault.secrets` UUID. Both foreign keys use `ON DELETE RESTRICT`; the Auth edge
prevents an Admin deletion from bypassing provider revocation, while the Vault
edge prevents orphaning the mapping. The table has RLS enabled and no direct
API-role privileges, including `service_role`.

`internal.apple_sign_in_credential_registrations` stores token-free,
client-generated registration UUID receipts for response-loss idempotency. Its
Auth foreign key cascades only when the user is legitimately deleted, and
successful provider completion removes the user's receipts first. Receipts older
than 24 hours are pruned on later successful registration.

`apple_revocation_registration_exists(uuid,uuid)` checks a receipt before the
one-use code is exchanged.
`store_apple_revocation_credential(uuid,uuid,text,text)` locks the permanent
Auth user, rejects active deletion, binds the Apple subject to
`auth.identities`, and creates or updates the Vault secret atomically. Both
routines, plus the two claimed deletion routines above, are empty-search-path,
in-body-authorized, service-role-only entries in
`internal.privileged_routine_grants`. See the
[Sign in with Apple account-deletion contract](./20-sign-in-with-apple-account-deletion.md)
for runtime ordering, secrets, legacy fallback, and rollout evidence.

The separate service-only storage transitions are
`claim_pending_storage_deletions(integer)`,
`advance_pending_storage_deletion(uuid,uuid,text,boolean)`, and
`fail_pending_storage_deletion(uuid,uuid,text)`. They lease and advance one
bounded R2 prefix page under a UUID claim token.

Migration `20260726041109_fence_storage_erasure_claims.sql` makes the private
account job—not the public outbox row—the authority for every destructive
storage claim. `claim_pending_storage_deletions` now inner-joins the same
owner's job at `storage_pending`, requires non-null `cleanup_completed_at` and
null `storage_completed_at`, and rejects candidates while any matching
`public.users` row or owned `public.scans` row exists. An orphaned, old, reset,
or manually due outbox row is inert. This fence is a required invariant, not an
optional worker-side preflight.

Migration `20260727001630_monitor_account_deletion_health.sql` adds partial
indexes led by active request/create time, active retry-error update time, and
active storage claim expiry. Service-only `public.get_account_deletion_health()`
uses those boundaries to return one aggregate row containing:

- account phase, due, retry-error, active-lease, and expired-lease counts;
- oldest active and oldest claimable account timestamps and ages;
- storage backlog, due, retry-error, verification-wait, lease, and orphan counts
  plus oldest active/due ages; and
- booleans for the named five-minute reaper cron and the URL/service credential
  configuration it requires.

The routine calls `internal.require_service_role()`, has an empty search path,
is allowlisted only for `service_role`, and deliberately omits UUIDs and raw
error values. It is a read-only health surface; it does not claim or repair
work. `reaper_credentials_configured` applies the same Vault-first, NULL-only
selection as the cron and then requires both effective values to be nonblank. A
blank Vault row therefore does not fall through to an app setting. The field is
configuration readiness, not credential validation: it does not prove that the
URL resolves, the key matches the Edge secret, or a reconciler request succeeds.

Migration `20260727190804_index_user_foreign_keys_for_identity_lifecycle.sql`
additionally catalogs every owned single-column foreign key in `public` and
`internal` that references `public.users` or `auth.users`. It reuses only a
valid, ready, non-partial, non-expression index led by that FK column. Missing
indexes are created inline only on relations no larger than 32 MiB. Larger
relations abort with SQLSTATE `55000` and a supervised concurrent command;
partitioned parents require valid leaf indexes plus a reviewed metadata-only
parent operation. This bounds identity updates and account deletion without
turning a forgotten production preflight into an unbounded write lock.

`trg_reject_account_deletion_profile_recreation` runs before inserts on
`public.users` and rejects the original UUID while an active job exists. This
prevents Auth metadata triggers or backend upserts from recreating the profile
between verified cleanup and Auth deletion.

Every RPC is a public-schema discovery name with `SECURITY DEFINER`,
`search_path = ''`, an `internal.require_service_role()` caller check, and an
explicit `service_role` allowlist entry. Client API roles have no execution
grant.

### `internal.ghost_profile_merge_handoffs`

Private source-issued proofs and durable receipts for anonymous-to-existing
account upgrades. The schema is not exposed through the Data API, has RLS
enabled, and grants direct access only to `service_role`.

Important columns:

- `ghost_user_id`, nullable `target_user_id`
- `expected_provider` (`apple` or `google`) and exact provider subject
- unique SHA-256 `secret_hash`; the bearer secret is never stored server-side
- `status`: `prepared`, `merged`, `superseded`, or `expired`
- `expires_at`, `merged_at`, and `auth_deleted_at`
- cleanup attempts, bounded last error code, lease token, and lease timestamp

Partial indexes enforce at most one prepared and one merged receipt per source.
Additional indexes cover expiry maintenance and merged receipts awaiting Auth
cleanup. A prepared handoff expires after 30 days.

The public-schema RPC names are Data API entrypoints, not public permissions:

- `issue_ghost_profile_merge_handoff(text,text,text)` and
  `consume_ghost_profile_merge_handoff(uuid,text)` are executable only by
  `authenticated`. Both derive authority from `auth.uid()`; callers cannot
  supply source or destination UUIDs.
- `record_ghost_profile_merge_auth_cleanup(uuid,boolean,text)`,
  `claim_ghost_profile_merge_auth_cleanups(integer)`, and
  `finish_ghost_profile_merge_auth_cleanup(uuid,uuid,boolean,text)` are
  service-role-only. Claims use `FOR UPDATE SKIP LOCKED`, random lease tokens,
  bounded batches, stale-lease recovery, and retry backoff.
- All merge implementation helpers live in `internal`, use fixed empty search
  paths, and revoke `PUBLIC` execution.

`internal.perform_ghost_profile_merge` resolves known unique-key conflicts,
executes only manifest-reviewed ownership moves, verifies no transferable source
reference remains, preserves customized public identity, and deletes the source
`public.users` row in one transaction. Unsupported composite ownership, stale
policy, or schema drift fails closed. The handler-level lock and destination
repair invariants in the
[Ghost-profile merge reference policy](#ghost-profile-merge-reference-policy)
are part of the same release contract. The obsolete anonymous `auth.users` row
is deleted only after commit by Edge Auth Admin, with the scheduled
reconciliation worker as durable recovery.

`internal.ghost_user_cleanup_reservations` is the companion safety boundary for
the manual old-empty-ghost cleanup script. A service-role RPC creates a
5–60-minute lease under the same per-source advisory lock used by handoff
issuance. Reservation fails if a prepared handoff or merged receipt awaiting
Auth cleanup exists; handoff issuance fails retryably while a reservation is
active. A token-bound finish RPC records success or releases a failed lease.
This prevents an audit snapshot from becoming unsafe when an upgrade begins
between audit and Auth deletion.

### `internal.admin_memberships`

- `user_id UUID PRIMARY KEY` → `auth.users(id)`
- `role TEXT NOT NULL`: `owner`, `moderator`, or `analyst`
- `is_active BOOLEAN NOT NULL`
- `created_by UUID`, `created_at`, `updated_at`

The first row is created only by `internal.bootstrap_first_admin_owner`; later
changes use the owner RPC. Direct database enforcement prevents disabling or
demoting the final active owner.

### `internal.admin_sessions`

- `session_id UUID PRIMARY KEY`: Supabase JWT/Auth session ID
- `user_id UUID NOT NULL`
- `created_at`, `last_seen_at`, `expires_at`
- nullable `revoked_at`

An active session requires no revocation, an absolute expiry in the future, a
`last_seen_at` within 30 minutes, and a matching live `auth.sessions` row.

### `internal.admin_audit_log`

- identity: generated `id`, `actor_user_id`, `actor_role`
- action/target: `action`, nullable `target_type`, nullable `target_id`
- correlation: `request_id UUID NOT NULL`
- change record: nullable `before_state`, `after_state`, and bounded `reason`
- `created_at`

The table is immutable after insert; a trigger rejects update/delete. Indexes
support descending history and actor/time queries.

### `internal.review_cases` and `review_case_sources`

`review_cases` stores one row per `(case_type, subject_id)`:

- `case_type`: `identification`, `post`, `comment`, or `user`
- `status`: `open`, `in_review`, `resolved`, or `dismissed`
- `priority`: `low`, `normal`, `high`, or `urgent`
- nullable `subject_user_id`, active moderator/owner `assigned_to`,
  `resolution_code`, and `resolved_at`
- independent-reporter `report_count`
- `created_at`, `updated_at`

`review_case_sources` maps immutable intake source rows to a case and records
the reporter/time. Source types are `flagged_review`, `explore_post_report`,
`explore_comment_report`, and `user_report`. The source primary key is
`(source_type, source_id)`.

An independent new reporter increments `report_count` and reopens terminal
state; another source from an already attached reporter neither increments the
count nor reopens the case. Advisory transaction locks serialize grouping.

### `internal.feedback_state` and `admin_notes`

`feedback_state` overlays immutable source feedback with:

- composite key `(source_type, source_id)` where source type is `community`,
  `survey`, `chat_message`, or `chat_feature`
- status `new`, `reviewed`, `planned`, or `closed`
- nullable active admin `assigned_to`
- `tags TEXT[]` and `updated_at`

`admin_notes` stores append-only, 1–4,000 character notes for `review_case` or
`feedback` parents with author and timestamp. A trigger rejects note
update/delete.

### `internal.ai_model_pricing` and `admin_aggregate_cache`

`ai_model_pricing` stores exact model/modality Standard prices per million
input, cached, and output tokens with `effective_from`, optional `effective_to`,
and a version label. Overlapping ranges are prohibited operationally; pricing
changes must close the old row and insert a new version in one migration.

`admin_aggregate_cache` stores a private JSON payload by cache key and
`created_at`. Overview and AI summary RPCs accept cache entries only for five
minutes after authorization. Provider-coverage payloads use versioned keys;
totals and daily rows carry priced/unpriced event counts beside partial cost
sums. AI Usage adds at most 50 provider/model/attribution groups plus a
truncation flag. Raw review/feedback/user/audit results never use this cache.

### Moderation and durable usage columns

`explore_posts` adds nullable `moderated_at` and `moderated_by_user_id`. Visible
public-post indexes and every public Explore projection require
`moderated_at IS NULL` as well as the prior visibility rules. Existing
reversible comment moderation columns are reused.

`scans` and `insight_chat_messages` add non-null
`llm_usage_metadata JSONB DEFAULT '{}'`. Durable insert triggers normalize these
values into `ai_usage_events` transactionally for legacy scan/message writers.
Primary multimodal scans use the invocation accounting contract above.

For authorization, review behavior, anonymization, retention boundaries, and
pricing semantics, see [`10-internal-admin.md`](./10-internal-admin.md).

## SwiftData Schema (Local Offline Queue)

_Note: The iOS persistence layer is enforced by
`Core/Data/StoreRecovery/Services/ModelContainerFactory.swift` and
`ModelContainerBootstrapper.swift`; `MerianApp.swift` attaches their bootstrap
outcome. If a store open fails during a production app update, the bootstrapper
first uses store metadata to choose the narrowest safe migration strategy,
attempts corruption-specific quarantine and retry only for verified store
corruption, archives non-corrupt legacy migration failures under `store-rescue/`
before opening a fresh persistent store, then falls back to an in-memory
safe-mode container if recovery fails, and finally returns a startup-blocked
result if no container can be created. That empty current-schema safe-mode
container is plan-free so historical-plan validation cannot defeat the final
fallback; the full `MerianMigrationPlan` is validated independently in tests. It
must not silently wipe `URL.documentsDirectory`, and it must not hard-crash from
bootstrap with `fatalError`. To prevent schema failures as the app evolves,
Merian uses `MerianMigrationPlan` with lightweight and custom `.migrationStage`
closures that safely transpose old structures (e.g. `MerianSchemaV8` to
`MerianSchemaV9`) without corrupting local scan data._

**File layout:** The universally active models natively live in the global
namespace within `apps/ios/Merian/Models/ActiveSchema/`. Historical schema
snapshots live under `apps/ios/Merian/Models/Schema/`, including the dedicated
`SchemaV49Snapshots.swift` freeze for all eight relationship-aware V49 models.
The file `apps/ios/Merian/Models/SchemaVersions.swift` declares
`MerianMigrationPlan` — the ordered list of schemas and migration stages. When
bumping to V{N+1}, follow the checked-in
[`merian-swiftdata-migrations` skill](../../skills/merian-swiftdata-migrations/SKILL.md)
and its
[schema-update reference](../../skills/merian-swiftdata-migrations/references/schema-update.md):

1. Manually freeze the outgoing schema V{N} from the current `ActiveSchema/`
   before any changes. Declare changed models inside the schema enum body, not
   in an extension, unless a documented macro bug requires otherwise.
2. Update `SchemaV{N}.swift` or the V{N} block in `SchemaVersions.swift`
   `models` array to use fully-qualified `MerianSchemaV{N}.LocalScanRecord.self`
   references — this locks the checksum and prevents the iOS 26 "equal model
   references" crash for custom migration stages.
3. Create `SchemaV{N+1}.swift` tying its `models` array to the active global
   classes.
4. Update `typealias CurrentSchema = MerianSchemaV{N+1}` in `Aliases.swift`.
5. Add the `migrateV{N}toV{N+1}` stage to `MerianMigrationPlan.stages`.

V49 is frozen independently of every later global active type: its `models`
array uses only fully qualified `MerianSchemaV49.*` snapshot classes,
relationship endpoints refer to the same V49 namespace, and no alias points back
to a global model. V50 has two frozen graphs. `SchemaV50Snapshots.swift` retains
the original goal-hint companion and `ScanCollection.isDeleted` property;
`SchemaV50ReleasedActiveSnapshots.swift` retains the processed release's
`isPendingDeletion` property with its original-name mapping. Each graph has a
source-exact V50→V51 stage, and startup selects it by allowlisted model
checksum. The source guardrail rejects regressions and pins all four recent
snapshot SHA-256 values, so a property, annotation, default, relationship,
initializer, or helper edit requires an explicit historical-shape review.
`SchemaV51Snapshots.swift` freezes all eight `MerianSchemaV51` model classes and
their relationships; the unchanged goal-hint companion retains its V50 owner.

## October 23 — startup ownership integration (focused qualification)

Production startup now builds one explicit non-CloudKit configuration with
unchanged automatic App Group placement, and holds the existing exclusive store
fence across metadata, constructor attempts and classified archive/replacement.
First-parent creation stays beneath the trusted App Group anchor. Test startup
selects memory-only construction before any production path access.

The factory's persistent implementation now lives in
`ModelContainerFactory+Persistent.swift` with a per-bootstrap session,
preserving migration/checksum order and the 600-line review guard. Typed
boundary failures, Objective-C exceptions and missing-container outcomes bypass
persistent retries and destructive recovery. Ordinary classified Swift failures
retain historical signature-gated recovery, with no new stage eligibility.

A default-denied ephemeral construction admission binds only a first successful
attempt to its exact container, configured URL and parent/control fence. Retry,
recovery or subsequent failure cannot mint or revive it. It stays internal to
the bootstrap outcome, with no installed writer consumer. Existing receiving and
saved-result recovery remain token-free; a later clean launch can qualify. No
schema, storage limit, provider policy or release writer changes here. Focused
shared-checkout qualification covers 133 methods / 134 invocations: 130
unchanged methods / 131 invocations from the first run, two corrected XCTest
methods from the second, and the corrected Swift Testing migration method from
the third. The first run's three failures and the second run's incomplete
selector coverage remain retained. Each run preserved all 2,933 frozen
source/project hashes. Source/project/CI-tooling, adversarial guardrail,
Markdown and diff checks passed. Exact combined evidence is
`.artifacts/native-app-capture-handoff-20261020/startup-closure-combined01.json`.
Actual installed App Group path spelling, full affected-target, isolated-source,
and release-stage process-death/save qualification remain open. These checks do
not authorize a stage/start/cleanup writer or feature activation. Canonical
contract: `docs/backend-and-data/08-startup-store-recovery.md`. Activation
disabled; PR116 frozen; deployment hold active; AWS unapproved.

## October 23 — context-local release sizing memo focused validation

Scoped audits now pass one explicitly owned sizing memo through each synchronous
pending/context or page read. It is discarded before page suspension and is not
stored on the audit, repository or graph. Only the pure survivor projection is
reused. Every call still reconstructs current staged evidence, consumer and pair
facts, original receipts and historical funding, validates projection inputs,
and performs final saved-row/header checks. Budget independently remeasures the
package. Ordinary and non-audit callers remain uncached by default.

The key compares canonical full Progress, Prepared, Received, package,
membership and ordered pair values, every serialized byte count and exact origin
values. It never uses only a package ID, header, hash or size. The optional memo
retains at most four entries and 4 MiB of encoded/scalar payload plus bounded
collection and allocator overhead. Key fields are encoded sequentially within
the remaining payload budget; original/origin/pair arrays have an
optimization-only two-element bound. Extra origins, oversized keys or encoding
failure use the unchanged uncached calculation. These are cache bounds, not
changes to media, package, durable-storage or temporary-storage limits, and not
an RSS/encoder-scratch memory guarantee. Nothing cached grants write, admission,
funding or recovery authority.

The single managed `projection-memo-focused01` run passed all 20 methods / 44
invocations, with no missing, unexpected, failed or skipped tests. All 2,929
frozen source/project hashes and all ten candidate hashes remained unchanged.
XCResult `812abef9581843d2905e86ec0bc5fb22.xcresult` and exact coverage are
retained under `.artifacts/native-app-capture-handoff-20261020`. Independent and
IC-1 concurrence preceded execution. The eight Swift/test files remain identical
to the tested candidate; these two result documents were updated only afterward.

A report-only comparison against the retained prior run matches thirteen
unchanged test bodies and the same simulator/configuration. The eight-case
staged-funding method took 905.492 seconds versus 1,165.979 seconds previously;
this single comparison does not establish a general performance guarantee.
Changed workloads are excluded. The first timing extraction failed to recognize
inline `@Test` declarations; correcting that evidence script required no test
rerun. Full affected gates, isolated-source, performance and integrated writer
acceptance remain open. Activation disabled; PR116 frozen; deployment hold
active; AWS unapproved; existing limits unchanged.

## October 23 — typed staged clean routing focused validation

CleanGraph now reconstructs a typed staged funding witness for an exact saved
request. Clean Budget and every scoped audit context route that witness without
opening generic phase, consumer, retained-only or dirty mutation paths. The
budget charges current S and reserved B−S exactly once; metadata and logical
package liability remain B. Staged packages omit ordinary mutable base and
received-liability maps. Physical receipts, shared originals and their identity
headroom retain the outer accounting owner.

The complete pending-root pass indexes six receiving identities plus every
staged/live release ID together. Checked revision arithmetic sums each live
Progress's remaining saves and each staged request's start plus all subsequent
saves, including Released and consumption. A local single-root witness is not a
complete identity/runway audit. Raw paged enumeration still rejects orphan,
foreign, partial and unsupported terminal Released slots, including terminals
without pending membership. Every page revalidates its header and typed facts.

No stage/start, cleanup or terminal writer is introduced. Future writers must
preserve aggregate runway in their exact poststate and qualify disk save and
old-writer closure. The historical sections below describe earlier checkpoints;
this section supersedes their clean-routing exclusion only.

Focused shared-checkout validation passed 18 methods / 40 invocations, with no
missing, unexpected, failed or skipped tests. All 2,929 frozen source/project
hashes and nine candidate hashes remained unchanged. Exact independent and IC-1
review preceded execution. Evidence is retained under
`.artifacts/native-app-capture-handoff-20261020/staged-routing-focused02-coverage.json`,
with XCResult `a086ea035c744545b5526e5c42bd5c01.xcresult`. The preceding
compile-only failure remains retained with zero runtime coverage. Synthetic
release states do not qualify a stage/start or cleanup writer. Full affected
gates, isolated-source and integrated acceptance remain open. Repeated
projection cost, startup writer exclusion and disk save/recovery qualification
are the next integration work; this result makes no performance acceptance
claim. Activation disabled; PR116 frozen; deployment hold active; AWS
unapproved; limits unchanged.

### Historical staged-origin and funding qualification (October 22)

At that checkpoint, the unconsumed `SharedMediaNativeStagedReleaseOrigin` reader
separately validates canonical saved request/origin association, exact receiving
rows, frozen consumer joins and the current header. The saved historical header
is an unverified revision floor, not proof that an atomic stage transaction
occurred. It grants no accounting, staging, release or cleanup authority. All
ordinary and dirty readers below keep their nil-sidecar fences; clean
classification awaits historical funding and global identity/runway
qualification. This leaf passed exact-reviewed focused shared-checkout
validation: 14 methods / 33 invocations, with all 2,929 source/project hashes
unchanged. The preceding test-only compile failure remains retained with zero
runtime coverage. This is not full-target, device, routing or writer
qualification. Evidence:
`.artifacts/native-app-capture-handoff-20261020/staged-origin-focused02-coverage.json`.

The separate staged funding adapter now reuses a private package measurement
with ordinary acquisition accounting. It reconstructs sidecar-free received
current/reserved liability B, charges canonical sidecar data and digest in S,
and requires both S and prospective release maximum A to fit B under the
existing metadata caps. Only the outer ordinary budget owns global receipt and
physical deduplication, logical pools and original identity liability. The
shared prospective assembly uses the current header and next start revision, not
the unverified historical staging floor. It adds no free-space recovery gate or
proof against arbitrary database forgery. Generic clean/dirty sidecar fences
remain closed pending global identity/runway integration; no staging or release
writer is added. Exact-reviewed shared-checkout validation passed 16 methods /
41 invocations on unchanged source across three runs. Two incomplete
selector-coverage reports remain retained; supplemental runs covered only the
missing methods. Every run preserved 2,929 source/project and seven candidate
hashes. Evidence: `staged-funding-composite01.json` under
`.artifacts/native-app-capture-handoff-20261020`. Fresh-context equality is not
a pre-refactor oracle; exhaustive dirty-poststate parity and complete affected
gates remain open. This is not routing, writer or feature acceptance.

At the October 28 checkpoint, `MerianSchemaV67` owned the active global models.
The additive V66→V67 stage adds nullable `allocationData` and `allocationSHA256`
to the existing package-keyed receiving record. It preserves every historical
prepared, result and release-start byte and digest; migration leaves the new
fields nil and creates no remote operation. V66 was frozen and compiled before
active model edits, retaining the closed V64 graph for unchanged models.

Allocation state is currently dormant: there is no installed writer or network
caller. Any populated or partial pair fails closed in receiving, abandonment,
whole-store audits, release staging/start/recovery and terminal readers. Raw
projections and transaction seals include both fields. This conservative hold
prevents local source disposal while remote allocation ownership is unresolved.
A later typed owner must bind exact immutable candidate/attempt identities,
persist before sending and use status-only recovery for uncertain outcomes. No
new queue, retention limit, funding or execution authority is introduced.

Every forward plan appends V66→V67, and V66 has a source-isolated startup plan.
Current stores still open plan-free; rescue/quarantine eligibility is unchanged.
V67 disk migration, startup and rejection coverage is locally qualified through
combined focused Debug evidence: 189 methods / 223 cases, comprising 185
unchanged passing methods and four repaired tests that passed their focused
rerun. All 3,037 native/project inputs were checked; only the two reviewed test
files changed between runs, and no structured runtime warnings were reported.
The first run's four failures remain retained: a cold-owner fixture lifetime
error and stale exact rejection-error expectations. Production behavior did not
change for the rerun. Engine review, complete iOS tooling, migration guardrails,
project and bounded preflight checks passed. Evidence is
`.artifacts/native-app-capture-handoff-20261020/photo-allocation-v67-combined01.json`.
This is shared-checkout checkpoint evidence, not a new Release, full-target run
or complete photo journey. The earlier V66 snapshot remains compile-only
evidence. See the
[scan-ingestion guide](16-scan-ingestion-reliability-and-recovery.md) for the
separate server boundary and remaining end-to-end integration.

**Historical V66 foundation (October 22):** the following paragraphs retain that
checkpoint's contract and evidence; the current schema is V69 and typed
release-stage/start owners have since been integrated separately.

`MerianSchemaV66` owned the active global models. Its lightweight V65→V66 stage
adds optional `releaseStartData` and `releaseStartSHA256` to the existing
package-keyed `SharedMediaReceivingIntentRecord`. Historical rows preserve their
identity, phase/revision and exact prepared/result bytes and digests; both new
fields remain nil. V65 was frozen and compiled first. Its receiving record is an
exact scalar snapshot, while unchanged models alias the entire closed V64 graph.
No operation, request, relationship, file ownership or activation is inferred.

Every current generic receiving decoder, clean/dirty audit, direct release
reader and raw whole-store page rejects any populated or partial sidecar,
including foreign/orphan rows. Complete Row equality includes both fields. There
is no sidecar writer or clearing route in this foundation. Later request staging
and release start require their own typed audit, historical funding, aggregate
revision runway and durable save/recovery qualification. Numeric limits and
original-operation recovery restrictions remain unchanged.

V65 introduced the receiving-intent table through V64→V65. Existing prepared,
received and abandoned handling retains its separate typed owners and tests;
this schema amendment does not broaden their authority. Earlier V64 migration
and V65 validation evidence remains historical. Current V66 disk migration, cold
reopen, startup recovery and rejection checks passed in the reviewed 17-suite
shared-checkout simulator selection (177 methods / 232 invocations). The
retained first-run orphan-error expectation failure was corrected in one test
method and passed on its focused rerun; production was unchanged. Both runs
preserved all 2,927 source/project hashes. This is installed-simulator
foundation evidence, not device or full-feature acceptance. Exact evidence and
remaining integration gates are recorded in the local continuation summaries and
[alpha readiness status](../rfcs/identification-history-alpha-readiness-2026-10-11.md).

V64 added the inactive scalar `SharedMediaAcquisitionReceiptRecord`. The
additive V63→V64 stage creates no receipts. V63 is frozen, including its
relationships and native ownership fields. V63 previously added scalar
`SharedMediaConsumerRecord` ownership. Queue, scan and analysis records default
to explicit legacy authority with no binding; photo packages default to pending
accounting. The lightweight V62→V63 stage never infers ownership from paths,
rewrites submitted snapshots or adopts files. V62 freezes its complete changed
relationship graph and preparation records in three snapshot files; that
outgoing graph compiled before active models changed. Disk migration and
cold-reopen validation passed in the 115-test focused foundation run. Native
consumer transaction integration remains in progress. Nonempty consumer state
blocks legacy shared-storage construction and cleanup until the corresponding
owner is implemented. No production consumer is created by this foundation.

The preceding V62 graph includes four inactive photo-preparation entities, four
shared-storage entities, two typed inbox ownership entities and two scalar
derivative ownership entities. V61 freezes its inbox records in
`SchemaV61InboxSnapshots.swift` and aliases the unchanged V60 graph. That
outgoing graph compiled before adding V62. The lightweight V61→V62 stage starts
pair/work tables empty and never adopts files or infers completion. Disk
preservation and startup validation passed; the subsequent shared-purge
qualification and its full native run are recorded in SMA-1. V60 freezes its
four shared records in `SchemaV60SharedStorageSnapshots.swift` and aliases the
unchanged frozen V59 graph. That outgoing graph compiled before adding V61.
V60→V61 is additive; migration creates empty inbox tables and does not adopt
files or infer historical ownership. Its disk and startup validation passed in
the 116-case schema gate. Source validation and the retained full-run failures
plus 50 passing correction checks are documented in the current SMA-1 status; no
exact-final-candidate full-green or live retention claim is made. V59 is frozen
in `SchemaV59ScanSnapshots.swift`, `SchemaV59QueueSnapshots.swift` and
`SchemaV59PhotoPreparationSnapshots.swift`; that complete graph compiled before
adding V60. The V59→V60 disk migration and startup recovery passed locally. The
inactive storage suite passed 16 tests. A full shared-checkout run retained four
architecture/inventory failures; the formatting-only production correction and
expanded purge tests passed all 23 targeted checks. Unchanged passing runtime
results are reused with independent/IC-1 concurrence; neither an exact-candidate
full green rerun nor isolated-source qualification is claimed. See the current
[SMA-1 status](../rfcs/shared-media-allocation-ownership-2026-10-16.md). V58 is
frozen in `SchemaV58ScanSnapshots.swift` and `SchemaV58QueueSnapshots.swift`;
that complete outgoing graph compiled before adding the scalar P1 ledger. V59
source evidence remains in the NCO-1/ISQ-1 records. V57 is frozen in
`SchemaV57ScanSnapshots.swift` and `SchemaV57QueueSnapshots.swift`; the full
relationship graph compiled before adding queue qualification. V56 is frozen in
`SchemaV56ScanSnapshots.swift` and `SchemaV56QueueSnapshots.swift`; the graph
compiled before adding the state-cache relationship. V55 is frozen in
`SchemaV55ScanSnapshots.swift` and `SchemaV55QueueSnapshots.swift`; its graph
was compiled before making completion nullable. V54 is frozen in
`SchemaV54ScanSnapshots.swift` and `SchemaV54QueueSnapshots.swift`; the outgoing
graph was compiled before active-model edits. V53 is independently frozen in
`SchemaV53ScanSnapshots.swift` and `SchemaV53QueueSnapshots.swift`. V52 is
independently frozen in `SchemaV52ScanSnapshots.swift` and
`SchemaV52QueueSnapshots.swift`. Disk migration suites create source stores from
the frozen snapshots, migrate V49 through V50 and V51 into the current schema,
and migrate both V50 graphs through their source-isolated custom plans. The V51
fixture verifies production metadata selection and preserves scan, media,
collection, preference, queue, event, deletion and goal-hint state while adding
nullable provenance, then verifies a current-schema reopen. That proves
candidate self-consistency; genuine released-binary physical install-over and
second-launch gates remain separate release evidence.

There is **no direct model list** in `MerianApp.swift`. The app dynamically
inherits `CurrentSchema` and the active global models. A schema bump must still
update the ordered migration plans, immediate-predecessor recent-source model,
and `ModelContainerFactory` routing required by the migration workflow.

Custom migration stages must save through the shared migration save helper in
`SchemaVersions.swift`. The helper rolls back and rethrows on save failure, and
scratchpad namespaces are cleared only after the save succeeds. Do not use
`try? context.save()` or a bare `try context.save()` in migration code; a failed
media/history backfill must abort migration rather than silently opening an
incomplete upgraded store. Migration fetch failures must also propagate instead
of being logged and ignored. Fetches inside migration stages must use the
concrete schema type for that stage (`MerianSchemaV{N}.LocalScanRecord`, etc.),
not `CurrentSchema` or active global models, because the migration context is
bound to historical model metadata. Relationship models that are added in a
historical schema must also be schema-scoped snapshots; V41 owns
`MerianSchemaV41.CapturedMediaEntry` so V40→V41 can create media-entry rows
without SwiftData casting V41 records to active `LocalScanRecord` or
`OfflineQueuedScan`. Custom migrations that create relationship rows must insert
each new row into the migration `ModelContext` before assigning the
relationship; relationship assignment alone is not a durable insert path while
SwiftData is inside staged store migration.

The current source schema is `MerianSchemaV72`; see the current checkpoint at
the top of this document for artifact storage and qualification limits. V68
added queue presentation storage. V67 added nil-default allocation columns
through lightweight V66→V67; these remain closed to existing owners until the
dedicated allocation lifecycle is qualified. V66 added optional release-request
columns through lightweight V65→V66. V65 added an empty receiving intent table
through lightweight V64→V65. Canonical codec and reservation validation are
separate from typed staging/receiving and Capture acceptance; the schema does
not activate those paths. V64 added an empty acquisition receipt table through
lightweight V63→V64. V63 added explicit native consumer authority and
pending/retained accounting through lightweight V62→V63. All existing rows
retain their legacy semantics. V62 added `SharedMediaDerivativePairRecord` and
`SharedMediaDerivativeWorkRecord` through lightweight V61→V62. Pair rows bind an
exact original, revision and AI/display membership; work rows retain prepared
identities, writer state and explicit retirement facts. Existing data is never
reinterpreted as derivative ownership. The schema prerequisite rejects nonempty
derivative rows until the paired owner is implemented and qualified. V60 added
scalar `SharedMediaInventoryRecord`, `SharedMediaAllocationRecord`,
`SharedMediaReferenceRecord` and `SharedMediaLeaseRecord` through lightweight
V59→V60. V61 adds `SharedMediaInboxSourceRecord` and
`SharedMediaInboxHandoffRecord` through lightweight V60→V61, retaining typed
source identity, writer state, fixed destinations and exact handoff ownership.
These rows grant no live capture or deletion authority. Migration starts these
tables empty and does not inventory files. The inactive repository requires
explicit qualification roots and persists root/store binding,
generation/revision, reservations and logical holds. Legacy observations never
grant completeness, admission or deletion authority. Any new row blocks identity
replacement and library purge before existing callbacks; only future reviewed
owner adapters can release that barrier. The isolated `p1Qualification` adapter
uses existing fields for joint P1/shared reservation and completion, with
explicit asset/reference/lease identities and held interruption states. Its
logical acquisition and metadata budgets do not add a second physical-file
reservation. It exposes no deletion or barrier release. No live producer uses
the new allocator. See the
[owner README](../../apps/ios/Merian/Core/Data/SharedMediaStorage/README.md).

V59 adds `PhotoPreparationRecord`, `PhotoPreparationAsset`,
`PhotoPreparationReference` and `PhotoPreparationLease`, with scalar IDs and no
relationships to the legacy graph. The immediate V58 plan is additive and starts
this ledger empty. Optional lease `sourceIdentity` binds an app-owned inbox
source; its retained physical liability survives destination commit until
confirmed source removal or explicit return to the source owner. It confers no
AI admission. `supportingContextData` uses a bounded version-1 local envelope
for ordered contexts and crop/display presentation, separate from media bytes.
The original-reference handle carries only IDs and generation/revision
assertions; resolution under the owner lock provides authority. Purge retires
ownership, confirms file/namespace cleanup and only then removes ledger rows.
Ordinary Capture access remains nil. Recent milestones:

- V38 added single-value audio/context storage (`audioFilePath`,
  `observationContextJSON`) to both local and offline scan models.
- V39 normalized those payloads into array-based intermediates
  (`audioFilePaths`, `observationContextsJSON`) for mixed-media migration
  safety.
- V40 added `capturedMediaJSON` and `coverImagePath`, backfilling the ordered
  mixed-media history used by the active models. `capturedMediaJSON` remains the
  preferred scalar read source for hot UI paths.
- V41 added first-class schema-scoped `CapturedMediaEntry` rows and
  `capturedMediaEntries` relationships on both `LocalScanRecord` and
  `OfflineQueuedScan`, while continuing to write `capturedMediaJSON` as the
  scalar durability/read mirror.
- V42 added first-class `fieldNotes` columns to both `LocalScanRecord` and
  `OfflineQueuedScan`, then performed the active-schema handoff after freezing
  V41 snapshots. The legacy per-scan UserDefaults bridge remains a fallback
  only; `FieldNotesRepository` promotes bridge-only notes back into SwiftData.
- V43 added AI-derived sex observation metadata (`sex`, `sexConfidence`,
  `sexEvidence`) to completed local scans, matching the cloud `scans` columns
  introduced by migration `20260518090000_add_scan_sex_metadata.sql`.
- V44 added optional `petIdentificationData` to completed local scans. It stores
  the sanitized dog/cat `PetIdentification` object from `public.scans` so
  Insight, library search, sharing, and Explore can show a confident pet label
  without rewriting species taxonomy or preferred-name data.
- V45 added optional invasive-status context (`invasiveStatusRegion`,
  `invasiveRationale`, `invasiveConfidence`) to completed local scans, matching
  the cloud `scans` columns introduced by migration
  `20260703120000_add_invasive_context_to_scans.sql`.
- V46 was a shipped no-op schema with the same SwiftData model checksum as V45.
  V44/V45/V46 remain available as historical types and source-specific recovery
  inputs, but they must not appear in the full historical
  `MerianMigrationPlan.schemas` or `MerianMigrationPlan.stages`; that plan stays
  linear through V42→V49 so unknown older stores do not force SwiftData to
  validate the duplicate-prone recent representatives. V47 keeps local-scan,
  captured-media, and collection entities frozen inside V47, and keeps its
  queued scan model scalar-only. V44, V45, and V46 stores skip V47 and jump
  directly to V49 from source-isolated V44→V49, V45→V49, and V46→V49 plans so
  SwiftData never migrates unchanged entities across duplicate-prone recent
  representatives. App startup reads store metadata before creating
  `ModelContainer`: fresh/current V69 stores open without a migration plan,
  known recent stores use the source-isolated
  V68/V67/V66/V65/V64/V63/V62/V61/V60/V59/V58/V57/V56/V55/V54/V53/V52/V51/V50/V49/V48/V47/V46/V45/V44/V43/V42
  plans, and only unknown older stores use the full historical plan. V68 needs
  only lightweight V68→V69; earlier plans retain their previous stages and
  append V68→V69. Each V50 plan contains its custom V50→V51 preference-ownership
  stage followed by
  V51→V52→V53→V54→V55→V56→V57→V58→V59→V60→V61→V62→V63→V64→V65→V66; the V49 plan
  prepends the required lightweight V49→V50 hop. Immediate predecessors
  therefore never validate unrelated history. The V42 and V43 recent plans jump
  directly to V49 to avoid validating older full-historical custom stages and to
  keep V42 off the older V42→V43 bridge that still failed on real TestFlight
  stores, while V45 and V46 deliberately use one matching source representative
  each before the V49 repair target. Stores that still hit SwiftData's
  duplicate-checksum validator during plan construction retry with the same
  source-isolated recent plans before legacy rescue or safe mode. Safe mode
  itself creates an empty in-memory current-schema container without any
  migration plan; it does not validate this historical ladder again.
- V47 added `OfflineQueuedScan.inferenceImagePaths` and `visualMediaItemsJSON`
  so queued video replay can keep sampled inference frames separate from the
  user-visible playback video timeline.
- V48 added persisted queue retry metadata on `OfflineQueuedScan`, plus
  `OfflineJobRecord` and bounded `OfflineQueueEvent` models for scan ingestion,
  cloud deletion, collection sync, diagnostics, and future offline work.
- V49 is a startup store-repair schema. It preserves the V48 scheduler model,
  adds `OfflineQueuedScan.queueSchemaRepairGeneration`, and migrates both the
  known-good V48 source and the accidental optional-queue V48 TestFlight source
  forward through source-specific V48→V49 plans. The field was introduced as a
  repair-generation/support marker. It remains in every released V49+ model as
  an inert compatibility scalar; the current queue runtime neither reads nor
  mutates it. Removing it would change the persisted model and therefore
  requires a separately planned future migration. Startup diagnostics record
  redacted store metadata, model-version fingerprints, attempted plan names, and
  error-domain/code fingerprints so failing devices can share evidence without
  exposing local paths, account IDs, scan text, or media URLs.
- V50 adds the scan-keyed `OfflineQueuedScanGoalHint` companion through a
  lightweight V49→V50 migration. The released V49 `OfflineQueuedScan` model is
  reused unchanged. A dedicated `MerianRecentV49MigrationPlan` isolates the
  V49→V50 tail, while older source-isolated recovery plans reach V49 first and
  then apply the same lightweight stage. The migration creates no hint rows for
  V49 stores because V49 never persisted a selected goal; only eligible capture
  running V50 or later may insert one. V50 was processed in two released model
  graphs under the same `50.0.0` identifier: the original graph names the
  collection application tombstone `isDeleted`, while the later graph names it
  `isPendingDeletion` with `@Attribute(originalName: "isDeleted")`. The physical
  stored column and `is_deleted` Edge field are unchanged, but the Swift-side
  rename produced a distinct Core Data model checksum. Startup fingerprints the
  stored checksum and selects either `MerianSchemaV50` or
  `MerianReleasedActiveSchemaV50`; unknown V50 checksums fail closed. Separate
  disk fixtures verify both graphs, tombstone true/false values, relationships,
  and the goal-hint companion through their source-exact V50→V51 stages and the
  shared V51→V52→V53 tail.
- V51 makes `UserSpeciesPreference` account-scoped. Its stable unique ID
  combines the owner UUID and normalized scientific name, while `ownerUserId`
  supports bounded account queries. The custom V50→V51 stage discards
  device-global V50 rows because their owner cannot be inferred safely; startup
  applies the same fail-closed rule to legacy defaults. All other active
  persisted shapes remain compatible with V50. V35...V48 explicitly chain the
  immutable V34 preference type instead of resolving the mutable active model,
  preserving their released source checksums. Dedicated
  `MerianRecentV50MigrationPlan` and `MerianReleasedActiveV50MigrationPlan`
  variants handle the two immediate-predecessor graphs, and all older recent
  plans append the same custom stage after reaching frozen V50.

- V52 adds optional `LocalScanRecord.identificationProvenanceData` through a
  lightweight V51→V52 migration. It stores the bounded, content-free execution
  metadata from Identify and owner history. Nil preserves legacy semantics;
  present unknown or malformed metadata cannot use Gemini confidence bands. All
  plans retain this stage. At its introduction, the V51 plan validated only V51
  and V52; it now appends the V53 stage. No other stored property changed in
  V52; outgoing V51 was frozen and compiled before active edits. The frozen
  `MerianSchemaV52` preserves that graph for upgrades to V53.

- V53 adds optional `LocalScanRecord.primaryIdentificationData` and reserved
  `confirmedSpeciesIdentityData` through lightweight V52→V53. Both remain nil
  for existing observations. V52 was frozen and compiled before editing the
  active model. Every older plan appends the stage, and
  `MerianRecentV52MigrationPlan` now contains V52, V53, V54, V55, V56, V57, and
  V58. The primary bytes preserve the versioned original AI label and resolution
  independently of dictionary enrichment or review. Required missing, malformed
  or unpaired snapshots remain integrity failures, never legacy results.
  Duplicate explicit completions preserve saved review/media state and reject
  conflicting identity or provenance. The native review checkpoint now stores
  the strictly validated server review envelope in the confirmation field:
  revision, nullable identity and mirrored review tuple. An authoritative clear
  retains its revision after reopening. No legacy boolean, typed override,
  dictionary UUID or arbitrary stored bytes establishes this authority. History
  and acknowledgements merge under one fresh-context transaction gate; pending
  local intent remains separate. This consumer adds no persisted field or
  migration and does not enable a protocol-5 producer.

**Edge DTO Layer** (`apps/ios/Merian/Core/AI/InferenceEdgeDTOs.swift`): The
marked Identify `EdgeResponseWrapper` / `EdgeResponse` graph is generated from
the executable server contract and owns explicit coding keys and decoders.
`EnrichScanResponse` (the `/enrich-scan` response) remains a separate
hand-written contract. `EnrichScanResponse` contains nested `EnrichData` (maps
`habitat_description`, `gbif_taxon_key`, `taxonomy`, and
`similar_species: [SimilarSpeciesEntry]?`) and `SimilarSpeciesEntry` (maps
`scientific_name`, `common_name`, `reference_image_url`, `iucn_red_list_status`,
plus optional lookalike relation metadata such as `reason`, `visual_traits`,
`confidence`, `source`, `review_status`, `is_bidirectional`, and `sort_order`)
structs. `EdgeResponse` also contains a nested `IdentificationCandidate` struct
(`scientific_name: String`, `confidence_score: Double`,
`distinguishing_feature: String?`) and a
`candidates: [IdentificationCandidate]?` field mapping the `/identify` response
candidates array. `distinguishing_feature` is required in the Gemini schema and
TypeScript types but optional in Swift (`String?`) for graceful decoding of
pre-migration JSONB rows that have the two-field shape. `EdgeResponse`
additionally contains a nested `ImageQuality` struct (`sharpness: Int?`,
`framing: Int?`, `diagnostic_utility: Int?`, `overall_score: Int?`) and an
`image_quality: ImageQuality?` field. `EdgeResponse` may also include
`pet_identification: PetIdentification?`, decoded into `SpeciesData` only when
the sanitized confidence is displayable. When adding new fields to either Edge
Function response, update both the TypeScript schema and the corresponding Swift
`Codable` struct simultaneously.

**`SpeciesData` pet display field**
(`apps/ios/Merian/Models/Species/SpeciesObservationModels.swift` and
`apps/ios/Merian/Models/Species/SpeciesData.swift`): `PetIdentification` is a
`Codable`, `Equatable`, `Hashable`, and `Sendable` value with `speciesGroup`,
`label`, `labelType`, `confidenceScore`, and `evidence`.
`SpeciesData.petIdentification` is optional and display-only. It can make the
Insight headline read like "Australian Cattle Dog mix" while the subtitle still
shows the underlying scientific name, such as `Canis lupus familiaris`. It must
not be stored as a species preferred common name.

**`SpeciesData` override fields**
(`apps/ios/Merian/Models/Species/SpeciesData.swift`): `SpeciesData` carries four
identification-review fields that are never part of the Edge response but are
synthesised from `LocalScanRecord` when opening a historical scan:

- `aiScientificName: String` — always set to `LocalScanRecord.scientificName`
  (the AI's original identification). Preserved immutably (`let`) so the UI can
  display "AI originally suggested X" after an override. Derived in
  `InferenceHistoricalRecordProjection` as `record.scientificName`.
- `userIdentificationOverride: String?` — mirrors
  `LocalScanRecord.userIdentificationOverride`. When non-nil,
  `InferenceHistoricalRecordProjection` sets `speciesData.scientificName` to the
  override name directly (not via an async patch), so the correct title is
  immediately visible on sheet open. All accompanying species-dict fields
  (`commonName`, `hazardType`, `taxonomy`, etc.) first receive an atomic cleared
  placeholder through `BackgroundDatabaseActor.beginScanIdentificationOverride`,
  then are resolved by `InferenceReviewWorkflowCoordinator` and persisted to
  `LocalScanRecord` through
  `BackgroundDatabaseActor.updateScanWithOverrideSpeciesData` when hydration
  succeeds. The state therefore survives reopen without mixing species even if
  hydration fails. Drives the "Your ID" state in `ConfidenceBadge`.
- `userConfirmedIdentification: Bool` — mirrors
  `LocalScanRecord.userConfirmedIdentification`. Cloud-synced. Drives the
  "Confirmed" state in `ConfidenceBadge`.
- `isFlagged: Bool` — mirrors `LocalScanRecord.isFlagged`. Legacy V31 moderation
  field retained for schema compatibility; it no longer affects the Insight
  confidence badge or candidate-review UI.

**`SpeciesData` mutable display fields**: Three `SpeciesData` properties are
declared `var` (not `let`) because review presentation actions publish a
full-value `SpeciesData` replacement after resolving the override species from
`species_dictionary`:

- `var scientificName: String` — patched by `applyIdentificationOverride` and
  `resetIdentificationReview` to the chosen/reverted name. On `load(from:)`, set
  to `userIdentificationOverride ?? record.scientificName` so the correct name
  is visible immediately.
- `var commonName: String` — replaced by the review workflow with the override
  species' canonical common name from `species_dictionary.common_names`. Also
  persisted to `LocalScanRecord.commonName` by
  `updateScanWithOverrideSpeciesData` so the name survives reopen.
- `var iucnRedListStatus: String?` — replaced by the review workflow with the
  override species' conservation status. Also persisted to
  `LocalScanRecord.iucnRedListStatus` by `updateScanWithOverrideSpeciesData`.

`aiScientificName` remains `let` — it is set once at init and never mutated,
making it a safe anchor for revert operations regardless of how many times the
user cycles through overrides.

**Historical Sync DTO**
(`apps/ios/Merian/Core/Data/Database/HistoricalSync/Models/HistoricalSyncModels.swift`):
`HistoricalScanResponse` (the cloud sync DTO) includes
`candidates: [CloudIdentificationCandidate]?`,
`pet_identification: PetIdentification?`, `is_biological_subject: Bool?`,
`user_identification_override: String?`, `user_confirmed_identification: Bool?`,
`image_quality_score: Int?`, and the generated `CapturedMediaWireManifestDTO?`
boundary. Raw PostgREST scan pages are split into rows and decoded independently
with the SDK's production decoder. A malformed Captured Media row is quarantined
with bounded structural diagnostics, while valid neighbors continue; pagination
advances by the raw remote row count rather than the accepted DTO count.
`CloudIdentificationCandidate` is a plain `Decodable` struct
(`scientific_name: String`, `confidence_score: Double`) that maps the JSONB
array from `public.scans`. `HistoricalDatabaseActor.ingestScans` re-encodes
candidates to `[IdentificationCandidate]`, writes `is_biological_subject` when
present (retaining the historical `true` default only for older null rows),
writes `user_identification_override`, writes `user_confirmed_identification`
(defaulting to `false`), and writes `image_quality_score`. `updateExistingScans`
reconciles `isBiological` only from a non-null cloud value, only writes
`candidatesData` if `existing.candidatesData == nil`, only writes
`userConfirmedIdentification` in the `true` direction (cloud=true, local=false)
to avoid overwriting an unsynced local state, and backfills `imageQualityScore`
when the local value is `nil` and the cloud has a value. This reuses the
existing local field and requires no SwiftData schema migration.

### `OfflineQueuedScan`

Captures state when network connectivity is unavailable. `MerianSchemaV13` added
`zoomFactor` so the active zoom level is preserved through offline queuing and
replayed to the Edge function when connectivity is restored. `MerianSchemaV40`
introduced the canonical ordered mixed-media timeline, and `MerianSchemaV41`
promoted that timeline into a first-class related model while keeping the JSON
mirror for migration safety and compatibility.

- `id`: String (UUID)
- `timestamp`: Date

- `capturedMediaJSON`: String? (Added in `MerianSchemaV40`. Preferred scalar
  read source for the ordered mixed-media timeline. Still written alongside
  relationship rows so UI, migration, and lightweight fetch paths can
  reconstruct media without faulting child `@Model` objects.)
- `capturedMediaEntries`: [CapturedMediaEntry]? (Added in `MerianSchemaV41`.
  Relationship mirror of the ordered persisted media timeline. Each entry stores
  its slot index, modality, storage location, and either a media path or
  serialized description payload. Used as a fallback if `capturedMediaJSON` is
  missing or unparsable.)
- `coverImagePath`: String? (Added in `MerianSchemaV40`. First image extracted
  from the canonical media timeline, used for queue thumbnails without reparsing
  the full payload.)
- `fieldNotes`: String? (Added in `MerianSchemaV42`. Private user-authored notes
  captured while the scan is queued. These are carried through
  `BackgroundDatabaseActor` when the queued row becomes a `LocalScanRecord` and
  are resolved through `FieldNotesRepository` before falling back to the legacy
  UserDefaults bridge.)
- `gpsLatitude`, `gpsLongitude`, `gpsElevation`: Double?
- `weatherCondition`, `locationName`: String?
- `weatherTemperatureF`, `blurScore`: Double?
- `subjectDistanceInMeters`: Float?
- `zoomFactor`: Double? (Added in `MerianSchemaV13`. Active zoom factor at
  capture. `nil` at 1× — omitted when it carries no signal.)
- `scanStateRaw`: Int (Added in `MerianSchemaV33`. Raw value of
  `ScanQueueState`, replacing the old `isUploaded: Bool` + `isDeleted: Bool`
  pair. Stored as `Int` for `#Predicate` compatibility. Valid values: `0` =
  `.pending`, `1` = `.uploading`, `2` = `.staged`, `3` = `.inferencing`, `5` =
  `.failed` (raw value 4 reserved). Defaults to `0` (`.pending`). Access via the
  typed `queueState: ScanQueueState` computed property — never read
  `scanStateRaw` directly in business logic. The `migrateV32toV33` custom
  migration stage backfills this field from the old booleans: `isDeleted=true` →
  `5`, `isUploaded=true` → `2`, else → `0`.)
- `stagedR2Keys`: [String]? (Added in `MerianSchemaV33`. Cloudflare R2 object
  keys written atomically by `BackgroundDatabaseActor.markScanAsStaged` only
  after the upload generation has no active sibling transfer and its
  successful-member accumulator exactly covers the expected media manifest. Task
  disappearance is a wait signal, not success evidence. The array may contain
  image staging keys plus queued-audio and queued-video staging keys;
  `dispatchInferenceDownloadTask` splits them into `r2ObjectKeys`,
  `audioR2ObjectKeys`, and `videoR2ObjectKeys` based on the canonical media
  timeline. Eliminating auth-dependent key reconstruction at inference time —
  keys are recorded at upload-completion time under the auth session that
  performed the upload, preventing the 403 IDOR edge case that occurred when
  keys were reconstructed hours later from an expired session. `nil` for scans
  migrated from V32; `replayInferenceForUploadedScans` falls back to
  reconstructing keys from the current session for those records.)
- `inferenceImagePaths`: [String]? (Added in `MerianSchemaV47`.
  Documents-relative image filenames used only for inference replay. Video
  captures store sampled frames here while `capturedMediaJSON` keeps the
  user-facing media timeline as one video item with a thumbnail.)
- `visualMediaItemsJSON`: String? (Added in `MerianSchemaV47`. Encoded
  `[IdentifyVisualMediaItem]` aligned one-to-one with `inferenceImagePaths`, so
  replay can tell `/identify-multimodal` which inference images are still photos
  versus ordered video frames. Still-photo entries may also carry the transient
  `focusRegion` after client/Edge geometry validation. The region remains a
  non-authoritative attention hint, not a persisted primary-subject decision;
  this reuses the existing JSON attribute and does not require a schema
  migration.)
- `queueAttemptCount`: Int (Added in `MerianSchemaV48`. Persisted retry count
  for the queued scan. Replaces the older process-local `uploadRetryCount`
  authority and feeds the automatic retry budget. Scan-ingestion control mirrors
  this value on `OfflineJobRecord.attemptCount`; reads and mutations use their
  nonnegative monotonic maximum.)
- `queueLastAttemptAt`, `queueNextRetryAt`: Date? (Added in V48. Used by
  `OfflineQueueRetryPolicy` and the scheduler to survive app relaunch without
  losing backoff state.)
- `queueLastErrorCode`, `queueLastErrorMessage`: String? (Added in V48.
  User/support-facing last local retry, completed-server-result recovery marker,
  or terminal error. `server_result_local_recovery_pending` durably fences a
  known owner result from provider redispatch; the matching `_exhausted` code
  pauses that recovery for explicit user retry. A deterministic Captured Media
  decode failure uses `server_result_local_recovery_contract_mismatch` and
  pauses on the first targeted hydration attempt without clearing the same
  no-redispatch fence or spending the transient retry budget. High-authority
  completion and `server_retryable_failure` state is mirrored on the
  scan-ingestion job; serialized transitions reconcile both copies before
  mutation, with completion taking precedence.)
- `queueLastHTTPStatus`: Int? (Added in V48. Last HTTP response status
  associated with upload or inference retry handling.)
- `queueLastServerStatus`, `queueLastServerStage`: String? (Added in V48.
  Mirrors `/check-scan-status` ingestion job state for server-owned work.)
- `queueLastServerRetryAfter`: Date? (Added in V48. Parsed server retry window
  for retryable ingestion jobs.)
- `queueUpdatedAt`: Date (Added in V48. Last durable queue metadata mutation.)
- `queueNeedsAttention`: Bool (Added in V48. Terminal user-actionable local
  problems stay visible instead of being purged as disposable tombstones.)
- `queueSchemaRepairGeneration`: Int (Added in V49 and unchanged through V51.
  Defaults to `1`. It is a released compatibility field; the current queue
  runtime does not read or mutate it. Preserve it until a future intentional
  schema version and migration remove it.)

The V47→V49 migration is custom. It initializes the retry/status fields for
every existing queued scan and creates a `scan-ingestion:{scanId}`
`OfflineJobRecord` so stores that already contain queued image, video, audio, or
description scans reopen persistently instead of falling back to safe mode after
the schema update. Preserve the display timeline (`capturedMediaJSON` /
`capturedMediaEntries`) and inference-only video frame fields during this
backfill. V47 source stores snapshot every queued-scan field needed to recreate
the row in `willMigrate`, delete the scalar V47 source rows, then use those
snapshots to repair or recreate current-schema queued scans and seed
`OfflineJobRecord` / `OfflineQueueEvent` rows. That avoids SwiftData carrying a
stale V47 model identity into V49 while preserving all queued media kinds.

The V48→V49 migrations snapshot queued scans before recreating V49 rows and
normalize queued-scan retry metadata. Known-good V48 stores migrate directly to
V49. The accidental optional-queue V48 TestFlight source has its own
`MerianSchemaV48OptionalQueue` and recovery plan; it snapshots optional queue
fields in `willMigrate`, deletes the source rows, and recreates V49 queued scans
with non-optional defaults (`queueAttemptCount = 0`, `queueUpdatedAt = now`,
`queueNeedsAttention = false`) when the optional source stored `nil`.

### `OfflineQueuedScanGoalHint`

Added in released `MerianSchemaV50` and retained through the
`ActiveOfflineQueuedScanGoalHint` alias in current V59 source. This optional
companion exists only for a queued scan submitted from an eligible live Capture
goal selection.

- `scanId`: String, unique and equal to the queued scan ID.
- `userFieldTripId`: String identifying the selected standard outing.
- `itemId`: String identifying the selected current checklist goal.

Foreground and background completion fetch this row by scan ID and send it both
with scan ingestion and the post-persistence Field trip acknowledgement call.
The V49→V50 migration intentionally leaves existing queue rows without a
companion because there is no durable V49 source value from which to reconstruct
the user's selection. A migration must never infer a goal from current outing
state or another mutable cache. Successful queue finalization deliberately
preserves the companion: after the queue row is gone it becomes a small durable
progress outbox. Online scheduler runs replay those orphaned hints after
relaunch, and only a successful/terminal server progress resolution removes the
row. Explicit user cancellation and orphan repair for scans that will never
exist may still delete it. It is not related to `OfflineQueuedScan` through a
SwiftData relationship, does not contain media or inference input, and is not a
cache for Insight contribution cards.

### `OfflineJobRecord`

Added in `MerianSchemaV48` and carried forward unchanged through V50.
Scheduler/control-plane row for media-agnostic offline work. Current `kindRaw`
values are `scanIngestion`, `cloudDeletion`, `identificationReviewSync`,
`observationPublicationSync`, `observationReanalysisSync`, `collectionSync`,
`speciesPreferenceSync`, and `future`; current `statusRaw` values are `pending`,
`running`, `waiting`, `needsAttention`, `complete`, and `cancelled`.

Prepared reanalysis jobs use `observationReanalysisSync` with the existing
`scan-ingestion:<child UUID>` erasure index. A local version-2 `draft` envelope
retains owner, parent/source/child and ordered evidence before recipient
preflight, without a processor. One-time binding replaces only this metadata
with the immutable version-seven owner/exact-request envelope and unused
analyze-dispatch evidence. Atomic consumption records the original local attempt
before an analyze call; subsequent attempts recover outcomes only. Version-one
bound requests remain readable as unknown/recovery-only, without rewriting their
bytes. Versions 2–6 retain their existing unbound meanings. Replay never changes
a bound request, resets consumed evidence or revives terminal work. The
qualified V58 row supplies independent parent/source/owner routing and deletion
linkage. The distinct raw kind excludes them from ordinary complimentary-funding
restoration. Adding a raw string value changes no stored schema shape or retired
snapshot. Atomic staging remains held until dedicated execution is connected.

Prepared publication jobs use
`observation-publication:<observation UUID>:<operation UUID>` so atomic scan
erasure can locate them even when subject/consent metadata is damaged. This key
is an erasure index: the operation UUID remains globally single-use. Rebinding
it to another owner, observation, analysis or consent fingerprint is rejected
before I/O. Their versioned metadata retains exact consent until server
admission is proven, then only owner/identities, a local canonical-consent
SHA-256, bounded status and observation time. Both terminal receipts use
complete jobs and persist until scan or account deletion and cannot be revived
by same-ID staging. This raw kind changes no stored schema shape or frozen
snapshot. Native delivery uses the existing monotonic `attemptCount`,
`lastAttemptAt` and a 180-second `nextRunAt` claim deadline to reject stale
completion/retry writes, including identical-consent successors. Local permanent
delivery failures use `needsAttention`, preserving consent or polling metadata
without fabricating a server outcome. The scheduler admits only valid envelopes
owned by the current account. Ordinary UI enqueue and rollout remain disabled.
See
[publication persistence](../../apps/ios/Merian/Core/Data/AnalysisHistory/README.md#prepared-publication-persistence).

- `id`: String (unique stable job id such as `scan-ingestion:{scanId}`,
  `cloud-deletion:{scanId}`, or `collection-sync`.)
- `kindRaw`, `statusRaw`: String enum raw values.
- `subjectId`: String? (Scan id or other domain id, when applicable.)
- `priority`: Int
- `createdAt`, `updatedAt`: Date
- `lastAttemptAt`, `nextRunAt`: Date?
- `attemptCount`: Int Tracks bounded automatic retry attempts for ordinary
  durable jobs. Scan ingestion and collection sync pause at `needsAttention`
  after `OfflineQueueRetryPolicy.maximumAutomaticRetryAttempts` automatic
  failures. Cloud deletion uses the same capped value only as a bounded backoff
  exponent; ordinary failures for a still-present `PendingCloudDeletionTask`
  retry without expiration and repair older paused or contradictory terminal job
  state. The explicit `legacy_observation_delete_requires_upgrade` hold is
  excluded from that repair and automatic retry. For scan ingestion this is the
  redundant scheduler copy of `OfflineQueuedScan.queueAttemptCount`; fresh reads
  consult both and use their monotonic maximum.
- `lastErrorCode`, `lastErrorMessage`: String? For scan ingestion,
  `server_retryable_failure` and completed-result recovery codes mirror the
  queued-scan authority. Either surviving copy repairs the other before a
  serialized queue transition; completed-result recovery wins over retry.
- `lastHTTPStatus`: Int?
- `serverStatus`, `serverStage`, `serverRetryAfter`: server ingestion status
  mirrors for scan jobs.
- `requiresUnconstrainedNetwork`, `allowsCellular`: Bool policy hints.
- `approximateBytes`: Int64 redacted local footprint estimate.
- `metadataJSON`: String? object for non-media scheduler metadata. The
  `cloud-deletion-discovery` job has kind `cloudDeletion`, no `subjectId`, and a
  version-2 cursor containing `version`, `timestamp`, `scanID`, `accountID`, and
  optional `offeredWork`. The timestamp uses the default Swift `Codable` date
  encoding (seconds since January 1, 2001); the scan-ID tie-breaker is lexical.
  A persisted `offeredWork = true` schedules a head sweep after reaching the
  end, allowing interrupted earlier batches to be recovered. Missing or
  undecodable cursor data, an unsupported version (including unbound version 1),
  or a different current account starts discovery from the head. This is
  scheduling metadata, never observation selection or deletion authority. The
  [offline deletion contract](./01-offline-sync-pipeline.md#2-cloud-deletion-tasking-pendingclouddeletiontask)
  owns paging and wake behavior.

Deletion jobs also store `CloudDeletionIntent` version 1 in `metadataJSON`:
`scanID`, `requestingAccountID`, and `origin` (`explicitUserDeletion`,
`reanalysisReplacement`, or `nonBiologicalRetention`). Existing pending tasks
never acquire new provenance on duplicate enqueue. Missing/invalid metadata is
held during bounded discovery with `cloud_deletion_intent_requires_review` and
no retry date. This is a semantic migration within V54, not a model change;
requester provenance does not prove ownership or authorize history deletion.

History-refused cloud deletion uses existing `needsAttention`, `lastErrorCode`,
`lastHTTPStatus = 409`, and a nil `nextRunAt`. The pending task remains intact.
This changes no persisted model shape or schema version. See the
[offline deletion contract](./01-offline-sync-pipeline.md#2-cloud-deletion-tasking-pendingclouddeletiontask).

Scan-ingestion jobs may carry `inference_generation` and `funding_reservation`
at the same time. `funding_reservation` encodes account ID, stable scan ID,
source (`paid_pro`, `complimentary_pro`, `immediate_flash`, or
`deferred_flash`), earlier blocker scan IDs, and creation time. Generation and
funding helpers remove only the property they own. A proven pre-dispatch local
failure removes the reservation and durably sets
`funding_reservation_released: true` while preserving all other metadata. A
fresh claim removes that marker. Relaunch restores nonterminal reservations; a
pre-protocol-3 job lacking funding is a conservative potential complimentary
blocker unless the durable release marker proves otherwise.

### `OfflineQueueEvent`

Added in `MerianSchemaV48`. Bounded local diagnostics rows for support export
and developer debugging. Events are metadata-only; raw media bytes and private
media paths must never be stored here.

- `id`: String
- `jobId`: String?
- `scanId`: String?
- `kindRaw`: String (`queued`, `claimed`, `uploadStarted`, `uploadCompleted`,
  `staged`, `inferenceStarted`, `serverWait`, `retryScheduled`, `completed`,
  `failed`, `cancelled`, `needsAttention`, or `diagnostics`.)
- `createdAt`: Date
- `message`, `errorCode`: String?
- `httpStatus`: Int?
- `metadataJSON`: String? metadata only; diagnostics export redacts it to a
  boolean presence flag.

### `LocalScanRecord` (Scans)

Tracks locally synchronized species scans for the Scans library.

- `id`: String (UUID bound 1-to-1 to the Postgres/Cloudflare `/scans` row ID,
  resolving the Duplicate Tile race condition).
- `speciesId`: String (UUID linking scan tiles for the same `scientificName`).
- `timestamp`: Date
- `captureDate`: Date? (Original asset capture date when available. Distinct
  from `timestamp`, which tracks when the scan record was created.)
- `capturedMediaJSON`: String? (Added in `MerianSchemaV40`. Preferred scalar
  read source for the ordered mixed-media timeline. Still maintained alongside
  V41 relationship rows so SwiftUI and historical load paths can rebuild media
  without faulting child `@Model` objects during layout.)
- `capturedMediaEntries`: [CapturedMediaEntry]? (Added in `MerianSchemaV41`.
  Relationship mirror of the persisted mixed-media timeline for the scan.
  Replaces ad hoc restoration from parallel image/audio/context fields and
  remains a fallback when the scalar JSON is unavailable.)
- `coverImagePath`: String? (Added in `MerianSchemaV40`. First image extracted
  from the canonical media timeline, used as the primary thumbnail path.)
- `scientificName`: String
- `commonName`: String
- `confidenceScore`: Double?
- `petIdentificationData`: Data? (Added in `MerianSchemaV44`. JSON-encoded
  `PetIdentification` for confident dog/cat breed, mix, coat-pattern, or
  body-type display. The computed `petIdentification` helper decodes this value
  for Insight headlines, share/export text, Explore sync, and library search. It
  does not alter `commonName`, `scientificName`, or species preference keys.)
- `fieldNotes`: String? (Added in `MerianSchemaV42`. Private user-authored
  discovery notes. Local insight surfaces read and write this through
  `FieldNotesRepository`; Explore receives a public copy only when the user
  explicitly shares notes through `/share-scan-to-explore` or
  `/update-explore-field-notes`.)
- Image, audio, and description items are restored through
  `serializedCapturedMediaItems` / `capturedMediaSnapshot`. Those helpers prefer
  `capturedMediaJSON` first and only lazily fault `capturedMediaEntries` if the
  JSON is missing or unparsable. Do not reverse this order in SwiftUI-facing
  paths: a TestFlight crash on May 12, 2026 showed SwiftData can trap in
  `_InvalidFutureBackingData.getValue` while faulting
  `CapturedMediaEntry.kindRaw` during `BiologicalView` layout.
- ~~`insightDescription`~~: Removed in `MerianSchemaV17`. Per-scan AI reasoning
  is now stored exclusively in `aiReasoning` (see below). The V17 custom
  migration stage backfills `aiReasoning` from `insightDescription` for any
  pre-V15 records that had a description but no `aiReasoning` value.
- `hazardType`: String — hazard classification for the species. One of: `"none"`
  | `"poisonous"` | `"venomous"` | `"allergenic"` | `"irritant"`. Added in
  `MerianSchemaV16`. Migration `migrateV15toV16` maps old `isPoisonous = true`
  records to `hazardType = "poisonous"`.
- `isBiological`: Bool (from Edge)
- `isLiveCapture`: Bool (from Edge)
- `isInvasive`: Bool (from Edge)
- `invasiveStatusRegion`: String? (from Edge; region label used by the original
  AI invasive-status assessment)
- `invasiveRationale`: String? (from Edge; concise explanation for the original
  AI invasive-status assessment)
- `invasiveConfidence`: Double? (from Edge; 0.0–1.0 confidence for the
  invasive-status assessment, separate from identification confidence)
- `ecologyType`: String (from Edge)
- `semanticTags`: [String] (AI-generated contextual tags powering local offline
  semantic search).
- `wikipediaUrl`: String? (Hydrated asynchronously by `BackgroundDatabaseActor`
  via REST)
- `wikipediaOverview`: String? (Wikipedia summary paragraph cached from the REST
  API. Renamed from `wikipediaExtract` in `MerianSchemaV17` using
  `@Attribute(originalName:)` — existing data is preserved automatically via
  lightweight migration. Written by
  `BackgroundDatabaseActor.updateScanWithWikipedia`.)
- `referenceImageUrl`: String? (Stores Wikipedia/GBIF biological reference
  images only. Kept separate from scan images to prevent duplication in the UI
  Insight mixed-media carousel).
- `isLocallyArchived`: Bool (Legacy/backward-compatible flag for records whose
  visual payload was previously copied into local Documents storage. This local
  presentation flag is unrelated to `store-rescue` directories and does not mean
  an R2 object was moved to an archive tier).
- `taxonomyKingdom`, `taxonomyPhylum`, `taxonomyClass`, `taxonomyOrder`,
  `taxonomyFamily`, `taxonomyGenus`: String? (Linnaean taxonomy fields added in
  `MerianSchemaV3`, enabling background semantic discovery without relying on
  `ecology_type`.)
- `locationName`, `weatherCondition`, `weatherTemperatureF`: String/Double?
  (Added in `MerianSchemaV5`. Stores environmental context via MapKit reverse
  geocoding, powering the `InsightSheetView`.)
- `collections`: [ScanCollection]? (Added in `MerianSchemaV6`. Establishes
  relationships to top-level custom user galleries without duplicating raw
  data.)
- `similarSpecies`: [String]? — Similar or commonly confused species for the
  identified subject. Renamed from `diagnosticLookalikes` in `MerianSchemaV26`
  (backfilled via `migrateV25toV26`). Retained as a backwards-compatible
  fallback — the richer persistence path is `lookalikesData` (see below). When
  `lookalikesData` is nil (historical record),
  `InferenceHistoricalRecordProjection` wraps each entry in a
  `SimilarSpeciesEntry` with nil enrichment fields.
- `candidatesData`: Data? (Added in `MerianSchemaV28`. JSON-encoded
  `[IdentificationCandidate]` blob — each entry carries `scientificName`,
  optional `commonName`, `confidenceScore`, and optional
  `distinguishingFeature`. Written by
  `BackgroundDatabaseActor.saveLiveScanRecord` from the live `/identify`
  response, and by `HistoricalDatabaseActor.ingestScans` / `updateExistingScans`
  on historical cloud sync. `InferenceHistoricalRecordProjection` decodes this
  field back to `[IdentificationCandidate]` via `JSONDecoder` and returns it for
  `speciesData.candidates`. `nil` for scans at or above the diagnostic trigger
  where the server stripped candidates, and for all scans captured before V28. A
  lightweight migration (`migrateV27toV28`) handles the version bump — no data
  transform required since the field is optional with a nil default.)
- `userIdentificationOverride`: String? (Added in `MerianSchemaV29`. The
  scientific name the user selected when overriding the AI's primary
  identification via `CandidatesCard`. `nil` when the user confirmed the AI or
  hasn't reviewed. Synced to `public.scans.user_identification_override` via the
  account-fenced `InferenceIdentificationReviewService`, sequenced by
  `InferenceIdentificationReviewCoordinator`. A lightweight migration
  (`migrateV28toV29`) handles the version bump.)
- `userConfirmedIdentification`: Bool (Added in `MerianSchemaV29`, defaults to
  `false`. Set to `true` when the user taps "Yes, correct" in `CandidatesCard`.
  Cloud-synced through the same coordinator and typed review mutation as
  `userIdentificationOverride`. Backfilled from
  `public.scans.user_confirmed_identification` by
  `HistoricalDatabaseActor.ingestScans` and `updateExistingScans`.
  `updateExistingScans` propagates this field in the `true` direction only — a
  cloud `false` (written by `resetIdentificationReview` on another device) does
  not overwrite a local `true`. Full bidirectional review-state sync across
  devices is deferred. Used to trigger the `ConfidenceBadge` "Confirmed" state
  and to render `ConfirmedView` in `ConfidenceExplanationSheet`;
  `CandidatesCard` unmounts after confirmation.)
- `userReviewStateRaw`: String (Added in `MerianSchemaV36`, defaults to
  `"unreviewed"`. Replaces the boolean/string combinator logic and maps cleanly
  to the `UserReviewState` Swift enum and the `public.user_review_state`
  Postgres enum. Cloud-synced via `InferenceIdentificationReviewCoordinator` and
  the account-fenced review service.)
- `observationContextsJSON`: [String]? (Added in `MerianSchemaV39`. Raw JSON
  array of structured `ObservationContext` values staged by the user before
  submission. Replaced the singular `observationContextJSON` field from V38 as
  part of the mixed-media migration. Mirrors the structured description entries
  that are serialized into `capturedMediaJSON` in V40.)
- `isFlagged`: Bool (Added in `MerianSchemaV31`, defaults to `false`. Legacy
  local moderation flag retained for schema compatibility. It no longer drives
  the Insight confidence badge, candidate review visibility, or an in-app
  identification-flag flow.)
- `imageQualityScore`: Int? (Added in `MerianSchemaV30`. Gemini's 0–100 overall
  image quality rating for the captured photo, persisted from
  `image_quality.overall_score` in the `/identify` response. Immutable after
  init (`let` in `SpeciesData`) — the score is a property of the image, not
  something that changes. `nil` for scans captured before V30. A lightweight
  migration (`migrateV29toV30`) handles the version bump — no data transform
  required since the field is optional with a nil default. Backfilled from
  `public.scans.image_quality_score` by
  `HistoricalDatabaseActor.updateExistingScans` when the local value is nil and
  the cloud has a value. Gathered for future community reference-photo curation
  use cases.)
- `lookalikesData`: Data? (Added in `MerianSchemaV27`. JSON-encoded
  `[SimilarSpeciesEntry]` blob persisting the full rich lookalike payload —
  `scientificName`, `commonName`, `referenceImageUrl`, `iucnRedListStatus`, and
  optional relation metadata such as `reason`, `visualTraits`, `confidence`,
  source/review fields, direction marker, and `sortOrder` — through the
  SwiftData layer. The initializer-injected `InferenceSpeciesEnrichmentService`
  maps the `/enrich-scan` response; after engine/write-coordinator admission,
  `InferenceHydrationPersistenceService+Live` encodes the entries off-main and
  delegates the mutation to `BackgroundDatabaseActor`.
  `InferenceHistoricalRecordProjection` decodes this field first; if nil, it
  falls back to the flat `similarSpecies: [String]?` array. A lightweight
  migration (`migrateV26toV27`) handles the version bump — no data transform is
  required since the field is optional with a nil default on existing records.)
- ~~`diagnosticPrimaryRationale`~~: Removed in `MerianSchemaV26`. Previously
  stored the primary identification rationale for low-confidence scans (added in
  `MerianSchemaV9`).
- ~~`diagnosticDifferentiatorsJson`~~: Removed in `MerianSchemaV26`. Previously
  stored a JSON-encoded `[String]` array of key field marks distinguishing the
  species from its lookalike (added in `MerianSchemaV9`).
- `iucnRedListStatus`: String? (Added in `MerianSchemaV10`. Tracks international
  species risk status, powering the offline `ConservationBanner`.)
- `gpsElevation`: Double? (Added in `MerianSchemaV11`. Syncs capture altitude
  for the offline `InsightLocationWeatherCard`.)
- `gpsLatitude`, `gpsLongitude`: Double? (Added in `MerianSchemaV12`. Stores raw
  GPS coordinates for the `ScanInformationCard` MapKit integration.)
- `zoomFactor`: Double? (Added in `MerianSchemaV13`. Records the active optical
  zoom at the moment of capture. `nil` for 1× scans and any scan captured before
  V13. Displayed in `ScanInformationCard` and forwarded to the Edge function as
  a Gemini telemetry cue.)
- `aiReasoning`: String? (Added in `MerianSchemaV15`. The sole storage for
  per-scan AI vision reasoning as of `MerianSchemaV17` — replaces
  `insightDescription`. Populated from the `insight_data.ai_reasoning` field in
  the `/identify` response, and on cloud sync from `scans.ai_reasoning`. Unique
  to each photo submitted — never shared across scans of the same species.)
- `extractedVisualTraits`: [String]? (Not mapped to the SwiftData schema; this
  data point is currently edge-and-cloud-only for diagnostic and hallucination
  telemetry.)
- `habitatDescription`: String? (Added in `MerianSchemaV15`. Populated
  asynchronously through `InferenceHydrationPersistenceService+Live` and
  `BackgroundDatabaseActor.updateScanWithEnrichment` after `enrich-scan`
  returns. Loads 2–3 seconds after each biological scan completes through the
  stable `InferenceEngine.fetchAndApplyEnrichment` facade, species-presentation
  bridge, and species-enrichment coordinator. Displayed in
  `HabitatAndDistributionCard` inside `BiologicalView`.)
- ~~`globalDistributionRegionsJson`~~: Removed in `MerianSchemaV19`. Was added
  in `MerianSchemaV15` to cache AI-generated region codes, but proved
  inaccurate. Distribution data is now communicated exclusively through the GBIF
  tile overlay driven by `gbifTaxonKey`.
- `gbifTaxonKey`: Int? (Added in `MerianSchemaV18`. The GBIF species usage key
  sourced from `species_dictionary.gbif_taxon_key`, which is populated by
  `fetchExternalEnrichment` via a REST call to `api.gbif.org/v1/species/match`.
  Current multimodal cache misses may perform that resolution during awaited
  durable finalization; compatibility routes may perform it in background
  insertion. It is not AI-generated—this is GBIF's deterministic taxonomy ID.
  Forwarded to the client at the top-level of the `/identify` response for **all
  tiers** on Cache Hit, and via `/enrich-scan` for all users on the enrichment
  path. Passed to `GBIFHeatmapMapView` in `HabitatAndDistributionCard`; the
  injected `GBIFHeatmapTileService` fetches occurrence density tile overlays
  from `api.gbif.org/v2/map/occurrence/density`, visible to free and Pro users
  alike. `nil` when the model response predates or omits the later dictionary
  result, when external resolution failed to find a match, or for scans captured
  before V18.)
- `estimatedSizeCm`: Double? (Added in `MerianSchemaV20`. Physical dimension
  metric computed via LiDAR / AI context. Parsed and persistently cached
  locally.)
- `lifeStage`: String? (Added in `MerianSchemaV20`. Phenological tracking, e.g.
  "adult" or "larva", extracted by Gemini API.)
- `reproductiveCondition`: String? (Added in `MerianSchemaV20`. Phenological
  state, e.g. "flowering" or "fruiting", extracted by Gemini API.)
- `sex`: String? (Added in `MerianSchemaV43`. Darwin Core sex annotation when
  directly supported by scan evidence.)
- `sexConfidence`: Double? (Added in `MerianSchemaV43`. Confidence in the local
  sex annotation.)
- `sexEvidence`: String? (Added in `MerianSchemaV43`. Short evidence phrase for
  the local sex annotation.)
- `individualCount`: Int? (Added in `MerianSchemaV20`. Core population scale
  within the frame.)
- `ecologicalInteractions`: [String]? (Added in `MerianSchemaV20`. Array of
  behavioral interactions observed, such as predation or parasitism.)
- `customTags`: [String] (Added in `MerianSchemaV22`. User-defined textual tags
  enabling personal categorization and precise local library search queries.)
- `captureDate`: Date? — Secondary date field distinct from `timestamp`. Stores
  the EXIF capture date from the original photo asset when available.
- `inferenceTier`: String? — Records the Gemini model tier (`"flash"` or
  `"pro"`) used for this scan. Forwarded from the `/identify` response. Used by
  `InferenceEngine` to apply the correct confidence threshold for diagnostics
  display.
- `hasBeenViewed`: Bool — Defaults to `true` on historical cloud-synced records.
  Set to `false` on newly inferred scans so the Scans library can display a
  "New" badge until the user opens the insight sheet.

### `ScanCollection` (User Albums)

A top-level album type associated with `LocalScanRecord` nodes, added in
`MerianSchemaV9`.

- `id`: String (UUID)
- `name`: String
- `createdAt`: Date
- `scans`: [LocalScanRecord]? (Inverse `@Relationship` using IDs rather than
  encoded objects, reducing memory pressure.)
- `isPendingDeletion`: Bool (Active V59 application tombstone, mapped to the
  released `isDeleted` column with `@Attribute(originalName:)`; the value is
  explicitly projected to the unchanged `is_deleted` Edge field for safe cloud
  erasure instead of destructive state-diffs.)

V50 was released with two different Core Data model checksums under the same
schema identifier. The original graph is retained in
`apps/ios/Merian/Models/Schema/SchemaV50Snapshots.swift` with its historical
`isDeleted` property. The processed later-release graph is retained separately
in `apps/ios/Merian/Models/Schema/SchemaV50ReleasedActiveSnapshots.swift`; it
has the exact `isPendingDeletion` Swift property and
`@Attribute(originalName: "isDeleted")` mapping emitted by that binary. The V53
active model retains the same unambiguous name and wire contract.

`MerianActiveSchemaV50` bridges the original V50 graph, while
`MerianReleasedActiveSchemaV50` and its dedicated migration plan bridge the
processed release graph. Startup hashes `NSStoreModelVersionChecksumKey` and
selects only the matching allowlisted graph before the custom V50→V51
preferred-name migration; an unknown V50 signature is preserved through rescue
instead of guessed. Neither stage alters collection state. The V49
source-isolated plan contains V49→V50 and V50→V51 hops through the original
bridge, followed by V51→V52→V53; older recent lanes use the same tail after
their source-specific repair.

Disk-backed fixtures create both V50 graphs and verify metadata-based
`.recentSource(.v50)` selection plus checksum-variant selection, true and false
tombstones, relationship retention, the V50 goal-hint companion,
unowned-preference removal, and a V53 relaunch. Collection mutation and
database-actor tests cover save/refetch persistence, exact `is_deleted`
projection, inbound tombstone shielding, and acknowledgement-only purge. The
source-only rename does not invent delete intent for assignments that were never
durably stored.

**`pending_storage_deletions` — cleanup indexes**: Migration `20260405000002`
added composite index `idx_pending_storage_deletions_status_user` on
`(status, target_user_id, created_at)` for background sweeps. Migration
`20260725030308` deduplicates historical rows and adds unique index
`pending_storage_deletions_target_user_unique_idx` on `target_user_id`, making
account-deletion outbox retries idempotent.

Migration `20260725052337_enforce_account_storage_erasure.sql` converts the
outbox marker into a resumable R2-erasure job. It stores exactly five canonical
prefixes (free uploads, Pro uploads, staging, avatars, and exports), sweep or
verification phase, current prefix index, monotonic `start_after_key`, delayed
`verification_not_before`, due/retry state, and a five-minute UUID claim. The
worker lists at most 50 keys per claim, deletes with concurrency eight, and
persists progress before releasing ownership. After the first full sweep it
waits at least 25 hours and repeats every prefix from the beginning. Only an
empty delayed verification pass sets `status = 'completed'` and wakes the
corresponding account job. Existing unconsumed markers are reset to the new
sweep contract during migration.

That historical reset is why claim authorization must not be inferred from
outbox state. Migration `20260726041109_fence_storage_erasure_claims.sql`
requires the matching tombstoned `storage_pending` private job and adds live
profile/owned-scan vetoes to the SQL claim itself. See the
[July 2026 incident report](../incidents/2026-07-account-scoped-r2-image-loss.md)
for the failure mode that established this invariant.

### `PendingCloudDeletionTask`

Queues offline cloud deletions, added in `MerianSchemaV7`.

- `scanId`: String (UUID of the remote record to delete)
- `timestamp`: Date

### `CapturedMediaEntry`

Added in `MerianSchemaV41`. This is the first-class persisted media model for
both queued and completed scans.

- `id`: String (UUID)
- `orderIndex`: Int (stable position inside the scan's ordered media timeline)
- `kindRaw`: String (`image` | `video` | `audio` | `description`)
- `storageRaw`: String (`documents` | `remoteURL` | `absolutePath`; empty for
  descriptions)
- `mediaPath`: String (serialized image/video/audio path; empty for
  descriptions)
- `observationContextJSON`: String (serialized `ObservationContext`; empty for
  images/video/audio)
- `LocalScanRecord.capturedMediaEntries`: optional to-many owner relationship
  with cascade delete
- `OfflineQueuedScan.capturedMediaEntries`: optional to-many owner relationship
  with cascade delete

`CapturedMediaEntry` does not declare inverse parent properties; both parent
models own unidirectional relationship arrays. Do not document or introduce
synthetic `localScanRecord` or `offlineQueuedScan` fields without a schema
migration.

`CapturedMediaEntry` is intentionally low-level. Higher-level readers should go
through `CapturedMediaSnapshot`, which rebuilds the shared derived views used by
the queue, insight sheet, export, and thumbnail code paths. The snapshot bridge
intentionally reads `capturedMediaJSON` before touching this relationship so
layout and export code do not fault child rows unless the scalar mirror is
unavailable.

The active persisted declaration remains in
`Models/ActiveSchema/CapturedMediaEntry.swift`. The Foundation-only
`ObservationContext` and captured-media timeline values live in `Models/Media/`,
while `Core/Data/CapturedMedia/CapturedMediaRecordPersistence.swift` owns mirror
replacement and scalar-first fallback. This is a source-ownership split only:
V51 fields, relationships, model names, checksums, and migration stages are
unchanged.

- image paths and image references
- video paths, poster references, and extracted-audio references
- audio paths and audio references
- description text and serialized observation contexts
- `CapturedMediaSummary`
- `ActiveScanMedia`

## Explore Unicode reactions (2026-09-18)

`public.explore_post_reactions` stores `(post_id, user_id, emoji)` as its
primary key, plus `created_at`; post/user deletion cascades. RLS is enabled,
client roles have no table access, and service writes use guarded
`set_explore_reaction`. The internal Unicode catalog supplies canonical aliases
and stable ordering; post red hearts are excluded from this table and use
existing likes.

The guarded reaction read RPCs supply bounded previews/pages with current
visibility and block checks. Recognized comment aliases count at most once per
user; no historical arbitrary TEXT cleanup is performed. The post-row lock
serializes mutation and notification recomputation. The ghost-profile merge
registry includes the new user FK and resolves duplicate and self-reactions
before reparenting.

`post_reaction` notification rows have a post, no comment, and an emoji. Their
partial unique index groups by recipient/post/emoji. Current actor visibility is
recomputed on reads. Capability-specific readers preserve old notification RPC
signatures and old-client row sets. Both readers and mark-read paths use
service-only grants and in-routine authorization. Push registrations add
`supports_post_reactions BOOLEAN NOT NULL DEFAULT FALSE`.

The ordered forward migrations are
`20260918142009_add_explore_post_reaction_type.sql` (enum value) and
`20260918142010_add_explore_emoji_reactions.sql` (catalog, storage, RPCs,
notification/device support, and ghost-profile merge policy). The second uses
catalog-order pagination and indexes `(post_id, emoji, created_at DESC)` plus
`user_id`; no existing likes or legacy comment values are deleted. The internal
catalog seed is immutable after application: future Unicode versions need a new
forward migration and client/Edge/database parity verification. See the
[rollout contract](./05-api-contracts.md#reaction-rollout-order).

### Post reactor identity reads

`20260918163435_add_explore_post_reactors.sql` adds
`public.get_explore_post_reactors(uuid,uuid,uuid)`, a stable, service-only,
allowlisted `SECURITY DEFINER` RPC with an empty search path and in-routine
service/target guards. It reads existing indexed post likes/reactions; no new
identity table, client grants, or notification behavior is introduced. The union
maps likes to ❤️, deduplicates by actor/emoji, and applies actor visibility
before unique-person counts and public-name previews. Pages are bounded to 32
actors plus one lookahead, ordered by immutable UUID; emoji arrays use catalog
order. See the [wire contract](./05-api-contracts.md#post-reaction-people).

`20260919203823_add_explore_post_reactor_usernames.sql` adds each reactor's bare
`username` from `users.public_username` to that RPC's JSON projection. Existing
display names, preview names, visibility filters, ordering, and service-only
grants remain unchanged.

### Species discovery search index and RPC

Migration `20260920221622_add_species_discovery_search.sql` adds the stored
`species_dictionary.discovery_search_document` English tsvector and partial GIN
index for public biological entries. Only canonical names, taxonomy, overview,
and habitat enter that document. `internal.species_discovery_matches`
centralizes eligibility for both tabs. `public.search_species_discovery` is a
service-only security-invoker RPC with an explicit current-role check and
20-result pages. Species use rank/UUID keysets; sightings use share-time/UUID
keysets after joining effective species through the existing viewer-aware public
post projection.

A separate `species_discovery_search` operation in `internal.ai_quota_policies`
uses content-free accounting and the existing consent/reservation flow. It
permits 20 daily provider calls for free and 120 for Pro, independently of
scan/chat allowances. See the
[endpoint contract](../../services/supabase/functions/species-discovery-search/README.md)
and disposable `species_discovery_search.sql` catalog/denial tests.

### Identification rejection authority and V54

V54 introduced rejection storage. V53 is independently frozen in
`SchemaV53ScanSnapshots.swift` and `SchemaV53QueueSnapshots.swift` before adding
optional `LocalScanRecord.aiIdentificationReviewData`.
`MerianRecentV53MigrationPlan` includes V53→V54 followed by V54→V55→V56→V57→V58;
all earlier supported lanes retain that lightweight rejection stage. Existing
stores retain their scans, original identification, confirmations, collections,
and queue jobs. The new optional bytes start nil. They store local pending
intent separately from acknowledged server authority. No new legacy
`UserReviewState` enum case is introduced.

`scans.ai_identification_review` and the matching `scan_ingestion_jobs` backup
contain a strict, bounded versioned review envelope. The service-only
`apply_scan_identification_review` routine owns revisioned mutations. Direct
client authority writes are denied. Raw reads are owner-only through the bounded
`get_owned_scan_ai_reviews` RPC; ordinary public scan column grants deliberately
exclude the envelope. Older saved observations get their first owner-job
snapshot from the locked authoritative scan, not a client recovery payload.
Deletion and tombstone paths remove retained review authority.

`internal.scan_effective_identification` removes species identity while
`ai_rejected` or `awaiting_acceptance`. Field Trip update triggers and receipt
revisions include the review. Trusted community consensus provides a separate
request-bound authority without creating a GBIF owner-selection envelope;
withdrawal/reversal makes the scan unresolved again. The effective projection's
`verified_selection` category includes this trusted community selection, with
`verified` true only at species rank. Original AI bytes remain unchanged.

See
[the API contract](./05-api-contracts.md#owner-rejection-of-an-identification)
for client behavior and the owning route for exact envelope fields. The SQL
fixture is `services/supabase/tests/identification_rejection.sql`; native
coverage is in `AIIdentificationReviewTests` and `MigrationPlanTests`.

### Owner history read preparation

`20261003034325_prepare_owner_analysis_history_reader.sql` adds a separate
`reader_enabled` default-false gate and the authenticated owner-only
`get_owned_observation_analysis_page(jsonb,integer)` RPC. The private tables
remain inaccessible directly. The RPC locks the same owner and observation
generation as deletion, uses descending ordinal keysets (at most 20 rows plus
one lookahead), and returns no more than 4 MiB. It never enrolls, inserts,
selects, reviews or settles credits.

The migration adds `observation_analysis_readable_snapshot`: finite nonnegative
completion time and a combined metadata/result/evidence snapshot no larger than
1 MiB. The earlier independent JSON column limits still apply, but do not alone
define a completable result. The shared SQL serializer owns both this aggregate
constraint and the exact snapshot text returned to clients. Original Identify
`scan_id` remains the observation ID. Result and evidence remain immutable;
strict producer semantics, protected media and completion proof are
prerequisites for future live writes. See the
[reader wire contract](./05-api-contracts.md#prepared-owner-analysis-history-reader).

### Native analysis history storage and V55

V55 adds `LocalAnalysisRecord` and a cascade-owned `analysisRecords`
relationship on `LocalScanRecord`. Each child has an immutable UUID analysis ID,
exact local observation ID, required UUID owner ID, completion timestamp,
snapshot version, and opaque result bytes. Identity, completion, version, and
bytes have private setters. Construction accepts version values 1 or 2 and a
JSON object of at most 1,048,576 bytes; it preserves the supplied bytes exactly.
This is structural storage validation, **not** proof of durable server
completion, an evidence manifest, or identification authority. The prepared
owner reader and `Core/Data/AnalysisHistory` admission service now validate
versioned snapshot/identity/media boundaries, exact replay bytes, account leases
and deletion fences. They remain disconnected from normal app sync and live
completion, and cannot enroll a local observation. SwiftData uniqueness/upsert
alone is not an immutable-result contract. Presentation reads must page child
queries; the parent relationship is used only for cascade attachment during
writes.

The cascade is one-way, matching captured-media storage. The child has no
SwiftData backlink to the active scan type: a backlink causes relationship-link
failure when the full historical plan resolves legacy model aliases. Admission
inserts and attaches the child to the parent with the matching observation ID in
the same synchronous transaction.

The lightweight V54→V55 stage leaves every existing projection, review payload,
correction, collection, media record, and pending job unchanged. It creates no
analysis rows and infers no owner. `selectedAnalysisID`,
`analysisOwnerAccountID`, and `observationStateRevision` remain nil.
`analysisSelectionInitialized` defaults to true for migrated and legacy-created
scans: a nil selected analysis must never authorize first-completion selection
over an existing projection. Only a future new-observation admission path may
explicitly establish an uninitialized selection. Verified enrollment must
preserve the existing effective state while seeding surviving evidence; it
cannot invent deleted history or reinterpret a user correction as an AI result.

Parent deletion cascades to child history. Account purge explicitly deletes the
new entity as well, including orphan rows. Results and evidence remain private
local data; none are added to sharing, chat, telemetry, or scientific retention
exports. Native automatic non-biological expiry now excludes acknowledged
history at discovery and the locked fresh-context recheck. Explicit bulk
deletion shares the admission transaction gate. Existing replacement behavior is
not history-safe merely because storage exists: enrollment/selection remain
disabled until the append-only writers, owner-scoped sync, retention, deletion,
and authority consumers are connected and tested. Restoration UI is not enabled.

`MerianRecentV57MigrationPlan` is the current immediate-predecessor lane; every
older supported lane appends V57→V58 after its existing stages. Startup checksum
retries attempt V57 before V56, V55, V54 and V53. Safe mode remains a plan-free
current-schema container. V54, V55, V56 and V57 snapshot pairs are hash-pinned.
`MigrationPlanTests` verifies disk migration and reopen preservation;
`LocalAnalysisRecordTests` verifies byte bounds, unsupported versions,
persistence and cascade deletion; `ScanRepositoryPurgeTests` verifies account
erasure. Genuine released-binary install-over evidence remains a release gate,
separate from these source-created fixtures.

### Prepared protected observation evidence

Migration `20261003051251_prepare_private_observation_evidence.sql` adds
private, RLS-enabled `internal.observation_evidence_objects` and
`internal.observation_evidence_erasure`. All API roles, including service_role,
lack table access and routine execution. Both `media_enabled` and
`media_reader_enabled` default false. These are prepared internal primitives;
there is no deployed media API or scheduled worker.

Evidence receipts bind distinct observation, analysis and media IDs to a current
owner, independently generated object UUID, allowlisted content type, byte count
from one byte through 32 MiB, and SHA-256. An analysis has at most 64 receipts.
The reservation is valid for five minutes. Only the reserved-to-ready timestamp
transition is mutable. There is no result FK because evidence must be durable
before completion. The V1 description-only appender rejects every analysis that
has reserved media; the separate V2 photo binder below now connects ready
receipts to funded completion. A shared analysis advisory lock serializes that
check against reservation, including across parents. Object allocation excludes
live keys and permanent erasure markers and never embeds account or observation
IDs in storage paths.

Reserve, readiness and owner reads lock owner → observation generation → scan →
history before touching receipts. Deletion/ownership checks precede replay.
Expired reservations cannot become ready or extend their deadline. Expiry
rechecks under owner/generation locks before deleting a still-unready receipt.
The later V2 binder retires unused ready evidence on terminal failure and adds
an unbound-ready expiry primitive. No cleanup scheduler is active.

A receipt's BEFORE DELETE trigger records the opaque object ID in an erasure
outbox without a parent FK. Scan tombstone insertion removes reserved and ready
receipts immediately; existing account-detachment history cascades do the same.
Therefore cleanup survives parent and account deletion. The erasure ledger has
no owner, observation, analysis, digest, MIME or media payload. Claims last one
minute, use SKIP LOCKED, and accept completion only from the unexpired current
token. Failed attempts delay retry one minute. Successful receipts remain as
opaque anti-reuse records.

Erasure means a verified empty R2 marker, never an object DELETE/404. The marker
blocks subsequent conditional uploads under the dedicated writer contract.
Neither database success nor local mocked storage tests prove hosted R2 policy.
See the
[protected evidence contract](05-api-contracts.md#prepared-protected-evidence-lifecycle)
and
[activation hold](06-supabase-deployment-runbook.md#observation-analysis-history-activation-hold).

### Prepared funded observation-analysis intents

`20261003054717_prepare_funded_observation_analysis.sql` adds RLS-protected
`internal.observation_analysis_intents`, keyed by immutable child analysis ID
and cascading from observation history. Owner, frozen bounded input,
reservation, invocation, draft, usage and final receipt support the private
state transitions in the
[lifecycle contract](05-api-contracts.md#prepared-funded-child-analysis-lifecycle).
No API role can read/write the table or execute its orchestration helpers.
`admission_enabled` and `dispatch_enabled` default false.

`internal.settle_complimentary_analysis` is the single ledger-transition helper
used by both existing public scan completion/terminalization and the new private
child lifecycle. It is not itself admission or completion proof. Existing public
ABIs remain in place; guarded source extraction fails migration on unexpected
function drift. Legacy paths reject child identities while admitted. Erasing an
intent writes a completed ownerless deleted-generation marker before its
identity can be reused; these markers do not enter deletion cleanup claims. The
`a_guard_history_child_scan_identity` insertion trigger serializes legacy scan
creation against admission and deletion. Description-only intents and protected
media receipts cannot share a V1 analysis ID. V2 photo admission below binds
them through a distinct entry point.

### Prepared V2 protected photo binding

Migration `20261003063309_bind_protected_analysis_evidence.sql` adds no public
table or API grant. It adds `protected_analysis_enabled` (false), distinct V2
admission/append routines, a locked receipt-set validator and
deletion/retirement triggers. Both versions use the existing
intent/result/authority tables and one funding owner. New snapshots have schema
version 2 while V1 bytes remain stable.

Ready receipt pins are derived from the intent/result identity; immutable
content metadata cannot change, and deletion is rejected while a live owner
still retains either binding. Parent/account deletion overrides the pin.
Terminalization queues receipt erasure, and generation-bound unbound expiry
covers abandoned ready uploads. The protocol-7 page function refuses whole V2
histories after authorization. Native storage/decoding now supports both
versions through the protocol-8 boundary below. See the
[V2 photo contract](05-api-contracts.md#prepared-protected-photo-analyses) for
bounds, private reference shape and the future protocol-8 activation
requirement.

### Protocol-8 owner reads and photo resolution

`20261003070545_prepare_protocol8_history_reads.sql` extends the gated owner
page RPC to protocol 8, retaining the version-1 page envelope and exact V1
bytes. Protocol 7 still refuses entire mixed histories. The new service-only
`resolve_owned_observation_photo(uuid,uuid,uuid,uuid,integer)` allowlist entry
requires verified Edge owner, completed V2 membership, both read gates and the
existing locked deletion/receipt fences. No internal table grants are added. V55
storage is unchanged; native validation now admits snapshot version values 1
and 2. See the
[wire/read contract](05-api-contracts.md#prepared-protocol-8-reads-and-private-photo-resolution).

### Prepared analysis worker state

Migration `20261003074429` adds a bounded immutable `provider_outcome`, paired
`work_token`/`work_expires_at`, and indexed `recover_after` to private analysis
intents. A separate default-false `orchestration_enabled` gate controls the
service-only begin/advance/list/claim wrappers. Discovery returns at most ten
saved outcomes/drafts and grants no work authority. Claims and every write use
the existing owner/parent deletion fence. Cascading deletion removes checkpoints
and claims with the private intent. No new native persisted field is required.
See the
[orchestration contract](05-api-contracts.md#prepared-child-analysis-orchestration-and-recovery).

## Private library detail receipts

`internal.scan_library_details` stores nullable private field notes and
Favorites by scan ID. `internal.scan_library_detail_receipts` records immutable
operation UUID, scan ID and payload digest. Both cascade from the stable scan
and expose no direct API-role table grants. Authenticated owner-only definer
RPCs check live scan ownership and deletion tombstones. See the
[transition and privacy contract](./21-guest-library-transitions.md).

### V56 unknown completion storage

V56 changes only `LocalAnalysisRecord.completedAt` from `Date` to `Date?`. The
frozen V55 model retains its required completion. The lightweight V55→V56 stage
preserves old dates and bytes; it does not populate imports or select an
identification. Current construction allows V3 only with nil completion and
requires finite completion for V1/V2/V4. V4 audio uses the existing opaque
snapshot bytes and integer version; accepting it changes constructor validation
only, not persisted fields, defaults, relationships or schema checksums. V58
remains current and retired schemas are unchanged. Disk reopen and parent
cascade tests cover both original V1 and V4 storage. Import time is decoded
separately from the immutable V3 manifest, never substituted for execution time.
All full/recent plans now append V57 and V58; V55 startup retains its isolated
lane and safe mode stays plan-free. `MigrationPlanTests` covers disk migration,
insertion of a nil-date import and a current-store reopen. Released-binary
install-over remains separate from source-created migration fixtures.

### Imported saved-identification baselines

`20261003152940_prepare_saved_identification_enrollment.sql` adds a
default-false `saved_import_enabled` gate and an authenticated owner-only
enrollment RPC. It baselines the locked current server row with a new child
UUID; it never selects the earliest guessed execution or changes existing public
scan/review fields. All seven authority fields survive exactly, with a separate
history review counter starting at zero and selected observation revision
starting at one. Retry recovers the baseline identity without reapplying
selection or authority.

`observation_analysis_results` now permits null request digest/completion only
for explicitly imported V3 evidence. Its exhaustive origin constraint requires
ordinal one, null source analysis and execution metadata, and the exact bounded
saved-origin manifest. All V1/V2 rows still require the original execution
metadata; unknown manifest versions fail closed. The aggregate snapshot bound
also applies when completion is null. Legacy candidate/pet JSON remains opaque
saved evidence, not newly validated provider output. See the
[protocol 9 contract](05-api-contracts.md#prepared-saved-identification-enrollment-and-protocol-9)
for fields, provenance limitations and reader compatibility.

Imported child IDs share the protected namespace with funded analyses and legacy
scans. Ingestion/quota/settlement cannot use them, and history cascades preserve
an ownerless child tombstone. No funding, reconciliation award, private-media
promotion, schema backfill or native enrollment is performed. Authority/public
projection consumers and all other activation gates remain closed.

### Prepared atomic observation state reader

`20261003162801` adds only `state_reader_enabled = false` and an owner-only RPC;
it creates no result, review cache or selection mutation. The reader locks the
owner, observation generation, owned scan and history before returning one
result with its own authority and the current selected ID/state revision. Null
target means selected; explicit target means preview. Its exact grant is listed
in `internal.privileged_routine_grants`; private tables remain inaccessible to
API roles. See the
[state API](05-api-contracts.md#prepared-owner-observation-state-read). V57 now
adds a durable native per-analysis authority cache; result bytes stay immutable.
The prepared native state service uses existing selected-review and
observation-revision fields to synchronize the acknowledged selected analysis,
atomically with its result and per-analysis authority cache. A changed
server-selected ID can now be admitted at a newer revision with complete target
display and representable authority, while preserving the outgoing result and
its valid display/review cache. It cannot request selection or enroll a scan.
Unrepresentable legacy authority still defers until the selected native
projection can retain it without losing acknowledged revision or pending intent.
Cache availability alone does not remove that fence.

### V57 per-analysis authority and display storage

`LocalAnalysisRecord.state` is an optional one-way cascade relationship to
`LocalAnalysisStateRecord`. Its immutable identity binds analysis, observation
and account; bounded mutable fields hold `reviewRevision`,
`observationStateRevision`, and canonical `reviewSnapshotData` (32 KiB maximum).
An optional `displaySnapshotData` (one MiB maximum) is immutable once set. No
backlink or public projection is added. Account purge explicitly deletes this
entity, including orphan rows, before deleting immutable results.

The lightweight V56→V57 migration creates no state rows, chooses no
identification, and changes no result bytes, completion dates, review, media,
private details or pending jobs. The outgoing V56 graph is frozen/hash-pinned;
all full/recent plans retain this stage before V58, and startup retains a
source-isolated V56 lane. Current and safe-mode containers remain plan-free.
Recovery signature and quarantine policy are unchanged.

Prepared selected-state admission writes result, exact authority cache, selected
native review and observation revision atomically. The cache rejects stale
revisions and changed equal-revision authority, and requires observation
revision advancement whenever review revision advances. Display mapping derives
only from complete V1/V2 results and uses an explicit allowlist; no old species
ID, private context or review state can leak into it. V3 saved imports retain
unknown original display evidence. Their optional local cache uses a version-1
`saved_local_projection` envelope with `source_result_version = 3`, capturing
only an eligible acknowledged selected display. It is not a provider response or
portable server history. The first capture is immutable, bounded to one MiB
including its envelope, and omitted if the envelope exceeds that bound. This
uses storage introduced in V57 and does not change the wire protocol. Full
replacement mapping clears missing values and stale lookalike enrichment, but is
used only inside fenced server-selected state admission. See the
[native boundary](../../apps/ios/Merian/Core/Data/AnalysisHistory/README.md).

Native saved-identification enrollment admission uses columns and child/cache
entities introduced in V57; enrollment itself requires no additional schema. The
prepared service commits receipt- and current-state-verified ownership,
selection, result, review cache and saved-local display atomically while
preserving current identification/review. No ordinary enrollment caller or
backfill is enabled. A bounded owner/observation/nonce enrollment intent now
uses the existing `.future` job store before remote dispatch. Success removes it
in the same local commit; explicit erasure retains a metadata-free terminal
identity fence until account purge. No schema change is required; see the
[native boundary](../../apps/ios/Merian/Core/Data/AnalysisHistory/README.md#prepared-native-enrollment).

### Prepared owner selection outcomes

`20261003221730_prepare_owned_observation_selection.sql` adds default-false
`internal.observation_history_rollout.selection_api_enabled` and the protocol-9
authenticated owner wrapper `public.select_owned_observation_analysis`. The
private selection routine remains ungranted to API roles. Its existing immutable
`observation_selection_receipts` ledger now holds either the unchanged
seven-field success receipt or the exact request plus
`outcome: revision_conflict`. The same `(observation_id, operation_id)` key
prevents contradictory terminal outcomes. Full request identity remains
immutable; rejected operations never advance state or enqueue reconciliation.
Outer owner/advisory/scan locks survive the nested semantic-conflict rollback
and protect rejection insertion. Deletion cascades both outcome types and
prevents replay. Recovery precedes rollout gates. See the
[wire contract](05-api-contracts.md#prepared-native-selection-requests-and-undo-receipts).

Native rejection persistence uses a version-2 metadata envelope in the existing
`.future` selection job, with `.cancelled` status only after atomic
current-state admission. Existing version-1 pending and success envelopes remain
valid. No SwiftData schema change or feature activation accompanies this
migration.

### Prepared analysis-bound rejection transactions

`20261004033948_prepare_analysis_bound_rejection.sql` adds default-false
`rejection_api_enabled`, authenticated `review_owned_observation_analysis`, and
private `internal.observation_review_receipts`. The receipt primary key is
`(observation_id, operation_id)`; its composite child FK binds the analysis to
that observation and cascades on deletion. RLS is enabled, all API table grants
are revoked, and generation/immutability triggers protect every stored outcome.
The existing authority trigger advances the parent revision and reconciliation
obligation for selected and inactive results alike.

The same migration adds service-only `require_legacy_scan_review`, repeats its
owner/generation enrollment check inside both legacy review commit routines, and
guards scan-row authority plus legacy community request creation/reparenting.
Account detachment and explicit deletion can still clear authority/history. No
state is mirrored between the mutable legacy scan and a selected analysis. See
the
[request and transition contract](05-api-contracts.md#prepared-analysis-bound-reject-and-undo).
Community projection, native review admission and ordinary history activation
remain incomplete. Confirmation is separately prepared below. No rollout flag is
enabled by this migration.

### Rejection reversal recovery

`20261007064255_recover_analysis_rejection_undo.sql` adds authenticated
`get_owned_observation_rejection_undo` and the ungranted shared
`internal.observation_rejection_undo_eligibility` helper. It reuses existing
receipt tables, revision counters, canonical locks and disabled rejection/reader
gates. The helper also guards new rejection Undo mutations; malformed receipt
fields fail closed. Existing exact receipt replay and deletion precedence remain
unchanged. The lookup exposes only exact-target eligibility and the original
rejection operation ID, never the private receipt. No table, native schema,
provider execution or rollout is introduced. See the
[recovery contract](05-api-contracts.md#prepared-cross-device-rejection-undo-discovery).

### Confirmation reversal receipts

`20261007033012_add_analysis_confirmation_undo.sql` adds the default-false
`confirmation_undo_api_enabled` gate, a private shared eligibility helper and
owner-authenticated mutation-free lookup. Existing immutable review receipts
record Undo using action `undo_confirmation`; no new receipt table or native
schema is introduced. Eligibility matches the original confirmation's outer
target review revision and current operation/state, not its old parent revision
or nested AI counter. Primary/name Undo clears confirmation/correction to
unreviewed, preserving selection and evidence without resurrecting rejection.
Existing authority/public invalidation triggers and reconciliation obligations
apply; Field Trip's downstream consumer remains held. See the
[Undo contract](05-api-contracts.md#durable-undo-confirmation).

### Prepared analysis-bound confirmation transactions

`20261004043041_prepare_analysis_bound_confirmation.sql` adds default-false
`confirmation_api_enabled` and private
`internal.observation_confirmation_intents`. Its immutable exact request and
verification query are keyed by `(observation_id, operation_id)` and attached
through an indexed composite FK to the child analysis. RLS, revoked API-role
table grants, generation checks and update rejection protect pending intents;
observation/child erasure cascades them. The shared review-receipt insert guard
prevents Reject/Undo from claiming a pending confirmation's operation UUID.

Service-only prepare/complete wrappers delegate to one ungranted internal
transaction owner. Both phases lock owner, generation, scan, history and target
authority in the established order; completion requires a saved intent and
rechecks both revisions after external verification. Only completion with
verified taxonomy writes the child's authority; negative/stale outcomes write
only immutable receipts. The existing authority trigger owns parent revision,
selected projection and reconciliation. No legacy scan review fields, selected
pointer or immutable result bytes are rewritten. The migration reloads the
PostgREST schema cache and grants only the two explicit service wrappers. See
[confirmation semantics](05-api-contracts.md#prepared-analysis-bound-confirmation)
for exact payloads, replay, unsupported states and remaining activation holds.

`20261007080657_preserve_analysis_candidate_provenance.sql` extends the same
transaction owner with schema-2 candidate confirmation. The ungranted, pure
`internal.observation_candidate_name` resolver reads only its supplied exact
immutable result/manifest/reference. Both locked phases derive and compare the
saved candidate name; the original request retains its analysis-scoped raw
ordinal and representation. Existing intents and receipts need no new columns.
The confirmation-Undo helper verifies this association for schema-2 originals;
rejection-Undo's separately recovered admission remains unchanged. Existing
schema-1 replay and default-false rollout gates are preserved. The
[confirmation contract](05-api-contracts.md#prepared-analysis-bound-confirmation)
defines supported evidence and explicit legacy exclusions.

`20270102030529_confirm_saved_species_without_primary.sql` lets that owner
confirm an ordinary result, which has no explicit primary. The ungranted, pure
`internal.observation_saved_species_name` resolver returns the frozen top-level
name only when no primary is stored or required and the evidence is not an
imported baseline (manifest 3). The change patches exact predicates in the
current function and stops on source drift; locks, replay, verification, gates,
grants and stored columns are unchanged. Deploy it before any native build that
offers Confirm for these results: older servers refuse them with
`species_review_requires_primary`, which native delivery holds for attention.

### Private community binding and reconciliation

`20261004050937_prepare_analysis_community_authority.sql` adds the default-false
community binding gate, private request-creation fences, immutable
`observation_community_bindings`, and mutable
`observation_community_reconciliation`. All enable RLS and revoke direct API
access. Neither internal registration nor reconciliation has API execution
grants. The request insertion fence records only request UUID and transaction
identity; it is created only while the new-binding gate is open and cascades
with the request. It cannot be recreated by UPDATE/reopen.

A binding stores only explicit identities, taxonomy/request generation and the
two admission revisions, with an indexed composite FK to the immutable child. It
intentionally has no FK cascade from the public request: deleting that request
must retain its queued authority revocation. The queue cascades from the
binding, and deleting the observation/analysis erases both. Queue source and
applied revisions are bounded, with the last applied child review revision and
an irreversible superseded marker preventing old community work from overriding
new owner authority.

The bound-request guard protects all identity fields. Bound updates skip legacy
scan-review mutation and enqueue a source revision; unbound requests retain the
existing enrollment fence. The private worker uses the common history lock
order, then NOWAIT on the queue, and reads current request state without locking
it. Request deletion is an explicit revocation source. Gate closure blocks new
bindings but does not suppress already-required revocations. The
[canonical contract](05-api-contracts.md#private-analysis-bound-community-authority-preparation)
owns transition semantics and the missing publisher, dispatcher, public-consumer
and native activation work.

### Prepared publication snapshots

`20261004054206_prepare_analysis_publication_snapshots.sql` adds default-false
`publication_snapshot_enabled`, private immutable
`observation_analysis_publications`, and RLS-protected
`public.explore_analysis_public_projection`. Publication versions are unique per
post; indexed result/request foreign keys cascade private records with history.
The public projection cascades with the post and keeps an unresolved marker if
only private history disappears. It exposes no history identities or payloads.
Direct owner reads follow post visibility; service projections preserve existing
public privacy guards. API roles receive SELECT only on the sanitized table and
no registration or private-table grant.

Authority and community-queue triggers invalidate labels transactionally;
matching reconciliation alone can republish them. NOWAIT prevents public-row
contention from creating a reverse lock dependency. Account deletion prelocks
bound request/public rows before detachment. Media content/order is frozen while
health checks remain mutable. Registration retires attributed reference cache
rows and compatibility URLs under a try-lock shared with reference refresh. The
[publication contract](05-api-contracts.md#prepared-analysis-publication-snapshots-and-public-reads)
owns admission, consumer coverage and the remaining publisher/activation work.

### Prepared community admission storage

`20261004072651_prepare_analysis_community_admission.sql` adds private immutable
`observation_community_admissions` and transaction-only
`observation_community_admission_fences`, plus default-false
`community_admission_enabled`. The receipt table has unique operation/request/
post identities and an indexed result foreign key that cascades with history. It
has no request/post cascade: deleting a discussion must not permit a retry to
recreate it. Private tables have RLS and no API grants. The consumed insertion
fence allows only its exact same-transaction request tuple.

The RLS-protected public `explore_analysis_community_posts` marker contains only
a post ID and cascades with the post. Direct API reads have no policies; trusted
service-mediated readers use it to prevent legacy private evidence fallback. It
freezes the existing public media cohort and initial request evidence before
resolution. See the
[admission contract](05-api-contracts.md#prepared-atomic-community-request-admission)
for retry, privacy, admission and remaining integration boundaries.

### Prepared protected publication intent storage

`20261004075747_prepare_protected_publication_intents.sql` adds default-false
`publication_intent_enabled` and private immutable
`internal.observation_publication_intents`. The operation UUID is the primary
key; an indexed composite result foreign key cascades private request/source
facts with observation or account erasure. RLS and revoked API grants protect
all reads/writes. A generation guard checks the observation deletion fence, and
updates are rejected. No public tables, media objects or provider reservations
are created by this preparation. The
[intent contract](05-api-contracts.md#prepared-protected-photo-publication-intent)
defines historical retry versus fresh source revalidation and the still-required
moderation and public-copy lifecycle.

### Prepared photo moderation storage

`20261004083008_prepare_publication_photo_moderation.sql` adds private immutable
photo jobs and lease-fenced attempt records. Jobs inherit the publication-intent
cascade and freeze the exact source/provider/model/policy. Attempts have one
unique successor per predecessor (including a single null first predecessor),
reservation/attempt/token identities and guarded terminal decisions. API roles
have no table or routine access. The deletion-fence trigger retires private
attempts and refunds only reserved provider quota; no complimentary credit is
linked. Both the moderation gate and new per-plan quota policies default off.
See the
[attempt contract](05-api-contracts.md#prepared-photo-moderation-attempt-lifecycle).

### Prepared photo execution proof and result storage

`20261004091533_bind_publication_photo_execution.sql` adds private immutable
`observation_photo_execution_proofs` and `observation_photo_execution_results`.
Each has one indexed primary-key foreign reference per attempt; cascades remove
proof and output under the existing deletion fence. Rows have RLS and no API
grants, generation guards and rejected updates. JSON is limited to 2 KiB and
contains exact source/policy/request identity or bounded classifier/usage facts.
No raw provider response, credentials, photo bytes or generated prose is stored.
Dispatch requires proof, while decision completion requires a matching stored
result. The recorder commits result and decision atomically. Existing rollout
flags remain false; see the
[execution contract](05-api-contracts.md#prepared-durable-photo-execution-binding).

### Prepared public-photo staging ledger

`20261004100505_prepare_publication_photo_copy_ledger.sql` adds default-false
`publication_copy_enabled`, private `observation_photo_copies` and permanent
`publication_photo_objects`. One copy per approved attempt has immutable source,
opaque object identity, lease and fixed ten-minute staging deadline. Ready state
cannot extend that deadline. The separate registry has no parent foreign key and
retains only an opaque object UUID, cleanup deadline/claim and erasure
timestamp. Its keys cannot be deleted or reused. Parent deletion advances
cleanup without removing the registry. Both tables enable RLS and revoke all API
privileges. The atomic binding preparation below extends this ledger; no cleanup
scheduler is installed. See the
[staging lifecycle](05-api-contracts.md#prepared-public-photo-staging-lifecycle).

### Prepared ordered public-photo binding

`20261004110805_bind_approved_publication_photo_cohort.sql` adds a default-false
binding gate, registry `bound_at`/`revoked_at`, private post/object ordinal
links, and immutable operation receipts containing the ordered object IDs. The
registry still has no parent foreign key. Binding and initial community
admission commit atomically; post/copy deletion queues surviving erasure
obligations. Unshare and moderation prevent automatic re-exposure after erasure;
reversible health quarantine remains recoverable. See the
[binding contract](05-api-contracts.md#prepared-atomic-public-photo-binding).

### Prepared public-photo erasure RPCs

`20261004113105_prepare_publication_photo_erasure_worker.sql` adds a targeted
registry-only claim overload and service-only public claim/finish wrappers,
recorded in the privileged-routine grant inventory. Default-false
`publication_erasure_enabled` blocks new external claims pending qualification;
acknowledgements remain available. Authenticated and anonymous roles cannot
invoke them or read private tables. Cleanup survives account/history erasure and
closed admission gates while excluding valid bound publications. See the
[worker contract](05-api-contracts.md#prepared-public-photo-erasure-worker).

### Prepared durable publication operation intake

`20261004122108_prepare_publication_operation_admission.sql` adds private
immutable `observation_publication_operations` beneath the existing intent, its
owner/time and observation indexes, and default-false
`publication_operation_enabled`. The service-only admission RPC persists the
original quota-address HMAC and bounded public acceptance receipt, with fresh
authorization on first intake and exact recovery afterward. No direct table
grants exist. An observation tombstone deletes queued intake immediately;
parent/account erasure cascades it. Intake does not execute external work. See
the
[intake contract](05-api-contracts.md#prepared-authenticated-publication-operation-intake).

Migration `20261006033539_guard_observation_publication_target.sql` serializes
new intake per observation under the same owner-first lock. Exact operation
replay remains first. Any prior admission, including terminal `needs_action`,
blocks another UUID; switching historical analyses is not a new target because
community publication is observation-wide. No automatic replacement is defined.
Existing duplicate rows are preserved for exact-ID recovery rather than hidden
by a destructive uniqueness migration. The service-only
`read_owned_observation_publication_target(owner, observation)` returns an exact
non-null `{schema_version:1,operation}` envelope: `operation` is JSON null for
an existing owned observation with no intake, or the original sanitized status
for one operation. Multiple legacy operations conflict. The explicit envelope
prevents empty successful SDK replies from masquerading as vacancy. Deletion and
ownership failure never become an empty result. The separate prepared
owner-authenticated `get-observation-publication-target` endpoint exposes this
sanitized lookup. Native storage separately mirrors the observation-wide
admission rule and strict local lookup without schema changes.

### Prepared publication operation worker state

`20261004125428_prepare_publication_operation_worker.sql` adds private
`observation_publication_work`, keyed to immutable intake with cascading
deletion, a due-work index and paired orchestration token/expiry. Intake seeds
one row; binding a durable cohort removes it atomically. Existing unbound intake
is backfilled. `publication_execution_enabled` defaults false. Service-only
bounded list/claim/release and sanitized owner-status RPCs preserve owner-first
locking; no direct table grants, provider dispatch or storage access are added.
See the
[worker ownership contract](05-api-contracts.md#prepared-publication-operation-worker-ownership).

### Scoped publication moderation repository

`20261004132016_scope_publication_moderation_operations.sql` adds service-only
ordered attempt recovery, initial admission and scoped
prepare/dispatch/complete/ retire RPCs. It creates no new tables or enabled
gates. Accepted-operation and exact-provider identities fence every action;
fresh work requires the live orchestration token, while an already-dispatched
completion retains its original provider lease. Admission uses the saved intake
hash and never creates an automatic successor. See the
[repository contract](05-api-contracts.md#prepared-scoped-publication-moderation-repository).

## Prepared photo moderation outcome storage

The private immutable `observation_publication_moderation_outcomes` table keys
historical provider outcomes to an accepted operation with cascading deletion.
It stores owner/observation, phase state, bounded safe reason, source-ordered
attempt IDs (null for unattempted members of a failed cohort), and finalization
time. Service finalization derives evidence and removes moderation work in one
transaction; settled operations reject new attempts. It grants no table access
or copy/publication authority.

See the
[outcome contract](05-api-contracts.md#prepared-durable-photo-moderation-outcomes).

### Prepared publication copy work

`20261004145323_prepare_publication_copy_work.sql` adds private
`observation_publication_copy_work`, keyed to immutable moderation outcomes with
cascading deletion, due-work index and paired token/expiry. Only approved
unbound outcomes seed/backfill it. Binding retires it. Four service-only RPCs
enforce separate leases and exact ordered causal-leaf recovery; no direct table
access or storage mutation is granted. `publication_copy_execution_enabled`
defaults false. See the
[copy recovery contract](05-api-contracts.md#prepared-publication-copy-recovery-ownership).

### Prepared immutable copy cohort reservations

`20261004152009_reserve_publication_copy_cohort.sql` adds private
`observation_publication_copy_cohorts`, keyed to a settled moderation outcome
with cascading deletion. It freezes the ordered original copy receipts and one
shared expiry, guarded against updates. Allocation inserts all object/registry
rows and this receipt atomically. The independent default-false
`publication_copy_reservation_enabled` gate protects new reserve/complete RPCs;
historical read and targeted cleanup eligibility remain separate. See the
[atomic reservation contract](05-api-contracts.md#prepared-atomic-publication-copy-reservation).

### Prepared reserved-cohort binding facade

`20261004155802_bind_reserved_publication_copy_cohort.sql` adds the
default-false `publication_copy_binding_enabled` gate and a service-only
allowlisted binding facade. It creates no new tables. The exact immutable
reservation fences the existing transactional publication writer and its
historical receipt replay. See the
[binding contract](05-api-contracts.md#prepared-exact-reserved-cohort-binding).

### Prepared copy needs-action storage

`20261004165755_settle_publication_copy_needs_action.sql` adds private immutable
`observation_publication_copy_outcomes`, keyed to moderation outcomes with
cascading deletion. It stores only owner/observation, bounded derived reason,
source-ordered original cleanup IDs and finalization time. RLS and revoked
direct grants preserve service-only RPC access. The independent settlement gate
starts false. See the
[copy outcome contract](05-api-contracts.md#prepared-durable-copy-needs-action-outcomes).

## Prepared source-type remediation outcomes

Migration `20261004172757_settle_unsupported_publication_sources.sql` adds the
default-false `publication_source_settlement_enabled` gate and extends private
moderation outcomes with `unsupported_source_type`. Only this needs-action
reason permits an empty attempt array. Existing attempt-backed approval/failure
constraints remain intact. The exact-work finalizer derives unsupported source
types from immutable intent metadata only when no provider attempt exists, then
atomically retires work; no copy work is seeded. Gate-independent replay, owner
scope and deletion fences remain. This adds no container-rejection attestation.

## Prepared container attestation evidence

Migration `20261004175732_settle_verified_publication_container_rejections.sql`
adds private immutable `observation_publication_container_attestations`, bound
to accepted operation and deletion cascade, and the default-false
`publication_container_settlement_enabled` gate. Only exact original JPEG/PNG
source tuples and fixed policy can enter the service finalizer. Zero-attempt
`public_container_rejected` outcomes commit with attestation and work
retirement; existing provider outcomes and copy authority are unchanged.

## Prepared publication consent read

`20261004223926_prepare_publication_consent_preflight.sql` adds no table or
activation. Its service-only allowlisted
`prepare_owned_observation_publication_consent(uuid,uuid,uuid)` projects current
revisions, active taxonomy and ordered immutable V2 photo candidate metadata
under the same locked eligibility used by intent source resolution. The shared
internal helper is revoked from all API roles. Existing resolver denial order
and selected-receipt validation remain intact; candidates promise no readiness
or publication authority. Owner/deletion fences and the existing default-false
publication-intent/reader/media-reader gates protect this read. See the
[API contract](05-api-contracts.md#owner-publication-consent-preflight).

### Immutable private upload cohorts

`20261004235218_prepare_private_evidence_upload_cohorts.sql` adds private,
RLS-denied `internal.observation_evidence_upload_cohorts`. The analysis primary
key binds one owner/observation to an immutable ordered descriptor list and a
fixed common expiry. It survives receipt expiry so cleanup cannot erase the
analysis identity contract. It contains no object keys, URLs or image bytes;
private-history cascade and the observation deletion fence remove it.

The allowlisted service-only `reserve_owned_observation_evidence_cohort` freezes
all 1–5 execution-compatible JPEG/PNG receipts atomically under owner,
observation and analysis locks. Its five-MiB aggregate bound is narrower than
the general stored-history envelope. Exact replay returns original objects;
changed sets/order conflict and missing receipts fail without allocation. A
receipt-insert trigger prevents primitive callers extending a sealed cohort. The
companion `complete_owned_observation_evidence_upload` rechecks ownership and
the existing readiness/deletion rules after trusted storage verification.
Private primitives remain ungranted, and no rollout flag changes. Protected
admission compares the ordered image subsequence with the cohort; an intent
insertion guard prevents cleaned photo identities becoming description-only
requests.

### Prepared audio upload cohorts

`20261007154709_prepare_private_audio_evidence_cohorts.sql` adds the separate,
RLS-denied `observation_audio_evidence_upload_cohorts` table. One immutable
owner/observation/analysis tuple binds one WAV media ID, opaque object ID,
46–2,700,000-byte length, SHA-256 and fixed five-minute expiry. The object ID is
retained with the cohort so even a trusted primitive cannot allocate a successor
after receipt deletion creates an erasure obligation. API roles have no direct
table access; only two allowlisted service RPCs reserve and acknowledge the
exact cohort under owner/observation then analysis locks. Both the existing
media gate and new default-false `prepared_audio_evidence_enabled` gate must be
open.

Photo cohorts retain their original ordered JSON and replay. Photo and audio
cohorts exclude each other under the same analysis lock, including another
owner's attempt to reuse the child ID. Audio requires a cohort even through the
private receipt primitive. Legacy intent/result paths reject audio-held child
identities, including after receipt cleanup. The subsequent gated audio
admission migration permits only exact input-3 intent/draft/cohort binding.

The independent expiry worker discovers only matching, nonempty, unbound audio
cohorts and rechecks their complete tuple under canonical locks. Receipt
deletion atomically creates the existing opaque erasure obligation while
retaining the cohort, original object and deadline. The legacy receipt branch
excludes audio cohorts. Parent deletion removes private cohort data while opaque
erasure work survives. No scheduler or rollout is enabled. See the
[service contract](05-api-contracts.md#prepared-audio-cohort-rpcs).

### Gated audio analysis admission

`20261007171421_prepare_audio_analysis_admission.sql` adds the independent false
`audio_analysis_enabled` rollout field and private audio assertion, admission
and append owners. Existing service begin/advance RPCs select this path only for
input 3. Canonical owner/observation and child evidence locks serialize
admission, readiness, erasure and deletion. Only fresh admission requires
unexpired evidence; already-bound replay retains the original ready receipt
after expiry without renewal. Missing or erased evidence fails closed.

Audio keeps manifest 3 with exact `items` shape, while imported saved-result
manifest 3 retains its distinct sentinel. Origin constraints and snapshot
mapping emit outer audio result 4. Reader 10 accepts mixed histories; older
readers refuse the entire audio-containing history. Imported-baseline enrollment
and tombstone/quota protections distinguish the sentinel from audio. No schema
snapshot or existing photo request is rewritten. See the
[execution/reader contract](05-api-contracts.md#gated-audio-execution-and-reader-10)
for the still-required native and mutation-reader compatibility work.

### Prepared private-evidence cleanup admission

`20261006222120_prepare_private_evidence_erasure_worker.sql` adds the
independent, default-false `private_evidence_erasure_enabled` gate and three
allowlisted service-only RPCs. `retire_expired_observation_evidence` discovers
one expired, unbound cohort or one noncohort receipt before taking canonical
owner, observation and analysis locks. It rechecks membership and authority,
deletes all extant cohort receipts atomically, and retains the immutable
descriptor and original expiry. Empty, malformed, mismatched and
intent/result-owned cohorts cannot block later eligible cleanup. The existing
deletion trigger queues each opaque erasure obligation.

`claim_observation_evidence_erasure` returns only opaque object ID, claim token
and the original one-minute claim expiry. `finish_observation_evidence_erasure`
accepts only the same unexpired token and remains available after gate closure.
Private tables and primitives remain ungranted. The separately prepared
`erase-observation-evidence` worker connects these facades with a bounded shared
deadline and permanent marker verification; this migration includes no schedule.
See the
[API boundary](05-api-contracts.md#prepared-private-evidence-cleanup-rpcs).

The local, not-yet-deployed successor
`20261112003746_fence_legacy_private_cleanup_acquisition.sql` permanently denies
and revokes the three original acquisition signatures in place, preserving their
OIDs. Their unchanged implementations move to new, ungranted private functions.
The service facades `retire_expired_observation_evidence_for_dispatch(UUID)`,
`retire_expired_observation_video_evidence_for_dispatch(UUID)` and
`claim_observation_evidence_erasure_for_dispatch(UUID)` require the current
pending dispatch and retain the worker singleton lock through acquisition.
Exact-token finish remains available after dispatch rotation or gate closure.
Multiple calls with the current UUID remain possible; this is not exactly-once
delivery. Function replacement does not stop an already executing old body. The
[deployment runbook](06-supabase-deployment-runbook.md#local-legacy-acquisition-fence-successor-not-deployed)
requires the separately approved closed-gate cutover and positive drain of
pre-cutover transactions before activation. This source migration alone does not
resolve the held legacy request or establish hosted readiness.

`20261110190707_history_private_evidence_drain_health.sql` prepares inactive
operations for that same private outbox. New obligations gain immutable
`first_observed_at`; historical rows remain NULL because their original enqueue
age is unknown. No backfill derives an age from retry eligibility. The private
RLS singleton `observation_evidence_worker_state` retains an exact pending
transport slot and sanitized completion counters/times. It stores no credential
or response body. The forward migration
`20261111200839_correlate_private_evidence_dispatch.sql` adds nullable private
`pending_dispatch_id UUID`, generated with the transport enqueue in the same
transaction. Only one exact-ID response with a closed v2 receipt matching that
UUID and a finite nonfuture timestamp releases the slot automatically. Numeric
IDs can repeat after unlogged pg_net recovery; timestamps and boot/catalog
identities do not replace random correlation. Response time is the conservative
transaction-start clock, not actual HTTP completion. Legacy NULL slots remain
held without backfill; missing or ambiguous outcomes require explicit operator
reconciliation. A collision rolls back both enqueue and state update. The
service-only aggregate health RPC reads queue partitions, candidate discovery
estimates, retained bound objects and unknown-age counts without mutating state.
It exposes no row or request identity. Both scheduler enablement and cron
registration remain absent until separately authorized.

The locally prepared `20261114214815` successor adds
`retire_expired_observation_composition_evidence_for_dispatch(UUID)` (zero to
eight objects) under the same current-dispatch guard. Its worker emits strict V3
receipts with seven counters; the scheduler accepts correlated V2 or V3 and
retains the generation separately. V2 compatibility does not prove composition
cleanup. Composition allocations are excluded from legacy orphan discovery.
Health adds the composition retirement partition and last receipt generation,
without exposing identities. The coordinated cutover requires a paused,
positively drained worker before SQL/Edge replacement; see the
[release procedure](06-supabase-deployment-runbook.md#prepared-mixed-media-cleanup-cutover).

### V58 qualified queued reanalysis storage

V58 adds `OfflineQueuedScan.workKindRaw` (default `ordinary`) and nullable
`parentObservationID`, `sourceAnalysisID`, and `reanalysisOwnerAccountID`. The
existing queue `id` remains the child analysis identity. Routing authority lives
on the queue row, not in optional job metadata. The additive V57 to V58
migration preserves existing queue media, job payloads, scan selection and
per-analysis review state; existing rows remain ordinary with nil linkage. The
frozen V57 graph includes all ten model classes and retains the unchanged V50
goal-hint model.

`OfflineQueueWork` requires ordinary rows to have no reanalysis linkage.
Reanalysis requires canonical UUIDs for owner, parent, source and child, with
parent, source and child distinct. Unknown kinds and partial or malformed
linkage are invalid. The legacy queue selector, upload claim/completion,
inference claim/retry/recovery and final persistence admit only ordinary work.
Final persistence rechecks the durable row after the finalization lock; absent
rows cannot be recreated by a late completion. Read and deletion paths remain
able to find held work. No reanalysis producer is enabled in this storage slice;
observation-attached presentation and the separate append-only executor must be
connected before admission is enabled. Parent erasure now removes exact
parent-linked queue children, ingestion jobs and goal hints atomically with the
parent and cloud deletion intent, including damaged routing metadata. It only
returns child-owned file paths and cancellation IDs after commit; rollback
preserves all rows. Missing or noncanonical parent linkage cannot be inferred
from analysis IDs or job JSON.

`MigrationPlanTests.v57MigrationPreservesQueuedWorkAndAddsOrdinaryQualification`
creates an on-disk V57 store, verifies production source routing, migrates and
reopens it, preserves correction/state bytes, round-trips qualified linkage and
verifies queue-media cascade without deleting the parent observation.
`QueueWorkQualificationTests` exercises malformed routing, direct legacy claims
and late completion refusal. All activation gates remain disabled.

### Audio preparation intent in V58

Native audio preparation reuses the qualified row identity and same-child
`scan-ingestion` key with `observationReanalysisSync` kind; no SwiftData shape
or frozen snapshot changes are needed. Its closed version-1 `audio_preparation`
metadata retains owner, parent, source, child, ordered manifest 3 and source
snapshot SHA-256. Version 1 retains `requested_action: hold` and phases
`files_pending` / `files_ready`. The inert submitted-preparation primitive uses
version 2, `requested_action: submit` and phases `files_pending` /
`admission_pending`. The action is part of immutable preparation equality:
replay cannot upgrade an old held child or demote submitted work. Pending
ownership is saved before the canonical child-owned WAV is written, including
across lost save replies. Both completion phases require complete locked file
verification plus a fresh exact database comparison. No phase grants upload,
funding or execution authority; existing photo selectors cannot interpret either
envelope version.

The WAV lives at `ReanalysisQueue/<child>/<media>.wav`. Both captured-media JSON
and entries name that Documents-relative file; `inferenceImagePaths` stays nil.
Recovery, including already-ready replay, verifies exact names, length, digest
and the supported WAV container without replacing bytes. A throwing promotion
callback retains fully verified audio files because its save may have committed;
a fresh owner recovers either durable phase without recreating the WAV. Parent
erasure and full-account purge reuse the existing namespace locks and permanent
receipts. See the
[native ownership contract](../../apps/ios/Merian/Core/Data/AnalysisHistory/README.md#native-audio-preparation-intent).
Audio Capture submission, advisory admission/execution and historical V4 source
loading remain disconnected. Persisted submission intent alone cannot dispatch.

The separate inert `audio_execution` version-1 envelope binds exact schema-3
request bytes, owner and source SHA once. Private state, generation and original
consumed-attempt fields do not repurpose normal V58 job counters. An idle first
claim, explicitly authorized held/unconsumed resumption and held/consumed
outcome recovery are distinct transitions. Consumption is saved before any
potentially dispatching call; a lost save response never permits a call, and
recovery never clears that marker. Existing photo scanners reject this closed
envelope. No scheduler or network caller is connected. See the
[audio claim owner](../../apps/ios/Merian/Core/Data/AnalysisHistory/README.md#inert-audio-request-binding-and-claims).

### Prepared immutable Insight Field Chat turn context

`20261006084439_prepare_immutable_insight_chat_context.sql` adds private
`internal.insight_chat_turn_contexts`, keyed solely by the admitted user
`message_id`, with a cascading message foreign key. Ownership continues through
message → conversation → scan; account merge can reparent a surviving message
without rewriting its context. Deleting a duplicate merge source message erases
only that source context. Context rows are immutable, RLS-enabled and
inaccessible to API roles, including direct service-role reads and writes.

The service-only `reserve_insight_chat_send_with_context` RPC takes owner,
conversation candidate, observation, question, client-message UUID, displayed
history ticket (or explicit JSON null for an unenrolled scan), and context
version 1. It atomically composes existing admission/cap accounting with context
insertion. Lock order is owner, Field Chat user/subject advisories, ingestion
advisory, owned scan and history. Owner/deletion checks precede replay; exact
replay returns saved context before current authority and rollout checks. A
saved question without context cannot reconstruct it from current data.

New history sends require the exact selected analysis, observation-state
revision and review revision displayed to the user. Evidence comes from that
immutable result and its validated authority; absent imported-result encounter
fields stay unavailable. A damaged history cannot fall back to the mutable scan.
Unenrolled scans use a separately marked legacy snapshot. Both sources pass
explicit scalar, array and nested-field allowlists; private media, raw
coordinates and raw library `field_notes` are excluded. The selected dictionary
projection and last 12 ordered message texts (900 characters each) are
materialized in the same transaction. Context is bounded to 128 KiB.

`chat_context_enabled` defaults false. This migration does not connect the HTTP
handler, change provider funding/recovery, or activate any history surface. A
future handler must use the stored context for execution and hold uncontexted
legacy messages; native sends must preserve the displayed ticket. Existing
Explore and Dictionary admission remain unchanged.

`20261006091111_prepare_insight_chat_context_recovery.sql` adds the service-only
read-only resolver `get_insight_chat_turn_context`. Owner-first shared row
locks, existing Field Chat advisories and the ingestion advisory serialize
recovery with admission, merge and deletion. The exact joined user message and
saved context are pinned until transaction completion. Missing user turns return
an explicit false marker; old messages without context hold. Recovery reads
neither current history nor rollout state and creates no admissions or
conversations. The response carries the original immutable context with current
message ownership, so an account merge does not require rewriting snapshots.
Direct private-table access stays revoked. No activation or provider-policy
changes are part of this migration.

`20261006094103_prepare_insight_chat_context_preflight.sql` centralizes fresh
context derivation in private `internal.prepare_current_insight_chat_context`.
The SECURITY INVOKER helper has no API-role execution grants. Service-only
`prepare_insight_chat_send_context(uuid,uuid,jsonb,integer)` returns a bounded
fresh context under the existing default-off gate without reading or creating
messages, conversation prefixes or quota/admission state. Its owner-first locks
last only through this read transaction.

The forward replacement of `reserve_insight_chat_send_with_context` keeps exact
replay before the helper, then repeats the same current-ticket derivation inside
final admission. It alone freezes the conversation prefix and checks the final
128 KiB size before INSERT. Prefix overflow raises a stable unavailable error
and rolls back all admission effects. Preflight is advisory: authority or
deletion changes before final admission can deny the send. SQL NULL legacy
tickets are normalized to JSON null at both boundaries; stored history tickets
remain exact.

### Immutable chat projection semantics

`20261006101459_preserve_chat_context_semantics.sql` replaces only the private
context projector. It preserves candidate nullness and rank, denies malformed
candidate containers, and adds optional version-1 `metrics_qualified` computed
from untouched original provenance. Unknown metadata cannot acquire metric
qualification when private/unknown keys are removed. Missing provenance differs
from explicit legacy null. Existing immutable turn rows are never rewritten;
consumers omit scores when the marker is absent. The prepared pure semantic
adapter consumes this immutable marker without later recomputation, without
borrowing mutable scan fields or exposing operational IDs in prompts. Gates,
service-only grants, replay order and message-keyed retention stay unchanged.

### Prepared protected Field Chat execution fence

Migration `20261006111319_prepare_protected_chat_quota_fence.sql` adds the
private `internal.insight_chat_execution_fences` ledger and a separate
`chat_execution_enabled = false` gate. Its key is observation plus
client-message UUID; current ownership is derived from the observation. A
request fingerprint binds normalized question text, immutable ticket and context
version without retaining the text itself. The original quota UUID/token are
audit references, not foreign keys to the independently pruned quota table.

First admission atomically creates the fence and reserves the original
`insight_chat_reply` attempt. Exact replay returns only `status: held`, even
after refund, failure, expiry, quota pruning or a closed fresh-admission gate.
Changed content or another retained observation with the same owner/request UUID
conflicts. Different accounts may independently use the same UUID. Quota insert
and update guards prohibit a replacement quota UUID, attempt number or token;
ordinary counter settlement and terminal quota pruning remain intact.

Protected context admission checks the original request and live reservation,
then saves the question/context and first message binding together. Its replay
returns the original receipt before fresh gate/lease checks. Message deletion
sets the reference null while retaining the immutable bound flag, so no later
message can replace it. Scan deletion cascades the fence; scientific account
detachment or tombstoning explicitly erases it. A permanent scan-deletion
request also blocks the first quota commit before physical erasure. Migration
`20261006114355_prepare_protected_chat_dispatch.sql` adds a permanent, one-way
dispatch UUID/time pair. A dedicated service RPC locks owner/scan, quota, fence,
message and saved context in order. It validates the original reservation,
immutable request fingerprint, live lease and current consent, then records
permission consumption and commits provider quota in one transaction. It never
consults current selection to rebase admitted context. Only the fresh successful
response grants one immediate execution; every marker replay is held. Generic
quota finalization cannot perform the first commit without the marker. The
marker survives quota pruning and message erasure; merge preserves it with the
existing scan-owned ledger. Failed commit rolls back both marker and quota. An
unknown response cannot be retried into a new permission or refunded.

Account merge requires no duplicated user-key reparenting for this ledger.
Duplicate chat-message removal retires its original binding; nonduplicate
contexts follow their existing message. If quota UUIDs collide across the two
accounts and either quota is protected, a merge helper retires both operational
quota rows before reparenting. Only still-reserved counters are released;
committed/failed charges remain consumed. All surviving observation fences
remain held, with no chosen winner or new lease. Immutable request evidence
cannot be rewritten by internal updates.

### Legacy Insight admission and enrollment boundary

Migration `20261006121418_fence_legacy_insight_chat_admission.sql` keeps the
existing public admission, quota-finalization and stale-recovery signatures, but
moves their original implementations into private cores with no API grants. Only
SQL owners of immutable context call the private admission core directly; no
caller flag or session setting bypasses the legacy wrapper.

An observation requires immutable chat when it has any retained turn context, an
execution fence, or the server `chat_execution_enabled` cutover is open.
Migration `20261227175333` removed history itself from that list: enrolled
observations had lost chat entirely while the immutable protocol stayed closed.
They now use ordinary chat until the cutover. Closing rollout cannot downgrade
existing context. A service-only route read exposes this single boolean under
owner/deletion locks; it is not mutation or execution permission. Public legacy
Insight admission rechecks the condition under the same locks, preserving
ordinary replay, with or without history, and holding only observations that
require immutable context.

Quota commit takes subject locks before the quota core, closing the interval
between legacy admission and enrollment. Immutable-required commits need the
matching original execution fence, bound context and consumed dispatch marker.
Generic stale recovery returns false for these observations. Other chat families
retain their original behavior. Enrollment now takes the matching Field Chat
advisories before its ingestion lock and holds if an un-fenced, committed legacy
request lacks its exact deterministic assistant receipt. This protects the
window where an old worker already committed quota before enrollment began. Once
the receipt exists, enrollment may proceed without retroactively inventing
context for the old turn.

Selecting or reviewing an analysis changes history and not the scan row.
`get_insight_chat_selected_identification(owner, scan)`, also added by
`20261227175333`, is a service-only read of the selected identification in the
bounded chat projection. It returns null without initialized history. It never
returns capture facts such as time, place, weather or the person's notes; those
stay with the scan row. For the first analysis it omits detail the retained
result lacks, because the scan row is that same result. For a later analysis
missing detail is explicitly null, so it cannot leak from the original
identification. Missing selected evidence raises
`field_chat_context_unavailable`.

### Exact immutable chat completion and local refusal

`20261006124159_prepare_insight_chat_exact_completion.sql` adds service-only
`get_insight_chat_turn_completion`. It reuses exact original-context recovery
locks and validates the expected user-message/conversation tuple before reading
the deterministic assistant UUID. Current owner and deletion win; current
selection and rollout do not rewrite a completed turn. Missing assistant returns
an explicit incomplete marker only after valid original context. Missing
context, wrong identity, malformed snapshot structure or a reparented
incompatible answer holds. The bounded projection excludes private metadata,
context and quota.

`admit_insight_chat_local_refusal` saves the question, immutable context, closed
static refusal and conversation touch in one transaction. Failure rolls back
normal daily admission too. It creates no provider quota. Replay requires the
exact original static answer/reason, null model/usage and original request
metadata; incomplete or provider turns cannot be filled as refusals. Fresh work
checks the execution gate and rejects same-owner request reuse across scans, any
retained execution fence and any original quota row. Both helpers remain private
and API routines are service-only. No activation is part of this migration.

### Original-grant provider chat completion

`20261006131107_persist_protected_insight_chat_reply.sql` adds service-only
`complete_protected_insight_chat_reply` and read-only
`get_protected_insight_chat_reply`. Both check the current owner/deletion fence
before validating the closed reply. Original request/context/message,
reservation, lease and consumed dispatch marker must agree. Existing receipts
compare answer, model, refusal, all five nullable token counts, closed modality
counts and generated request metadata. Recovery exposes only the existing
ten-field public message, including after quota pruning; a missing original
committed quota cannot authorize a new answer. New writes require the original
first attempt and approved model, then atomically insert the deterministic
assistant, usage ledger and conversation touch. A failure rolls all completion
writes back without refunding dispatch. Late dispatched replies can finish after
lease expiry or gate/consent changes; this does not authorize fresh inference.
No answer is overwritten, and no provider execution, quota admission or
activation occurs here.

### Prepared protected chat no-admission seal

Migration `20261006183134_prepare_protected_chat_no_admission.sql` adds an
insert-only terminal alternative to the private scan-owned execution fence.
`seal_unadmitted_insight_chat_request` accepts the original owner, observation,
proposed conversation, client-message UUID, normalized text, displayed ticket
and context version. It takes the canonical subject locks and owner/request
lock, then rejects ambiguous or cross-observation identity and holds any
existing attempt, quota or message evidence. Only the shared context helper's
exact stale-ticket denial can produce `displayed_identification_changed`.
Current tickets remain held; unavailable or damaged context, ownership loss,
closed gates and generic errors cannot produce a seal.

The six-field `not_admitted` receipt contains context version, observation,
proposed conversation, client-message UUID and the closed reason. Its original
request fingerprint and proposed conversation are immutable. The latter is
correlation only, never authority over a real conversation. Exact receipt replay
precedes fresh gates but follows current ownership and deletion checks. Fresh
sealing requires both context and execution gates. No question, daily slot,
quota or provider attempt is created. The seal prevents future admission; it
does not attest to erased legacy execution or authorize a refund.

The shared immutable-context writer checks the seal before either replay or
fresh admission. Funded admission, local refusal and generic quota insertion or
update cannot bind a sealed request. Deletion cascades the private seal, while
canonical scan ownership supplies merge behavior. Pre-existing ambiguous
owner/request evidence remains held. The RPC is service-only. Migration
`20261006190021_prepare_chat_no_admission_recovery.sql` adds the service-only
read-only `get_insight_chat_no_admission` using the same subject/request locks.
Exact proof recovers before fresh gates. No matching fence, owner-wide quota or
user/assistant request evidence yields `fresh_candidate`, permitting only fresh
preflight; nonterminal or ambiguous evidence yields `held`. Changed
deterministic identity conflicts, and ownership/deletion still wins. HTTP proof
delivery, native versioned terminal settlement and explicit account-fenced
identification refresh are prepared. All activation gates stay false.

A terminal seal colliding with another account's attempted UUID blocks account
merge with `55000/field_chat_execution_merge_conflict`. The whole merge rolls
back, preserving both owners and all attempt evidence. Neither operational quota
retirement nor a user-controlled bypass resolves this conflict. Two terminal
seals with the same UUID also block merge; no winner is selected.

### Exact analysis execution status

Migration `20261007113127_prepare_owned_analysis_execution_status.sql` adds
false-by-default `execution_status_api_enabled` and authenticated-only
`get_owned_observation_analysis_execution(jsonb,integer)`. Reader 9 and the
existing history reader gate are required in the original migration. The forward
audio action-reader migration accepts readers 9/10, denying reader 9 for a
completed audio history or the exact pending input-3 operation. The closed
schema-1 request binds parent, child, nullable original source and request
digest; the response echoes those fields and the authenticated owner with a
closed execution state. The owner/parent lock helper checks deletion before the
exact intent read. Scope conflicts fail closed; missing intent is only an
observation, never permission to admit, dispatch, refund or retire. No rows,
claims, funding, provider usage, selection or review authority change.
Completion recovery remains separate.

### Never-dispatched analysis retirement

Migration `20261007115940_prepare_analysis_execution_retirement.sql` prepares
service-only `retire_owned_observation_analysis_execution(uuid,jsonb,integer)`
and default-false `execution_retirement_api_enabled`.
`internal.observation_analysis_retirement_receipts` has a unique operation and
child, bounded exact request/receipt, RLS, no API table grants and an update
rejection trigger. Its child foreign key cascades with intent deletion; the
existing account-merge denial for retained intents remains unchanged.

Under owner/parent and intent/quota locks, only an admitted operation without
provider/result/terminal evidence and with matching reserved funding can retire.
The transaction settles only proven-unused funding, clears the work claim,
terminalizes the original intent and saves its receipt. Existing evidence
retirement triggers create the opaque erasure obligation in that transaction.
Exact receipt replay follows ownership/deletion checks and precedes new gates.
An absent intent cannot be retired by this routine; no late-admission seal is
created. Unknown provider execution, other terminal outcomes and inconsistent
ledger rows fail closed. The prepared authenticated retirement HTTP wrapper
derives the owner and invokes this service-only routine through bounded
transport. The SQL gate remains false and no ordinary access is enabled.

### Audio action reader compatibility

`20261007193516_prepare_audio_history_action_readers.sql` adds a private,
lock-preconditioned volatile compatibility helper and source-checked patches to
seven action owners. Selection, review, confirmation and Undo lookups refuse
reader 9 for any completed audio child. Execution status and retirement also
check the exact pending input-3 intent separately. Current ownership and
deletion checks precede compatibility; compatible reader-10 receipt replay
precedes fresh rollout gates. No tables, grants to clients, persisted shapes,
operation IDs, funding profiles or activation values change. Pending input is
not a completed result, and compatibility is not execution or remediation
authority.

### Prepared bounded analysis-source discovery

`20261008153538_prepare_analysis_source_discovery.sql` adds nonunique
`observation_analysis_results_source` and `observation_analysis_intents_source`
indexes over existing durable rows. It adds no source claim table or lifetime
source uniqueness. `source_discovery_enabled` is independent and default false.
The exact-signature allowlisted service-only
`get_owned_observation_analysis_source(uuid,jsonb,integer)` performs bounded
classification under existing owner/parent locks and grants no mutation,
funding, upload or dispatch authority. No client role receives direct access.

See the
[source discovery API contract](05-api-contracts.md#prepared-source-discovery-contract)
for reader 10, 65-row sentinels, conservative orphan/ambiguous handling and
exact completion/retirement associations. This initial resolver never emits
absence; the separate reader-11 gated mutation owns source reservations.
Existing cascade deletion owns these indexed rows and proofs; no new persistent
private ledger survives intentional owner/parent erasure. Snapshot codec
compatibility must preserve existing completion receipt bytes across versions
1–4.

### Prepared source fingerprint encoders

`20261008164349_prepare_source_fingerprint_parity.sql` adds two pure internal
helpers: `observation_source_fingerprint_bytes(jsonb)` and
`observation_source_fingerprint(jsonb)`. They validate supported fresh
photo/audio metadata and encode the versioned UTF-8 netstring contract,
preserving the original request digest. Both are stable security-invoker
routines with fixed empty search paths; PUBLIC and all API roles have no
execution grant. They add no table, reservation, mutation path or execution
authority. Shared vectors bind their bytes and SHA-256 to TypeScript and native
implementations. Default-false reader-11 SQL now uses these helpers for source
reservation. Prepared reservation and unfunded-retirement HTTP wrappers exist;
native integration and ordinary activation remain separate prerequisites.

The helpers are STABLE because PostgreSQL UTF-8 conversion is STABLE. The locked
reservation transaction persists the computed binding; these helpers cannot be
used in an expression index or generated column.

### Prepared private source binding storage

`20261008171734_prepare_analysis_source_binding_storage.sql` prepares two
private, RLS-enabled tables without API-role table access or a callable
reservation routine. `observation_analysis_source_bindings` retains the exact
validated input, version-1 fingerprint and immutable
owner/observation/source/child association. A separate
`observation_analysis_source_occupancy` enforces one unresolved child per
owner/observation/source tuple. The binding table itself does not make a source
unique across history; an unoccupied binding is not terminal proof or permission
for replacement.

Insert triggers acquire existing owner/parent locks, then source coordination,
and validate the source, identity and canonical fingerprint. Existing child
intent, media, funding, invocation, result, ingestion or tombstone namespaces
cannot be retrofitted into a fresh binding. Global child indexes on quota,
complimentary usage and ingestion intents support cross-owner collision checks
without relying on owner-prefixed indexes. This storage check alone does not
fence competing legacy writers: the coordinated all-writer cutover remains
required before any reservation RPC can be installed or enabled.

The forward ingestion prerequisite
`20261008181427_fence_reserved_analysis_child_identity.sql` serializes binding
insertion with legacy scan, ingestion-job and ingestion-intent identity writes.
Generic ingestion guards take the owner key-share lock before the canonical
child advisory lock; they never acquire parent/source locks. Binding insertion
uses owner/parent/source, then child ingestion and evidence locks. A committed
binding rejects legacy reuse across owners even without occupancy. PostgreSQL
UUID aliases in legacy text IDs are compared through a private immutable parser
and indexed expressions; stored spellings and non-UUID legacy IDs remain intact.
Frozen repeatable-read/serializable snapshots fail explicitly: post-lock absence
checks require Read Committed visibility (PostgreSQL Read Uncommitted has the
same visibility). No reservation API or funding exception is introduced.
Funding, media, intent, execution and terminal release still need coordinated
all-writer coverage.

Updates and live-parent deletion are denied, including occupancy release. No
expiry, completion, retirement or release operation is implemented here. Parent
tombstones and parent cascade deletion erase both private tables. Source linkage
is a deferred foreign key to the exact immutable result; owner and source
indexes support the lifecycle checks. The existing conservative guest-history
merge hold also covers these explicit owner bindings, preventing generic
reparenting from stranding them. Ownership transfer and exact terminal release
require separately reviewed transactions; neither may be inferred from an empty
occupancy table.

The forward funding prerequisite
`20261008184228_fence_source_bound_analysis_funding.sql` denies source-bound
original analysis IDs in the authoritative quota core before complimentary holds
or quota writes. Fresh invocation commitment takes that child lock and checks
the binding before quota finalization or invocation insertion. Exact recorded
invocation replay remains first and never grants another dispatch. These are
deny-only guards; no source-aware funding exception is installed. Quota request
IDs remain independent idempotency keys and are never interpreted as child
identities. Frozen transaction snapshots fail on fresh guarded paths.

### Prepared exact source validation

The private source-validation checkpoint
`20261008191800_centralize_observation_source_binding_validation.sql`
centralizes owner/deletion/enrollment and exact source membership under owner →
parent → source locks. Storage inserts retain child-ingestion then
child-evidence locks before namespace validation. The separate exact-binding
helper recomputes the fingerprint from complete InputV2/V3, compares the full
saved input and all scope IDs, and requires matching active occupancy. Missing,
source-less, mismatched or unoccupied bindings fail closed; the source need not
be selected. Frozen transaction snapshots are unavailable. Both helpers are
private, revoked from all API roles, and grant no reservation, funding, release
or dispatch authority.

Existing terminal or legacy replay must precede this live-binding check. Current
protected writers are not switched to it until their lock order, cohort binding,
admission and narrow funding/dispatch exceptions change together. Cohort-only
enforcement is not a supported activation boundary.

### Prepared immutable cohort source links

Migration `20261008194407_prepare_source_linked_evidence_cohorts.sql` adds
nullable `binding_analysis_id` to photo and audio upload cohorts. A non-null
link must name the same child and reference its immutable source binding. The
private insert backstop checks owner, observation and exact media projection:
photo order is preserved; audio metadata must match the single saved audio item.
Descriptions remain in the complete binding and fingerprint, not the upload
projection. Existing update guards make both links and legacy NULL values
immutable. Parent deletion can cascade through either history or binding;
receipt cleanup continues retaining the cohort and its fixed expiry.

This is additive storage groundwork. Existing RPCs still create NULL-linked
cohorts, with unchanged saved-request replay, receipts, gates and grants. No
existing cohort is backfilled or upgraded. The validator acquires no late locks
and grants no occupancy, upload receipt, admission or dispatch. A future linked
writer must validate live occupancy under the canonical source-before-child
locks as part of the coordinated reservation/cohort/admission/execution cutover.
The source link alone never establishes that cutover is complete.

### Prepared source-bound intent fence

`20261008200418_fence_source_bound_analysis_intents.sql` adds a deny-only insert
backstop for source-bound analysis intents. After owner/parent authorization and
child-ingestion then child-evidence locks, a bound child requires the exact
immutable input/fingerprint, owner/parent association, live source occupancy and
one matching linked photo or audio cohort. NULL-linked legacy cohorts, opposite
or mixed cohort types, and changed media or descriptions cannot establish this
chain. Existing ready-evidence checks still apply. The private chain check takes
no late locks and grants no quota or provider authority.

Fresh insert guards require current statement snapshots (read committed/read
uncommitted); frozen snapshots cannot prove post-wait namespace absence. A
legacy unbound insert retains its existing behavior under supported isolation.
This closes binding-versus-direct-intent races in both commit orders. This
migration leaves bound-child funding and invocation exclusions unconditional;
the subsequent initial-admission checkpoint below narrows only funding. No GUC,
metadata validation success or raw intent row opens a funding exception. The
future coordinated writer change must move source proof before child and intent
locks, retain exact replay before fresh gates, and additionally prove intent
state/context and original quota when opening the narrow funding/dispatch path.

### Source-aware evidence writers

Migration `20261008203348_bind_source_evidence_writers.sql` connects existing
photo/audio cohort reservation and raw receipt reservation/completion to the
private source entry helper. A bound child requires exact live binding and
occupancy under owner/parent → source → child ingestion → child evidence locks.
New cohorts preserve the binding link and exact ordered photo or single-audio
projection. Existing NULL-linked cohorts never upgrade. Receipt allocation and
completion also validate the linked chain; existing expiry, readiness and object
identity rules remain unchanged. No quota, intent or provider grant is created.

An apparently unbound caller takes child locks then rereads the binding table.
If a binding appeared while waiting, it fails instead of acquiring a source lock
late. Conversely, a committed legacy cohort makes a later binding fail its
existing no-retrofit namespace check. These writers require read committed/read
uncommitted isolation; repeatable-read and serializable snapshots fail closed,
including for unbound requests. Legacy saved photo/audio replay retains its
original receipt, object and deadline under supported isolation.

This is closed bound-branch preparation, not all-writer cutover. Atomic source
reservation, exact retirement and coordinated admission/funding/execution remain
required before a new source API can open. No grant, rollout gate, wire field or
ordinary route is added; existing activation holds remain.

### Source-bound initial admission

Migration `20261008210355_prepare_source_bound_initial_admission.sql` connects
fresh bound V2/V3 admission to source-before-child/intent locking and narrows
the quota exclusion for exactly one initial funding transaction. The admission
context must match owner/child; operation, original child, request ID and
protocol constants must match. The private intent must be admitted with no saved
quota, work claim, outcome, invocation, draft, result, retirement or prior
accounting. Exact live binding, input fingerprint, occupancy and linked media
projection are mandatory. A context setting alone is insufficient.

The current eleven-argument identification quota wrapper also compares its
profile, processor permission and identification protocol with the immutable
input. Mismatch rolls back the transaction. Older identification quota overloads
and the eight-argument generic quota wrapper reject bound children before and
after their core call; unbound callers retain their existing behavior. No new
public signature or privilege is introduced.

A recorded bound intent is recovered under owner/parent authorization before
live occupancy, evidence expiry and fresh gates. Its original input and quota
identity must validate. Even an admitted replay returns that saved quota; it
never invokes generic quota reservation again. Expired, refunded or pruned quota
therefore cannot mint another lease or attempt. Missing/malformed saved quota
holds rather than funding. Deletion still wins. Recovery is not dispatch
permission and does not select or alter an analysis.

This is admission-only preparation. The source-bound invocation exclusion stays
unconditional; no provider may start through this checkpoint. Atomic source
reservation, terminal release/retirement and the coordinated execution cutover
remain required before source access opens. All activation gates remain false.

Admission, including saved receipt replay, requires read-committed or
read-uncommitted isolation before any source existence lookup. Repeatable-read
and serializable calls fail closed with
`analysis_history_current_snapshot_required`; a frozen snapshot cannot hide a
committed deletion. Saved quota replay does not assert that its original lease
is still live.

### Source execution lock preparation

Migration `20261008213302_prepare_source_execution_lock_order.sql` installs a
private entry helper before intent row locks in claim/recovery, dispatch, draft
recording, completion, failure and the public work-advance owner. V2/V3 append
uses the same ordering before its own result/child locks. Supported isolation is
read committed/read uncommitted. Owner/deletion authorization precedes binding
inspection; bound work takes source, child ingestion and child evidence locks,
then verifies immutable saved-intent input/fingerprint association.

This helper establishes identity and lock order without requiring live
occupancy, media rows or unexpired uploads. Existing operation-specific token,
payload and receipt checks still apply. Apparently unbound calls take child
locks and reread binding absence; a binding committed during the wait holds
instead of acquiring a source lock late. Unbound behavior is preserved under
supported isolation.

This is lock preparation, not execution authority. Source-bound invocation
remains denied. Original-quota dispatch proof and atomic retirement/release
remain separate coordinated checkpoints before source access opens. No public
signature, grant, gate or provider successor is introduced.

### Source-bound generic accounting holds

Migration `20261008220335_hold_source_bound_generic_quota_cleanup.sql` closes
inherited generic accounting paths before source execution opens. The public
quota finalizer rejects bound children even with a matching provider context;
generic expiry refund and terminal quota pruning skip bound children while
continuing unrelated cleanup. No schedule is created, changed or enabled.
Generic failure/cancellation and fresh funded retirement hold; exact existing
terminal/retirement receipt replay remains before the new holds. Unbound
finalization retains its existing isolation behavior.

Parent deletion retains a separate private refund path only for the exact unused
original reservation, owner, child, request, lease and attempt. A live-parent
intent deletion is not that proof. Known invocation/outcome/result evidence
prevents refund; deletion still erases the intent. The unused-work proof applies
to all admitted intent erasure because source bindings may be removed earlier in
the same deletion transaction. Other unbound accounting behavior remains
unchanged under supported isolation. Immutable binding and occupancy are not
released by generic accounting cleanup.

Atomic source retirement/release and original-grant dispatch remain required.
Until their reviewed durable proofs exist, bound quota records intentionally
stay held instead of being expired, pruned or treated as permission for another
provider call. Activation gates remain false and ordinary access remains nil.

### Source dispatch witness preparation

Migration `20261008222349_prepare_source_dispatch_witness.sql` adds
default-false `source_dispatch_enabled`. Fresh bound dispatch requires the
existing modality, admission, append and dispatch gates, current consent, exact
live source/input/ occupancy/media chain and the original reserved quota,
request, child, lease and attempt. The assigned input profile must match the
immutable input and saved quota. Canonical owner/parent/source/child/intent
locks precede quota locking.

A private immutable intent-owned witness records original reservation, lease
digest, attempt, source fingerprint, provenance and creating transaction. The
invocation writer accepts it only in that transaction; finalization and
invocation insertion are atomic with the witness and intent transition. A
retained witness is audit evidence, never reusable dispatch authority. Exact
invocation replay continues to return `may_dispatch=false` before fresh gates.
Generic quota finalization remains held. No new public signature or grant is
introduced.

Witnesses have no quota foreign key and cannot disappear through quota pruning.
They cascade with intent deletion; the unused-reservation erasure proof rejects
any witness before that cascade, including an interrupted/tampered partial
state. Binding deletion therefore cannot hide dispatch evidence and permit a
refund. Account merge remains held by the existing bound-source guard. Atomic
retirement and source release remain separate work before source access opens.
All activation gates remain disabled; uncertain execution permits recovery and
reconciliation only, never a successor provider invocation.

Fresh invocation also checks the permanent child deletion tombstone after its
child lock. Once deletion erases binding, intent and witness, a held reservation
cannot fall through to generic dispatch. Existing invocation replay remains
non-dispatching.

### Atomic source-bound funded retirement

Migration `20261008223804_prepare_atomic_source_execution_retirement.sql` adds
default-false `source_retirement_enabled` alongside the existing retirement API
gate. The existing request, receipt and reader9/10 compatibility are unchanged.
Read-committed/read-uncommitted isolation is required before ownership locks or
receipt replay; frozen snapshots fail closed. Owner/deletion and reader checks
still precede exact receipt recovery. That recovery needs neither live occupancy
nor the original quota row and does not create another operation.

Fresh retirement uses the live source-before-child lock helper before intent and
quota locks. Apparently unbound callers reread binding absence after child
locks. The bound input/source must match the saved intent, and a dispatch
witness blocks retirement even if accounting still appears reserved. Existing
exact unused-work, original reservation/lease/attempt and complimentary-credit
proofs remain. A live worker claim is revoked atomically; it is not itself
evidence of provider dispatch. Expired original leases may retire only when
those unused-work proofs hold.

Application atomically refunds through the private quota core, settles the held
complimentary allocation, writes terminal `retired_before_dispatch` state and
its permanent receipt, then deletes only the matching occupancy. The storage
trigger requires the complete binding/input/fingerprint, terminal intent, exact
receipt, refunded original quota and absence of witness/invocation/result before
permitting that live-parent occupancy deletion. Any failure rolls back all of
these changes. Immutable binding and dispatch-witness deletion rules remain
unchanged. Generic quota cleanup is still held and cannot release occupancy.

This is a closed funded-retirement capability, not source API activation. Source
reservation, unfunded retirement, native consumption and remaining media
acceptance remain separate. No new public signature, privilege, provider retry
or uncertain refund is introduced. All activation gates stay disabled.

### Source reservation terminal replay contract

The
[canonical terminal replay and successor contract](05-api-contracts.md#source-reservation-terminal-replay-and-successor-admission)
requires binding plus live occupancy for `reserved`. An exact terminal child
with proven release conflicts; it never recreates occupancy. Errors cannot
substitute for durable terminal proof or authorize a new UUID. A new child needs
complete bounded predecessor/namespace verification. The first paired SQL
implementation supports only exact funded/unfunded retirement predecessors;
completion-based release is added separately by migration `20261009032643`,
described below. Migration `20261009000303` implements the paired service-only
reader-11 reservation and unfunded-retirement routines behind independent
default-false gates. The immutable unfunded receipt is unique per child and
follows binding/parent deletion; terminal replay never recreates occupancy. No
HTTP/native consumer or activation was introduced by that migration. The later
prepared `reserve-observation-analysis-source` and
`retire-observation-analysis-source` HTTP routes wrap these routines; native
consumers remain separate.

### Atomic source completion release

Migration `20261009032643_prepare_source_completion_release.sql` adds the
independent default-false `source_completion_release_enabled` gate and private
`observation_source_completion_receipts`. The child primary key and composite
binding foreign key retain exact owner/parent/source identity; parent erasure
cascades the receipt. API roles have no table or helper privileges. Update and
premature deletion are rejected. There is no quota or invocation foreign key.

The original draft-to-complete transaction appends its immutable result, settles
credit, saves the receipt and clears work before verifying execution proof.
Known successful native accounting must match the original dispatch witness,
committed reservation/lease hash/attempt, provider assignment, normalized usage
and settlement. Missing, mismatched or unknown accounting keeps occupancy held
without discarding valid completion. Null pricing and token counts are allowed
according to the accounting writer's normalization. Proof-storage failure rolls
back completion; no blanket exception handler masks integrity failures.

The bounded 16 KiB versioned proof copies execution/accounting/settlement facts
and hashes immutable result, evidence, draft, outcome, funding and receipt
bytes. It retains no result prose or raw lease token. Later verification uses
immutable product identity and this permanent proof, independently of current
selection, review, entitlement or invocation retention. It never backfills
existing complete intents. The reservation routine now classifies each
same-source result against its exact binding and valid proof, with a separate
65th-row receipt sentinel. Completed children cannot recreate occupancy. Generic
quota cleanup remains held; this migration does not broaden accounting deletion.

### Held video source fingerprint parity

Migration `20261010005747_prepare_video_source_fingerprint_parity.sql` adds four
private stable-invoker metadata helpers: bounded integer and artifact
validators, `internal.observation_video_source_fingerprint_bytes(jsonb)` and its
SHA-256 wrapper. Each fixes an empty search path and revokes execution from
PUBLIC and all API roles. The closed V4 graph binds the retained clip, ordered
frames, optional audio and exact descriptions using the separate version-1 video
domain. That fingerprint migration adds no table, trigger, RPC, rollout gate or
existing photo/audio codec changes. These routines establish neither media proof
nor ownership/admission authority. See
[the exact fingerprint contract](05-api-contracts.md#held-video-source-fingerprint-v1).

Migration `20261010015758_prepare_video_cohort_inventory.sql` adds the separate
ungranted stable-invoker `internal.observation_video_source_cohort_items(jsonb)`
projection. It first runs full V4 fingerprint validation, then returns retained
source, five frames and optional audio with explicit roles/indices. It creates
no cohort table, trigger, receipt or caller. See the
[held inventory contract](05-api-contracts.md#held-video-cohort-inventory).

### Held video cohort storage

Migration `20261010024956_prepare_video_cohort_storage.sql` adds private
`internal.observation_video_evidence_upload_cohorts`: child primary key,
owner/parent/source identity, and an exact ordered inventory capped at 4 KiB.
Its composite binding foreign key cascades parent erasure. The insertion guard
uses `internal.lock_owned_observation_video_source_binding` for full V4
fingerprint, identity and live occupancy validation before child-use checks.
Updates and ordinary live-parent deletes are rejected; the later pre-execution
retirement authority below adds exact receipt-bound removal. RLS is enabled; API
table and helper privileges are revoked.

The binding insertion validator recognizes V4 internally. Existing public
reservation, generic source lock, funded/unfunded retirement and completion
contracts are not widened. Child-use, reservation and discovery coverage now
include video, with independent bounded sentinels; legacy cohorts cannot claim
V4 children. That storage migration created no application writer or upload
object; the later allocation authority below adds service-only writes. See the
[held storage contract](05-api-contracts.md#held-video-cohort-storage).

### Prepared video source reservation authority

Migration `20261010040600_prepare_video_source_reservation.sql` adds two
non-null default-false rollout columns, `video_source_reservation_enabled` and
`video_source_recovery_enabled`. The two reader-12 public routines have empty
search paths, five-second statement timeouts and exact service-role allowlist
entries. PUBLIC, anon and authenticated cannot execute them. They reuse private
immutable bindings and occupancy; no new media row or execution record is
created. V4 bindings without occupancy stay held, and legacy release/retirement
routines remain unchanged. See the
[SQL contract](05-api-contracts.md#prepared-video-sql-reservation-and-recovery-authority).

### Prepared video pre-execution retirement authority

Migration `20261010043740_prepare_video_source_retirement.sql` adds the
default-false `video_source_retirement_enabled` gate and private immutable
`internal.observation_video_source_retirements`. Operation is primary key; child
is unique; the composite binding foreign key preserves owner/parent/source and
cascades parent erasure. Exact request and receipt each stay within 2 KiB.
Private cohort inventory is explicit JSON null or the original ordered array
within 4 KiB. RLS and API-role revokes protect every row and private helper.

The reader-12 service-only retirement routine validates original identity and
pre-execution absence, retains the irreversible fence, and atomically removes
only the exact optional cohort and occupancy. Pre-delete authorization and final
release proof are separate. Only V4 successor reservation uses the final proof;
legacy release routines are unchanged. Retained binding and explicit admission,
execution and storage guards prevent old-child resurrection. No media object,
provider invocation, quota consumption or refund is authorized. See the
[retirement contract](05-api-contracts.md#prepared-video-pre-execution-retirement-contract).

### Prepared video evidence allocations

Migration `20261010054046_prepare_video_evidence_allocation.sql` adds the
non-null default-false `video_evidence_enabled` gate and private RLS-protected
`observation_video_evidence_allocations`. Child is primary key, with cascading
foreign keys to the raw video cohort and the complete source-binding identity.
The immutable bounded array retains exact inventory plus object IDs; one fixed
expiry governs all objects. Raw cohort descriptors remain unchanged. API roles
have no table or helper access; only the three registered service routines can
allocate, acknowledge a verified item, or expire a complete allocation.

Allocation persists after generic-row cleanup to prohibit replacement IDs and
post-allocation source retirement. Existing generic readiness immutability and
delete-to-erasure triggers remain authoritative. Video-aware guards enforce
exact allocation membership; legacy expiry routines exclude these objects.
Parent erasure cascades retained allocation state. No provider admission or HTTP
upload route is installed. See the
[allocation contract](05-api-contracts.md#prepared-video-evidence-allocation-authority).

### Prepared video execution evidence guard

Migration `20261010135143_prepare_video_execution_evidence_guard.sql` adds
`internal.assert_ready_video_analysis_evidence(owner, observation, analysis, expected_input)`.
It is private to database owners: no API role, including service_role, receives
execution permission. At read-committed isolation it takes the canonical
owner/parent, original-source, child-ingestion and evidence locks, then locks
the raw cohort, allocation and ordered object rows. The original V4 fingerprint
and live occupancy must match; legacy mixed cohorts are rejected. Closed receipt
validation checks complete inventory, metadata, object identity and permanent
erasure state. Every item must be ready and the fixed allocation unexpired.

This transaction-local assertion protects the installed private V4 admission and
is a prerequisite for future execution and dispatch. It creates no intent, quota
reservation or execution claim and has no public caller. It offers no
expired-evidence settlement bypass. Gates, executable input parsing, completion
and cleanup authority are unchanged.

### Prepared private video initial admission

Migration `20261010142136_prepare_video_initial_admission.sql` adds the non-null
default-false `video_analysis_enabled` flag and private
`internal.admit_video_observation_analysis`. Fresh admission requires exact
ready, unexpired V4 evidence under canonical source locks, unused execution and
funding namespaces, and the admission/protected/media/video gates. It inserts
one intent and reserves its quota in the same transaction. Source-chain and
intent triggers validate V4; the final quota overload binds frames-only versus
frames-plus-audio profiles to the original immutable input. Legacy overloads
remain excluded.

Exact saved admission replays the original quota before fresh expiry or gates;
owner deletion still wins. It cannot renew an expired quota, create a claim,
retry ambiguous dispatch, or refund. API roles cannot call the private function.
Public begin/advance, V4 executable parsing, dispatch, result completion and
source release remain unconnected and require their own reviewed contracts.

### Prepared private V4 claim and dispatch

Migration `20261010144617_prepare_private_video_dispatch.sql` adds default-off
`video_dispatch_enabled` and four ungranted private helpers. The V4 identity
lock takes owner/parent, original source, child ingestion/evidence and intent
locks, checking the immutable input/fingerprint and retirement fence. Fresh
claim and dispatch additionally require the exact ready, unexpired cohort, live
occupancy, existing admission/media/source-dispatch gates, original reserved
attempt-one quota and video profile, and current processor consent.

A 120-second work claim can be replaced only while still admitted; replacement
does not renew quota. Dispatch requires that exact unexpired work token. The
existing immutable transaction witness, quota commit, invocation and intent
transition are atomic. Exact replay with the original work token and provenance
returns `may_dispatch=false` before fresh gates or media expiry. Dispatched work
cannot acquire another claim, including an unknown outcome. Complimentary usage
remains held; this checkpoint provides no settlement or refund.

Generic execution locks, public begin/advance/recovery and executable V4 parsing
remain unchanged. No provider HTTP caller is connected. Result, reader,
received-outcome settlement and terminal source release must be integrated
before any API execution path is enabled. The private dispatch state is durable
held evidence, never permission to retry a provider after an uncertain reply.

The migration also repairs the previous private admission helper forward: V4
fingerprint validation is performed without assigning its unused return value.
This removes a database-lint warning without changing admission behavior or
rewriting the applied migration.

### Private V4 received-outcome retention

`record_video_observation_outcome` stores one bounded immutable received answer
on the existing intent after canonical owner/source locks and original dispatch
witness checks. The original quota token and matching live invocation are
required for the first answer. An exact invocation key-share lock lasts through
commit, serializing first capture with retention deletion. Exact stored replay
survives invocation retention; a changed answer is rejected. Work/media expiry
and closed fresh-dispatch gates do not discard a late answer.
`read_video_observation_outcome` returns only exact state, input and saved
outcome after the same identity fence, including null for a dispatched execution
with no received answer. It creates no work claim or absence proof. Both
routines and their dispatch assertion are private, with empty search paths and
ten-second limits.

The existing bounded legacy recovery list excludes V4 until its settlement
consumer exists. No invocation, accounting, credit, draft, result, receipt,
occupancy or erasure state changes when capturing/reading this evidence. Payload
retention is not semantic result validation or settlement; those remain required
before public execution can open.

### Private V4 canonical draft retention

`record_video_observation_draft` saves one immutable prepared V4 draft under the
same canonical owner/source/intent locks and dispatch witness as outcome
capture. The original quota token, exact saved input/evidence and draft received
outcome are required. The result must equal that outcome except for its
independently verified species link; result provenance must also match the
dispatch witness. First storage checks scan identity, primitive fields,
confidence, review-field exclusion, dictionary linkage under a share lock and
the existing projection validator. Full Identify semantic validation remains the
canonical Edge builder's responsibility. JSONB storage remains bounded to 1 MiB.

Exact replay survives dictionary changes and invocation retention, but never
owner deletion or a changed draft. Saving the received outcome already
established invocation identity, so first draft retention does not require a
still-live invocation. Gates, work/media expiry and current consent do not
discard known received evidence. The intent remains `dispatched`: only `draft`
is written; usage, quota, credit, work claim, result, receipt and source
occupancy are unchanged. The separate private accounting owner establishes the
transition to `draft` only after proving successful usage. No API role can
execute this private routine and no public consumer is installed.

### Private V4 successful accounting

`account_video_observation_draft` requires the exact saved canonical draft and
received draft outcome under canonical owner/source/intent locks. It verifies
the original committed quota, attempt, lease and invocation before completing
usage. It then compares the actual ledger event against the expected successful
projection; an existing unknown, refused, erroneous or mismatched event cannot
be promoted. Missing invocation proof before first accounting fails closed.

An immutable private accounting receipt binds input, draft, outcome, usage and
funding hashes, execution facts and the exact event projection. Its fenced
insert and the transition from `dispatched` to `draft` with saved provider usage
are atomic. Exact replay survives invocation retention using this proof; owner
deletion still denies it. Unavailable counts stay null under the existing usage
contract, and unavailable pricing does not fabricate a cost.

This receipt is not completion or erasure authority. Complimentary credit stays
held, quota stays committed, and no result, completion receipt or occupancy
release occurs. All helpers/table access remain revoked from API roles.

### Private V4 known-terminal settlement

`settle_video_observation_terminal` accepts only the exact saved refusal or
invalid-output outcome and original quota token under canonical V4 identity
locks. It proves the committed reservation and invocation, accounts the saved
usage, then independently checks the complete event projection and matching
terminal outcome. Existing unknown, successful, different terminal or mismatched
usage events cannot authorize settlement. Missing invocation before first
settlement remains held. Operational uncertainty is not a received outcome.

An allocated complimentary credit must still be held; settlement releases it
with `provider_refusal` or `invalid_result`. A paid admission must have no
credit allocation in either quota reference or storage. The exact
post-settlement facts, input/outcome/usage/funding hashes and execution/event
identity are saved in an immutable private terminal receipt. Event accounting,
credit release, terminal intent state, work-claim clearing and receipt insertion
are atomic. Exact replay returns the original proof without touching credits or
accounting, including after invocation retention. Owner deletion still denies
replay.

The provider quota remains committed with zero refunds. This receipt does not
authorize source release, retirement or erasure: occupancy stays held, and no
result/completion receipt is appended. Generic legacy advance/fail remains
closed to V4 through the existing source fingerprint guard. API-role access to
all new helpers/table remains revoked; no public consumer is installed.

### Private V4 durable completion

`complete_video_observation_analysis` requires the original quota token, exact
saved successful draft/usage and immutable accounting proof under canonical
owner/source/child/intent locks. The quota must remain committed with its
original attempt and zero refunds. First completion rechecks the exact retained
ready video cohort, taxonomy and result projection. Its admission deadline and
current dispatch gates do not invalidate a received, accounted result; missing,
changed or erased evidence still denies completion. Invocation retention does
not discard the accounting proof.

A transaction-bound completion fence protects insertion of the immutable result
and its blank review authority. Video manifests/input version4 produce result
snapshot5, preserving audio result4. Result insertion, complimentary consumption
(or release after a paid upgrade), exact completion receipt and work-claim
clearing are atomic. Paid admission proves no allocation exists. Initialized
selection, reconciliation and previous authority remain unchanged. Exact replay
returns the original saved receipt without accounting or settlement, including
after invocation pruning or later entitlement changes; owner deletion denies it.

All new helpers remain private. Page/state reader11 admits video result5 along
with prior formats; older readers reject the whole video history, including
cursor pages or state targeting an older child. Only those read capabilities
advance. Action readers remain unchanged and deny video histories and explicit
pending V4 children. No grants, default-off gates or execution consumers change.
Source occupancy remains held: this completion receipt alone is not the required
source-release proof and grants no erasure or execution authority.

The November 9 completion271 successor adds reader11 to only the existing
selection, review, confirmation and confirmation/rejection Undo entry points.
Its shared compatibility guard permits completed V5 action scope only when the
operation ID argument is null; execution-status and retirement wrappers remain
readers9/10. Old readers still refuse the whole video history. The migration
changes no grants, lock order, CAS, receipt replay, deletion checks or rollout
gates. V5 publication, selected chat and historical-source reuse remain closed.

### Durable V4 completion source release

Migration `20261010181556_prepare_video_source_completion_release.sql` adds the
private, RLS-protected `observation_video_source_completions` table. Its
composite binding foreign key owns parent erasure; all API privileges are
revoked. A transaction-fenced insert revalidates the exact completed product,
immutable video accounting proof, committed quota/dispatch identity and settled
credit. The bounded16KiB proof copies accounting/execution/settlement facts and
hashes the saved completion receipt and immutable result. It has no live
invocation foreign key. Updates, premature deletion and occupancy resurrection
are denied.

Only the original private video completion transaction can insert this proof and
remove its exact occupancy, after result/authority/credit/receipt commit
conditions are established. The existing source completion release gate remains
default false. Closed gate or unavailable proof retains occupancy; storage
failure rolls back completion and settlement. Complete replay never backfills
proof. Known results survive invocation retention, admission expiry and closed
fresh execution gates; no new provider invocation or refund occurs.

Video same-source successor reservation now classifies every retained result
against its exact permanent release proof, with independent65th-row sentinels
for video and generic completion receipts. Existing child replay stays held;
only a new identity can reserve after proven release. Video evidence remains
retained, selection/review/reconciliation stay unchanged, and generic
photo/audio proof semantics are unchanged. No source cleanup or external
activation is authorized.

### Service-only V4 orchestration

Migration `20261010190000_prepare_video_orchestration.sql` composes the private
video state owners through four explicitly allowlisted service RPCs. Both
`orchestration_enabled` and the new default-false `video_orchestration_enabled`
are required. Initial begin admits the exact V4 input and claims work; it cannot
renew quota or rearm dispatched execution.

Recovery discovery is bounded to32 identities with a saved outcome or accounted
draft, an expired/absent work lease and an elapsed recovery delay. Recovery
claim uses canonical owner/parent/source/child/intent locks, rechecks the
dispatch witness, and returns a120-second work token with original input, quota,
outcome and draft. Unknown execution is neither listed nor claimed.

Advance materializes the exact closed ready cohort receipt only under a live
fresh-dispatch claim. Dispatch keeps the existing one-invocation guard. Late
outcome capture requires the original quota token independently of the work
lease. Other operations require the current unexpired work token. Known-result
species resolution, draft retention, accounting, completion and terminal
settlement call their existing owners without fresh dispatch eligibility;
accounting still requires its original execution proof and completion still
requires intact retained evidence. Release clears only the matching live work
claim and delays recovery60 seconds; it never releases source occupancy, refunds
quota or invents a terminal outcome. No cancel-uninvoked operation is exposed.

Private helpers remain ungranted. Legacy wrappers, public executable parsers,
authenticated readers/actions and Edge/native execution consumers are unchanged.
No scheduler or activation is installed. This service composition supersedes the
earlier private-preparation sections' statements that no service consumer is
installed; it does not make video executable from ordinary access.

Video `resolve_species` only reads a case-normalized, unambiguous existing
public biological dictionary identity with a GBIF key. Missing, unverified or
ambiguous identity fails closed without inserting model-authored taxonomy. Any
dictionary materialization belongs to the established verified resolver; it is
not provider retry authority.

## Initial-analysis private storage foundation (inactive)

Migration `20261011055729_prepare_initial_analysis_private_storage.sql` begins
IC-1 S0 with private immutable `internal.initial_analysis_submissions`,
`initial_analysis_results`, and `initial_analysis_completions` containers. The
submission owns exact ordered description strings plus bounded input,
configuration and funding JSON. Result and receipt rows use composite foreign
keys to preserve the original scan/owner/result association and cascade
together. Only the submission references the live user; a row-sensitive
`preserve` Ghost merge policy prevents generic reassignment. All tables enable
RLS and deny every API role, including `service_role`. Trigger functions are
also ungranted.

`internal.initial_analysis_rollout.initial_analysis_lifecycle_enabled` defaults
false. The follow-on `20261011070945_prepare_initial_analysis_admission.sql`
adds the fixed service-only `admit_initial_analysis` operation. It atomically
binds one immutable canonical submission, saved configuration and original
funding, or returns an exact saved binding. It never grants dispatch. Existing
initial handlers and workers do not import its prepared repository. Dispatch,
result capture, completion, status and cancellation operations remain
uninstalled; the gate alone cannot install this incomplete lifecycle.

`internal.initial_analysis_admissions` owns bounded canonical bytes and derived
input/configuration/funding/description digests under the submission's erasure
cascade. `initial_analysis_operation_fences` retains only the logical scan ID,
permanently excluding generic reservation, invocation, finalization, expiry and
pruning for this namespace. `initial_analysis_configuration_assets` holds an
immutable content-addressed source manifest with no owner data. All three tables
enable RLS and deny direct API-role access. The rollout row pins the reviewed
asset digest without enabling admission.

The legacy four-argument `public.reserve_ai_quota(uuid,text,uuid,text)` also
excludes this permanent namespace. Its forward repair preserves service-role and
consent checks and validates inputs before locking the live owner `FOR UPDATE`,
then the scan-ingestion advisory key. The fence is read after those locks and
before entering the unchanged private quota core. This serializes direct legacy
calls for one owner and prevents a cancelled initial identity from renewing
quota, lease, attempts or counters. Direct callers must use read-committed
transactions; stronger snapshot isolation is rejected with
`ai_quota_isolation_unsupported` rather than trusting a stale pre-lock snapshot.
Unfenced legacy reservation/replay/renewal semantics and the five-second
statement timeout remain unchanged. The private four-argument core remains
available to authorized atomic admission; this repair grants no dispatch and
does not enable the initial lifecycle.

Fresh admission takes the live owner FOR UPDATE, the scan-ingestion advisory,
any scan/history row locks, then the rollout FOR SHARE and existing entitlement,
quota and provider-assignment owners. Its transaction-local context permits only
the first original reservation inside this transaction; it is not execution
authority. Any later failure rolls back input, fence, quota and complimentary
hold together. Existing scan/history/ingestion/funding IDs cannot be adopted. An
exact retry checks ownership and deletion, then returns saved identity before
current gates, assets, consent defaults or lease expiry. Changed semantic input
conflicts. Comparison namespaces are held even if experiment markers disappear.

The private version-1 codec has closed fields, bounded sorted-key UTF-8 JSON,
exact Unicode strings and canonical decimal strings for fractional input. SQL
and TypeScript share accepted/rejected vectors and the schema literal. Media
preparation hashes copied source bytes and recomputes consumed WAV bytes;
verified immutable retention, promotion and clip derivation remain future S0
obligations. The pinned source manifest plus saved assignment selects execution
configuration; missing or changed assets hold rather than resolve current
configuration. See the
[prepared boundary](../../services/supabase/functions/_shared/initialAnalysis/README.md).

Insertion requires READ COMMITTED, the gate, a live owner locked FOR UPDATE, the
existing scan-ingestion advisory, then any scan/history row locks. It rejects
retrofitting a submission to an existing scan, permanent deleted IDs and active
account-deletion jobs. Updates always reject; deletes require an erased owner or
permanent deletion fence. The existing permanent scan-tombstone namespace erases
the private chain before or after scan creation. Account erasure leaves only
ownerless completed generation IDs, never private content or digests.

The scan detach/delete BEFORE guard uses owner NOWAIT and an advisory try-lock;
contention aborts privileged scan-first writes before history/accounting
cascades. The tombstone BEFORE guard tries the advisory whenever no scan is
visible or initial evidence exists, preventing an uncommitted first admission
from surviving a concurrent fence. In one SQL snapshot, an existing scan without
initial evidence preserves prior legacy/history-only wait behavior: admission
rejects existing scans, and scan insertion shares the owner/advisory scope.
Supported owner-first deletion paths reenter their locks. Tombstone fanout can
invoke existing history-intent settlement, evidence and child-generation fences;
these transitive calls must be included in contention qualification. Direct
privileged DML tests are defense-in-depth checks, not new supported APIs.

`tests/initial_analysis_storage.sql` checks effective privileges, immutable
exact text, association and pre-row/enrolled/unenrolled erasure. The matching
migration contract and `initialAnalysisStorageConcurrencyDb.test.ts` cover gate
boundaries, both-order private-result versus deletion races, funded
child/evidence fanout, and fail-fast rollback for privileged fence/detach/delete
contention. These checks do not qualify the deferred S0 execution interface or
installed app.

Raw user deletion with initial evidence on still-owned scans rejects until the
supported `apply_user_tombstone` path detaches and settles them. This prevents
funded-child cleanup from updating the user tuple during its own deletion.
Pre-row owner deletion remains supported; raw privileged DML is not a new
account-deletion API.

For null/different-original generic reservation requests, the shared core also
preserves the existing blocking original-ID scope, then try-locks the distinct
request scope before any quota write. Secondary contention aborts with
`initial_analysis_scope_busy`; the added request lock never waits while another
scope may be held. This closes cross-owner alias races even when the initial
fence has not committed. Execution and cleanup guards match both request and
original IDs. These shared changes require full legacy gates even with
activation off. Raw pre-row scan deletion leaves original funding held. The
later prepared C1 cancellation owner settles exact unused funding before
evidence erasure; supported account detachment uses it before cascading owner
quota/usage. Neither path authorizes a retry or refund of unknown execution.

### Prepared initial assignment selectors

Migration `20261011173412_extract_initial_assignment_policy_selectors.sql`
extracts private invoker-only policy and provider-binding selectors from the
existing four-argument quota core and current eleven-argument identification
wrapper. `resolve_quota_policy` retains the policy row lock and
missing/disabled/disallowed error precedence;
`resolve_identification_provider_binding` retains the complete five-field key
and binding row lock. Neither mutates funding or grants execution. Calls stay at
the original positions, including post-funding binding selection. Legacy
identification overloads, advisory preflight and all public signatures remain
unchanged. This extraction alone does not implement saved assignment comparison.
The following no-media v2 increment supplies that bounded case; media remains
open.

Migration `20261011164435_extract_initial_assignment_entitlement_projection.sql`
factors the existing fresh entitlement classifier into private, invoker-only
`internal.resolve_fresh_quota_entitlement`. Only the original quota owner
applies its proposed complimentary hold. The helper creates no reservation,
credit hold, counter or grant and is revoked from every API role. Existing
active-reservation replay bypasses fresh selection; existing public signatures
and admission fences are unchanged. Owner/rollout locks precede the original
timestamp sample; usage row locking and actual credit mutation retain their
existing owner. This is the first shared assignment prerequisite, not a complete
preparation assignment or assertion-before-funding contract; those remain
tracked in the
[pre-admission RFC](../rfcs/initial-pre-admission-preparation-2026-10-11.md).

### Prepared no-media saved assignment and funding comparison

Migration `20261011192000_prepare_initial_saved_assignment.sql` adds the
inactive v2 empty-media case. `initial_analysis_preparation_intents` privately
stores one canonical candidate and complete server-resolved assignment for the
original owner/scan, with an immutable 300-second deadline. The permanent shared
operation fence excludes every competing initial/history namespace. RLS, revoked
direct API privileges, indexed owner cascade and a ghost-merge preserve policy
protect the private row. No credit, counter, reservation or provider grant is
created by preparation.

The assignment binds the exact input candidate, route, effective plan/tier and
fallback, quota policy/model, provider/binding/model, permission/profile,
accepted/minimum protocols and immutable configuration asset manifest. The
selected manifest must attest the fixed resolver/retention identities and
source-manifest shape. Empty preparation and experiment are explicit; media and
experiments fail before claiming an identity. The manifest is source retention,
not proof of a qualified runnable artifact.

Finalization loads the private saved row, never a caller's expected-assignment
JSON. The eight-argument quota core compares its actual entitlement projection
before its first complimentary hold/epoch mutation; the four-argument core
independently rechecks before reservation replay or mutation. Both reuse the
existing selectors. The outer owner/scan scope precedes first-acquisition
`FOR SHARE NOWAIT` catalog and consent-row locks. Immediate consent owner FKs
serialize new/reassigned rows with the owner lock. The exact request advisory
wait precedes a fresh deadline check. Drift, revocation, contention and expiry
cannot rebase an intent or allocate substitute funding.

Promotion atomically saves the original input, version-2 configuration and
existing version-1 funding encoding in the original submission/admission owner,
then deletes the preparation row only with exact promotion proof. Admission
`binding_version = 2` requires both original candidate/assignment digests;
existing v1 fields and behavior remain unchanged. Exact admitted recovery uses
saved evidence before current defaults or preparation expiry. The v1 admission
and M1 media loader explicitly reject v2 bindings. No v2 dispatch/media consumer
is installed by this increment.

Unfunded C1 cancellation/expiry requires positive ownership and absence of
funding/execution, persists terminal exclusion, and erases private candidate and
assignment bytes without calling accounting. Scan tombstones, supported account
detachment and raw owner cascade recognize pre-row preparation. Strong erasure
leaves only permanent content-free exclusion; delayed finalization cannot
recreate evidence. Funded v2 cancellation uses existing C1 settlement proof. See
the
[fixed service operations](05-api-contracts.md#prepared-no-media-initial-assignment-v2-inactive).

### Prepared initial cancellation lifecycle

Migration `20261011092418_prepare_initial_analysis_cancellation.sql` adds
`internal.initial_analysis_lifecycle_fences` (only logical UUID and state) and
private `initial_analysis_cancellations` (only owner, UUID and classification).
Fresh admission creates pending state atomically; prior admissions receive no
backfill. Terminal states cannot reset or prune. No callable dispatch transition
is installed. Both tables deny direct access to all API roles and enable RLS.
The cancellation receipt has an indexed owner cascade and a merge preserve
policy; explicit tombstones erase it too. Private evidence insertion checks
terminal lifecycle state, so cancellation cannot be followed by delayed private
completion or another admission.

The fixed service cancellation owner locks user, logical ingestion advisory,
existing scan/history, lifecycle/private binding, original quota, daily/user/IP
counters and then complimentary usage, reentering the user epoch update. Exact
original unused funding is released only with fresh pending proof; unknown
execution stays held. `apply_user_tombstone` cancels pre-row operations before
user deletion, while safe raw erasure remains settlement-free. Saved scans use
ordinary explicit erasure and cannot be deleted by late operation cancellation.
The
[API contract](05-api-contracts.md#prepared-initial-cancellation-under-ic-1-c1-inactive)
and [C1 addendum](../rfcs/initial-cancellation-interface-2026-10-11.md) define
outcomes, precedence and remaining qualification. Neither gate activation nor
native installation is included.

### Prepared initial media allocation under IC-1 M1 (inactive)

`initial_analysis_media_backends` retains immutable non-secret physical profile
generations, with no seeded target. The rollout's nullable generation selects
first allocation; caller input only asserts that selection. The private
`initial_analysis_media_cohorts` manifest binds original submission, owner,
ordered input/source/prepared tuples and a fixed five-minute deadline. One
permanent `initial_analysis_media_allocation_fences` row prevents replacement,
including empty text cohorts. `initial_analysis_media_registry` retains opaque
operation/object/backend identities, irreversible retirement and cleanup lease
state without owner, media hashes, types or content. All four tables have RLS
and deny direct API-role access.

Cancellation and authoritative submission erasure retire every registry object
before cascading the private cohort. Retirement locks objects in UUID order
under the existing owner/advisory/lifecycle scope; cleanup locks only already
retired registry rows. Registry IDs and backend generations are never reused or
pruned. No physical storage, verified binding, dispatch or activation is
supplied. See the
[M1 contract](../rfcs/initial-media-allocation-interface-2026-10-11.md).

### Prepared initial retained-byte verification (IC-1 M2, inactive)

`initial_analysis_media_preparations` retains only the original private
owner/scan and expiring storage token. `initial_analysis_media_verifications`
retains the write-once all-items byte-verification receipt, including the
original submission/manifest/backend. Both deny direct API-role access and
cascade with the original submission/cohort under immutable-erasure guards. No
new direct user FK or ghost-merge policy is introduced. First receipt insertion
requires a current claim; original receipt recovery precedes lease/gate checks
but follows owner/deletion validation. Provider result, dispatch and accounting
are separate.

The M1 retirement predicate now excludes active preparation and any verified
receipt, while C1 cancellation and stronger erasure still atomically retire all
permanent destinations and erase private claims/receipts. Scope locks retain
owner → ingestion → scan/history → lifecycle/admission → cohort → private
verification → ordered registry. Cleanup locks retired registry rows only. A
service-only immutable backend-generation read supports cleanup after private
erasure; it grants neither write nor erasure authority. No backend is selected
and activation remains false. See the
[M2 interface](../rfcs/initial-media-verification-interface-2026-10-11.md).

M2 receipts prove exact retained byte identity and declared-type signature
plausibility only. They do not validate container structure, decodability,
safety or executable derivation. Initial-route/media integration must provide
bounded structural/decode validation of the exact execution bytes for every
enabled format before dispatch. This remains an internal S0 prerequisite,
including malformed/truncated/polyglot and decode expansion cases as applicable;
M2 or hosted qualification alone cannot close it.

### Inactive media-source declaration validators

The source-contract migration adds only three invoker functions in `internal`:
`initial_media_source_candidate_schema_v2`, `initial_media_source_semantics` and
`parse_initial_media_source_candidate`. All are revoked from PUBLIC, anon,
authenticated and service_role. The parser enforces the same closed scalar and
source-association rules as TypeScript, including explicit unresolved output and
nonempty sources. It performs no storage, lock acquisition, namespace claim,
funding, registration or execution. No table, trigger, public routine or grant
is added. Existing no-media preparation and admitted v1/M1/M2 contracts remain
unchanged. The later allocator migration below adds a separate media branch to
the inactive preparation creator, while admitted v1/M1/M2 reject this shape.

The [API contract](05-api-contracts.md#inactive-media-source-candidate-contract)
owns fields and limits. These validators do not attest source bytes.

### Inactive media preparation allocation and retirement

`20261011194522` adds empty private immutable profile, installation-receipt,
backend-generation and selector-generation catalogs, separate mutable
eligibility and current-selection pointers, and a subordinate permanent source
fence/registry with private ordered mapping. All direct API-role access is
revoked and RLS enabled. Catalog installation is reviewed database-owner SQL
under separate exact-target release authorization; no callable installer or seed
confers qualification. Eligibility can only move from eligible to revoked.

The existing private preparation intent accepts a discriminated closed pair:
unchanged no-media v2, or media-source v2 with exact candidate and source-plan
digests and a full ordered source-to-object mapping. Guarded insertion
recomputes the selected assignment; deferred constraints require all and only
its original source destinations. Object identity is permanent and globally
unique, and private mapping has a composite operation/object FK. The allocation
response has no prepared output destinations; the execution extension below
allocates them only for a known original result. A current pointer and exact
eligibility rows are locked with first-acquisition NOWAIT/FOUND checks before
mutation; missing or unusable whole-cohort selection cannot claim an operation
or funding.

Fresh allocation uses the existing owner/ingestion lock scope and creates the
source fence before global exclusion, then the private intent, registry and
mapping atomically. Only the source-fence/global FK is deferred; a deferred
constraint verifies the complete owner-bound cohort at commit. Exact replay and
status use the saved assignment before current selection. Revocation changes
response eligibility, never identity or deadline. The media finalizer always
rejects; existing no-media admission stays separate.

C1 uses the shared phase-aware proof described below. Complete unfunded source
and applicable execution evidence, the fresh provider prohibition, and absence
of admitted M1 allocation are required. Uncertain proof remains unknown/held.
C1/expiry, pre-row scan erasure, scan transitions, supported account detachment
and raw owner deletion retire every sorted source object before private
deletion. A guarded intent delete defends the same boundary; no generic handoff
exception exists. Permanent registry rows cannot delete or reopen.

`claim_initial_preparation_source_erasure` and
`finish_initial_preparation_source_erasure` are fixed service-only,
metadata-only owners. Claims use SKIP LOCKED and a one-minute token; completion
accepts only a live exact token. Success marks a permanent marker acknowledged;
failure releases the lease for retry; stale completion changes nothing. Cleanup
acquires no owner/catalog lock after the object lock. No transport is installed.
A future qualified backend must atomically fence both existing data and every
late write with a permanent same-key marker, including physical-version
retention; SQL acknowledgement alone proves none of those external properties.
The database owner remains trusted to perform legal metadata transitions,
including closing a live claim. Service-role success is likewise a trusted
assertion; neither path independently verifies storage.

### Inactive original preparation execution

`20261011205141` adds private source verification, one execution grant, output
request/resolution/mapping and complete outcome records beneath the original
preparation intent. Their closed shared schema is
`preparation-execution-schema-v1.json`; the five service-only RPCs are
documented in the API contract. Private rows are immutable during their live
lifetime and erase with the intent. A deferred coherence check validates the
full applicable phase chain and exact source/output registry union.

New allocations have a fresh-only immutable `blocked_pre_admission` provider
barrier. It has no default or backfill. Marker-less existing rows retain exact
read and conservative erasure but cannot issue a preparation grant or claim
positive C1 non-execution. Fresh insertion rejects an already claimed identity.
The permanent execution bit moves only from unissued to issued; missing private
evidence or a lost response never reopens it. Original quota/provider, initial
admission/completion, M1/M2 and history writer boundaries reject these
operations, including raw INSERT and identity-changing UPDATE paths. Existing
rows already exclude fresh allocation under those durable identities; updates
that leave every identity field unchanged retain their existing settlement and
cleanup contracts. Competing writers take sorted, deduplicated shared
transaction try-locks for all normalized OLD/NEW identities in
`merian-initial-preparation-admission:<UUID>`. Fresh source-fence insertion
takes the corresponding exclusive transaction try-lock before checking existing
writer facts. These locks preserve the established owner/ingestion blocking
protocol while preventing allocation-versus-writer races without backward waits.
Guards for normalized UUID identities require READ COMMITTED isolation;
unsupported isolation rejects before mutation so an old snapshot cannot hide a
newly committed barrier. Existing history ingress retains its established
isolation error. Post-lock checks run in volatile helpers. The sole
anonymization exception may only clear an invocation's owner while every other
field remains identical.

`can_cancel_initial_preparation` supplies the same phase-aware C1 proof to the
cancellation routine and raw lifecycle guard before retirement. Unknown or
contradictory chains remain unknown. Source and fresh-output objects lock in one
global UUID order; cleanup takes no later owner/catalog lock. The immutable
barrier proves database authority was prohibited; it cannot stop a previously
authorized external process. Worker quiescence remains a separate cutover
requirement. Media admission, funding and M1 handoff still reject, even after a
complete outcome. No profile/backend/runtime installation or live route is
added.

### Inactive handoff metadata and budget codec

`20261011224842` adds seven pure invoker helpers in `internal`, revoked from
PUBLIC and all API roles. The embedded closed schema and synthetic vectors match
`handoff-profile-schema-v1.json` and its Deno codec. Canonical profile and
composite protocol documents have a 16 KiB bound. Domain-separated digests bind
exact canonical declaration bytes; profile validation checks declared component
digest identities, unique supported content-type pairs, cohort limits and the
eight-phase sum. These checks validate declarations only; they do not verify
retained source, installation or adapter bytes.

The issue budget requires `45,000 + preparation_wall_ms + total_ms` strictly
less than the remaining original expiry. Admission cutoffs cumulatively add the
eight ordered phases, with the total strictly below the remaining expiry.
Numeric times must be nonnegative safe integers within an original window of at
most five minutes. Arithmetic uses exact differences at the safe-integer
boundary. These helpers do not sample the clock, acquire locks, qualify
adapters, install catalogs, bind a saved assignment, fund an operation or
authorize transfer. Their future callers must establish the original identity
and authoritative locked time.

The [handoff RFC](../rfcs/initial-preparation-handoff-2026-10-11.md) records the
original layering. The implemented private qualified-context and admission
metadata layers now consume these helpers; the
[scan-to-History guide](../development-guides/25-scan-to-history.md) traces
their runtime callers. Runtime activation and qualification remain separate
gates.

SQL's direct NUMERIC clock arguments validate values, not their lexical
spelling. NUMERIC has no negative-zero state; its zero is accepted. Deno
separately rejects IEEE-754 negative zero in direct clock arguments. Both
canonical text parsers reject lexical `-0`; no accepted wire spelling is widened
by this distinction.

### Inactive handoff qualification catalogs

`20261011231025` adds empty private protocol-artifact, handoff-profile and
installation tables plus separate one-way installation eligibility. All have RLS
and revoked API-role access. Immutable catalog rows reject UPDATE/DELETE;
eligibility only allows eligible to revoked. Reviewed database-owner
installation remains the trusted boundary; no callable installer, seed or
production qualification exists.

Profile insertion validates its canonical declaration against the retained
protocol and exact source generation/configuration. It recomputes the
destination digest from the immutable M1 generation's six fields, never a
current rollout pointer. Installation insertion binds that complete profile,
adapter/protocol identities, exact preparation profile and source backend,
harness/source revision and evidence. These records are trusted provenance
declarations, not verification of retained source or adapter bytes.

Existing immutable preparation selections gain a nullable installation digest,
without a default or backfill. A composite FK binds installation, preparation
profile and source generation. Existing NULL generations cannot be enriched,
deleted or reinserted through normal DML. New generations may bind once;
revocation leaves catalogs and historical references intact. No second current
selector is created.

A conservative catalog association template includes one occurrence of every
PROFILE rule at its declared resource ceilings, even where runtime video frames
are optional. Every role must have a compatible type pair in the same
association; every pair must match a role and its transform parameters. The
template sums all source/output/CPU/heap/wall ceilings against aggregate
preparation caps, uses one object for an image identity/raw video and two for
audio without assuming aliases, and checks handoff count/byte caps. Image bytes
use the maximum source/output ceiling, raw uses source only, audio uses their
sum. Resource equality is accepted; `45,000 + sum(rule wall_ms) + H < 300,000`
is strict.

Rejection means this conservative catalog envelope is unsupported, not that
every narrower cohort is impossible. Acceptance proves only that this
declaration meets the template. It does not prove byte validity, clip
derivation, adapter behavior, or every combination/multiplicity allowed by
advertised maxima. Future allocation, grant and admission must check the actual
ordered cohort, exact aliases, unique bytes and runtime sums against both
profiles and original remaining expiry under locks. No existing resolver,
assignment, grant, funding or transfer owner adopts these catalogs in this
migration. Gates and ordinary installation stay disabled.

### Private qualified preparation codecs

Migration `20261011233227` adds nine revoked invoker helpers, with no new table,
public API, catalog seed or owner replacement. It mirrors the new closed v3
assignment/allocation and v2 grant/outcome/reply schemas. The context
constructor checks the supplied original candidate, preparation profile, handoff
profile, installation, protocol and destination declarations. Subordinate grant
and nested-receipt validators consume that constructed context. They do not read
or lock durable intent/catalog rows, sample server time, attest storage bytes or
create authority. Actual SQL owners must bind this context to the original
private rows before adoption; global namespace ownership remains an owner check.

The grant's saved issue + 45,000 + W + H < original E inequality is strict; a
fresh locked server-clock check remains required at eventual issuance.
Source/output/resolved receipts retain v1, and only grant/outcome/response move
to v2. That migration leaves original v2 assignment and v1 execution owners
unchanged. Its checkpoint is declaration/coherence preparation, not the paired
owner cutover, atomic funding/admission or completion of S0.

### Gated qualified preparation owners

Migration `20261012000419` adopts the qualified codecs inside the existing
private preparation owners. Fresh media allocation requires an eligible exact
handoff installation on a new immutable selection generation and saves a v3
assignment. Original v2 assignments are never enriched. No-media admission,
funding, M1/M2, completion and ordinary route installation are unchanged; the
activation gate remains disabled and no catalogs are seeded.

Saved context binds the immutable selection, preparation installation, source
backend installation, handoff profile/installation/protocol and destination
backend. It never uses the current selector for recovery. Allocation, insertion
and deferred coherence apply actual ordered-cohort checks, including repeated
roles, aggregate preparation resources, compatible type pairs, and handoff
ordinal/object/byte caps. Images and raw video count once; audio reserves its
source plus the worst-case separate output until a later exact alias is proven.
These are declaration and representability checks, not storage-byte or installed
adapter qualification.

Resolver, raw source/grant INSERT and execution action lock eligibility in the
same order: preparation profile, source backend, then saved handoff
installation, using `FOR SHARE NOWAIT`. Revocation takes the conflicting row
update lock. The locks last through transaction completion. Raw grant insertion
repeats actual cohort validation and samples the server clock after these locks;
both action and guard require `now + 45,000 + W + H < original E`. Saved grant
arithmetic cannot substitute for that live check. Grant/outcome shape CHECKs
admit their closed v1/v2 formats, while the locked-parent validators enforce
assignment-v2 with execution-v1 and assignment-v3 with execution-v2.
Source/output/resolved formats remain v1. Existing global object ownership and
provider/C1 barriers remain in force.

Identity, deletion, original expiry and full coherence precede
operation-specific replay. Exact saved source/output/outcome retries retain the
original values; new source and grant work recheck eligibility. Status and known
post-grant registration preserve original identity and phase deadlines despite
revocation. An old unissued v2 assignment receives the explicit v2
qualification-unavailable refusal; an already-issued v1 operation keeps v1
status and settlement. Missing locked parent remains a server-fixed v1 missing
refusal. No caller payload selects a response version. Full S0 and atomic
admission remain incomplete.

### Inactive admission metadata parity

Four private helpers provide SQL parity for the Deno admission metadata
prerequisite: `initial_admission_metadata_schema`,
`parse_initial_admission_metadata`, `initial_admission_metadata_digest` and
`validate_initial_admission_metadata`. All use empty search paths, with
execution revoked from PUBLIC, anon, authenticated and service_role. They create
no stored receipt, stage, catalog row, funding association or dispatch
authority.

The wrapper derives qualified context from original canonical candidate,
assignment and catalog documents and validates the original outcome. It reuses
existing strict deadline arithmetic and initial-input semantics. Phase-window
v1, destination mapping v2 and media-binding v2 retain fixed digest domains,
explicit owner/scan/opaque receipt identity, ordered exact input projection,
within-ordinal-only byte aliasing and exact bounded destination union. Shared
synthetic vectors and executable schema equality are checked against Deno.

The forward metadata validation optimization (`20261109071913`) hashes the
original outcome, phase-window, mapping and media-binding TEXT after their
strict parsers have already succeeded in the same invocation. Standalone digest
helpers retain their validation. No cached validation crosses a call, database
mutation or transaction boundary; semantic checks and resource limits remain.
The catalog fixture compares complete results and rejection errors with the
historical validator, including malformed original TEXT. The subsequent
scalar-child optimization (`20261109072401`) keeps recursive container
validation while evaluating scalar rules inside the parent call. It preserves
depth limits, numeric and UTF-8 bounds, nullable handling, three-valued results
and malformed-rule errors. The independent recursive historical oracle in
`initial_schema_scalar_inlining.sql` verifies scalar/rule crossings, nested
parents, invalid rules and depth boundaries; no authority check is removed.

This parity does not qualify storage bytes, registry freshness, current
eligibility or transaction timing. Complete admitted proof and durable
accounting are implemented in the subsequent proof and private runtime layers;
the [scan-to-History guide](../development-guides/25-scan-to-history.md) traces
those owners and existing consumers. These pure helpers alone grant no live
runtime authority and do not activate a route.

### Inactive complete admitted-proof SQL parity

`internal.initial_admitted_proof_schema`,
`internal.parse_initial_admitted_component`,
`internal.valid_initial_admitted_timestamp` and
`internal.validate_initial_admitted_proof` extend the pure metadata prerequisite
with the complete fixed proof format. The last function accepts twelve original
canonical TEXT values (eleven mandatory components and manifest), validates each
cap before JSON parsing, and returns only the domain-separated receipt digest.
It uses the existing specialized qualified context, source projection, metadata
and media-binding validators. The generic bounded component pre-parser is not a
standalone semantic proof validator. No complete proof is serialized as one
aggregate JSON object, so independently valid large components preserve their
existing limits.

The manifest binds exact UTF-8 byte counts, digests, scope, assignment, media,
ordered descriptions and admission window. Closed funding/accounting validation
keeps effective funding and quota-attempt models distinct, original provider and
protocol selection coherent, charge links ordered, and complimentary state bound
to the original plan and scan. Timestamps use exact Gregorian calendar
arithmetic for six microsecond digits and years 1–9999 without timezone or
precision coercion. Historical lease values convey no current authority.

All four helpers are invoker functions with empty search paths; execution is
revoked from PUBLIC, anon, authenticated and service_role. Shared vectors, large
Unicode inputs, re-committed semantic negatives, real role denials and catalog
properties are covered by `tests/initial_admitted_proof.sql` and the Deno
migration contract. This creates no receipt row, RPC grant, trigger, selector,
funding, recovery or dispatch authority. The complete atomic funded owner,
original-row comparisons and erasure remain separate prerequisites; activation
stays false.

### Private initial dispatch transaction (inactive candidate)

The unapplied consuming migration extends `internal.initial_consuming_staging`
with redacted `dispatch_prestate` and once-attached `dispatch_invocation`.
`invocation_id` may be null only during the bound dispatch preparation phase;
report and result phases retain their prior requirements. No permanent dispatch
table or API execution grant is added.

The private compositor validates original admission and reserved funding under
the existing owner/scan scope, captures exact counter/link and retained-root
images, then consumes the original quota, invocation and lifecycle writes.
Immediate/deferred checks require exact terminal state. Existing invocation and
quota owners derive their actual IDs, timestamps and prices once; the witness
consumes those values. Original committed state is recovery-only. See the
[owning implementation and qualification guide](../../services/supabase/functions/_shared/initialAnalysis/README.md#private-original-dispatch-integration-november-3-inactive).
This local candidate does not install an executor, activate a feature or qualify
atomic completion or the app journey.

### Initial submission JSONB display bounds

Migration `20261013030931_align_initial_submission_storage_bounds.sql` corrects
three private submission container checks without rewriting rows. Input and
ordered-description JSONB display text allow 1,056,766 bytes; configuration
allows 73,753 bytes. These include at most 8,190 separator bytes beyond the
unchanged canonical limits (1,048,576 and 65,563 respectively), derived from the
4,096-node canonical grammar. The existing 16,384-byte funding container is
unchanged. Types, semantic codecs, immutable identity, role restrictions,
triggers and disabled activation remain unchanged. See the
[bound derivation and qualification scope](../rfcs/initial-admitted-proof-2026-10-12.md#submission-storage-representation-bounds--october-13-2026).

### V63 native consumer metadata construction

The unactivated V63 candidate includes `SharedMediaPendingMembershipRecord`
(unique package ID), `SharedMediaMembershipBootstrapRecord` (unique inventory
ID) and `SharedMediaAssetReferenceCountRecord` (unique asset/allocation ID). The
consumer stores a bounded versioned cohort assertion and digest. All are scalar
models compatible with the iOS 17.2 deployment target; no iOS 18-only `#Index`
requirement is introduced. V62 migration leaves these tables empty and preserves
legacy media authority. An orphan in any of these tables blocks legacy cleanup.

The lookup assertion is not ownership authority and a zero reverse count is not
a physical-release proof. The native transaction/retirement owner must maintain
these records atomically with authoritative edges before runtime use. The
current qualification repository remains closed when this metadata exists.

### V64 native acquisition receipt foundation

`SharedMediaAcquisitionReceiptRecord` stores one unique operation ID, explicit
schema version, inventory ID/generation, owner, immutable request fingerprint,
phase/revision, optional package/asset lookup aids, canonical request/result
payloads and an explicit terminal outcome. It has no relationship or cascade:
full recovery intent must outlive its originating logical package while the
physical asset graph survives, and a minimal terminal tombstone must outlive
physical release to reject replay of that operation ID.

Reserved and completed states require the complete immutable request; completed
states also require the exact result. A terminal tombstone strips both payloads
and the package/asset lookup aids but preserves its identity, fingerprint and
unambiguous outcome. The closed `SharedMediaAcquisitionReceipt` codec now
enforces these payload shapes, supports row-originated cold recovery and
separately checks expected intent. Exact graph transitions remain the
forthcoming transaction owner’s responsibility; the raw scalar model grants no
writer, media, admission or cleanup authority. Missing or inconsistent receipts
may not be repaired from legacy reservations. Receipt payloads share the
originating package's existing combined metadata allowance; sharing must not
replicate that charge.

The additive migration leaves this table empty, retains every existing native
and legacy field, and does not adopt media. Legacy fixture owners and liability
checks reject surviving acquisition receipts, including terminal or unknown
states. The native empty-store owner also rejects them until closed nonempty
operations are qualified. Activation and live composition remain disabled.

The outgoing frozen V63 registry compiled before this addition. The disk-backed
`v63MigrationPreservesNativeOwnershipAndAddsNoReceipts` fixture passes through
migration and cold reopen. Focused migration/recovery/storage coverage passed
140 tests. Full candidate04 passed 6,118 tests with two repository-size
architecture failures; an equivalent guard consolidation passed all 43 affected
checks on candidate05. This composite local evidence does not claim a clean full
candidate05 run, installed-store qualification or live composition. Retained
results and exact candidate manifests are in
`.artifacts/shared-media-native-receipt-20261017/`.

### Native preparation envelope V2 (inactive integration)

The native owner uses the existing
`PhotoPreparationRecord.supportingContextData` blob for a separate version-2
envelope. This changes no SwiftData field or schema version and does not
reinterpret historical V1 bytes. A first explicit preparation reservation, under
exact inventory/package/membership revision and raw-envelope checks, is the only
V1-to-V2 conversion boundary. Legacy P1 readers continue to reject V2.

The envelope retains supporting content, a monotonic owner-allocated preparation
sequence, and optional exact attempt/intent/frozen receipt bytes. Canonical
encoding rejects unknown fields and versions; each embedded digest covers its
own bytes only. A pre-processing attempt binds its prior envelope, original
reference and physical identity, recipe, epoch and revisions. It reserves output
allowances plus the remaining aggregate metadata allowance before processing.
All envelopes, receipts, membership and prospective encoding share the existing
1 MiB package metadata cap. Numeric package/storage limits are unchanged.

The currently implemented native graph accepts only the reservation and explicit
abandonment stages, with no derivative rows or frozen receipt. `preparing`
requires one exact active attempt, no acquisition/retirement work, unchanged
original membership and exact saved revisions. Abandonment preserves sequence
and supporting content after the registered owner drains. Reopen preserves the
reservation and reports recovery; it neither reprocesses media nor releases
capacity. Native derivative/freeze codecs grant no execution or cleanup
authority, and their stages remain rejected pending separate owner integration.
See the
[storage owner README](../../apps/ios/Merian/Core/Data/SharedMediaStorage/README.md)
for current qualification evidence and remaining gates. Activation remains off.

The native derivative-intent draft uses `nativeDerivativeIntentV3` with a
`nativePreparedIdentityV1` projection. The active reservation retains exact raw
before-state for CAS; durable output intents retain only its bounded identity,
recipe, hashes and byte lengths, avoiding recursive edit history. The earlier
unreachable `attemptBytes` intent codec is rejected, never reinterpreted. No
runtime pair admission or schema migration is enabled by this codec correction.

### Initial-analysis validation CPU bounds

The forward metadata validation optimization (`20261109071913`) hashes the
original outcome, phase-window, mapping and media-binding TEXT after their
strict parsers have already succeeded in the same invocation. Standalone digest
helpers retain their validation. No cached validation crosses a call, database
mutation or transaction boundary; semantic checks and resource limits remain.
The catalog fixture compares complete results and rejection errors with the
historical validator, including malformed original TEXT. The subsequent
scalar-child optimization (`20261109072401`) keeps recursive container
validation while evaluating scalar rules inside the parent call. It preserves
depth limits, numeric and UTF-8 bounds, nullable handling, three-valued results
and malformed-rule errors. The independent recursive historical oracle in
`initial_schema_scalar_inlining.sql` verifies scalar/rule crossings, nested
parents, invalid rules and depth boundaries; no authority check is removed.

### Initial History routine lint repair (local candidate)

`20261109002827_repair_initial_history_routine_lint.sql` preserves the final
replayed routine bodies, including the accounting delegation installed by the
CPM atomic-admission migration. It corrects volatility through the affected
caller chain, makes JSONB/UUID-array initializer casts explicit, and removes
unused or shadowed declarations without removing validation. Signatures, owners,
ACLs, empty search paths and lifecycle operations remain unchanged. The two
cancellation routines that depend on mutable transaction state are VOLATILE;
JSON/codec-dependent helpers are STABLE. No shared codec is promoted to
IMMUTABLE. The migration grants no execution or rollout authority.

The static contract is `initialHistoryRoutineLintMigration.test.ts`; the catalog
contract is `initial_history_routine_lint.sql`. Strict database lint, existing
admission/consuming/cancellation/completion catalogs and concurrency fixtures
remain required. The isolated 512-migration replay passed all 188 catalog files
/ 8,188 assertions, strict lint and both advisor gates. All 39 routine
identities, ACLs and configuration values were preserved. The earlier
exact-candidate CI run remains failed; successor CI and its contention stages
remain pending. This migration is not deployed.

### Private qualified-context parse reuse

The local `20261111030135` forward migration removes repeated declaration
parsing within `initial_qualified_context`. It validates the original candidate
TEXT once at the existing assignment-validation point and reuses that decoded
value, plus the profile already validated by its declaration initializer, for
profile matching. The two private semantic helpers confer no authority and are
revoked from PUBLIC and every API role. Independently callable assignment and
profile entry points still parse fully before sharing those same semantics.
Initialization and first-error ordering, canonical bytes, live receipt checks,
deferred callbacks, locks and deadlines remain unchanged. There is no cache
across calls or deferred events. `initial_qualified_codecs.sql` compares both
context and direct entry points with independent historical oracles, including
expected rejection and privilege checks. The migration is local preparation;
complete candidate qualification and hosted deployment remain separate.

## Accepted private capture finalization recovery

`20261121002834` prevents ordinary job/intent pruning from deleting an accepted,
unsealed, nonretired initial result's original operational inputs. Its BEFORE
DELETE trigger precedes terminal erasure and skips only protected rows. Explicit
terminal retirement, scan tombstones and supported account cleanup preserve
their existing authority. The guard acquires no reverse owner/evidence locks;
accepted binding and pruning serialize on the original job row.

`20261121003715` adds private scheduling leases, keyed by retained evidence with
cascading deletion, and service-only `claim_private_capture_finalizations`.
Claims preserve job identity, provider attempts and funding. Owner/scan fences,
immutable private origin/witness/intent, accepted-result digest and ready
retention must match. Invalid candidates are delayed without retirement. A
separate replay-worker branch finishes the saved result using the existing
entitlement finalizer; it never dispatches inference. Exact sealed recovery runs
first. These prepared migrations do not activate the initial-evidence rollout.

`20261121004841` fences the actual owned scan INSERT and private completion
against account-deletion intake, rather than relying on an earlier recovery
read. The shared advisory try-lock avoids reverse waits when callers already
hold owner/job locks. A retiring account rejects inserts, including conflict
no-op upserts; null-owner scientific retention is unchanged.

## Private Capture primary dispatch fence — November 21 candidate

The local `20261121083202` candidate records one primary permit per logical
Capture scan in `internal.private_capture_primary_dispatch`, in the same
transaction as quota commitment and invocation insertion. Exact retained V9
evidence, ready artifacts, original job/intent/source admission, assignment,
provenance and funding identity must agree. The receipt uses the real
transaction identity, not a caller-set flag. Generic quota commitment and
invocation inserts must present that exact fresh receipt; post-permit failures
cannot reset funding.

The receipt is parented only to retained evidence, so invocation/quota pruning
cannot reopen dispatch. Scan tombstones and independently retained source stops
or retired admissions deny dispatch after evidence/account erasure. Existing
evidence receives immutable fence version 0 and remains held; only newly
retained evidence defaults to version 1. No unused-permit backfill is inferred.

The lock order is account retirement, owner, scan, evidence, job/intent/source
admission, then reservation. Generic quota transitions use a nonblocking scan
lock because they already hold the reservation. Source admission refuses an
already committed ordinary attempt for either original or request scan identity.
Catalog, race and full-surface qualification are in progress; this migration
does not activate or deploy private Capture.

`20261227032829` repairs that fence for ordinary admission. The reservation core
inserts the quota row and then binds `original_analysis_id` in the same
transaction, which the fence rejected as an identity change, so every retained
capture failed before provider dispatch with `ai_entitlement_unavailable`. The
guard now permits one NULL-to-scan binding when the request is that scan, the
reservation is unused, and its owner's evidence is retained, current and has no
permit, stop or retirement. All other identity changes remain immutable, and
commitment still requires the single primary permit.

`20261227163515` limits the same guard to its purpose. It had also matched every
later AI request about a retained capture, so Field Chat, suggested questions,
field-note summaries, enrichment and sharing checks failed to bind or commit
their own reservations and returned `ai_entitlement_unavailable`. Updates whose
operation is unchanged and is not an identification now leave the guard.
Identification operations, changes of operation, the single primary permit and
the invocation guard are unchanged.

`20261227173053` makes a failed attempt recoverable. The permit still admits one
provider call at a time, but it can now be given up when its exact reservation,
lease and attempt left no accepted result. `release_private_capture_attempt` is
service-only and is called by the worker that owns the attempt. When a worker
stops without reporting, `recover_private_capture_completion` gives up a permit
older than ten minutes before it reports that nothing is complete. Both take
owner, then scan, then evidence, permit and reservation. Sealed, accepted or
retired evidence, a tombstone, a source stop and account deletion all keep the
permit. The reservation becomes `failed`, so the next request reserves a new
fenced attempt under the same reservation. Every invocation, receipt and usage
row remains, and no release is allowed after the third invocation. A daily
provider counter is used by each attempt, as for ordinary failed scans; an
existing complimentary hold is reused.
