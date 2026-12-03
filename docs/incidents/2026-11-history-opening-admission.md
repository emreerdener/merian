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

## November 30 — build 276 startup controls and suspension termination

The user reports Capture controls disabled immediately after launch while main
navigation remains responsive. TestFlight feedback identifies version 1.1.0,
build 276. The crash at 16:32:34 UTC records `EXC_CRASH (SIGKILL)` with
`RUNNINGBOARD 0xdead10cc`, approximately 27 seconds after launch. This is a
file/SQLite-lock suspension termination, not a watchdog timeout. The app image
UUID matches the November 30 local archive dSYM, whose clean source is
`e0a0134e97a56cbfebbac53103c7d8093eb3b53c`; its only change after the
consolidated `58eb7f210` is a Debug-only UI-test helper.

The captured main thread is resolving a SwiftData relationship in
`LibraryDetailsSyncService.stageLegacyDetails`, called from historical library
sync. That synchronous MainActor method scans the full local inventory and
performs additional per-scan queries. The sampled location does not identify the
particular held lock or prove which Capture enablement predicate was true.

Independent source tracing identified a conditional circular wait:

1. Startup Capture work awaits native owner opening.
2. An opening failure awaited lifetime shutdown before returning the error.
3. Shutdown joins the same Capture work, which is still awaiting opening.

This prevents the startup restoration task from clearing its Capture lock. The
local candidate now seals and starts retained cleanup synchronously, then
returns the opening error before joining borrowers. It preserves the existing
cleanup order, account checks, explicit retry and fence-release requirements.
New regressions compose the previously separate opening and active-borrower
paths, and verify coalescing, fence reacquisition and preservation of a
committed bootstrap row. Older error-path tests now explicitly join cleanup
before asserting resource release.

There was also a separate source-level suspension gap: the native lifetime
retained its exclusive filesystem fence until successful shutdown, while the
background handler only recorded a timestamp. The circular-wait correction alone
does not fix that general background-lock lifetime. The crash report does not
prove whether this fence or a SQLite lock triggered this particular kill.

The first managed native runner refused before compilation because only 19.1 GiB
was available, below its 20 GiB floor. Xcode and a Swift compiler were
subsequently active; no cache cleanup was attempted at that point.

The user then authorized completing the fixes, managed cache cleanup, validation
and source consolidation. Idle Xcode was quit normally and only managed
simulator/device caches were cleared, preserving dependencies, evidence,
archives and user data. The suspension candidate now seals and drains native
media on background under a finite UIKit execution assertion. Foreground joins
the drain and reuses the existing account/session-checked renewal. Stale
foreground completion cannot reopen admission after a newer background event.
Successful drain explicitly invalidates/closes the store fence so stale
presentation closures cannot retain its OS lock. Failed cleanup retains the
fence and sealed state; expiration does not authorize premature release. Capture
reopens saved drafts with same-account retry inputs and notes preserved.
Inactive-only overlays and queued inference retain their existing behavior.

The final reviewed candidate passed 63 tests across six focused native suites,
covering opening failure with an active borrower, joined fence release,
foreground retry and stale completion, privacy recovery, initial draft work and
video reanalysis. The complete portable iOS tooling gate, generated-project
validation, event routing, privacy manifest, transport security, versioning,
migration guardrails and changed-Markdown checks also passed. The source inputs
were verified against the retained candidate manifest after testing. A final
source-size correction shortened only coordinator comments and blank lines;
reconstruction of the tested source verified the original hash and identical
executable lines. The existing App root limit is now also covered by the fast
preflight for lifecycle files. Independent concurrency review found no remaining
source blocker.

The unsigned generic-iPhone Release build passed using managed isolated build
storage, which was removed afterward. The final source preflight passed after
the comment-only correction; the completed behavioral tests are reused with
their verified comment/blank-line equivalence rather than described as a new
device run. All 16 preflight-policy and Swift counter-parity tests passed,
followed by all 10 tests in `AppRootArchitectureTests` and
`IOSHygieneClosureArchitectureTests` against the final source.

Physical-device startup controls, background/foreground recovery and older-scan
reanalysis remain required runtime confirmation. These checks do not establish
which lock caused the reported TestFlight termination. No physical-device fix,
upload or incident closure is claimed. Automatic prompts remain paused.

## Build 277 follow-up — November 30, 2026

The user reports responsive workspace controls, but a retained-observation
restoration warning immediately on launch and a photo-staging warning on new
capture. Source tracing places these messages in startup draft restoration and
initial camera capture, which share native storage admission. Both handlers
previously discarded the underlying error. Neither message proves that a saved
draft exists or that saved scans are damaged.

A source-supported candidate is a successful persistent-library retry with no
native startup admission: the bootstrap can report normal library state after a
retry while deliberately withholding native construction provenance. Capture
then cannot borrow the native store fence. Existing bootstrap tests explicitly
exercise the normal-library/nil-admission outcome. No build-277 startup log yet
establishes that this occurred on the device, so it remains a hypothesis.

The local diagnostic candidate records fixed opening stages and error
categories, plus directory-open errno without paths. It preserves the original
error, all admission checks, recovery order and retained data. It is diagnostic
instrumentation, not a repair or runtime resolution. No phone installation,
hosted action or automation change has been performed for this follow-up.

Validation completed December 1: the managed simulator run passed 36 tests (40
expanded cases) across bootstrap-session, native-app-admission and logging
suites, with zero failures or skips. The source bindings matched the candidate
manifest after execution. Generated membership, preflight, event routing,
privacy, transport security, versioning, migration guardrails and Markdown
checks passed. Independent review found no diagnostic privacy or behavioral
regression. Full device/Release validation and the phone's actual refusal remain
open; these results do not qualify a repair or another TestFlight archive.

## Diagnostic directory-open refusal — December 1, 2026

The next supplied log contains the newly added diagnostic markers and reports
`a48f947a5` with a dirty source fingerprint and baseline version `1.1.0(275)`.
It is evidence from an instrumented build, not proof of the unchanged
TestFlight-277 binary. It selects the current V74 store, then records
`directoryOpen errno=62`, `nativeDiscovery/storageUnavailable`, and
`retainedDraftRestore/storageUnavailable`. Later attempts encounter the sealed
lifetime (`storageClosed`). Native discovery was reached, ruling out missing
startup admission for this execution.

Darwin defines errno 62 as `ELOOP`. The existing strict directory open uses
`O_NOFOLLOW_ANY`, so a symlink in the path causes this refusal. Foundation's
[documented NSURL resolution](https://developer.apple.com/documentation/foundation/nsurl/resolvingsymlinksinpath)
may strip `/private` from an existing path, reintroducing the platform `/var`
alias. A local Foundation experiment reproduced that spelling. A disposable
POSIX fixture reproduced errno 62 through `/var`, then opened the identical
directory through the verified physical spelling while still refusing an app
symlink at both leaf and ancestor positions. The phone log does not name the
rejected component, so device confirmation remains required.

The narrow repair expands only a leading `/var` after verifying its exact system
target with `readlink`, and preserves the suffix without further URL
normalization. The syscall retains `O_NOFOLLOW_ANY`, and all descriptor,
account, receipt, exclusivity and recovery checks remain unchanged. It neither
relocates nor clears data and does not broadly resolve app-owned symlinks.
Deterministic tests cover accepted and unexpected alias targets, exact prefix
matching and suffix preservation; existing directory/fence regressions retain
the leaf/ancestor-symlink, read-access and exclusive-ownership checks.

The first alias candidate stopped at the existing failable-string-conversion
lint rule; it is not a passing test result. After that correction, the managed
simulator run passed all 35 tests (54 expanded cases) across
`StartupStoreFenceTests`, `SharedMediaNativeControlParentTests` and
`SharedMediaNativeAppAdmissionTests`, with zero failures or skips. All tested
source bindings matched candidate-02 after execution. Static preflight,
generated membership, resources, migration guardrails and Markdown checks
passed; the earlier diagnostics-only evidence remains separate. Independent
review found no security or correctness blocker. The native slot is released. No
physical-device installation, hosted mutation or TestFlight action occurred;
confirmation on the affected phone remains open. Automatic prompts remain
paused.

## Inbox owner opening after discovery — December 1, 2026

The next supplied log identifies clean source `0785b4b59`, selects the current
V74 store and reports `nativeOwnerOpen/storageUnavailable` followed by
`retainedDraftRestore/storageUnavailable`. The earlier directory errno and
`nativeDiscovery` failure are absent. The unchanged banner therefore does not
identify the same failed stage or establish lost media.

The native repository transfers held Inbox descriptors, but its immediate
`SharedMediaInboxFiles.check()` still reopened the named root through a private
root-to-leaf walker. This bypassed the shared system-alias repair and required
read access to every ancestor. A synthetic filesystem reproduction refused the
system `/var` component with the old walk and opened the same inode with the
shared flags and verified physical spelling; app symlinks remained refused and
synthetic saved bytes unchanged. The new native regression independently failed
with `storageUnavailable` after discovery when the synthetic ancestor allowed
search but not reads. An earlier method-only selector ran zero tests and is
retained as unqualified evidence; the containing suite executed the failure.

The repair routes Inbox initial opening and named-root revalidation through the
existing shared opener. It leaves marker, inode, namespace, locking, account and
receipt checks intact and does not move, reset or delete data. The full native
initialization/reopen regression retains the inventory and creation receipt.
This identifies a reproduced source defect consistent with the new phone stage;
the phone log does not expose its exact failing syscall. Device confirmation
remains required.

The direct delegation initially failed compilation because the shared owner was
main-actor isolated while Inbox file work is not. The final implementation keeps
the owner and inspection measurement on the main actor, sharing only stateless
directory validation and syscall helpers through a nonisolated entry. The
corrected managed simulator run passed 50 tests (76 expanded cases), with zero
failures or skips, across native control-parent/admission, Inbox recovery and
startup-fence suites. The previously failing initialization/reopen regression
passed. All six candidate source/document bindings matched after execution.
Generated membership, static preflight, resources, event routing, privacy,
transport security, versioning and migration guardrails passed. Independent
review found no safety or actor-isolation blocker. The native slot is released;
phone confirmation and a new archive remain unexecuted. No user data, hosted
state or automatic prompt settings changed.

## Video custody and empty recovery toolbar — December 1, 2026

The supplied clean `855758d6f` runtime opened the current V74 store without the
earlier startup media-opening failure. Its video callback reported AVFoundation
`-11810` at the configured five-second limit with successfully-finished true,
then emitted video completion. That is evidence of recording completion, not
successful retention or preview preparation. The screenshot shows an empty
active toolbar and a black preview; the log does not establish the black
preview's cause or the exact post-recording filesystem failure.

Source tracing found another root-to-leaf directory walk in the legacy
exact-file receipt owner used by temporary video leases, original reads and
preview outputs. It is replaced with the shared strict directory opener while
preserving root identity, direct-child, single-link and replacement checks. The
candidate adds a search-only ancestor regression with replacement preservation,
application-symlink refusal and a real synthetic video journey through original
custody, companion extraction, durable retention and preview.

Retained retry material previously activated an empty toolbar with Identify. The
successor displays an explicit media-recovery state and Try again; this recovers
existing sources and preview only, without submitting or recapturing. Fixed
local diagnostics distinguish initial video staging, presentation and
retained-draft retry. Notes-only drafts remain ordinary editing. Two managed
simulator runs passed all 91 tests (124 expanded cases), with zero failures or
skips. Coverage includes real video/companion retention and preview,
failed-admission VM retry, repeat-tap/account guards, exact-file replacement and
symlink refusal, cold draft recovery, file copying, producer cleanup and video
processing. Project membership, event routing, privacy, transport security,
versioning, migration guardrails and the complete portable iOS tooling gate
passed. Independent review found no safety blocker. The source-size preflight
now explicitly covers the legacy file owner under the unchanged global ceiling.

Successful authenticated VM retry, phone recording, black-preview recovery and a
new archive remain unexecuted. The native slot is released. User media and
automatic prompts are unchanged.

## Correction: pending photo preparation is not recovery failure — December 1, 2026

The user reported that clean `80efd12fa` showed the new recovery toolbar during
photo import, then reached normal photo review without retrying. The supplied
log contains no matching media-opening error. Source tracing confirms the new
predicate was true between original retention and preview completion, including
while the mutation task was still active. It therefore misrepresented a normal
intermediate state as an error. The delay itself remains unexplained by these
screenshots and log.

The successor removes the recovery-specific toolbar. Retained media without a
preview does not create an empty initial toolbar. Actual failed operations use
the existing top toast, with a guarded Retry action for the same retained
initial media. A superseded toast, account or draft cannot trigger that action.
The regression covers retained imported-photo bytes, pending work with no error
UI, successful preview and the ordinary toolbar, then failure/retry feedback
through the toast binding. No data clearing, admission bypass or provider call
is added. The managed simulator run passed all 15 selected tests, including the
new photo-transition/toast-action regression, with zero failures or skips.
Static project, event-routing, privacy, transport, versioning, migration and
Markdown gates passed. The first test command stopped at shell parsing before
launch; the corrected, quoted selector executed the regression. Prior
storage/video and tooling checks are reused because those implementations are
unchanged. Independent source review found no blocker. Phone confirmation and
the cause of the long import delay remain open. The native slot is released; no
phone data or automatic prompt settings changed.

## Identify saved locally without analysis — December 1, 2026

The next clean `80efd12fa` report reached photo review, disabled its controls
while Identify ran, then showed the saved-request toast without a result. The
supplied log has no matching native execution or stage timing evidence. Legacy
pending-scan/replay counts cannot establish the state of this separate native
queue. The cause of the reported delay and this exact phone failure remains
unproven.

Source tracing found an execution wake-loss race. The outer coordinator ignored
all wakes while its task existed, including acceptance after an empty execution
sweep while the History tail was still suspended. That hint never reached the
execution worker's own coalescer. The correction shares History's existing
pending-pass semantics through a contained lifecycle wake owner. New hints
coalesce into a fresh pass; lifetime retirement cancels and invalidates old
tasks, and a late old completion cannot clear the successor. Admission, funding,
durable identity, claim and provider retry guards are unchanged.

A focused integration regression retains synthetic media, performs real local
acceptance, invokes the live acceptance wake callback through the coordinator's
Debug drain-injection seam while a synthetic tail holds the empty sweep, then
observes the same request through real durable discovery and claim. It uses the
production wake owner but does not execute the live funding/History chain. Its
transport boundary is synthetic; it does not prove normal-auth provider or phone
completion. A separate regression checks reset and late completion against a
successor. Typed local stage timings cover preparation, acceptance, presentation
release and background execution; startup configuration and missing execution
callbacks no longer fail without a local diagnostic. No user data, auth/session
details or server responses are logged. The managed simulator run passed 32
selected tests in four suites, including both new regressions, with no failures
or skips. Project/source membership, event-routing, privacy, transport,
versioning, migration and Markdown checks passed. The initial static command
stopped after the passing event-routing check because of a misspelled subsequent
target; the corrected remaining gate command passed. Existing unchanged
CI-tooling checks were reused. Independent source review found no blocker and
retained the integration limitation above. The full test target compiled; the
complete runtime suite and phone journey were not rerun. No phone, provider,
hosted or automation operation occurred.

## Capture reopening refused — December 2, 2026

The user reports clean `676690803` immediately showing the restoration warning
on launch, followed by failed library import and camera capture. The supplied
log selects the existing V74 store and records `nativeOwnerOpen/storageConflict`
before later `accountChanged` and `storageClosed` refusals. That outer stage
includes both owner opening and capture-root recovery. It does not identify a
damaged record, prove an account transition or establish a provider failure.
Xcode's run had finished when inspected; no live throw stack was available.

Read-only tracing found that generic legacy queue writers are denied access to
the native capture queue. Existing cold-open coverage includes multiple accepted
captures and an unbound retained source. No valid-record producer/validator
mismatch has been established. A dirty shared main context can independently
cause the same conflict; it remains a competing explanation rather than a proven
phone cause.

The investigation candidate adds fixed opening checkpoints and inspection
components while preserving error identity and every admission guard. It adds
synthetic cases for an unsaved unrelated context edit during owner admission and
for an accepted observation alongside retained photo and interrupted video
journals. These are bounded storage investigations, not camera, video-decoding,
normal-auth or provider qualification. No phone data was read into fixtures,
changed or reset; automatic prompts remain paused. Runtime recovery remains an
open exit criterion.

The first diagnostic simulator run compiled the unit target and executed 24
selected test methods: 23 passed and the new mixed-draft test failed. That test
incorrectly compared a stale in-memory acceptance snapshot and tried to read the
interrupted video before acknowledging its saved original. Its cold-store resume
had already succeeded. The corrected test uses the durable accepted receipt,
verifies unchanged journals after reopening, then exercises the existing audited
pending-to-ready recovery before reading the video. The first failed result
remains retained; it is not passing validation or a reproduction of the phone's
opening conflict.

The second run passed the dirty-context and cancellation/admission checks. The
mixed-draft case then reached its final readiness assertion: a source read
intentionally leaves the owner requiring capture-root requalification. The final
test now asserts that state, invokes the same explicit resume used by the live
coordinator, and requires readiness afterward. This corrected case passed in the
third run. Both earlier failed results remain retained. Production diagnostics
were unchanged between the second and third runs.

Project membership/preflight, event-routing, privacy, transport, versioning,
migration and changed-Markdown checks passed. Existing unchanged CI-tooling
evidence was reused. Independent review found no diagnostic privacy or guard
regression. The complete runtime suite, Release archive, physical-camera flow
and affected phone were not rerun. No phone installation or data recovery is
claimed; the native verification slot is released.
