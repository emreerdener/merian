## History cards — November 13 local redesign

The History destination is now a card stack in the existing Identification
navigation sheet. The current version stays expanded first; the remaining
bounded page stays newest-first. An older current version is fetched by its
exact ID and pinned without changing the server cursor or duplicating a row. The
maximum retained list is one 20-entry page plus one current row.

Card menus prepare exact version authority only when an action is chosen. Use
identification, review, community consent and reanalysis reuse the existing
owners. Loading or opening a menu never selects a version. Current review uses
slide controls; older reviews do not move the current card. Confirmed and
incorrect states reuse the shared review banners inside the current card, with
Undo supplied by the preview-bound review model. Incorrect-card recovery actions
resolve the exact card through the existing community/reanalysis owners.
Auxiliary review, name/candidate and community forms retain their existing
behavior; the full identification preview screen is no longer part of this
route. Pending review recovery remains reachable without discarding its durable
request.

The current card's menu omits Correct/Incorrect because its review controls are
already inline. Older cards expose those actions in their menu without changing
the selected identification. `IdentificationHistoryCardMenu` is the native
`Menu`: a `ControlGroup` holds Correct and Incorrect with green and red symbols,
followed by Use identification, Ask the community and Reanalyze species. Correct
is disabled when the immutable result recorded no primary identification, and
Ask the community when its format cannot be shared. Exact authority is still
checked when an action is chosen; an action that turns out to be unavailable
shows a message. The card menu omits Review alternatives and Review decision.
Alternatives remain in Identification; eligible review Undo remains inside the
expanded current card. Pending-review recovery retains its separate status
action.

Cards share `IdentificationSpeciesRow`, `ConfidenceStatusBadge` and
`identificationCard()` with the Identification sheet. The toolbar has only the
navigation Back control. Selection Undo appears there as a button while its
existing receipt-bound opportunity is available. Pull to refresh reloads the
page, and a visible Refresh control accompanies a message that needs it or an
empty page. A standalone presentation adds its own Close.

Card thumbnails use each version’s own first immutable picture: a photo, or a
clip’s first frame. V2 photos use the existing account/deletion-fenced photo
resolver; V5 and later use `ObservationHistoryMediaLoader` with the exact
digest-bound artifact. Sound-only, V1 and imported V3 results have no retained
picture. Only visible cards request thumbnails; each row is attempted once per
page generation. Reads and decoding are serialized; the cache retains at most 21
images downsampled to 192 pixels. Page/revision changes and dismissal cancel and
clear it; successor loads join the previous task before reading. Missing media
uses a neutral placeholder, never the selected scan’s cover or a species
reference image. Original-media download and individual-version deletion are not
implemented by this presentation change. Prepared progress and existing
community-request links are supplied by the same scoped Shell host. Automatic
prompts remain paused; no user data migration, deployment or device update is
included.

## Identification navigation — November 13 presentation slice

The Insights menu and confidence badge now share the Identification sheet.
History opens from its overflow within the same navigation stack. Back returns
to Identification; Done closes to Insights. When History access is installed,
the entry remains visible for a saved local scan regardless of the cached
version count. Opening still validates the existing account/enrollment session;
the bounded page load determines which versions are available. A partial cache
must not hide the route needed to refresh it. The existing History model,
selection, review and Undo operations are reused. Changing the current version
refreshes Identification without dismissing History. The card stack is described
above; remaining individual-version actions are tracked in the
[redesign roadmap](../../../../../../docs/rfcs/identification-history-version-actions-and-redesign-2026-10-11.md).

If opening the saved History session fails, the Identification navigation stack
shows a History unavailable destination with an explicit retry and Back/Close.
It does not send the error to the covered Insights screen. Retry uses the same
scan/generation and account/enrollment checks. For an eligible older scan, the
production opener imports its preserved saved identification as the first entry,
with imported origin and the original source digest. It does not reconstruct
unrecorded prior analyses or fall back to a legacy mutation. Back and sheet
dismissal clear the failure. Any session opened before a later admission failure
is closed. The History UI regression exercises failure, retry, selection and
Undo without live account or provider work. The additional Debug-only
`-seedIdentificationHistoryAsyncImport` mode exercises the asynchronous opening
branch and renders the preserved first entry with imported origin through the
same failure/retry/selection/Undo journey. It supplies domain values; the
separate composition tests qualify the actual one-time import owner. Neither
fixture qualifies hosted enrollment or physical-device camera behavior.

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
aggregate budget (HQ-319) remains open pending an explicit decision on the
separately reviewed, unapplied Debug-only allowance. No existing architecture
limit has been changed.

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

# Identification history

History presentation. Ordinary Release composition remains disabled; the local
HistoryTesting configuration enables the App-owned bundle with normal OAuth. All
enabled Insight hosts receive History, status and saved-result entry together
from the same bundle as Capture; reading history never enrolls an observation.
Selected-result menu sessions use the canonical lowercase observation identifier
and the same strict pending-review and Undo-eligibility reads as History
previews.

- `Models` maps each result's own display and authority to bounded rows/details.
- `Services` owns the account-session adapter to Core listing, preview,
  selection/Undo and private image resolution. It never writes projections.
- `ViewModels` owns one page, one preview, pending/retry state, receipt-bound
  Undo and cancellation. Acknowledged state changes alone refresh the parent
  Insight and invalidate authority-bearing rows/details. Delayed pages/previews
  must still match current context before presentation; selection acknowledgment
  refreshes the newest bounded page without making its success depend on that
  read.
- `Views` renders the card stack and auxiliary review/consent forms in Shell’s
  existing modal slot. Card actions prepare exact detail authority internally;
  Use identification remains explicit.

Selection completion releases command/task ownership before notifying the parent
Insight to reload acknowledged state. The notification is coalesced, revalidates
presentation scope and remains deliverable when the post-acknowledgement page
read fails. Review completion automatically requests a fresh bounded list even
when revision validation has already discarded its old review ticket; negative
terminal receipts also refresh without reusing that ticket. Refresh does not
select a version or submit another review.

Back cannot abandon an active selection dispatch. Optional alternatives from an
incompatible legacy candidate schema are omitted without blocking a valid saved
identification preview.

Core owns persisted fences and selection transactions. Shell owns
scan-generation admission and teardown; Toolbars receives only an optional
action. There is no ordinary enrollment, sync scheduling, public update or
reanalysis activation in this feature.

A prepared access assembler may explicitly inject `AppRouteRequesting` through
`prepared(routes:)`. Its callback constructs only the exact
`historicalReanalysis` route with `internalUserAction` origin. Only then does a
validated preview expose **Reanalyze from this identification**. The session
derives capability from the exact immutable local source and current
owner/context, independently of current selection and inference consent. Missing
source, pending selection or invalid context hides the action without removing
read-only preview. The action never calls ordinary refinement, funding,
selection or inference.

Shell stages one handoff with the originating scan and presentation generation,
then dismisses the nested sheet. Its exact dismissal callback consumes the
handoff once, revalidates account generation, observation context and immutable
source, and invokes the injected historical route callback. Root routing then
owns dismissal of Insight before opening Capture. Changed parent presentation,
account, revision, deletion or source suppresses dispatch; no delay timer is
used. The handoff retains immutable values and no account-work lease. Dismissed
history closes its session and private presentation; an explicitly staged action
has its own bounded validation closure for the dismissal boundary. Ordinary
history and Capture access remain nil. UI fixtures contain synthetic values and
call no live provider.

The canonical
[product and lifecycle contract](../../../../../../docs/features-and-hardware/05-insight-sheet.md#prepared-identification-history-sheet)
owns paging, offline limitations, preview content, memory limits and user copy.
The
[Core boundary](../../../Core/Data/AnalysisHistory/README.md#prepared-bounded-listing-and-presentation)
owns persistence and authority. Verification lives in
`IdentificationHistoryViewModelTests`, `IdentificationHistoryReanalysisTests`,
`ObservationHistoryListingTests` and `IdentificationHistoryUITests`; the runtime
audit manifest registers the UI flow.

## Saved-photo original preview candidate

The status screen has a separate View saved photos action for its exact saved
child. The local access verifies the entire immutable cohort under the existing
preparation/file owners, then downsamples only the selected original to one
2048-pixel display image. Paging reads the same saved cohort; no path, temporary
export, consent, execution or adoption capability is exposed. Pending, submitted
and bound envelopes reuse their strict persistence validators. Current v6
admission and consent-held wrappers use the admission owner’s context-only
snapshot without claiming or rearming work; full wrapper equality remains
required throughout the read and display lifetime. Missing or changed files show
an unavailable explanation and preserve the request.

Close, background, refresh and account/source/job invalidation clear the image.
A local scope check exists only while the image is displayed; it performs no
network polling. Native27702 qualifies the focused local reader, wrapper,
paging/cohort and presentation checks (29 methods/62 cases across its four
suites, zero skips). It does not qualify initial-native/video originals, UI
accessibility or devices.

## Prepared reanalysis status

`ReanalysisStatusAccess` is a separate optional Shell entry, independent of the
history menu's multiple-result condition. It reuses
`IdentificationHistorySession` for owner/session/generation checks but exposes
Core's bounded operation pages and explicitly injected retirement actions. A
page with omitted rows and a continuation still offers access to later pages; it
does not prove those unseen rows are active requests.

`ReanalysisStatusViewModel` retains only one page of closed status summaries and
cancels and clears them on account, parent or presentation invalidation. The
native `ReanalysisStatusSheet` offers refresh and bounded paging, with distinct
consent, unavailable-evidence, reconciliation, retry-limit and terminal-failure
copy. Typed affordances are derived from durable snapshots, not those labels.
Photo preview, outcome checking and retirement use explicitly isolated button
styles within each status row, so a tap invokes only its named action. The UI
regression checks preview without a recovery read and recovery without preview.
“Try to stop this reanalysis” freezes a UUID at the final tap, then uses the
retained preparation owner for an exact read-only server check. Only a consumed
or legacy-unknown running/waiting request with fresh admitted evidence can stage
retirement under full-snapshot CAS. A held retirement offers only recovery of
that same saved operation. Other holds and absent/dispatched outcomes cannot be
retired through this control. The model retains its request after ambiguous
saves; reopening discovers existing V8 work rather than replacing it.

“Check for the original result” is separately available only for durable held
consumed/legacy-unknown work with a reconciliation or retry-limit hold. It uses
the injected retained outcome reader; no provider or upload interface is
available to that action. Absence/errors preserve the held request. Exact
completion appends without selecting and retains cleanup authority. Preparation
retry exhaustion (including a bound request whose dispatch remains ready) is
displayed separately from exhausted result checks. Closing withholds late
private UI values; pending library refreshes flush after the action exits,
including save-then-throw, without repeating the remote lookup.

`AnalysisRecoveryCheckingModel` reserves durable presentation time before
showing the checking spinner. It pauses visible time on background/close while
the accepted exact-result operation remains retained. Background completion is
presented once on return only after fresh account and parent validation; closing
never reopens the sheet. The existing V68 sidecar stores the bounded budget,
without changing execution authority. The
[integration guide](../../../../../../docs/development-guides/25-scan-to-history.md#current-integration-boundary)
records all-media model evidence and the remaining saved-media, accessibility
and installed qualification work.

Actual execution-owner exit advances an
account/context/Auth-generation-qualified observable generation. The presented
model refreshes its local page on that change so a held stop becomes actionable
without polling. Refresh never rearms work or invokes network/provider work.
Closing clears presentation only; durable retirement remains recoverable. There
is no normal inference retry, discard, source-photo substitution or provider
action. Refresh reads status only. Completed identifications remain in history
and current selection is unchanged. Ordinary `reanalysisStatusAccess` remains
nil. `ReanalysisStatusViewModelTests` covers single-result availability,
corrupt-page continuation, exact session reads, late-result rejection and
account/parent/generation teardown. Core `ReanalysisOperationStatusTests` covers
disk restart and distinct inert holds.

The App-owned prepared composition can supply an explicit cloud and session
factory to both access values. Availability and opening validate that session;
listing uses the same cloud instead of a global client. History photo delivery
uses its injected resolver/downloader as well. The default prepared convenience
remains for existing explicit fixtures; ordinary live access stays nil. Opening
or probing either menu never enrolls a scan or requests inference consent.

## Prepared saved-result entry

`SavedIdentificationReanalysisAccess` is a separate explicit-tap capability. The
App composition supplies its cloud/account, enrollment owner and current
container predicate. Preparing a request freezes the displayed correction before
suspension. A legacy scan enrolls through the retained owner using that exact
ticket; the returned baseline analysis ID is revalidated without changing
selection. An enrolled scan freezes its selected source and acknowledged
revision immediately. Both produce a final synchronous source-qualified action,
so selection, authority, source deletion or account changes prevent dispatch.

This path requires no inference consent merely to open the editor. Submission
and execution retain their own consent/funding checks. It never borrows mutable
parent media, retries inference, or falls back to legacy refinement. History and
status reads never invoke enrollment. Ordinary access remains nil.

`SavedReanalysisHandoff` owns one prepared request and cancellable UI waiter per
parent Insight. Child presentations retain revocable tickets that reference the
owner weakly, not the private request. A ticket resumes at most once; an old
ticket cannot resume or cancel newer work. Parent cancellation drops pending
private state while durable enrollment remains owned by QueueManager.

Each child-local ticket owner cancels and clears its pending handle on
disappearance, including removal before a nested dismissal callback. Forwarding
clears local state first, so disappearance cannot cancel a request already
passed onward. Parent cancellation also clears its pending chat ticket.

## Prepared analysis review controls

An explicitly composed preview may offer confirmation, an incorrect mark and
receipt-backed Undo for that exact historical result. The immutable primary's
scientific name labels primary confirmation; a mutable row title never labels
its target. Explicit species-name input uses the same bounded request validator.
Capabilities come from explicit biological/primary evidence and current
result-specific authority, including eligible imported results.

`IdentificationHistoryReviewModel` freezes the request and operation UUID and
stages it synchronously at the button callback, before the injected queue wake.
It retains the exact request after an uncertain save, including when status is
nil or unreadable. Retry saving reuses that request. A held operation never
rearms from this UI. Rejection Undo rechecks the completed applied same-target
receipt or strictly recovered eligibility and current association at the actual
tap. Confirmation Undo has its own explicit eligibility branch; see the durable
confirmation and recovered rejection sections below. Neither operation derives
permission from a display label or substitutes a newer result.

The App-owned composition injects local admission/status, queue wake and the
observable actual-pass-exit generation. The generation only prompts an
owner/parent/child-scoped local refresh; it is not a receipt or authority. No
idle polling or retained Auth lease is introduced. Returning to the foreground
also checks local state. Pending work on another result blocks new decisions for
the observation. Fresh checks fence restore, selection Undo and reanalysis,
including the historical route's final handoff.

Back, close, paging, revision and account changes invalidate the nested model.
Terminal negative receipts require a new preview even when the local revision
has not changed. Completion does not select an identification. Ordinary access
and the atomic App installation gate remain disabled. Tests cover synchronous
admission, uncertain-save identity, stale receipt Undo, held work, other-target
blocking and nested lifecycle teardown in
`IdentificationHistoryReviewModelTests` and
`IdentificationHistoryReviewLifecycleTests`.

## Prepared community-help consent access

The inert App composition explicitly injects the retained preparation owner,
fixed owner-bound preflight fetch, queue wake and actual-exit generation into
its existing History session factory. `IdentificationHistoryPublicationAccess`
exposes exact-ticket preparation, synchronous final-acceptance persistence and
owner/parent/child/operation status. Construction and opening perform no
preflight or publication. Ordinary session dependencies remain nil.

Shared preparation checks the common account/session/container environment; the
waiter separately checks its presentation after the await. Closing one sheet
therefore withholds its private result without poisoning another joined sheet.
Final consent still requires explicit ordered media acceptance, and the caller
must retain that Acceptance across uncertain saves. Status is a local operation
receipt, never public visibility. The existing exact private-photo loader
remains the image boundary. The prepared consent UI below consumes this access;
ordinary access and all activation gates remain false.

## Prepared photo consent presentation

The injected History preview now offers an explicit community-help flow through
`IdentificationPublicationModel`. It first checks local and remote observation
requests. Occupied or uncertain targets cannot prepare a new request; a remote
null alone is not consent. A fresh vacant target can explicitly prepare its
frozen ticket and choose one to six photos from the complete candidate list.
Selection starts empty and preserves the user's selection order. A single
bounded preview uses the exact historical analysis/media loader; parent media
and private notes are never borrowed. Final sharing confirmation creates and
synchronously saves one immutable Acceptance before delivery wakes.

`PublicationConsentContinuation` lives in the parent Insight presentation. It
retains an unacknowledged Acceptance across History back, dismissal, reopening
and authority changes. Different historical results cannot replace the held
observation-wide request. Exact saving retries use the original UUID and ticket;
status recovery never adopts a remote request or authorizes a replacement.
Successful staging transfers recovery to the durable operation and retains a
minimal settled-operation marker so another open chooser cannot mint again.
Actual parent teardown, account/container change and confirmed deletion clear
private continuation state; generic view disappearance or revision refresh does
not.

Saved status refresh uses the injected delivery-exit generation and foreground
opportunities, without timers or idle account leases. A historical admission is
not presented as proof of public visibility. Ordinary access and every
activation gate remain disabled.

The selected Insight entry reuses its retained History session and frozen review
ticket through `SelectedAnalysisReviewHost`. Toolbar, biological content and
nested confidence/candidate actions prepare a one-use `CommunityConsentTicket`
at the actual tap, before child dismissal. Resuming validates the original
binding token, both presentation domains, container and displayed authority; it
never opens a replacement session or substitutes a newer selection. The native
`IdentificationPublicationSheet` consumes the same consent model and parent
continuation as History. Protected scans with missing access remain withheld;
unenrolled scans retain their fenced legacy route. Closing the sheet clears its
private presentation, while an uncertain Acceptance remains parent-owned.

### Photo-consent UI verification

The Debug-only `-seedPublicationConsentChooser` scenario seeds two decoded V2
results and their selected authority in SwiftData. Its retained fixture supplies
strict synthetic account, history, preflight, recovery and private-photo
boundaries; the visible chooser uses production preparation and durable staging.
The UI scenario chooses the second photo before the first, previews exact
private evidence, saves, then reopens from selected Insight and a different
History result. The fixture's local wake verifies one durable request with that
order, no notes and unchanged selection. It never schedules delivery or enables
ordinary access. The selector is owned by
`scripts/config/ios-runtime-audit.json`.

### Selected broader-taxon name confirmation

Selected Insight uses the same retained review model for explicit species-name
confirmation when the immutable primary cannot be confirmed directly. Its shell
owns the temporary `SelectedAnalysisNameConfirmation` form and
identity-qualified dismissal. Opening or editing does not create a request;
final confirmation validates the captured ticket and synchronously stages one
exact operation. Closing the form preserves the host's uncertain request for
retry. The dedicated Debug chooser fixture also covers a genus result and
verifies production review staging, original revisions and unchanged selection
without delivery.

## Durable confirmation Undo

Existing review controls accept primary/name confirmation reversal through the
same durable review owner. Presentation-scoped eligibility can come from a
completed local receipt or exact server recovery after reinstall; recovered
admission never fabricates or requires a local original receipt. A retained,
max-four lookup owner drains account leases before Auth transition. Imported
confirmations without exact receipts explain their unavailability. Named Undo
warns that the original AI identification returns; primary Undo is direct.
Selection and the alternatives card are unchanged.

Explicit opening and every staging attempt (including an uncertain save) request
one persisted-job discovery wake. Status refresh/render does not wake or poll.
Commit-then-throw followed by reopening observes and resumes the original UUID;
held jobs never rearm automatically. The Core transaction remains the final
scope/authority check, with no optimistic review mutation or legacy fallback.

A closed presentation cancels its waiter and withholds the result. It does not
cancel a shared lookup needed by another presentation. The retained owner keeps
at most four scopes until actual completion, uses a five-second RPC timeout, and
cancels/awaits account leases at both Auth teardown boundaries. It owns no idle
polling lease. A full owner can reject another lookup until a slot exits; that
does not authorize a different confirmation or a new mutation.

See
[confirmation Undo verification](../../../../../../docs/development-guides/08-testing-strategy.md#durable-confirmation-undo-verification)
for exact tests, including six primary/name Undo UI paths and cancellation of
one joined presentation while another completes. Older named-confirmation and
chat UI smokes exercise different actions. Ordinary access and the independent
API gate remain disabled.

## Recovered rejection Undo

The existing incorrect-mark controls can resolve the original rejection after
reinstall through an exact, read-only server lookup. The retained
`ObservationRejectionUndoOwner` coalesces at most four account/session/container
and displayed-ticket scopes; both Auth teardown boundaries cancel and await
actual lease release. Closing one presentation cancels its waiter, not another
presentation's shared lookup. There is no idle lease, timer or automatic lookup
retry.

A completed local rejection receipt remains the first eligibility source. A
strict server reply can instead produce typed recovered eligibility without a
local original rejection job. Fresh staging reconstructs the exact ticket and
rechecks owner, deletion, idle selection, settled legacy review, unfinished
operations and the current rejection association in the transaction. The server
revalidates the original applied rejection against current outer target-review
revision; its older observation revision and the independent nested AI counter
do not invalidate an otherwise current rejection.

Exact persisted Undo requests replay before fresh eligibility. Reopening and
save uncertainty discover the original durable job; neither creates a
replacement UUID nor automatically rearms a held operation. Lookup failure or a
changed record explains unavailability and never enables a legacy mutation. Undo
restores unreviewed AI authority without confirmation, evidence replacement or
selection change. This composition remains inert while ordinary access is
disabled.

## Immutable candidate correction foundation

`ObservationAnalysisReviewTicket.candidateChoices` derives alternatives directly
from the saved result, pairing each display value with its original raw array
ordinal and analysis ID before filtering or reordering. Only the supported
species-ranked V1/V2 representation is eligible. Duplicate scientific names
remain distinct members; display labels and mutable parent candidates never
establish membership.

The handwritten review request emits schema 2 only for `confirmCandidate`, with
an exact nested reference and the original scientific name. Existing schema-1
requests remain unchanged. Fresh admission reconstructs and compares the whole
displayed ticket, including immutable result bytes, before saving. Durable
fingerprints, claims and receipts retain the reference across restart; a
name-only request or different ordinal cannot replace that operation. Candidate
corrections remain `confirm_name` authority for confirmation Undo, which
restores the original AI identification without changing selection.

The legacy swipe session uses scientific names as identity and cannot carry
protected provenance. The alternatives card design and layout remain unchanged;
protected choices use the retained review owner and final synchronous admission.

The prepared `AnalysisCandidateReviewModel` borrows a retained review and keeps
original candidate references through skip, local dismissal and restart. Local
deck actions never mark an analysis incorrect or exhaust saved alternatives.
`SelectedAnalysisReviewHost.prepareCandidateConfirmation` captures the host key,
token, model and displayed ticket, checks unfinished work, and revalidates scope
at the final synchronous submission. Closing the deck leaves the host's
uncertain request available for exact retry. The selected-result menu and
History preview now open an `AnalysisCandidateReviewSheet` with that owner.
Nested Confidence and Biological handoffs remain a separate integration
checkpoint.

`CandidateReviewRendering` injects species-reference imagery and feedback only.
Original evidence comes from the admitted ticket’s exact analysis/photo pair
through the existing owner-fenced private loader, never the mutable engine.
Missing evidence remains unavailable. The retained image task coalesces reads
and withholds late images after scope loss or closure. Saved provenance and tier
govern confidence qualification; present malformed provenance never becomes a
legacy omission. History back/page/account changes invalidate the borrowed
review. Dismissing the candidate sheet preserves an uncertain durable request.

## Immutable display encoding compatibility

`ObservationHistoryDisplayProjection` writes sorted nested candidate and pet
JSON before embedding it in the display cache. V1/V2 cache validation accepts
only equivalent nested JSON key ordering/whitespace, preserving candidate array
order, every value and all other display fields. Rendering uses the trusted
projection rederived from immutable result bytes. Existing valid cache bytes
remain unchanged during authority updates. Existing V3 strict schema-1 and
ordinary schema-2 local caches retain their contracts; the separately documented
legacy primary-bound schema-3 adapter owns its explicit mappings. No SwiftData
schema or immutable server result is changed.

The History sheet owns candidate presentation above its dynamic list sections.
Covering History with that child does not close the session or reload its page;
explicit Done and the shell's actual dismissal own cleanup. Candidate closure
retires only its presentation, preserving the borrowed review's durable request.

## Local opening diagnostics

The existing `HistoryTesting` configuration reports fixed stages and allowlisted
error categories for History session/context opening, page/preview reads, and
saved reanalysis resolution versus final target validation. Enrollment adds its
own failed checkpoint and error category. Unknown error values are never
reflected or printed. Normal Release emits none of these diagnostics. This
instrumentation preserves cancellation, owner/session checks, local rollback and
durable holds; it does not establish that an empty History or failed reanalysis
is repaired.

## Legacy primary-bound enrollment recovery

The proofless V3 first-enrollment path may retain a restorable local display
only when immutable primary identity, visible names and surviving result content
bind it to the server baseline. Known local UUID/candidate representation
differences use the schema-3 adapter documented in
[scan-to-history](../../../../../../docs/development-guides/25-scan-to-history.md#november-29--legacy-primary-bound-display-recovery).
Saved reanalysis accepts a pristine review acknowledgement only after re-reading
the committed, validated cache. Missing identity evidence still fails closed;
History is never unblocked with a non-restorable placeholder.

## November 29 — automatic legacy import

An explicit History or saved-reanalysis action now shares the existing
enrollment owner. History uses `openImportingSaved` before its ordinary
read-only session; menu checks and page refreshes remain read-only. The fallback
for scans without primary identity stores a separate schema-4
`imported_saved_identification` display, without constructing original provider
evidence. Provenance may be absent or matching, strictly decoded known
pre-primary metadata, with explicit version/provider/schema/variant/operation
checks. Malformed, unknown and primary-required metadata remain blocked. Schema
4 alone permits nil/JSON-null versus empty-array representations of no
alternatives, preserving original bytes. Nonempty candidate conflicts remain
blocked. Account/source/review guards, unchanged content, ordered candidate
mappings, and restorable selection/Undo remain required. Imported cards are
labeled accordingly. Cancellation stops the presentation waiter; repeat opening
does not create another baseline.

This supersedes earlier missing-primary rejection only for the bounded automatic
import path. The canonical contract is **November 29 — automatic import of older
saved identifications** in `docs/development-guides/25-scan-to-history.md`.
Candidate verification and physical-phone recovery remain separate.
