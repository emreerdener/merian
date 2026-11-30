# Incident: History opening and saved reanalysis admission

- **Date detected:** 2026-11-29
- **Status:** Investigating; phone rejection localized to saved-display
  admission
- **Affected versions/environments:** iOS 1.1.0 (275), beta
- **Affected surfaces:** History session opening and saved reanalysis
  preparation
- **Current contract:**
  [Insight Sheet](../features-and-hardware/05-insight-sheet.md)

## Summary and impact

After a locally rebuilt History-enabled app, opening Identification history
showed **History unavailable** with **Try again**. A subsequent saved reanalysis
reported that it could not be opened. No successful History admission or
appended reanalysis is established by this report. This does not establish data
loss.

The supplied bootstrap metadata identifies source `a412963f` with a dirty tree.
Its fingerprint matched the existing local opening-error UI candidate. The V74
store was selected as a current store; the earlier database-opening incident
must not be inferred from this symptom alone.

## Detection and timeline

| Time (UTC)                | Event                                                                                                                                 | Evidence status                                                |
| ------------------------- | ------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------- |
| 2026-11-29 15:56          | Reanalysis-opening failure shown                                                                                                      | User screenshot                                                |
| 2026-11-29, follow-up     | History showed its opening-failure destination                                                                                        | User confirmation                                              |
| 2026-11-29, investigation | Window 15:40–16:10 contained three enrollment HTTP 200s and three state HTTP 200s, with no page call in the inspected route allowlist | Project-wide aggregate, not correlated to this account or scan |

No production response bodies or account identifiers were inspected to establish
these aggregates. HTTP success does not prove native decoding, local admission,
or a completed history append.

## Root cause and rejected hypotheses

Root cause remains unknown. The confirmed History destination is an opening
failure, before page loading. The exact reanalysis toast is emitted after the
asynchronous saved request or its final frozen target fails to resolve.

The outer snapshot-V9 theory was rejected before any parser change: the SQL
producer emits outer snapshot V8, including when its nested evidence manifest is
V9. Native decoding already supports that combination. Guards remain unchanged.

The separately prepared protocol-7 compatibility migration was absent from the
fresh beta migration inventory. That is a separate release gap; it is not a
demonstrated cause of the successful aggregate enrollment/state responses or
this local failure.

## Reproduction and repository work

The phone failure is not reproduced deterministically. The new local reporter
records closed enrollment stages and error categories, History session/context
opening, page/preview reads, and saved-request versus final-target resolution.
It compiles its logger only in `HistoryTesting`, never normal Release. Unknown
errors become `other`; no IDs, media, payloads, raw errors or descriptions enter
the reporter. Enrollment catches rethrow the original error after existing
rollback and lease cleanup. Reads do not acquire enrollment authority.

Synthetic validation uses the existing enrollment and handoff suites, including
lost responses, authority/display mismatches, account changes, rollback, retry
and stale target rejection. A new test verifies arbitrary error descriptions are
not accessed. These tests qualify diagnostics and unchanged safeguards, not the
unknown phone cause.

## Candidate validation

Evidence is retained under `.artifacts/history-opening-diagnostics-20261129/`.
The first preflight refused two unlisted source paths; exact existing-ceiling
coverage was added. The first native attempt overrode compilation conditions and
failed in Google dependency module resolution before tests. That attempt is not
a passing check and its override is not a supported diagnostic configuration.
The follow-up uses normal Debug for synthetic behavior; diagnostic compilation
uses HistoryTesting. Final executed results are recorded separately in the
evidence closeout.

## Production deployment and runtime verification

**Not performed.** No phone installation, hosted mutation, activation, cleanup,
publication or distribution was performed for this diagnostic change. Automatic
prompts remain paused. No phone recovery is claimed.

## Data recovery and privacy

**Not performed.** The current identification, library and media must remain
preserved. No repair, reset, re-enrollment bypass or destructive recovery is
authorized by this investigation. This record contains no private scan content,
credentials, coordinates, auth/session state or production response bodies.

## Exit criteria

- [x] Capture the precise failing native stage and category on the phone.
- [ ] Identify the exact saved-display mismatch using closed comparison fields.
- [ ] Reproduce and fix that invariant without weakening ownership safeguards.
- [ ] Validate the exact candidate and preserve unrelated work.
- [ ] Verify History cards and an appended reanalysis on the affected phone.
- [ ] Establish whether any durable state requires separately authorized repair.

## Follow-ups

| Owner           | Action                                                                | Status      |
| --------------- | --------------------------------------------------------------------- | ----------- |
| Native History  | Validate and prepare the bounded diagnostic candidate                 | In progress |
| Native History  | Obtain one scoped phone diagnostic, then address the proven invariant | Open        |
| Backend release | Keep protocol compatibility release separate from this unproven cause | Open        |

## Dated corrections

### 2026-11-29, 16:58 UTC follow-up

The new phone log reports `enrollmentSavedDisplay/reconciliationRequired`, then
`reanalysisResolve/reconciliationRequired`. The user confirmed the affected scan
was saved before History updates. Receipt/state decoding, original-baseline
checks, unchanged-local-baseline checks and review-authority matching completed
before the final display guard rejected both strict and ordinary capture. This
establishes the failing boundary, not its individual mismatching field.

Source inspection found that server taxonomy UUIDs and local grouping UUIDs are
different identity domains. Legacy rows can lack the retained original
completion proof required by the existing ordinary adapter. Candidate
normalization and a newer local result are other possibilities; scan age alone
does not distinguish them. No raw account data or production response body was
inspected.

Two shortcuts were rejected in independent review:

- Ignoring species UUID equality without another immutable identity binding can
  attach stale local names to an older server result.
- Admitting the V3 baseline without a display allows a generic History row, but
  `ObservationHistorySelectionProjection.retained` requires that display for
  later selection and Undo. It would move the failure later in the workflow.

The follow-up candidate therefore preserves admission and the user's saved
projection. The strict capture comparator now supplies a closed mismatch field
list, with a separate proof-present/absent marker, to the existing
HistoryTesting logger at rejection. It emits no compared values. Synthetic tests
cover each comparison, multiple simultaneous mismatches, distinct UUID domains,
and rejection that retains the current scan without creating unrestorable
History. Candidate execution results are retained separately under
`.artifacts/history-legacy-comparison-20261129/`. No phone installation or
successful repair is established by this follow-up.

### 2026-11-29, comparison follow-up

The next phone report matches the validated diagnostic fingerprint and records
`fields=speciesIdentifier,candidates ordinaryProof=absent`. All other strict
comparisons passed. This proves the mismatching fields; it does not prove the
primary/provenance fields are present (both could be null) or that candidates
match after mapping.

A bounded native candidate adds the separately documented immutable-primary
legacy adapter. It retains a source-bound restorable local display only when
primary identity and the actual visible names match, preserving all other
content, ownership and concurrency checks. It also supports the authenticated
pristine-review representation through a committed-cache acknowledgement.
Missing primary identity remains rejected. No current dictionary lookup, fake
completion proof, nil cache, phone installation or hosted mutation is part of
this candidate. Phone recovery is not established.

The primary-bound candidate passed 79 tests across six focused native suites
with no failures or skips. The suite includes actual saved-reanalysis
prepare/resolve, later selection and Undo, original display/result-byte
preservation, both historical/ordinary candidate encodings, missing identity,
unknown candidate fields/rank, and changed or malformed review/cache state. The
first attempt failed on a private helper access level, and the second on a
throwing-call annotation in a test macro; both were corrected before the passing
run. Evidence is retained under `.artifacts/history-legacy-primary-20261129/`.
This is Debug simulator qualification of the bounded native adapter, not an
updated phone build, a complete iOS suite result, or proof that the affected
phone scan retains the primary identity required by the new path.

### 2026-11-29, primary-absent phone follow-up

The next rebuilt-phone report contains the new closed marker
`fields=speciesIdentifier,candidates ordinaryProof=absent legacyPrimary=absent`,
followed by the same saved-display admission and reanalysis-resolution failures.
This proves that the diagnostic branch is present and that the local primary
identity is absent. The strict comparison also reports no primary mismatch;
absence therefore does not become a valid identity binding. The new source
fingerprint differs from the tested candidate, so this report is not an exact
artifact qualification of the prior native run.

The primary-bound adapter does not cover this record. Its existing
`legacyPrimaryRejectsUnboundServerNormalization("missingPrimary")` regression
was part of the prior passing 79-case run and deliberately rejects this missing
identity shape. Those passes cannot be described as successful recovery of the
affected scan. No additional native run is needed to establish this rejection.
The symptom is a legacy History enrollment compatibility gap, not evidence that
the V74 library failed to open again. Original-completion retention, newer
native-initial application receipts, mutable dictionary enrichment and candidate
alternatives supply no substitute historical identity proof for this record.

#### Proposed explicit local import — not implemented

A one-time user-triggered choice could preserve the existing saved
identification as an **Imported saved identification** and use it as the local
starting point for History. The proposed action is **Keep saved identification
and start History**, with a cancel action that changes nothing. It does not
confirm that the species is correct, submit AI work, or assert that the local
display matches an unavailable original server identification. Reanalysis
remains a separate explicit action through the shared Capture workspace.

The proposal requires its own local acknowledgement envelope and capability:

- Preserve the full local display, notes, media and immutable server result
  separately. Tag the local display's origin as user-acknowledged legacy import;
  never manufacture primary identity or ordinary-completion evidence.
- Bind the acknowledgement to the account, observation, original baseline
  analysis, exact server-result digest and unchanged local display. Continue to
  require the existing source checks apart from the specifically acknowledged
  identity representation, and validate candidate mappings independently.
- Require the existing account/session, deletion, enrollment-intent,
  unchanged-baseline and pristine-review guards before committing. A changed
  source, selection, review or local display invalidates the choice and requires
  a fresh review; it cannot silently retry with a replacement snapshot.
- Make the local cache restorable for later selection and Undo. Never use a
  nil-display enrollment as the workaround. This local-only acknowledgement does
  not establish a portable display on other devices or authorize publication.
- Prove confirmation-required/cancel behavior, retry idempotency, stale and
  foreign acknowledgement rejection, and reanalysis/selection/Undo preservation
  with synthetic regressions before presenting a new phone candidate.

No existing reconciliation UI or capability implements this choice. Its
user-facing import semantics need to be settled before extending the current
admission contract. Cross-device recovery would be a separate backend contract;
no backend deployment, data repair or phone operation was performed here. The
current scan remains blocked, and automatic prompts remain paused.

### 2026-11-29, authorized automatic import candidate

The user chose automatic import on History or reanalysis instead of the proposed
manual confirmation. The implementation adds a separate schema-4 local imported
saved-identification origin, with no original-completion/primary fabrication. It
admits the primary-absent legacy representation only when surviving result
content matches and candidates have a supported ordered mapping. Conflicting
content/reviews, account changes, deletion, and partial enrollment remain held.

History now imports through its explicit asynchronous opening capability before
constructing its read-only session; reanalysis reuses the same single-flight
owner. Existing cache ownership and exact source bytes plus the new envelope
preserve the imported display for selection/Undo. The earlier confirmation
proposal remains historical and was not implemented. This candidate has no
confirmation prompt, bulk library rewrite, hosted deployment or phone install.
Automatic prompts remain paused.

The first managed native attempt stopped at SwiftLint statement-position errors
before tests executed. Those formatting errors were corrected. Candidate
execution and independent review are recorded under
`.artifacts/history-automatic-import-20261129/`; phone recovery is still open.

Independent review found that a present-but-undecodable provenance value must
not qualify as absent legacy provenance. Schema-4 admission now requires both
primary and provenance to be absent. Matching malformed, unknown and
primary-required provenance cases explicitly reject. The second native attempt
stopped at a Swift compiler assertion on a directly invoked `#require` closure;
tests now bind the required closure before invoking it. No tests executed in
that attempt, and its evidence is retained separately.

The third native attempt stopped before execution on an actor-isolated test
helper initializer used as a default argument. The helper now constructs that
default inside its main-actor body. The fourth attempt executed 94 unit tests
(including parameterized cases) and three UI tests. All three UI tests passed,
including History preview, restore and Undo. Two unit tests produced six issues:
an older no-proof expectation needed to reflect the approved import semantics,
and malformed provenance fixtures were correctly rejected by the wire decoder
before the adapter assertion. Both tests were corrected without changing
production code; the focused follow-up retains separate evidence.

The corrected two-suite follow-up passed all 23 tests (`native05`, XCResult
`f341025de208400f9a858031ac2cf5ca`). The prior three UI passes remain
applicable: production Swift and UI-test sources are unchanged from `native04`
(XCResult `178a10e1d793494392edb006daaeac93`); only test corrections and README
wording changed. The source-equivalence receipt records this boundary. Complete
portable iOS tooling, project membership, event routing, privacy and
changed-Markdown checks passed. Independent contract review found no remaining
source issue.

The complete native target was attempted as `native06` (XCResult path
`cb5b600b85bf4f9893c4db12fcd0d673`). Its existing
`SimulatorRuntimeIdentityTests.testRecordsBootedGuestIdentity` requires iOS 27.2
build 24B8117; the owned test simulator runs iOS 26.5 build 23F77 and the
required runtime is not installed. That diagnostic failed. The incompatible
broad run was then interrupted through the managed wrapper; its remaining cases
are incomplete and it is **not** a complete-target pass. No expectations or
skips were changed to bypass the runtime requirement. The wrapper, compiler,
test process and app were verified drained afterward. Full-target qualification
on the required runtime and physical-phone recovery remain open.

The local candidate is bound by `native06-source-manifest.json` to dirty base
`a412963f4542515565c511fd7057ca7508688ee2` and compiled fingerprint
`0514846e7c0a54efedc7654ee44c6251c6d1057676ce890f26dcb7bcb497b326`. Final
documentation updates do not change the compiled production sources. Nothing was
installed on the phone, deployed, uploaded, or applied to users' saved records
during this implementation. Automatic prompts remain paused.

### 2026-11-29, 14:36–14:37 phone follow-up

The user rebuilt HistoryTesting and reported both History unavailable and
reanalysis-opening failure. The supplied runtime fingerprint
`c43815bb09534db2ea82af0943da037adf14b3fea5a1051c6200916e1fcb8e72` matched the
pre-follow-up checkout fingerprint. The log again showed
`enrollmentSavedDisplay/reconciliationRequired`, mismatches limited to
`speciesIdentifier,candidates`, ordinary proof absent and primary absent. These
closed fields do not identify whether provenance, candidate mapping, UUID
representation or display encoding caused the rejection. No stale-build or
physical-phone recovery claim is justified.

Source tracing found that the schema-4 absent-provenance requirement excluded
valid existing pre-primary metadata accepted by V3 decoding and historical
persistence. A new synthetic reproduction executed before the fix: all three
Gemini identify/audio and OpenAI legacy metadata cases failed import; the other
baseline tests passed. Evidence is retained under
`.artifacts/history-import-followup-20261129/`, reproduction XCResult
`b46e0464e4d0422a9ecdbb919b6242eb`. This establishes a source compatibility
defect, not the exact phone subreason.

The follow-up admits only fully decoded, exactly matching known pre-primary
metadata using a closed version/provider/schema/variant/operation allowlist. It
also preserves the existing historical no-alternatives representation
difference: refresh backfills candidates only when the cloud array is nonempty,
while new record creation preserves an empty array. Schema 4 treats
nil/JSON-null and `[]` as no alternatives, retaining both original local and
server bytes. There is no new mapping for divergent nonempty arrays, unknown
keys or unknown ranks. HistoryTesting now reports the same evaluation's closed
rejection reason, provenance classification and candidate mapping category,
without content.

Original source/account/review/selection/Undo guards remain. Independent review
required explicit audio variant/operation pairing and valid V3 fixtures; both
were incorporated before candidate execution. The prior full-target runtime
limitation is retained rather than repeated. Phone and hosted data are
untouched, and automatic prompts remain paused.

Follow-up validation completed with 62 tests in four suites passing:
`SavedIdentificationDisplayBaselineTests`, `SavedIdentificationReanalysisTests`,
`ObservationHistoryEnrollmentTests`, and `OrdinaryInferenceCompletionTests`.
This includes known pre-primary metadata, compatibility route pairing,
unsupported metadata rejection, both empty-candidate representations,
first-entry preservation, History open/reopen, concurrent import, and
selection/Undo. The managed simulator run used Debug with inherited compiler
flags plus `MERIAN_HISTORY_LOCAL_DIAGNOSTICS`, compiling the diagnostic branch
as well as executing the synthetic regressions. XCResult:
`.artifacts/local-ios/d8ea9f672f774bd4a654da35a26d536c.xcresult`.

The compiled app reports dirty source `a412963f4542515565c511fd7057ca7508688ee2`
and fingerprint
`fa1f10b2a5c09aae3960f2be0e46b34f012488df226b649e9d5d5691df21e9f4`.
`source-manifest.json` in the follow-up evidence directory binds the five scoped
Swift files and confirms their hashes remained unchanged through execution.
Final incident-documentation edits are subsequent to that compiled fingerprint.
This is Debug synthetic evidence, not a HistoryTesting phone installation or
proof that the user's exact legacy record now opens.

Two preceding invocation attempts failed during dependency compilation before
tests ran: the diagnostic flag override lost inherited package flags, including
one Make-escaping attempt. The successful fourth invocation preserved
`$(inherited)` literally. These failed attempts remain recorded and are not
counted as executed regressions. Project, privacy-manifest and changed-Markdown
gates passed. Independent contract review found no remaining blocking findings;
the complete-target runtime limitation above still applies. The native process
check after success found no active compiler, test process, or test-host app.

## November 29 — later Capture freeze and restart report

The user reported both the preview and controls freezing when reanalysis was
about to begin. The supplied runtime fingerprint matched the prepared
`a25687587909996c3218dc96354b6d8fb1513e59f3912799aeb2e819db0c4cca` candidate and
reported the current V74 store. That log contained no closed History failure
diagnostic. A gesture timeout alone does not identify a deadlock. The user
restarted before a blocked-thread stack could be collected; the next attempt did
not freeze but displayed a warning whose exact diagnostic remains outstanding.

Read-only routing review identified a separate camera restoration gap: the root
sheet's dismissal callback attempts restoration while a deferred route still
occupies the coordinator. Completing a route into the inline workspace then
changes `isCameraUncovered` without another dismissal callback. The modifier now
requests a camera start on that guarded uncovered transition. Camera starts
remain serialized and idempotent, with account/presentation routing guards
unchanged. This is a source correction, not proof of the phone freeze's cause or
resolution of the subsequent warning. Focused validation is recorded under
`.artifacts/history-camera-restoration-20261129/`; physical-device verification
remains open. No phone operation, hosted mutation or automatic-prompt change was
performed during this investigation.

A subsequent user attempt on an older scan froze again. Read-only device
inspection established that the app process was running, but Xcode had no
attached debugging session. A bounded app-only Time Profiler attempt exited
before recording because the device name was ambiguous. The user then reported
recovery or restart, so no further attachment was attempted and no
blocked-thread stack was captured. The intermittent full-interface freeze
remains unproven by the camera-restoration finding.

The camera successor compiled and passed 24 focused tests with no failures or
skips: `CameraSessionControllerTests`, `CaptureReanalysisEditorTests`, and the
two existing deferred-route dismissal tests in
`CaptureWorkspaceViewModelRefinementTests`. XCResult:
`.artifacts/local-ios/2e7f7a383f2e48a288f4dcc2e58c4ab7.xcresult`. The changed
Swift file's hash was unchanged through execution. Project/privacy, source
preflight and changed-Markdown checks passed. These tests exercise the
underlying controller, routing and workspace seams; they do not exercise the
modifier's rendered callback or prove physical camera frames resume. The prior
complete-target runtime limitation remains open and was not rerun.

An independent concurrency trace found no recursive transaction acquisition or
new synchronous wait in the legacy-import path. Synchronous source capture on
the main actor remains a possible contention boundary, without evidence that it
caused this hang. No further data-admission changes were made on that
hypothesis.

## November 29 — responsive navigation with disabled Capture controls

The next runtime reported fingerprint
`860e115b9c1de4b1decd79eee6adba1e0a474be7a58faab8433fd912ec2643f5`, dirty source
`a412963f4542515565c511fd7057ca7508688ee2`, schema V74. During the user's active
Xcode session, a bounded pause/read/resume captured the main thread in the
UIKit/SwiftUI event loop. UIKit reported no presented view controller or active
root transition. After resume the user clarified that main navigation responded,
but all Capture workspace controls remained disabled. This narrows the observed
symptom to workspace availability; the sample cannot exclude an earlier
transient stall. Optimized Swift accessors prevented inspection of the exact
task and draft-lock flags. Sanitized evidence is retained in
`.artifacts/history-camera-restoration-20261129/live-debugger-inspection01.json`.

Source review confirms that a pending reanalysis media preload disables Capture
editing, including its existing cancel control, without a progress indicator.
The task is now observable and the workspace shows preparation progress with a
preload-only Cancel. Cancellation uses the existing invalidation boundary; it
does not discard saved history or durable requests. The existing editor-identity
check precedes task cleanup, preventing a cancelled old load from clearing a new
load. Closed local HistoryTesting stage diagnostics distinguish retained photo,
photo-selection, audio, video and composition preparation. No raw payloads,
identities or arbitrary error descriptions are emitted. These changes address
visibility and escape from a pending load; the precise phone substage and reason
for the delay remain unconfirmed.

The successor passed all 19 `CaptureReanalysisEditorTests` with no failures or
skips, including a suspended photo loader cancelled before a second workspace
opens; releasing the first response cannot clear the second task or replace its
staging. Saved selection remains unchanged and neither an offline job nor queued
scan is created. XCResult:
`.artifacts/local-ios/e27eef8db9a844718ac3708e38af6983.xcresult`. The six scoped
source hashes remained unchanged through execution. The simulator Debug product
reports fingerprint
`7950fd7fd863e22afa0e06e3dc34e92964a8262c53252f7ba8a309de0d40e336`. Managed
preflight, project/privacy validation, changed-Markdown formatting and diff
checks passed. Independent concurrency review found no blocking finding. This
regression covers state isolation with photo bytes, not physical staged file
deletion for audio/video/composition or rendered device behavior. The prior 24
camera/routing tests and 62 legacy-import checks were reused; the open
complete-target runtime limitation was not rerun. No phone install/relaunch,
provider submission, hosted mutation or automatic-prompt change was performed.
