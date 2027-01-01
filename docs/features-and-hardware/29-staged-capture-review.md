# Staged capture review and Field notes

This document separates the current successor source checkpoint from the
retained staging/submission contracts. Repository implementation is not a
production deployment or qualification claim.

## Initial request acceptance and execution wake

The initial Capture success toast reports durable local acceptance, not a
completed or remotely submitted identification. Accepted native requests use the
native capture execution worker; legacy pending-scan counts do not describe that
queue. A wake arriving during a funding, execution or History sweep is coalesced
into another full pass. The worker still rechecks account, lifetime,
connectivity, funding and the durable claim before contacting a provider.
Retiring a lifetime cancels its wake; a late completion cannot clear a
successor.

For a new initial observation, Identify records the reviewed originals, crops,
Field notes, effective Field Trip goal and funding before rendering. Once this
local save commits, a later foreground launch can finish the same request for
the same account with current required consent. It can enqueue offline.
Rejoining the app leaves the camera available. An ordinary saved observation
continues to open from its tile in the scan library. The previous identification
and History behavior use their existing reanalysis workflow.

An interruption during derivative creation can leave a partial file. The owner
may retire that exact attempt before the parent is reserved and prepare again
from the retained originals. A reserved parent resumes from its existing
outputs. Acceptance saves the queue and receipt together. Explicit whole-draft
discard disarms an unreserved request before reclaiming any original. Requests
already accepted use the existing queue controls.

The outstanding Identify uses version 2 of the existing opaque V74 journal body.
Historical version 1 drafts do not confer automatic submission authority.
Acceptance and confirmed pre-parent cancellation write version 1 again. An older
binary opening a store with an outstanding version 2 request refuses Capture
admission. Before a same-store downgrade, complete the pending requests or use
the current app's explicit discard operation. Preserve the original store when
an interruption prevents either action.

Local `capture-handoff` diagnostics record fixed stage/event names, monotonic
elapsed milliseconds and allowlisted failure categories. They contain no media,
paths, account/session state, request identifiers or server response bodies.
They distinguish preparation/acceptance from execution, including an absent
execution callback or deferred admission. A successful local save alone does not
establish that analysis ran.

## Local opening diagnostics — November 30, 2026

Capture reports failed startup restoration and photo staging through local
`media-opening` logs. The diagnostic records only a fixed stage and error
category. Storage directory-open refusals additionally record the POSIX error
number through `media-filesystem`, without paths. Missing startup container or
native admission is reported separately from native discovery and owner opening.
These diagnostics do not wrap errors, retry operations, relax admission, clear
retained media or send analytics. The restoration banner can precede journal
discovery; it does not itself establish that a retained draft exists.

Opening diagnostics additionally separate persisted identity, repository
opening, ordinary inspection and capture-root resume. A `mainContextClean`
refusal means the shared context has unsaved changes; it is not evidence of
damaged media or an account change. Fixed `media-inspection` component names
identify failed filesystem/profile checks. These observations rethrow the same
error and never save, roll back or reset a caller's context. Nested failures can
emit both the specific checkpoint and its enclosing opening stage.

Capture reopening can read a ready original when its file timestamps have
changed. The device, inode and length must match its saved receipt, and a read
through the locked capture directory must prove the original SHA-256 and a
stable current file identity. The proof lasts for that audit or read, and the
saved receipt and original bytes stay intact. The local `captureReadyFile`
diagnostic records only the outcome category.

Release, discard, preparation abort and erasure follow the same rule. Each one
first runs an audit that proves the bytes. A changed timestamp then cannot block
the removal, because an original that could be read but never deleted would keep
its pending-capture slot forever. A saved removal intent keeps the identity from
the original receipt, and its unlink accepts only the same device, inode and
length. A replaced file or a changed length still stops the removal. An erasure
manifest records the current identity, so an interrupted erasure still needs
unchanged files to resume.

Still-photo failures also report their checkpoint between draft admission,
shutter, original retention, and review. Capture-root admission reports when an
operation is already active. Both logs use fixed names and error categories.

A new photo, recording or video takes priority over earlier observations. A
previous upload or identification keeps its account and scan assignment while
the shared media store is available for the next capture. New media appears in
Review after its original, any required companion, and the ready journal are
saved. Each local save finishes before the next writer enters. Pending Identify
recovery yields to new captures at those boundaries. An account change closes
admission and waits for active storage and network work to finish. Capture shows
progress while the user reopens a selected observation.

Capture opens with an empty editor and the live camera. Opening Capture or
returning to it does not discover or render another observation. The shutter
uses a fresh draft identity without opening the native media store before
capture. Retained originals appear as queued tiles in the scan library, where
the user chooses the draft to reopen. Capture has no separate list of saved
drafts. A draft that was never submitted uses the needs-attention tile; a saved
Identify request uses the waiting tile. When a photo request is accepted,
Capture hands its in-memory thumbnail to that tile, because the stored original
cannot be read back while the scan uploads or is being identified. Selecting
either returns to Capture and reopens it, unless Capture already holds other
work. Opening an accepted request from its tile shows the same picture. A
capture that cannot be shown, such as one whose deletion stopped part-way,
returns to its tile with an error toast; it never stays current without visible
media. **Delete capture** discards it through the native owner. Storage can be
held for a moment by a scan that has just finished or an edit that is not saved
yet, so a refused delete is tried twice more before the error toast. A retry
continues from the saved receipt and never covers a capture that was accepted or
changed in the meantime. Every refusal is logged as `retainedDraftDiscard` with
its category. Durable journals survive a cold reopen. Within the same process,
retry bytes and temporary video files stay attached to their original draft
until resumed. An account change retires temporary files that still belong to
the previous account. The existing storage limits and account checks apply to
new saves and recovery.

An account can hold up to 32 captures that are unfinished or waiting to upload
(`PhotoPreparationPolicy.maximumCaptures`). Their files and reserved metadata
also share the 384 MiB durable limit, so captures with video can reach that
limit first. The separate limit of four prepared photo packages is unchanged.

## Media preparation and failure feedback — December 1, 2026

Retaining an original before its preview is ready is a normal preparation state,
not proof of failure. Initial media without a presentation does not create a
recovery toolbar or empty add-media slots. Once preparation succeeds, the normal
review toolbar presents the media. Existing staged content and frozen-request
controls keep their established behavior. If the pending photo reserves the last
slot, the shutter continues showing preparation progress with capture actions
disabled until the original and thumbnail are staged or an error is reported.

Initial photo staging records local elapsed timings for draft load, shutter,
thumbnail preparation, the original-save steps, draft notes, and the optional
Camera Roll export. It also records the total time until staging finishes and
whether the tray has room for another shot. A photo import records the picker
entry check, admission check, draft load, picker transfer, original save and
Review preparation separately. Timing records omit media and account details.

Opening or recovering the native Capture root synchronizes its control files.
While that root stays locked, ledger verification checks the published control
bytes and file identities without synchronizing the same controls at each read.
Original writes retain their file, directory, and journal durability checks.

Every capture audit follows one rule. Each row checks the live grant, the held
store identity, the exact database header, and that the held capture directories
are still the named and marked ones. The full check of roots, bindings and
published controls runs before the first row and after the last, and again
before every write. Damage found only by the closing check still discards the
audit, so no write can use its totals. Saving, discarding, releasing and erasing
keep the full check at each step. Retained captures therefore add only row
checks to the next capture.

An audit that opens a step may reuse the audit that closed the previous step.
Both must run under the same storage lock. Before the reuse, the full control
check runs again, and the database header and the exact identity of every
retained file must match the earlier audit. Any difference runs a new audit.
Every save discards the earlier result first, so the audit after a save is
always fresh.

The storage repository may also carry its last complete root qualification past
the lock, because an upload releases and reopens the root around each network
wait. SQLite's `data_version`, read before and after the audit on a separate
read-only connection, must show that no connection has committed anything to the
store since. The live grant, account, roots, published controls, database header
and exact file identities are all checked again first. An unreadable counter,
any commit, or any difference runs a complete audit. Discard, release, erasure
and interrupted-partial cleanup never reuse one.

Canonical receipts are immutable, so their parsing and validation is remembered
in memory by exact input. Every use compares the full bytes and every joined
value; a difference repeats the full check, and failures are never remembered.
The database rows, joins and files are still read. The memory is bounded and
cleared when the account's native owner closes or a capture is removed.

A new original runs the full admission graph and capacity calculation within one
verified storage scope. A new photo, taken or imported, saves the pending
journal, original, and ready journal under one native storage lock. Read-only
audit pages check the held store identity and exact header. Full readiness
checks bracket the audit and gate the writes. The save carries the original and
metadata charges through the exact ledger and journal revisions. The app
prepares the thumbnail and bounded Review pixels during the save, then adds only
the new tile when its digest and recipe match the ready source. It reuses the
earlier tiles. An imported photo is rendered from the bytes in memory during its
save; Review reloads from storage only when an earlier failure left media out of
the tray. Camera Roll export runs after staging. Submission derives its
inference and display encodings from the retained originals, and root
qualification runs when the next consumer needs it. When the request is
accepted, the app encodes the tray's framed preview for the analyzing screen,
which shows it until the finished scan has its own media.

Ready replays still audit the entire root once. The saved-observations list
audits the root before paging through journals in the same locked operation.
Reopening checks the exact chosen receipt. Interrupted originals that still need
promotion follow the existing recovery path.

Actual staging/restoration failures use the existing top toast. When the same
retained initial media can be recovered, its Retry action prepares the existing
sources for review without submitting or recapturing. The action is bound to the
current toast, session, generation and account and becomes unavailable during
work. An actionable recovery toast stays visible until Retry starts, the
retained original opens in review, or the user swipes it away. Swiping it away
discards nothing. If the tray is empty, the capture returns to its tile in the
scan library and Capture is usable again; otherwise the tray stays open and its
own controls retry or discard it. An original that was never saved lasts only as
long as the app process. When a new capture is refused because storage is full,
the toast says to finish or delete one in Library. A capture that fails to
reopen from the scan library has no Retry action; its tile is the retry. Failure
feedback is emitted by failed operations, never inferred from retained-source
presence. Originals and companion membership stay intact.

Video staging, presentation and explicit recovery failures emit fixed local
`media-opening` stage/category diagnostics without media paths or account data.
A five-second AVFoundation stop marked successfully finished remains a valid
recording completion, rather than a recording error.

## Manual selection qualification — November 26, 2026

The current source exposes manual photo selection only through qualified initial
or composition-reanalysis owners. Ordinary Debug stays inactive; the existing
HistoryTesting device scheme supplies the normal-OAuth configuration. This
supersedes older dated statements below about selection awaiting integration; it
does not claim fresh hosted compatibility or live device qualification.

Pan and pinch may overlap. Selection stays in source coordinates until both
recognizers finish or cancel, then clears only if the settled crop excludes it.
Gesture reset and terminal callbacks settle once, without applying a transform
twice. Candidate results from an earlier framing revision cannot replace edits.
The Debug-only editor harness qualifies gestures separately from durable
evidence preparation/reopening and live submission. See the
[current validation record](../product/capture-review-plan.md).

## Current integrated source contract — November 21, 2026

This checkpoint supersedes older implementation-status statements below; dated
sections preserve their original scope and evidence. The connected successor
uses Scan (photo/video) and Record workspaces, one shared review toolbar and
optional autosaved Field notes. Identify/Reanalyze submits the entire staged
observation, including unvisited items. No Next or per-item confirmation is
required. Removing the final media item clears supplementary notes and prompt
state. Empty Scan and Record restore the leading goal/persona control when a
goal exists; a draft shows trash. Active recording hides goal presentation.
Purchase policies, scan packs, quantity controls and analysis banners remain
outside this work.

Manual photo selection is represented in both initial and reanalysis evidence.
Capture retains original-media custody separately from prepared/display
artifacts; accepted submissions keep their exact identity through execution,
result saving, History enrollment and retry. Mixed-media reanalysis preserves
the approved one-observation History contract. History continuation requires no
extra user confirmation or repeated provider submission. The native
admission/qualification configuration remains unchanged; source integration does
not activate a build.

Closing review seals playback and joins readers before releasing retained files.
Reusable audio pages receive a fresh local playback scope only after the old
scope fully closes. An injected disposable preview scope remains closed forever.
Recorder original custody survives reset while a draft hold or copy still needs
it; cleanup uses exact-file receipts and joins readers before unlinking.

Account sign-out/deletion and cold recovery now call the accepted whole-library
cleanup owner before generic purge, retaining operation, store, parent and
physical-absence checks. Native69/70 qualify those joins and the bounded
complete zero-row audit. The final endpoint/custody extraction and audio
reappearance checks passed within the failed native72 run. Native74 exposed a
missing cancellation of entered writer work. The successor keeps escaped
endpoints weak, revokes deep writer authority, cancels the exact entered child
and joins its termination before closing files. Native75 passed 10 tests in two
suites for that correction, including known-response settlement. Native77 passed
all eight Composition execution tests, including first-success selection and
later explicit-selection replay. Native78 repeated that suite successfully and
passed 14 of 18 UI journeys. Native79 passed 43 policy/Composition checks and 16
of 18 UI journeys, including active and paused recording completion. Its two
remaining test assertions are corrected in native80, which also expands the
actual close/rotation/selection labels to 44 points. Native80 was interrupted
after full-target checks exposed a registry-order defect and stale test
expectations. Its frozen inputs matched at exit. Reviewed corrections and the
large-text Field notes heading fix passed 116 focused unit tests and 18 UI
journeys in native81. Visual review exposed clipped multiline input at
accessibility XXXL; native82 bounds the Field notes input to its visible
viewport and gives it internal caret scrolling. Native82 passed 15 unit tests
and five affected UI journeys; screenshots confirm final-line/caret visibility
at accessibility XXXL and standard keyboard clearance. Native83 passed all 1,563
XCTest methods but later video Swift Testing checks failed; its interrupted
result is not a complete-target pass. Native84 passed all 34 focused tests for
private producer ownership, receipt-preserving rollback, cleanup retry and the
orientation-aware pixel reference, with unchanged source/fixture pins. Under the
user's updated early-switch direction, native85 was gracefully interrupted with
7,184 passing methods, 13 assertion failures, one interruption failure and eight
declared skips. Its inputs matched after actual process exit. Of 607 unexecuted
compiled methods, 41 belong to the required Capture dependency closure; 566
remain open broader baseline evidence. Native86 runs 58 targeted methods/111
cases after reviewed test/policy corrections, including two missing video
History UI flows. Native86 passed 57 of 58 methods and all 69 parameter cases.
Its one failure exposed a lost video soundtrack offset. The follow-up uses
asset-timed PCM extraction with bounded silence for empty edits, relative to the
original audio track start. Native87 passed the timing regression, terminal
acceptance and both video History UI flows: 30 of 31 methods/42 of 43 expanded
cases passed, with one new fixture failing before production. Native88 corrected
only that fixture and passed all three timeline methods, with unchanged input
pins. Source/dependency and simulator/configuration reconciliation closes the
authorized targeted validation. Local implementation is ready for manual-device
review; installed selection gestures and physical capture remain unqualified.
There is no automatic full-target rerun, and the complete-target release gate
remains open. The [Capture plan](../product/capture-review-plan.md) records
exact-source evidence and remaining physical-device/deployed-environment checks.
No release is claimed.

## Photo review presentation — November 24, 2026

Photo review uses the shared 52-point glass trash button and the capture mode
selector's 144-by-56-point dimensions, with 24-point rotation icons. The heading
and paragraph are vertically centered between the top toolbar and square
preview. Helper text, or Clear selection when a subject is selected, sits 16
points below the preview. Dynamic Type text is measured before allocating the
square preview. This presentation correction does not add quantity controls or
change selection, submission, or media custody behavior.

The focused native hosting test passed at normal and accessibility3 text sizes,
with retained screenshots inspected before and after subject selection. The
first run compiled successfully but stalled in simulator IPC; the unchanged
products passed after restarting the simulator service. This is scoped layout
validation, separate from the frozen PR152 candidate and device integration.

## Successor foundation — November 15, 2026

The [consolidated capture plan](../product/capture-review-plan.md) is authorized
for implementation after the scoped History handoff. The foundation now exposes
Scan and Record only; saved mode ordering filters the retired Describe value
without removing historical decoding. The default-off automatic setting reads
“Identify automatically”. Optional supporting Field notes is opened through the
shared draft toolbar, with session/account/generation-fenced autosave and
matching outer-dismissal occupancy. Identify awaits final dictation. See the
[Field notes contract](11-describe-and-voice-dictation.md) for that lifecycle.

The complete combined media review/editor successor remains in progress and
needs native validation. The older staged-review and shared-Describe material
below records retained behavior where not superseded by this checkpoint; it does
not authorize restoring standalone Describe or new text-only admission. The
[original implementation record](../rfcs/staged-review-shared-describe-2026-09-26.md)
and [adaptive-toolbar record](../rfcs/adaptive-staged-toolbar-2026-09-27.md)
preserve their historical evidence.

## Whole-observation submission correction — November 16, 2026

Identify (new observation) and Reanalyze (reanalysis) submit the whole staged
observation. Imported-item review is optional, with no Next button, confirmation
queue, or requirement to visit every item. Imports still open review and revoke
automatic submission. Default preparation supplies centered-square AI/display
artifacts even for unvisited photos; native imports bind a stable normalized
square recipe to each retained original before staging. Optional displayed edits
must commit before whole-observation validation, freeze and admission.
Preparation/edit failure preserves the draft without admission; admission
failure retains valid committed edits for manual retry. Accepted operations
retain their exact saved request identity. Focused native validation passed on
November 16: 132 XCTest cases, 18 Swift Testing tests across three suites, and
the Field notes keyboard/return UI test. The
[consolidated capture plan](../product/capture-review-plan.md#product-correction--2026-11-16)
records the working-tree baseline, retained XCResult, static checks and scope
limits; this is not qualification of the complete successor or deployment.

Shell owns `CapturePhotoReviewCommit`, fenced to item, draft generation and
account. It blocks competing actions until native recipe or legacy image
preparation/persistence completes. Account replacement cancels and retires the
commit before retained-owner transition branches; stale completions cannot
submit another draft or release a successor commit. Each imported editor is
keyed by item ID so its geometry cannot leak into the next photo.

The next source increment uses one Shell-owned `CaptureMediaReviewSession` for
photo, audio and video pages and their shared toolbar. Selection uses stable
node IDs; successful thumbnail navigation commits optional photo edits. Review
Add more commits edits and returns to capture. Field notes and
historical-description navigation do not commit media. Unchanged photos preserve
prepared bytes. Edited photos derive from the original and retain insertion
order; the profile/avatar cropper is unchanged.

The outer review presentation retains its ID through matching dismissal, even
when its content retires before mounting. Child notes and Prompts cannot release
review occupancy, resume hardware or drain deferred navigation. Playback retires
while audio/video review opens notes so dictation can own the audio session.
Identify awaits dictation, commits the selected photo, then calls the existing
whole-observation admission owner. A retained frozen request returns to the
existing root retry/recovery controls without changing its identity.

Manual subject selection remains unexposed while initial submission is
integrated. The successor codecs now retain manual focus for initial evidence
(manifest 7, result 8) and composition reanalysis (manifest 6, result 7).
Selection, review and receipt-bound Undo validate these typed results before
mutation. This source support does not establish end-to-end original-media
retention: ordinary photo queue attachments are display derivatives, and raw
video sources are currently draft-owned. They must not be relabeled as
originals.

Video review starts paused. Shared canonical square preparation and atomic
changed-video artifact replacement are now implemented in successor source; full
integration and qualification remain pending. These requirements are not waived.
Shared review source and its native/UI evidence are recorded in the
implementation plan. `CapturePhotoReviewTests.swift` runs within
`CaptureWorkspaceViewModelRefinementTests`; native validation is recorded in the
[implementation plan](../product/capture-review-plan.md).

## History reanalysis integration status

The shared Capture toolbar is the new reanalysis entry. It retains the displayed
identification as the source while users edit or replace staged content and
Field notes. Submission is explicit. Pure photo, single-audio and single-video
compositions use the existing corresponding durable History owners; completed
V1–V6 results can supply the source identity independently of the new media
type. Original V2 photos, V4 audio and V5 video are loaded by immutable manifest
membership. Video frames and companion audio remain one toolbar item.

Audio and video original loading requires the new protected
`resolve-history-media` endpoint. Its local implementation/validation is not a
production deployment. Legacy results without immutable artifact membership do
not authorize borrowing a mutable parent attachment as an original.

Mixed-media schema-5 submissions now connect the shared workspace to retained
preparation, reservation, ordered whole-cohort upload and execution owners. A
result-6 source uses this lane even if the edited composition contains one media
type. The dedicated backend path preserves all submitted nodes and emits a
result-6 snapshot for reader14. These changes are local and default-off;
coordinated backend release is required for live testing.

Successful completion makes the new identification current, even if another
version was selected during execution. Failures preserve the current result.
Replay never overrides a later deliberate selection. The existing progress sheet
offers continuation of saved mixed work; once invocation is consumed, only an
original-result check is allowed. Exact media and notes are retained through
restart without silently resubmitting AI. Native completion persists the result
before refreshing server-selected state, preserving it if refresh fails. The
[composition contract](../backend-and-data/05-api-contracts.md#prepared-shared-toolbar-composition-contract--november-14)
owns the wire and rollout boundaries.

## Capacity and settings

| Composition      | Physical media                            | Shared text                                         |
| ---------------- | ----------------------------------------- | --------------------------------------------------- |
| Free             | One photo or standalone audio recording   | One optional note                                   |
| Pro              | Two media items, including Pro-only video | One optional note                                   |
| Description only | Fresh admission blocked                   | Preserve historical records and accepted replay     |
| Reanalysis       | Two physical items                        | Historical descriptions plus one current supplement |

Text never consumes a physical slot. Multiple historical descriptions remain
separate evidence; they are not merged into the current note. Video retains its
video-derived classification even though inference uses sampled frames and
companion audio. This table defines composition capacity, not available funding.
The [scan allowance contract](../backend-and-data/18-complimentary-pro-scans.md)
owns Free eligibility, Pro-first funding, quotas, and
exhausted-Pro/remaining-Free fallback. Placeholders never enter payloads.

The tray renders one add-media placeholder per usable empty physical slot. The
optional note never replaces a media slot. A Free draft with one photo or
recording retains a locked second node with a **PRO** badge. Two occupied
physical slots leave no media placeholder. The note remains separate, regardless
of the starting capture mode.

Tapping the locked node opens the default paywall without requesting photo
library access. Its 48 pt control is labelled **Add another media item with
Pro**, with the hint **Opens upgrade options**, and respects draft mutation and
pending picker-admission locks. Dismissal or purchase failure preserves media
and notes. Paid or available complimentary Pro access unlocks the slot through
the existing capacity policy; users tap again to add media. The upgrade node
never grants additional admission capacity, changes reanalysis capacity, or
reveals the tray outside its existing staged-review visibility rules.

Successful still-camera capture stages the photo and leaves the live viewfinder
open. Tapping its staged thumbnail opens Review. Capture remains available when
the tray has room. Audio and video recording completion and photo imports
continue to open the newly staged item's review. Reviewing every item is
optional before submission.

Staged review is the default on new and existing installations. Workspace's
**Identify automatically** uses the `autoSubmitScans` key, registered as
`false`; legacy confirmation and multi-capture values do not initialize it.
Later explicit choices persist. Its description is: “Identify immediately after
taking a photo or finishing a recording, without reviewing first.” There is no
multi-capture preference: the media budget follows entitlement and capture
context.

**Expedition mode** is a normal Workspace setting for everyone. It keeps its
existing `isExpeditionModeActive` key, saved value, and default-off behavior.
Settings persists it before asking `HardwareOrchestrator` to reconcile. The
orchestrator has no entitlement dependency; offline, expired, and unverified
subscription states do not disable the preference. Its existing frame-rate,
effect, haptic, and background-upload behavior remains defined by the
[hardware contract](./01-camera-and-hardware.md#hardwareorchestrator). Disabling
it restores ordinary constraint evaluation and upload eligibility, subject to
the normal permission, funding, connectivity, and recovery checks.

## Historical Describe editor contract — superseded November 15, 2026

The following records the retired Describe-workspace behavior. It is not the
current Field notes contract. The integrated contract above replaces this entry
point with optional review-toolbar notes, requires physical media for
submission, and clears supplementary notes when the final media item is removed.

Root Describe is the only editor for ordinary text and the current reanalysis
supplement. Both **Add note** and **Edit note** navigate there and focus the
same input, including when media capacity is full. There is no second ordinary
note sheet. Mode switches and keyboard dismissal preserve edits.

| State                                     | Describe central action           | Submission behavior                                                    |
| ----------------------------------------- | --------------------------------- | ---------------------------------------------------------------------- |
| No review, empty text                     | Disabled                          | No text to stage or submit                                             |
| No review, nonempty text, Auto-submit off | Plus: **Add description to scan** | Enters staged review                                                   |
| No review, nonempty text, Auto-submit on  | Arrow: **Identify**               | Explicit user submission                                               |
| Review active                             | No central action                 | Tray **Identify** submits the latest shared text                       |
| Reanalysis                                | No central action                 | Tray **Analyze** submits the latest supplement and historical evidence |

Typing alone updates the draft without revealing the tray or submitting. Once
review exists, editing updates the same note; clearing text removes it. Removing
the last media item retains any remaining text and review state. Removing all
content returns to initial capture. Prompts and dictation remain available as
appropriate for the existing Describe flow. Keyboard-toolbar **Done** dismisses
editing and reveals an existing tray; it does not submit or stage a previously
unstaged text-only draft.

Only historical description evidence uses `StagedDescriptionSheet`. It edits a
local copy: **Done** commits, swipe-dismiss discards unsaved edits, and the red
trash icon in the leading toolbar asks for confirmation before removal.
Cancelling preserves the description and local edits. Opening it stops and
fences dictation. Historical edits never replace or clear the current
supplement. See the
[Describe and dictation contract](./11-describe-and-voice-dictation.md).

## Audio completion

**Finish recording** and the 15-second limit both add the completed original WAV
to the staged tray and open its shared audio review, including completion while
paused. Recording and handoff keep submission blocked. The accepted clip returns
the recorder to idle; playback, scrubbing, boost, and removal are available in
review. Tapping its node reopens that review. Another recording is available
only while capacity remains. Eligible Auto-submit uses the existing
capture-attempt policy after staging, including early completion.

Completion is checked against the recording ID and draft generation, committed
once, and acknowledged before recorder reset. Capacity loss in a valid draft
retains exceptional recovery with an error and manual retry; stale completion
cannot restore cancelled content. The recording-start boost preference is
preview-only staged metadata. See the
[audio contract](./12-audio-listen-mode.md).

## Tray and protected discard

The shared review toolbar contains physical-media nodes, usable add-media
placeholders, the existing capacity upgrade placeholder when applicable, one
Field notes node, and a text-labelled **Identify** or **Reanalyze** button.
Reanalysis may also display separate historical descriptions. Reviewing any
individual item is optional; the primary action commits current edits and
submits the entire staged observation. There is no per-item confirmation or Next
button.

Scan (photo/video) and Record are the capture workspaces. Field notes opens from
the review toolbar, including at full media capacity, and autosaves into the
current draft. Its empty/populated pencil-and-page symbol uses supported SF
Symbols with a fallback; accessibility labels are **Add field notes** and **Edit
field notes**. The selected note node has one solid blue border replacing its
dashed or neutral border. An upward swipe on the toolbar also opens notes when
mutation is allowed. The notes editor expands upward from the stationary
observation toolbar into one continuous dark material panel. Its resting height
fits the prompt cards and a 180-point notes input when space permits; keyboard
focus or an upward header drag expands it to the available height. The input
fills the remaining body space while expanded or dragging, keeping the controls
together without clipping a fixed-height input. The underlying review retains
its measured toolbar inset while notes owns the visible toolbar, and does not
resize for the notes keyboard. Root capture also retains its chrome measurements
while notes is occupied. The fixed sheet header owns the prompt-list and
dictation buttons. Dictation is a one-tap start/stop toggle with selection
haptics on each accepted tap. While this notes session is recording, its button
uses a red circular background and white microphone; stopping restores the
neutral background. Accessibility reports Starting, Recording, or Off without
claiming recording before speech capture begins. Opening Prompts replaces those
controls in the same header with Back and Reset; it does not mount a second
navigation bar. Prompt rows use primary text and mark the current question with
a checkmark. Selecting a row returns to that question. Reset clears the current
notes and prompt progress, stops dictation, and preserves staged physical media.
The panel reserves 12 points below its observation toolbar in both open and
closed states, keeping the toolbar at one anchor throughout drawer transitions.
The toolbar and panel share one 44 × 5 pt grabber that travels with the panel's
upper edge. The glass toolbar remains mounted while notes opens, collapses,
waits for persistence, and reopens. Clearing staged content during account or
draft teardown retains the host until the matching notes dismissal releases
occupancy. Selection styling changes in the same spring transaction as the
panel; presentation occupancy still fences navigation until dismissal and
required persistence finish. The same observation toolbar stays above the
keyboard and remains bottom-aligned when the panel is closed. Accessibility
containment covers the visible panel and toolbar, leaving the separate review
and capture headers reachable. Dragging the header or grabber down, tapping the
accessible close handle, VoiceOver escape, or tapping outside dismisses the
panel back to the toolbar without discarding autosaved notes. Opening, starting
a header drag, and closing use the existing haptic feedback service. Reduce
Motion removes the spring; Reduce Transparency and hardware policy retain an
opaque fallback. The matching dismissal completion still owns the occupancy
barrier. Closing returns to the originating review. Tapping a toolbar media node
closes notes and then opens that item's review, including when it is already the
selected item. Plus closes notes and returns to capture. These destinations are
retained only for the originating notes session, draft generation, and account;
they execute after the matching dismissal releases occupancy. Replacement,
invalidation, or submission locks prevent stale navigation. Autosaved notes
survive both paths. Inline notes uses its session as the animation/persistence
occupancy barrier; it does not acquire the separate sheet/cover dismissal latch.
Notes inside an existing review retains that review's outer latch. Root notes
can therefore open the chosen media review synchronously at completion, before
unrelated deferred routes or camera restoration resume. Removing the final
physical item clears supplementary notes and returns to empty capture.

Nodes use 53 pt touch targets and 9 pt spacing. Compact layout places nodes and
the primary action inside one glass capsule with 13 pt horizontal, 17 pt top,
and 11 pt bottom padding. The toolbar has 16 pt outer horizontal margins. When
ideal contents do not fit, whole media nodes wrap in chronological order above
the primary action inside one rounded glass container; Field notes stays last
among the nodes. The decision uses available width and ideal content size, not
device or node-count thresholds. Identify/Reanalyze uses a blue text capsule
with at least 53 pt height, 20 pt horizontal text padding, and an 18.5 pt label
that scales with Dynamic Type, preserving its context-specific accessibility
label, submission hint, disabled state, and Large Content Viewer label.

Native Liquid Glass on iOS 26+ and material on earlier versions respect the
existing Expedition, thermal, and Reduce Transparency policies. Populated nodes
use an opaque primary system background and a solid border. Empty media and
notes nodes use transparent backgrounds, with a dashed border when unselected
and a single solid blue border when selected. Icons use adaptive primary
contrast. Audio remains a playback-review action, subject to the shared
draft/admission locks. The once-per-install note tooltip remains; the separate
submit tooltip appears for four seconds when physical capacity is full and
submission is ready, after the note tooltip has finished.

Only the staging toolbar reports its rendered height to Shell.
`CaptureChromeLayout` retains the baseline 124 pt capture-control inset, or uses
the toolbar height plus 28 pt when larger (12 pt reserved panel floor and 16 pt
control clearance). Camera/audio clearance follows that increment. Expanded
content grows upward; animation respects Reduce Motion.

The Shell's leading goal/persona control is shown for empty capture and replaced
by trash while a draft exists, then restored when the draft clears. It is hidden
while recording. Trash requests confirmation bound to the originating draft
generation. Initial capture asks **Discard observation?**, explains that all
added photos, recordings, and details will be removed, and offers **Keep
editing** / **Discard**. Reanalysis asks **Discard reanalysis?** and explicitly
preserves the original observation. Opening or dismissing confirmation preserves
content; submission and composition mutations remain blocked while it is open.

Review's trash follows the same protected discard path when only one media item
remains without notes. It never immediately removes that final item. Reviews
with additional media or notes retain their item-removal / whole-observation
discard choices; whole-observation discard opens the same confirmation.

Confirmed discard clears draft media, shared text, editor, and refinement state;
it stops dictation, invalidates pending callbacks, and retires only draft-owned
files through their lifecycle owners. Removing one item preserves the remaining
media and notes; removing the final item clears supplementary notes. Shell's
operation state retains an awaitable completion for ordered staged-file cleanup
batches. Draft and review state transitions remain synchronous; callers that
need physical deletion evidence join cleanup before inspecting files.
Enqueue-pending work cannot be discarded.

## Readiness and automatic capture attempts

`CaptureDraftSession` owns the generation and unresolved-operation tokens. It
also tracks explicit unowned/account-bound staging. Fresh physical captures made
before Auth resolves may bind to the first resolved account; an owned draft
cannot be rebound to another account. Same-account cached-session refresh
preserves staging. A real identity replacement retires private staging and
fences late photo/video/audio callbacks. If a queue write is already copying
files, its existing completion owns source cleanup after presentation clears.
Recovery suppresses automatic submission and leaves a new unowned draft for
manual review. Explicit Identify explains that library access must be restored
in Library/Profile; it never opens sign-in over Capture or bypasses queue gates.
Register photo, audio, video, and import work before asynchronous execution.
`isDraftReadyForSubmission` is shared by UI and submission entry points and is
rechecked after admission and before enqueue. Recording, capture, import,
preparation, a pending displayed-media edit, and unresolved refinement hydration
block submission. Prepared media commits and its operation resolves in the same
draft; stale completions cannot update a successor. Failure resolves the
operation, revokes automatic eligibility, and retains existing content for
manual review.

Automatic eligibility is minted at capture entry only when Auto-submit is on,
the entire composition including pending text is empty, and no reanalysis is
active. It follows that attempt through recording/preparation; eligible fresh
captures submit immediately and bypass review. Completion may consume this
eligibility but cannot create it. Turning the preference off revokes it even
across an off/on cycle. Turning it on, recropping, removing content, or adding
context never arms an existing attempt. Reanalysis and imported media are always
manual. All manual submission buttons read Identify or Reanalyze.

Gallery selection retains the normal physical-media budget. Picker entry admits
a minimum one-photo addition; selection-time admission checks the actual chosen
count before file loading. Final submission still rechecks the complete
evidence. Late admission responses from discarded generations produce neither a
paywall nor an error on the next draft. The
[Photos import guide](./26-photos-share-import.md#gallery-admission-and-free-fallback)
explains that boundary.

## Durable ownership and provider checks

Before durable acceptance, the draft and original files remain owned by Capture.
Admission/enqueue locks block duplicate submission and conflicting edits;
enqueue locks also block discard. Queue preparation copies media into unique
queue-owned files. A definitive pre-acceptance failure removes only provisional
copies, releases locks and automatic eligibility, and leaves a manual retry.
Ambiguous acceptance must be resolved before another enqueue or deletion.

After acceptance, Capture clears draft references and may remove draft-owned
sources; live inference uses the accepted queue-owned timeline. Recovery retains
the same scan ID and durable owner, never a recreated submittable draft. See the
[offline pipeline](../backend-and-data/01-offline-sync-pipeline.md) and
[ingestion/recovery contract](../backend-and-data/16-scan-ingestion-reliability-and-recovery.md).

Final serialized evidence drives recipient preflight for manual, automatic, and
replay paths. Permission/version rejection or recipient reassignment uses the
integrated pause/recovery path for that same observation. Auto-submit does not
bypass account, permission, app-version, or dispatch-attempt checks. Evidence
order, routing classification, historical text, and immutable provenance remain
intact. This feature adds no schema migration or capture-specific wire field.
Server eligibility changes must be released through the existing gates before
client distribution; implementation and local tests do not authorize deployment.

## Owners and verification

Shell's `CaptureWorkspaceViewModel+Draft` owns shared text, readiness, discard,
and operation coordination. `CaptureDraftSession` and `StagedCapturePolicy` own
pure attempt/capacity state; `ActiveScanToolbar` projects the tray. Submission's
admission and visual/nonvisual entry points connect to the Core durable queue.
Settings owns preference/paywall presentation, while `HardwareOrchestrator` owns
effect constraints and `IdentificationEvidenceAllowance` owns the shared native
Free evidence rule.

`CaptureStagingMediaFlowLayout` wraps complete evidence nodes without changing
their source order. `CaptureChromeLayout` owns the shared clearance calculation;
`CaptureChromeLayoutEnvironment` carries its value and the tray-height
preference between Staging, Shell, and the three capture modes. These are
internal UI interfaces, with no payload, entitlement, queue, persistence, or
schema changes.

The
[verification matrix](../development-guides/08-testing-strategy.md#staged-review-and-shared-describe-validation)
contains exact suite and UI selectors. The dated implementation record preserves
completed local checks and remaining device, database, and release evidence.

## Inactive NCO-1 original-photo qualification

An explicitly injected `CapturePhotoOriginalPreparationAccess` uses a dedicated
private file root, disk container and synthetic account. Normal `.live` access
is nil. This seam retains the exact delivered still-image bytes before releasing
a source, gives originals/AI inputs/displays separate identities, and persists
crop presentation and ordered supporting context in a versioned bounded local
envelope. Reopening restores committed context without applying the empty
shared-description draft over it. Failed persistence retains the edit as
unsaved; missing media or incomplete intent blocks submission and preserves
recovery authority. It never falls back to text-only identification.

Manual and automatic submission stop at a local `preparedHeld` receipt; no
ordinary admission, token funding, upload or provider invocation is available
through this branch. Background dismissal preserves the durable package. Removal
and discard use the photo owner rather than legacy `draftOwnedFiles` cleanup. An
interrupted inbox transfer remains charged until exact source-owner retention or
release is acknowledged; cancellation alone does not transfer ownership.

The
[NCO-1 agreement](../rfcs/client-prepared-media-native-ownership-agreement-2026-10-15.md)
owns limits, scope and exact validation status. Local simulator validation is
separate from installed PhotoKit/camera/file-protection qualification. No
capture tools, Add details, toolbar or later Identification/History redesign is
activated by this checkpoint.
