## Private capture live-handler checks — November 20

`privateCaptureRetentionDb.test.ts` combines actual-byte staging, audio DSP,
retention and real SQL with the production Identify handler. Only external
provider/quota transport is synthetic. It covers two photos, two recordings,
photo/audio and video/audio; known pre-bind failure/retry; strict first
completion; accepted-result recovery; exact sealed replay without redispatch;
job/intent cleanup; changed-note/tombstone rejection; and preservation of later
privacy edits. `initialEvidenceRepository_test.ts` verifies that binding
uncertainty starts after local validation/cancellation. Six tests/four steps
passed in `private-live-db15.log`. This does not qualify actual codecs, native
original hold/release, hosted storage, paid providers or the full user journey.

## Capture stage and private erasure checks — November 20

`initial_capture_audio_stages.sql` covers durable complete-plan reservation,
exclusive output binding, exact read/write authority and account/scan/merge
retirement. `capture_stage_private_erasure.sql` covers V4 oldest-due
acquisition, legacy-worker exclusion, namespace/backend/token settlement, pause
and aggregate health. Run these through the complete clean disposable catalog
gate; committed Edge race fixtures may retain synthetic outbox obligations and
must run later.

The focused Edge owners are `initialCaptureAudioStaging_test.ts`,
`initialCaptureAudioStageRepository_test.ts`, private storage
`evidence_test.ts`, and the `erase-observation-evidence`
handler/db/receipt/storage suites. The monitor suite checks legacy health
compatibility and strict schema2 stage health.
`initialCaptureAudioAdoptionDb.test.ts` exercises the existing ordinary
retention owner with mixed photo/audio and video/companion audio, exact manifest
matching, partial versus complete readback, stage retirement and cold retained
replay. `initialCaptureClientStageDb.test.ts` covers photo-only and both mixed
shapes, exact client inventory, DSP role exclusion/claim, consumed writes and
retirement. `capture_client_stage_security.sql` checks real role grants and
denials. `initialCaptureClientStaging_test.ts` and
`upload-capture-stage/route_test.ts` exercise immutable input, readback-only
recovery, missing/corrupt bytes, auth before body consumption, framing and
cancellation. Both candidate selectors include these stage/adoption and
typed-worker tests. These checks do not prove live Identify, native original
lifecycle, hosted storage policy, or end-to-end feature completion.

## November 14 — composition execution and delivery verification

`observationCompositionExecutionDb.test.ts` exercises actual disposable database
admission, one invocation, retained outcome, accounting, completion/terminal
settlement, source release and result-6 reads across nine media shapes. Expanded
cases check atomic current-version selection, rollback with selection disabled,
public operation preclaim isolation, stale selection refusal, later intentional
selection, replay, confirmation and Undo. Test results and fixture failures are
recorded in `.artifacts/reanalysis-shared-workspace-progress.md`; the presence
of a test is not a passing result.

`ObservationCompositionExecutionTests` and `CompositionExecutionServiceTests`
are registered in the existing runtime acceptance manifest and cover native
durable dispatch consumption, exact recovery, cancellation/account loss,
completed-result delivery and selected-state refresh failure. Existing
preparation/media tests remain applicable where sources are unchanged. The
shared Capture submit/resume connection is implemented locally; these checks do
not authorize or qualify a live submission or hosted rollout.

## November 14 — composition HTTP/storage checks

`compositionRepository_test.ts`, `compositionUpload_test.ts`, the source route's
`composition_route_test.ts` and the dedicated upload handler/route suites run in
both focused candidate selectors. They cover reader14 isolation, every artifact
role, immutable replay, bounded actual transport, cancellation, unknown answers,
conditional storage writes and permanent erasure markers. The shared verifier
also runs through existing composition materialization tests. These synthetic
checks make no hosted call and do not certify mixed AI execution or native
submit/resume; see the execution/delivery checks above.

## November 14 — composition source, storage and cleanup checks

The candidate selections include `observationCompositionOwnershipContract`,
`observationCompositionSourceDb`, `observationCompositionStorageDb` and
`observationCompositionEvidenceDb`. The DB cases require the existing
loopback-only disposable database fixture. They cover reader14/schema3 binding,
all valid ordered media shapes, inherited gates, legacy-reader denial, actual
source/deletion lock blocking, immutable complete allocation/readiness, retained
expiry identities, correlated cleanup and permanent erasure records. The
workflow grants its static owner test read access to only the exact new source
migration. Source/API generation and no live submission are distinct.

`erase-observation-evidence` tests cover all three retirement stages, malformed
counts, unknown acknowledgements, cancellation and the unchanged original-claim
budget. Catalogs cover both V2 and V3 terminal receipt validation/readback and
aggregate mixed cleanup health. These do not qualify a hosted storage race or
qualify the locally connected admission, settlement, source release or native
delivery.

`observation_composition_execution_evidence.sql` checks the private readiness
and profile helpers' grants/configuration. `observationCompositionEvidenceDb`
checks profile parity with Edge across every valid golden shape, missing and
partial allocation, complete readiness, wrong owner/input, ready-but-expired
cohorts and deletion. This is transaction-local evidence only, not a funded
execution test. The cleanup monitor tests accept both closed health generations
and require V3 evidence for mixed cleanup, including empty backlogs.

## November 14 — prepared mixed-reanalysis worker checks

The candidate workflow includes `compositionExecution_test.ts` and
`compositionSourceReservation_test.ts` in both focused History selections. They
verify ordered mixed evidence/profile agreement, exact source ownership,
uncertain dispatch, known-outcome recovery without inference, cancellation and
settlement ordering. `videoExecution_test.ts` retains coverage of the unchanged
V4 wrapper over the shared claimed executor. These are local prepared-contract
checks; they do not qualify the composition claim/settlement/native queue
integration or a live provider submission. See the
[composition contract](../backend-and-data/05-api-contracts.md#prepared-shared-toolbar-composition-contract--november-14).

### Shared-toolbar composition preparation coverage

`ObservationCompositionPreparation`, `ObservationCompositionPreparationStore`,
`ObservationCompositionProducer`, `ObservationCompositionPayload` and the
existing `ObservationVideoCohortPreparer` have explicit fast-preflight coverage
at the existing 600-line ceiling. `ObservationCompositionPreparationTests`
covers one held whole-cohort child, reopen/replay, uncertain promotion, missing
media, sealed video payloads, malformed image rejection, held discard and
source/metadata validation. This is preparation evidence, not mixed-media
execution qualification.

### Local History diagnostic preflight coverage

The History review model, selected-result review access, host and view bridge
have exact fast-preflight coverage matching the existing Insights 600-segment
ceiling. This adds coverage, not a limit exception. The local-only
HistoryTesting diagnostic candidate records operation stages and closed error
categories; it does not qualify or fix the retained Undo freeze.

The November 29 opening diagnostic adds closed enrollment checkpoints and
session/page/reanalysis failure categories under the same `HistoryTesting` gate.
The enrollment suite checks that arbitrary error descriptions are never read;
existing enrollment rollback and saved-handoff tests cover unchanged failure
behavior. Release remains free of diagnostic logging. Phone root-cause and
recovery evidence must be collected separately from synthetic passes.

### Inactive initial status-to-History checkpoint

The204 settled-presentation join passed three methods/four cases in
`SharedMediaNativeInitialBindingFoundationTests`, covering both pin orders,
exhausted settled time, exact application writes and V1/V2 receipt
compatibility. The subsequent205 status adapter passed nine methods/sixteen
expanded cases in that suite, `SharedMediaNativeRecoveryPresentationOwnerTests`,
`SharedMediaNativeReceivedStatusTests` and `CaptureNativeRecoveryClockTests`.
The XCResult reconciles zero failures/skips and no structured runtime warnings.
Missing successor injection at readback is synthetic uncertainty coverage, not
actual SQLite failure or process-crash qualification. The206 attempt bound
passed two methods/three cases: four lost application replies, fifth clock hold
with status still available, exact replay cleanup and both settled pin orders.
The 2857.708s result span is evidence, not performance acceptance. The207
private lock repair passed seven methods/nine cases, including the preserved
private boundary assertion and injected lost-return application replay, with
independent scoped verification. Its first command failed shell parsing before
build launch; that non-run remains recorded separately from the passing
corrected invocation.

The208 retained-display join passed79selected methods across its original run
and focused hydration rerun, with independent evidence verification. Native01
had78passes and one overconstrained assertion: retained items/text/focus were
unchanged while reference hydration legitimately loaded an image. The corrected
assertion passed all5historical-load methods in native02; retain the original
failure. Both3098-input manifests match, isolated caches were removed, and final
applicable results have no failures/skips/structured warnings. The
final-publication deletion fixture targets a queued intent that preserves
binding; it does not claim an actual SQLite failure or process crash. Preserve
remaining all-media, device and cumulative functional acceptance in the
continuation record. The
[end-to-end guide](25-scan-to-history.md#retained-initial-photo-display-candidate)
links current ownership and limitations.

The retained-photo regression in
`SharedMediaNativeInitialBindingFoundationTests` starts at a saved allocation
and uses a lost synthetic execution reply. Run
`retainedPhotoChildRecoversOnceAndHistorySelectionUndoPreservesBothVersions` for
recovery, selection, Undo and reopening the original media; pair it with
`advancedEnrollmentAcknowledgementPreservesOriginalAndLaterSelection` when
changing the receiving job checks. These checks do not exercise a fresh Capture
upload, provider execution or installed operation.

The paired enrollment import also uses the exact
`ObservationHistoryStateSyncService.swift` owner in `globalOnlyFiles`, retaining
the existing 600 physical-line ceiling. This adds no sibling coverage or relaxed
limit. Swift/Python policy parity and the native hygiene architecture suite
remain required when changing this coverage.

### V67 receiving allocation checkpoint coverage

The fast preflight also covers the exact active receiving record, aliases, V67
schema and touched startup model/factory files at their existing 600-line
physical ceiling. `Models/SchemaVersions.swift` is an exact `globalOnlyFiles`
entry: it remains in the existing oversized-owner inventory and requires the
migration guardrails and complete migration/startup tests. This does not extend
coverage to sibling files or replace their architecture checks. Swift/Python
policy parity includes the exact-file list and missing/sibling rejection.

# Merian Testing & Quality Assurance Strategy

## Identification-history cumulative qualification

At the current functional milestone, use the roadmap's
[cumulative audit and A1–A21 acceptance matrix](../rfcs/identification-history-alpha-readiness-2026-10-11.md#october-29--cumulative-functional-qualification-agreement)
for the complete exact candidate, before deletion/export and redesign. Map
requirements to owners and applicable evidence; retain one findings register,
failed attempts, selected-test coverage gaps and independent fix verification.
Track audit/testing, remediation and blocked time separately. Reuse unchanged
qualified inputs; a fix selects affected checks, not an automatic full restart.
Final affected gates/CI still require the exact candidate.

The
[planned real-app environment](24-identification-history-device-review.md#planned-real-app-qualification-environment)
uses local disposable databases for destructive/fault/contention work and the
existing beta backend for eventual explicitly authorized real-app qualification.
No new hosted project is required. This planning decision changes no executable
guard or external authorization; build/target/account/data containment must be
implemented and reviewed before use. Component or fixture success does not close
populated-store, device, hosted, resource or real-wiring acceptance.

## Native pending original-photo preview checks

`SharedMediaNativeReceivedPhotoReadbackTests` covers bounded indexed original
preview, cold reopening, held-work nonmutation, whole-cohort file replacement
and account/cancellation fences. `CaptureNativeRecoveryModelTests` covers late
preview publication and joining scope checks on closure. Run these with the
existing native receiving and Capture architecture checks for completion279;
native02 passed 46 methods/109 cases with zero failures/skips and 4,183
unchanged inputs, independently verified. The first lint failure remains
retained. The preview uses one 2048-pixel raster and existing native original
limits; decoder peak memory and physical-device/accessibility qualification
remain separate open acceptance.

## Normal OAuth History configuration verification

`HistoryTesting` and main-app `Release` enable the prepared History composition
using the unchanged primary OAuth session. Release excludes the local diagnostic
compile condition. Generated-setting tests distinguish main-app Release from
Debug/companions; archive/IPA metadata guards reject disabled History,
qualification mode and alternate namespaces.
`scripts/test-ios-device-review-schemes.py
--swift-qualification` compiles
ordinary, scoped-Auth and normal-OAuth modes, rejects mixed/Debug markers and
malformed identities/targets, and executes the production composition
admission/factory prefix against a real synthetic bundle. These are host-Swift
boundary tests, not an iOS provider or backend journey. The managed
`HistoryTesting` simulator build verifies the complete app and companions. Its
archive/distribution guard stays closed. See the
[device-review contract](24-identification-history-device-review.md#november-12--history-with-normal-oauth).
The new configuration owner has the same 600-physical-line preflight ceiling as
`MerianEnvironment`; no source or storage limit is raised. Store-preservation
failures now use the mode-neutral `existing_store_preserved` telemetry reason.

## Local coding checkpoints and validation milestones

The prepared shared-toolbar composition codecs have explicit 600-physical-line
preflight entries in `scripts/config/ios-source-size-policy.json`.
`ObservationCompositionManifestTests` checks the Swift side of the shared
`composition-request-v5.json` vectors. The candidate workflow includes
`compositionManifest_test.ts` and `compositionMaterialization_test.ts` in both
explicit History test lists. These tests cover prepared metadata, immutable
receipts and media expansion, not a deployed route or all-media UI acceptance.

A small internal commit is a coding checkpoint, not an automatic request for
another full Release build and complete review cycle. During implementation, run
cheap structural checks after editing batches, compile changed code where
necessary, and run focused tests for changed behavior. At a meaningful
integration milestone, run every required affected-surface gate, the Release
build, independent review and documentation synchronization against the exact
candidate. Explicitly required intermediate gates still apply. Reuse evidence
only while its source inputs, dependencies and environment remain applicable;
record its exact scope and never count an unrun check as passed.

For Swift Testing method filters, use the exact test identifier including `()`
(for example, `-only-testing:merianTests/SuiteName/methodName()`). Reconcile the
executed method names and counts in the XCResult; a successful command can leave
a suite empty when a filter matches no method. Record such methods as unrun,
then execute only the missing checks while retaining applicable passing
evidence.

For the initial photo transfer, select
`merianTests/PinnedPhotoUploadTaskTests/maximumOriginalStreamResources(cancelHalfway:)`
with the managed simulator runner. The two cases drive the foreground upload
task with a 32 MiB synthetic original. The intercepted receiver reads the task's
body stream to completion or cancels halfway. The log records bytes read and a
four-value sample for each phase: additional allocated bytes represented by
other open regular files in the test process, current app memory footprint,
lifetime peak footprint, and whether the original inode is open (1 or 0). The
baseline follows fixture creation, and the final sample follows the owned
ephemeral session's invalidation callback. These measurements cover the sampled
file descriptors and process. System-wide storage and restart qualification
follow the
[native transfer contract](../rfcs/client-prepared-photo-content-contract-2026-10-27.md#native-transfer-lifetime-and-accounting).

The stable-auth renewal candidate adds exact fast-preflight coverage for
`OfflineQueueManager.swift`, `AuthSessionLifecycleCoordinator.swift` and
`AuthSessionLifecycleCoordinationDependencies.swift`, matching their existing
600 physical-line global/Core Network ceilings. Qualification preparation adds
that same existing 600-line coverage for `MerianEnvironment`,
`HistoryQualificationIdentityEvidence`, the SDK client factory,
provider/callback coordinators, `OAuthSignInWorkflow`, the exact-subject
`OAuthIdentityTokenPolicy`, both live Auth service adapters and
`ExploreWidgetCache`. The reviewed ancillary-service fix adds the same coverage
for `PostHogManager`, and preserves the stricter existing 600 newline-segment
limit for `RevenueCatManager`; no size limit is raised.

Primary-app qualification adds exact fast-preflight coverage for
`ModelContainerBootstrapper.swift`, preserving its existing 600 newline-segment
Store Recovery architecture ceiling, and covers
`AuthSessionRecoveryCoordinator.swift` at its existing 600 physical-line
ceiling. Sign-out, Auth-failure cleanup and store-failure preservation checks
accompany the identity change; no size or storage limit is raised.

Fast preflight counts physical lines for protected Insight chat persistence and
newline-separated segments for the Dictionary request coordinator. Both retain
the existing 600-line ceilings. Disk-backed recovery tests cover ordering and
receipt scope. The Dictionary cancellation fixture checks both cache aliases.

The saved-reanalysis recovery sidecar store has an exact 600-physical-line
preflight rule matching the global production ceiling. Its focused persistence
suite covers sidecar CAS, save ambiguity, restart, accounting and removal; it
does not qualify the later screen/retained-operation integration.

The existing `UITestSeedCoordinator+AudioReanalysisSheet.swift` Debug fixture
also has exact preflight coverage at 600 physical lines. Its consumed-recovery
UI test counts exact outcome checks separately from execution and consent; the
Models integration architecture guard continues to enforce its Debug-only,
explicit-launch boundary.

The V5 action candidate adds exact preflight coverage for
`ObservationAnalysisReviewTicket.swift` and
`ObservationHistoryMutationTransport.swift`, retaining their existing
600-physical-line ceilings. No architecture limit is raised.

Use the bounded fast preflight after editing batches and before expensive
validation, with explicit candidate paths so unrelated work is not selected:

```bash
make ios-fast-preflight ARGS='--report .artifacts/preflight-edit01.json apps/ios/Merian/Features/Capture/Submission/ViewModels/CaptureNativeRecoveryModel.swift'
make ios-fast-preflight ARGS='--before-build --report .artifacts/preflight-build01.json apps/ios/Merian/Features/Capture/Submission/ViewModels/CaptureNativeRecoveryModel.swift'
make test-ios-fast-preflight
```

The existing Core-wide 600-physical-line ceiling explicitly covers
`AppDIContainer.swift` in the shared preflight policy. The prepared reanalysis
host pre-drain keeps `SupabaseManager.swift` within its unchanged 3,792-line
ceiling and preserves the existing aggregate Auth budgets.

`LibraryTransitionIssue.swift` also has exact preflight coverage under its
existing 600-physical-line Auth-owner limit. Account-recovery alert copy does
not increase the aggregate Auth budget or change account-transition
authorization.

Startup boundary diagnostics add exact preflight coverage for
`StartupStoreDiagnostic.swift`, `PersistentStoreBootstrapSession.swift` and
`AppRootPresentation.swift`, using the same existing 600 newline-segment Store
Recovery ceiling. Their owning architecture and startup tests remain required;
no limit is raised.

History menu cache-admission repair adds exact preflight coverage for
`InsightSheetView+History.swift` (600 newline segments) and
`UITestSeedCoordinator+IdentificationHistory.swift` (600 physical lines),
matching the existing Insights Shell and App root ceilings. The existing History
UI selector now opens its bounded page even when the synthetic local-count probe
returns false. No architecture limit is raised.

History opening-failure coverage adds `InsightSheetView+Identification.swift`
and `InsightSheetView+Presentations.swift` to the same 600 newline-segment
preflight rule. The existing History UI selector exercises an early open failure
and a later session admission failure above the Identification sheet. Successful
retry requires the failed session to have closed exactly once, then the selector
checks selection and Undo. This fixture does not establish enrollment or History
persistence on a physical device.

Candidate paths must use canonical repository-relative file spelling; aliases,
symlinks and directory arguments are rejected. Policy-only changes enter native
CI through the iOS build scope detector.

Every receipt path must be new. The preflight reuses the managed build lock and
process check, existing source-membership/resource validators, Swift frontend
syntax parsing, Markdown formatting and staged/working diff checks. It checks
storage last; the managed build must repeat its own admission checks at launch.
The before-build mode requires 25 GiB free, while an editing check retains the
managed 20 GiB minimum. Candidate-specific stricter requirements still apply;
this command never changes final-space or retained-evidence limits. It performs
no cleanup, package resolution, simulator action or native application build.

`scripts/config/ios-source-size-policy.json` is the shared numeric source for
the global production oversized inventory/sealed ceilings, seven Capture roots
and the ten existing Camera owners. Selected native architecture tests read it
through `IOSSourceSizePolicy`; their ownership, imports, effects and other
assertions remain in place. The approved oversized set is exact, not an
unbounded permission for another file to grow. Sealed ceilings intersect the
global rule. A sealed-owner ceiling does not exempt that owner from the global
600-line inventory rule. The reviewed Capture integration residuals and their
responsibilities are recorded in the
[ownership guide](19-code-ownership-and-refactoring.md#november-21-2026-capture-integration-review).
Each matching domain rule is also checked; physical-line and newline-segment
counters are deliberately distinct.

The queue architecture suite owns the 600-segment checks for native Capture
admission, shared Capture funding admission and queue funding restoration.
Preflight applies the same ceilings to those files, the network architecture
suite's 600-line ceiling to the Capture staging, primary and completion
transports, and the global inventory check to UsageManager. The dedicated
requested-Identify recovery suite exercises relaunch and interruption with two
on-disk drafts. Use it in the focused loop and retain ordinary native suite
coverage at integration.

The preflight checks `LibraryDetailsSyncService.swift` against the same 600
newline-segment ceiling as `OfflineSyncFoundationArchitectureTests`.

The exact `Configuration/TestExecutionCoordinator.swift` preflight rule mirrors
`FeatureFlagsArchitectureTests.configurationSwiftFilesStayBounded`: 600 newline
segments, with no coverage implied for other Configuration files. Its process
signal ownership remains enforced by `TestExecutionCoordinatorTests`.

Prepared video submission adds exact preflight coverage for
`ObservationVideoSubmissionService` (600 physical lines),
`OfflineQueueManager+VideoSubmission` and `ObservationVideoUploadOwner` (600
newline segments). The latter two mirror
`OfflineSyncFoundationArchitectureTests`. Existing-only video resume/status and
the shared audio/video status index/owner have exact 600-physical-line coverage.
The explicit video resume service and audio/video composition extensions also
have exact 600-physical-line rules; the composition rules match
`AppRootArchitectureTests`. Other domains remain fail-closed.

The Python counter preserves Swift Character behavior, including CRLF as one
Character rather than a standalone newline delimiter. The macOS
`test-ios-fast-preflight` target compiles the Foundation-only Swift helper in
disposable temporary storage and compares empty, trailing-newline, CRLF, Unicode
and every configured boundary fixture against Python. The portable
`test-ios-ci-tooling` target runs the Python failure fixtures; it does not claim
Swift parity. Neither is native test-target or runtime qualification.

Domain coverage is deliberately bounded to Capture, the listed Camera files, the
globally bounded SharedMediaStorage/PhotoPreparation directories, and eighteen
exact Network owners: `Core/Network/Inference/IdentificationPreflight.swift`,
`Core/Network/Inference/InitialAnalysisCanonical.swift`,
`Core/Network/Inference/InitialCompletionDocuments.swift`,
`Core/Network/Inference/InitialCompletionSchema.swift`,
`Core/Network/Inference/InitialRetainedResult.swift`,
`Core/Network/Inference/InitialRetainedResultSchema.swift`,
`Core/Network/Endpoints/MerianNetworkClient+IdentificationPreflight.swift`,
`Core/Network/Models/ObservationAnalysis/InitialPhotoAllocationRequest.swift`,
`Core/Network/Models/ObservationAnalysis/InitialPhotoTransferRequest.swift`,
`Core/Network/Models/ObservationAnalysis/InitialPhotoAllocationRoleReply.swift`,
`Core/Network/Models/ObservationAnalysis/InitialPhotoUploadStatus.swift`,
`Core/Network/Models/ObservationAnalysis/InitialPhotoUploadDestination.swift`,
`Core/Network/Models/ObservationAnalysis/InitialPhotoUploadTicket.swift`,
`Core/Network/Transport/InitialPhotoAllocationTransport.swift`,
`Core/Network/Transport/PinnedBoundedJSONDataTask.swift`,
`Core/Network/Transport/AuthenticatedTransportDispatcher.swift`,
`Core/Network/Transport/PinnedNetworkDataTaskState.swift` and
`Core/Network/Transport/PinnedNetworkTransport.swift`. Each Network file retains
the existing Core Network 600 physical-line ceiling. The Auth facade
`Core/Network/SupabaseManager.swift` additionally retains its existing 3,792
physical-line ceiling; the Auth/Purchase aggregate budgets remain enforced by
`CoreNetworkIntegrationArchitectureTests`. This does not cover sibling Network
files or replace the owning architecture checks. Three exact image owners also
retain the 600 physical-line ceiling:
`Core/Data/Images/MediaPreparationActor.swift`,
`Core/Data/Images/Policies/ImagePreparationPolicy.swift` and
`Core/Media/ImageCropProcessor.swift`. Sibling image/media files remain outside
this coverage. The exact original-result projection owner
`Core/Data/Database/LocalScanRecordFactory.swift` and its stateless
`LocalScanRecordFactory+InitialCompletion.swift` extension each enforce the
existing architecture ceiling of 150 physical lines. The domain candidate
decoder in `Models/Species/SpeciesObservationModels.swift` retains its 600
physical-line ceiling. The initial retained-media deletion boundary also covers
exactly `Core/Data/Database/ScanRepository.swift`,
`Core/Data/Database/BackgroundDatabaseActor+NonBiologicalRetention.swift` and
`Features/Scans/Shared/Services/ScanDeletionService.swift` at the same unchanged
600 physical-line ceiling. Sibling database/domain/Scans owners remain outside
preflight coverage. The exact enrollment owners
`Core/Data/AnalysisHistory/ObservationHistoryEnrollmentIntent.swift`,
`Core/Data/AnalysisHistory/ObservationHistoryEnrollmentService.swift` and
`Core/Data/AnalysisHistory/ObservationHistoryEnrollmentOwner.swift` retain the
600 physical-line ceiling. The recovery reader additionally covers exactly
`Core/Data/AnalysisHistory/ObservationHistoryEnrollment.swift` and
`Core/Data/AnalysisHistory/ObservationHistoryCloudClient.swift` under the same
global ceiling; sibling History owners remain outside this coverage. The
retained-photo reanalysis candidate additionally covers exactly
`Core/Data/AnalysisHistory/ObservationReanalysisRetainedInput.swift`,
`ObservationReanalysisPreparationPlan.swift`,
`ObservationReanalysisProducer.swift` and
`ObservationReanalysisPersistence+Preparation.swift` in that same directory,
plus `App/Composition/PreparedHistoryReanalysisComposition.swift`, as exact
`globalOnlyFiles` entries at the unchanged 600 physical-line ceiling.
`ModelsIntegrationArchitectureTests.historyStorageHasFencedAdmissionOwnersAndNoOrdinaryScheduling`
continues to enforce the owning admission and activation boundaries. The
retained-display join additionally covers fourteen exact Insight and inference
owners listed in `fileRules`, preserving their owning architecture tests' 600
newline-segment ceiling; `Core/Models/ActiveScanMedia.swift` is an exact
`globalOnlyFiles` entry retaining the existing global physical-line ceiling.
Sibling files remain unsupported. Boundary fixtures and Swift counter parity
cover these entries; the owning native architecture suites remain required. The
ordinary-completion integration additionally covers the exact twelve existing
request, result, pipeline, transport and database files listed in `fileRules`.
Their existing domain limits remain unchanged: 180 physical lines for
`InferenceProcessingActor`, 200 for the background finalization service, 220 for
scan-record support, 250 for offline persistence, 350 for live persistence, and
the existing 600-line domain ceilings for the remaining listed owners. The new
account-scope and ordinary-proof files are exact `globalOnlyFiles` entries under
the unchanged global ceiling. Executable parity checks cover each rule; sibling
owners remain unsupported and owning architecture checks remain required.

The bounded cold input cleanup integration additionally covers exactly
`Core/Data/AnalysisHistory/ObservationReanalysisErasureOwner.swift` at the
unchanged 600 physical-line ceiling, with shared-policy boundary parity tests.
The Core architecture gate and focused cleanup runtime tests remain required.

The exact
`Core/Network/Auth/Coordinators/LibrarySignOutRecoveryCoordinator.swift`
preflight rule mirrors the existing 600 physical-line Core Network limit.
`CoreNetworkIntegrationArchitectureTests` still owns the Auth aggregate budgets;
`LibrarySignOutRecoveryTests` exercises journal drift across each asynchronous
recovery boundary. The nested-drain batch also adds exact unchanged
600-physical-line coverage for `AuthLocalSignOutCoordinator`,
`Core/Security/LibrarySignOutJournal.swift` and
`Core/Data/Database/ScanLibraryPurgeService.swift`. Boundary parity and the
owning architecture/runtime tests remain required. Other sibling owners remain
outside this addition.

The PostgREST recovery correction adds exact preflight coverage for
`Core/Network/Transport/AuthenticatedRequestExecutor.swift` and
`Core/Network/Transport/EdgeFunctionRoutePolicy.swift` under the unchanged
600-physical-line global cap. Their owning Network architecture checks and
recovery/Edge-route tests remain required; host preflight parity tests share the
managed build lock and must run after active native work completes.

Qualification startup adds exact physical-line preflight rules for
`AuthSessionBootstrapCoordinator.swift` and
`AuthSessionBootstrapCoordinationDependencies.swift` at the unchanged 600-line
ceiling. `CoreNetworkIntegrationArchitectureTests` still enforces Auth and
combined facade budgets. Disabled-bootstrap drain/presentation regressions and
the pinned-SDK empty qualification-storage listener test cover this boundary;
these do not establish the running physical phone state.

Other production candidates fail with an unsupported-domain diagnostic rather
than silently using only 600 lines. Test-file and other domains' stricter or
aggregate limits remain in their owning architecture tests; the preflight does
not replace them. Extend shared coverage with parity fixtures when a new domain
enters the candidate. The exact outgoing `Models/Schema/SchemaV66.swift`
snapshot also has explicit coverage at the unchanged global 600 physical-line
ceiling. The V68 outgoing queue and scan snapshot files and the exact V69
registry also have coverage at that same ceiling, checked by the shared counter
parity suite; sibling schemas and migration registry/recovery rules remain
outside this size check. Keep the policy file available in the repository for
native source-inspection tests, just like the source files those tests read.

For the next identification-history integration trial, track implementation,
build/test, review and blocked time separately, plus cheap failures found before
a native build. Unknown historical durations stay unknown. The planned photo
milestones are initial submission through result/history, reanalysis through a
second preserved version and recovery, then full photo qualification. Reconcile
each against existing completed work; these milestones do not remove audio,
video, RUX-1–RUX-6, final acceptance or the approved later deletion/export and
redesign sequence. Activation and all external-operation holds remain separate.

## BI-1 capture lifecycle selector

The required capture critical selector is
`CaptureScanDependenciesTests/testLifecycleInterruptionCancelsPendingVideoStartupWithoutAdmission`.
It verifies pending startup cancellation without scan admission, rejection and
cleanup of a late recording, and preservation of the replacement draft. Started
recording stop/completion and completed preparation remain separate behaviors.
The validator, workflow contract and positive/negative validator fixtures must
agree on this selector. BI-1 uses shared-checkout managed-cache evidence; it
does not claim isolated source qualification.

> **Field Chat beta release scope:** The
> [September 18 owner decision](../release-evidence/field-chat-beta-release-decision-2026-09-18.md)
> defers the unfinished full-release evidence package for the existing beta
> backend. Test requirements and outcomes below remain unchanged; deferred
> hosted-token and physical-device evidence must not be reported as passing.

Merian uses a lightweight, Swift-native testing structure built on the `Testing`
framework, isolating offline UI queues and core engine components from Apple
lifecycle dependencies.

This document is the repository-wide verification index and release-gate map.
Focused iOS runtime-audit and benchmark methodology now belongs to
[iOS Runtime Quality and Benchmarking](./18-ios-runtime-quality-and-benchmarking.md);
future benchmark detail should move there instead of expanding this index.

The public web app in `apps/web/` has its own checks:

```bash
cd apps/web
npm test
npm run typecheck
npm run build
npm run audit:dependencies
```

Run these when changing Next.js routes, Mantine UI, public metadata, Supabase
web access, canonical `naturebook.earth` sharing, or legacy `merian.earth`
compatibility. Open Graph routes should remain server-rendered so link unfurlers
can read metadata without client hydration. `lib/explorePoster.test.ts` locks
detail/social spectrogram precedence and the grid-only species-reference policy.
`lib/exploreVisualMedia.test.ts` locks canonical mixed-media ordering and
deduplication. `lib/audioProxy.test.ts` locks the Boost Audio stream to public
Naturebook WAV URLs on the exact durable `media.merian.app` technical host and
rejects arbitrary hosts, staging paths, credentials, and unsupported formats.
`lib/supabaseBoundary.test.ts` locks Explore to the `server-only` client and its
two dedicated fixed-anonymous RPCs; it rejects a public-client fallback,
synthetic viewer ID, direct user-table enrichment, or native Explore RPC.
Browser verification should cover Boost → Boosted → original transitions because
Web Audio context activation cannot be proven by TypeScript alone.
`lib/appShareContract.test.ts` also proves the prelaunch iOS app-share payload
uses the served canonical homepage rather than an unimplemented `/invite` route,
and that changes to either Swift destination source enter the web-quality
workflow. After the App Store listing is live, update the contract and iOS TODO
together to require the reviewed App Store Connect campaign link.

The private admin app in `apps/admin/` has an independent production gate:

```bash
cd apps/admin
npm ci
npm run audit:dependencies
npm test
npm run typecheck
npm run build
```

Run the complete sequence for admin authentication, AAL2/RBAC, Server Actions,
moderation, access, reporting, or dependency changes.
`lib/admin-foundation.test.ts` scans the complete production TypeScript source
graph with the TypeScript parser, rejects executable service-role/secret-key
references, rejects computed or whole-object `process.env` access, and
enumerates every environment read against the exact public allowlist. It also
checks the active `.env.example` keys and placeholders, so a safety comment is
not mistaken for executable credential use. `lib/dependency-security.test.ts`
rejects frozen Next.js, PostCSS, or Sharp versions below the reviewed floors and
protects the CI command order. `.github/workflows/admin-quality.yml` runs the
frozen install, live high-severity audit, tests, TypeScript check, and
production build for every pull request and every affected `main` push. It
intentionally avoids pull-request path filters so a required check always
reports. A high/critical advisory or unavailable audit registry blocks this
high-sensitivity deployment. Keep `Naturebook Admin Quality / test` as a
required Vercel Deployment Check for the exact production commit. Direct pushes
to main do not require a pre-push GitHub status check. Checked-in workflow YAML
creates the check but does not itself prevent a direct merge or production
promotion.

## Supabase Functions and Tooling

The complete Supabase Edge source/unit suite is the checked-in Deno task:

```bash
cd services/supabase/functions
deno task test
```

Its narrow read allowlist includes the full function tree and the repository
surfaces inspected by security contracts: migrations, Supabase config, the
complete pgTAP fixture directory, Supabase scripts, the repository workflow
directory, iOS source surfaces used by cross-boundary contracts, and the web
waitlist route. Candidate Validation runs this task after the disposable
database is migrated, so database-backed cases execute rather than reporting
connection skips; its explicit `SUPABASE_DB_TEST_URL` makes an unavailable
database a test failure. CI must run the complete task rather than substituting
a hand-selected subset whose permissions happen to pass. Pure request-mapping
tests, including `sync-collections/index.test.ts`, never conditionally write to
credentials inherited from the developer shell. Live database behavior belongs
to the disposable catalog or an explicitly configured `SUPABASE_DB_TEST_URL`
test that fails when it cannot connect.

**Supabase Candidate Validation**
(`.github/workflows/supabase-candidate-validation.yml`) is the hosted,
validation-only release gate for that complete sequence. It reports on every
pull request, supports manual dispatch for an immutable candidate ref, and is
reused as the prerequisite of `.github/workflows/deploy.yml`. A lightweight,
full-history scope job reports the stable **Candidate readiness** check. The
detector covers every root read or scanned by the suite: `.github`, `apps`,
`docs`, `scripts`, `services/supabase`, and the maintained root contracts. An
unresolved comparison requires full validation rather than silently skipping it,
and a new unclassified repository root is in scope until explicitly reviewed as
build-only. Manual, merge-queue, and reusable non-PR invocations always run the
complete gate. The workflow verifies a clean exact checkout, pins Deno `2.9.4`
and Supabase CLI `2.109.1`, checks every deployable Function graph, replays all
migrations into a disposable database, discovers every pgTAP catalog, runs the
complete Deno task with `SUPABASE_DB_TEST_URL`, and finishes with database lint
plus security and performance advisors. It declares no Production environment,
receives no production secrets, and contains no migration push, Function
deployment, or production smoke. A green candidate run is therefore
database/runtime evidence, not proof of deployment. Every main push requires
this complete gate through `deploy.yml`. Its read-only resolver can reuse the
latest successful same-SHA standalone run within 24 hours only after checking
complete job/step execution and retained same-attempt C1/handoff artifact
provenance. An active standalone run stops duplicate validation; absent, stale,
failed or unverifiable evidence requires fresh complete validation. The
resolver's negative cases are tested in
`resolve_candidate_validation_reuse_test.ts`; release controls are unchanged.
Only production-relevant undeployed changes proceed to the separate mutation
job. Candidate readiness is a release prerequisite, not a pre-push branch
restriction. The shared Deno setup action makes at most three attempts with the
same immutable installer SHA, then verifies exact version `2.9.4`; exhausted
retries remain a failed candidate rather than being treated as passing evidence.

The atomic-admission/C1 lane uses
`services/supabase/scripts/test_initial_atomic_admission_c1.py` and its
checked-in support modules. Candidate Validation runs every declared suite
against a fresh local reset, verifies the exact migration/source manifest, and
retains sanitized JSON receipts even on failure. The complete validation job has
a bounded 120-minute timeout to accommodate the serial fresh-reset matrix and
preceding full gates; this limit is not a production execution budget. Selectors
and invocation requirements are listed in the
[Supabase README](../../services/supabase/README.md#local-atomic-admission-and-cancellation-qualification).
Coverage includes service authority, original cancellation/recovery, accounting,
ordered deletion/cleanup races, account rollback, actual admitted expiry,
historical media/no-media expiry, and bounded resource cases. Historical
no-media fixtures qualify existing-operation recovery only; new identification
and reanalysis still require photo, audio or video.

The resource suite uses a synthetic local 140000 ms admission/210000 ms total
budget and a 240-second observation timeout. Five-source metadata and exact
one-MiB supporting inputs exercise admission, service cancellation, original
replay and over-limit denial. Wall durations include fixture/transport work;
before/after PostgreSQL memory snapshots are not peak-memory measurements. These
local SQL tests do not qualify real media transfer, providers, HTTP, workers,
installed journeys or production timing. Activation must be disabled at each
suite's final check. Full catalog, Edge, migration-recovery and other candidate
gates remain independently required; these receipts do not authorize activation
or deployment.

The separate original-media handoff resource harness
(`test_initial_media_handoff_resources.py`) retains failed or unresolved
outcomes. Its optional local bridge diagnostics record only fixed psql phase
markers and bounded arrival times under the existing five-second transaction
acknowledgement limit. Buffering may combine markers; missing markers do not
prove a server phase was not reached, and arrival intervals are not server CPU
measurements. `recovered_transfer_present` describes the validated recovery
read; it does not turn an unresolved transfer into passing acceptance or permit
a mutation retry. Large-input admission catalog diagnostics identify the closed
synthetic variant, original anchor/cutoff and stage clock observations without
input or receipt bodies. `body_completed` precedes rollback checks; pgTAP is the
passing-test authority. `failure_observed` is sampled after exception unwind and
may be absent for cancellation. Preserve the original failed evidence when
running a separately identified diagnostic fixture; do not extend deadlines or
replay an uncertain mutation to obtain a passing result.

The OpenAI adapter lane explicitly denies network and environment access. It
covers the historical evaluation adapter, production photo adapter, and closed
Luna/Sol photo-model evaluation profiles. The architecture guard permits the
pure profile owner to reuse request settings while rejecting transport or
credential ownership there; new evaluation profiles cannot enter production
admission. The isolated evaluator suite also checks the Luna/Sol controller's
whole-schedule reservation, immutable claims, interrupted recovery, six-case
screen barrier, assistant ratings and source/key/approval bindings. The terminal
launcher suite verifies its new mode with fake credentials and the real scoped
Deno permission gate; neither suite dispatches a provider.

`photoModelContinuationTests.ts` exercises the separate seventeen-call
continuation: it inherits the original first result/reservation, preserves its
artifact bytes, skips its ordinal, and retains reference gaps without treating
them as passing explanation evidence. Regressions cover wrong identities, actual
failed/uncertain/unavailable ratings, model/safety/billing failures, parent
tampering before and between calls, fixed ordering/budget, lock contention with
either execution mode, interruption without retry, distinct approval formats and
historical versus current approval windows. Launcher tests require continuation
preflight before key entry and reject missing/incomplete state or incorrect
inherited/new aggregate counts. Full completion still carries no production
authority.

`photoModelCandidateTests.ts` covers the separately versioned evidence-limit
candidate: unchanged Sol requests and evidence, same-model pricing reuse,
distinct v3 approval, preserved reference gaps, hard specificity stops, and
rejection of attempting a new candidate inside a stopped original journal.
Adapter tests pin the candidate prompt and prove that only two instruction lines
change, while schema, request options, native moderation and production
exclusion remain unchanged. Launcher tests cover v3 preparation and reject its
use in the original continuation mode. These are offline software checks, not
model-quality measurements.

The production workflow's cumulative undeployed-source scope separately includes
the generated inference DTO contract, `Core/Network/SupabaseManager.swift`, the
exact scan- admission bridge in `Core/Network/MerianNetworkClient.swift`, its
`Core/Network/Transport/PinnedNetworkTransport.swift` transport, its
`AuthenticatedTransportDispatcher.swift`, the source-reservation model and
transport (`ObservationSourceReservation.swift` and
`ObservationSourceReservationTransport.swift`), the video upload transport
`ObservationVideoEvidenceTransport.swift`, all extracted `Core/Network/Auth`
owners, and all `Core/Security` owners. The workflow-security suite freezes that
inventory, while `scripts/test-ci-detect-supabase-candidate-source-changes.sh`
proves representative Auth, consent, purchase-principal, scan-admission, and
pinned- transport files remain candidate inputs. This prevents an iOS
contract-owner extraction from silently bypassing the production predecessor
gate.

The complete repository-tooling suite is a separate discovery-based gate:

```bash
deno fmt --check services/supabase/functions services/supabase/scripts
deno lint --config services/supabase/functions/deno.json \
  services/supabase/functions services/supabase/scripts
make test-supabase-tooling
```

`test_supabase_tooling.sh` type-checks every standard TypeScript script and runs
every conventionally named `*_test.ts`, so the ghost-user audit and cleanup
tests cannot fall out of CI through list drift. It separately exercises the
frozen Identify and Captured Media executable DTO contracts and their Swift
generators, syntax-checks every shell script, runs every `*_test.sh`, and
rejects complete provider-shaped `sb_secret_…` literals anywhere in the
repository. Format-valid secret-key fixtures must be assembled at runtime from
separate fragments; diagnostics identify only matching filenames so the gate
cannot echo an accidentally committed credential. `tooling_gate_test.ts`
protects that discovery policy. The same test locks
`validate_migration_contracts.sh`, the discovery-based source-migration
entrypoint shared by `make validate-supabase-migrations` and the production
deploy lane.

Documentation link checks need explicit Deno read access to their repository
targets, including the iOS critical-result validator and its adversarial fixture
script, plus `scripts/config/ios-runtime-audit.json`, linked by the runtime
acceptance guide. The tooling gate grants that manifest access by exact file
path; `tooling_gate_test.ts` protects the allowlist. A missing target is
reported as an unresolved link; a filesystem permission failure remains a
permission error so it cannot be mistaken for a broken documentation path.

`_tests/workflowSecurity.test.ts` scans every checked-in GitHub Actions
workflow. It rejects mutable third-party action tags, missing explicit
workflow-level permissions, secret references outside individual steps, and
unexpected `contents: write`. Its exact writer allowlist covers only the
taxonomy checklist's isolated writer. iOS distribution needs no repository write
grant because it runs through Xcode Organizer. Keep the security test in both
the complete Edge suite and the focused deployment-planner gate so supply-chain
regressions fail before any production credential or migration is used.

Explore database fixtures must represent the canonical write model. The shared
post helper snapshots media through `refresh_explore_post_media`; disable that
step only for deliberate partial-write/no-media cases or when the test inserts
its own media rows. Scan geoprivacy does not hide a shared post, and clearing a
scan's source URL array does not erase an already published post snapshot.
Negative SQL assertions inside a transaction must use a savepoint so the
expected error does not abort later assertions. Community-resolved fixtures must
create the matching request and set `explore_published_at` before expecting the
post on normal Explore or Species Dictionary surfaces.

`lib/species.test.ts` locks canonical/native UUID URLs, versioned Edge response
mapping, 404-versus-transient failure behavior, shared attribution filtering,
and the exact AASA path list. The corresponding iOS suites cover canonical and
legacy HTTPS/custom-scheme parsing, malformed UUID rejection, share URL copy,
conflicting-route cleanup, Dictionary-tab presentation state, and survival of
the immediate foreground timeout reset.

## Guided identification-history device review

The generated `Merian Device - …` schemes expose the existing Debug-only guided
History, protected-entry failure, publication consent, named confirmation and
chat fixtures for Xcode Run on an iPhone. They preserve `UITesting=true`,
separate synthetic keychain namespaces and in-memory storage; ordinary
installation stays disabled. See the
[device checklist](24-identification-history-device-review.md) for exact fixture
inputs and pass/fail reporting. These profiles do not prove restart durability,
account transitions, migration or live provider/storage behavior.
`scripts/test-ios-device-review-schemes.py` checks the generated launch
configuration and unchanged ordinary scheme boundary.

## Observation analysis history preparation

The protected-photo preparation adds
`analysisHistory/protectedManifest_test.ts`,
`tests/observation_protected_analysis.sql`, and
`_tests/observationProtectedAnalysisConcurrencyDb.test.ts`. They verify exact
private receipt sets, ownership/readiness/content checks, aggregate bounds,
immutable admission, receipt pins, funded completion replay, terminal/unbound
cleanup, deletion/account races and whole-history rejection for protocol 7. V1
fixtures remain the byte-compatibility baseline. Protocol-8 coverage adds
`tests/observation_protocol8_reader.sql`,
`_tests/observationPhotoReadConcurrencyDb.test.ts`,
`resolve-history-photo/handler_test.ts`, mixed `fixtures/page-v2.json`, and
native `ObservationHistoryPhotoTests`. These exercise mixed
decoding/persistence, owner-only completed-photo resolution, deletion ordering,
ticket privacy and account/content validation. They do not prove live R2 policy,
provider media materialization, image rendering or undo UI.

The prepared funded-child slice adds `analysisHistory/intent_test.ts`, the
rollback-scoped `tests/observation_analysis_funding.sql`, and
`_tests/observationAnalysisFundingConcurrencyDb.test.ts`. These cover actual
closed gates/ACLs, frozen capabilities/evidence, one hold per analysis, lease
renewal, one-time dispatch accounting, lost-response receipt replay, atomic
rollback on settlement failure, purchase/refusal settlement, deletion
retirement, legacy bypass rejection and separate-session
completion/deletion/admission races. Run them with the full catalog, Edge and
migration-contract suites. These tests make no provider calls and do not qualify
an active recovery/media/UI path.

This matrix covers the private October 2 foundation, not a working native
restoration feature. The
[history README](../../services/supabase/functions/_shared/analysisHistory/README.md)
owns implementation boundaries; the
[RFC](../rfcs/reversible-reanalysis-and-identification-history-2026-10-02.md)
owns full acceptance and its dated local verification record.

| Owner                                                             | Implemented coverage                                                                                                                                                                                                                   | Evidence limit                                                                                            |
| ----------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------- |
| `_shared/analysisHistory/history_test.ts` and `authority_test.ts` | Strict bounded identity/context parsing, selection and authority decisions, receipt replay, initial-selection rules, stale revision predicates, public-authority policy                                                                | Pure functions; no live chat persistence, provider billing, public invalidation, or reconciliation worker |
| `_tests/observationAnalysisHistoryMigrationContract.test.ts`      | Default-closed gates, no public writer/grant, deletion refusal ordering, owner-first locks, atomic selection/receipt/outbox boundaries                                                                                                 | Source contracts, not runtime concurrency proof                                                           |
| `tests/observation_analysis_history.sql`                          | 30 catalog assertions covering private ACL/RLS, gate closure, immutable evidence, revision checks, A → B → A and old receipt replay, legacy deletion refusal, non-biological exemption, parent fencing, and account-detachment cleanup | Synthetic rollback-scoped SQL; selection ordering is sequential, not simultaneous multi-session execution |
| `delete-scan/db_test.ts` and `handler_test.ts`                    | Strict deletion status parsing and execution proving the history refusal stops before media lookup or completion                                                                                                                       | Mocked route dependencies; no hosted media erasure or native held-task proof                              |

Run the focused Deno tests from the repository root:

```bash
deno test --frozen --allow-read --config services/supabase/functions/deno.json \
  services/supabase/functions/_shared/analysisHistory/history_test.ts \
  services/supabase/functions/_shared/analysisHistory/authority_test.ts \
  services/supabase/functions/_shared/analysisHistory/reader_test.ts \
  services/supabase/functions/_shared/analysisHistory/append_test.ts \
  services/supabase/functions/_shared/analysisHistory/evidence_test.ts \
  services/supabase/functions/delete-scan/db_test.ts \
  services/supabase/functions/delete-scan/handler_test.ts
```

`reader_test.ts` and `ObservationHistorySyncTests` share the synthetic
`analysisHistory/fixtures/page-v1.json` wire fixture. They exercise observation
versus analysis identity, exact bytes, cursor/ordinal consistency, invalid
versions and evidence, duplicate conflicts, account-generation changes,
whole-page rollback, preserved correction/selection/review, cascade deletion,
pending deletion during fetch and enrolled non-biological expiry. The native
final-save lease fixture verifies rollback after children have been staged.
`observation_analysis_reader.sql` adds 19 database assertions for actual-role
access, closed reader/old protocol denial, cursor ordering, aggregate snapshot
and page bounds, and deletion fencing. These are deterministic interleavings and
transaction assertions, not simultaneous multi-session/provider execution.
Normal app scheduling, provider completion, protected media and restoration UI
remain unimplemented and cannot be claimed covered by these tests.

`append_test.ts` covers canonical result construction, taxonomy binding,
review/funding exclusion and rejection of every media delivery variant.
`observation_analysis_append.sql` exercises private grants, gate closure,
first-selection eligibility, immutable replay, append-only authority
preservation, ordinal exhaustion and deletion-before-replay. The separate
`observationAnalysisAppendConcurrencyDb.test.ts` uses actual blocked PostgreSQL
sessions to verify duplicate replay, two first results and both deletion orders.
It requires an explicitly configured disposable loopback `SUPABASE_DB_TEST_URL`;
the complete candidate database-backed suite discovers it. Synthetic fixtures
restore gates and remove their rows. These tests do not claim provider
admission, complimentary settlement, protected media or production deletion
orchestration.

`evidence_test.ts` adds synthetic storage tests for separate-bucket fail-closed
configuration, content hashing and buffer ownership, conditional retries,
owner-bound 30-second reads, deletion in either upload ordering, marker HEAD
verification and stale cleanup claims. `observation_evidence.sql` tests actual
private grants/gates, immutable receipts, expiry, tombstone erasure, account
cascade and claim-token acknowledgement.
`observationEvidenceConcurrencyDb.test.ts` uses six multi-session cases:
duplicate completion, both completion/deletion orders, account deletion before
completion, and both cross-owner append/reserve orders. Tests observe real
PostgreSQL blocking; R2 operations remain mocked. No hosted storage, scheduled
worker, admitted intent or native media manifest is covered. Activation requires
the separate real-R2 evidence in the release hold.

`observation_evidence_erasure_worker.sql` covers the separate default-off
service cleanup boundary: atomic ready/unready and partial-cohort retirement,
fixed descriptor retention, same-ID replay denial, malformed/mismatched
candidate starvation, single legacy-receipt retirement, intent/result retention,
deletion and lease settlement after gate rollback. The dedicated
`observationEvidenceErasureConcurrencyDb.test.ts` verifies real lock ordering
for duplicate retirement, retirement versus replay, deletion, admission, and
independent claims skipping an already locked obligation. The private worker
handler/repository tests additionally cover strict claims, bounded retirement,
completion reserve, original lease expiry, failed markers, unknown replies and
parent cancellation. Shared storage tests verify cancellation before PUT, before
HEAD and after HEAD. These local tests do not prove real storage markers, CDN
behavior, or recurring hosted cleanup.

The candidate workflow explicitly includes the focused tests. Its migration
contract script discovers `*Migration*.test.ts`, including the history file; the
disposable catalog runner discovers all SQL test files, including the history
fixture. Keep these within the complete affected Supabase gate described above.
Fixture-only gate changes roll back and are not enrollment instructions.

`CloudDeletionSyncTests` now exercises the native refusal boundary with an
injected deletion effect: only the exact HTTP/code pair holds; the pending task
and hold survive store close/reopen and duplicate enqueue; 201 held tasks cannot
starve an unrelated deletion; an 801-task prefix with identical timestamps and
fixed hexadecimal IDs advances through bounded, durable continuation pages using
a lexical tie-breaker matching the cursor predicate; an interrupted offered
batch is revisited after the saved cursor reaches the end; ordinary 409/503
failures still retry to confirmed success. During active dispatch, the discovery
deadline remains durable but cannot create a wake loop; unrelated retry
deadlines remain visible, and batch completion rearms discovery.
`ScanDeletionEndpointTests` verifies the actual network error envelope and
absence of replay. No server enrollment is used by these fixtures. Run these
with `ScanLifecycleNetworkTransportTests` and `OfflineJobSchedulerTests` through
`make ios-local-build` on the supported simulator.

For a focused rerun, replace `SIMULATOR_UDID` with the supported local simulator
identifier and run from the repository root:

```bash
make ios-local-build ARGS='simulator -- test -configuration Debug -destination "platform=iOS Simulator,id=SIMULATOR_UDID" -only-testing:merianTests/CloudDeletionSyncTests -only-testing:merianTests/CloudDeletionIntentTests -only-testing:merianTests/OfflineJobSchedulerTests -only-testing:merianTests/ScanDeletionEndpointTests -only-testing:merianTests/ScanLifecycleNetworkTransportTests -only-testing:merianTests/OfflineQueueSyncArchitectureTests'
```

`CloudDeletionIntentTests` additionally covers disk-reopened legacy quarantine,
non-retagging enqueue, foreign-account deadlines, auth-event-only return to the
original account, restarting an account-mismatched discovery cursor ahead of a
401-task prefix, and stale acknowledgements. `ScanDeletionEndpointTests` covers
classified 401 without self-blocking refresh; the lifecycle architecture test
checks forwarding of the expected account into the existing Auth transport.
`NonBiologicalRetentionPersistenceTests` verifies explicit versus expiry origin.
Run `AuthSessionLifecycleCoordinatorTests` and
`AuthSessionLifecycleLiveProviderTests` for the stable-session resume boundary
as well.

The architecture suite preserves the save-before-dispatch requirement. A focused
pass does not replace the complete `merianTests` target for native
implementation changes. Final local evidence for the scheduler and cursor
corrections is recorded in the
[dated RFC addendum](../rfcs/reversible-reanalysis-and-identification-history-2026-10-02.md#native-scheduler-and-cursor-review-corrections--october-2-2026);
earlier runs describe earlier source states.

Still required before activation: real competing-session
selection/review/deletion tests; out-of-order Field Trip reconciliation across A
→ B → A; lost-response analysis retries without duplicate complimentary
consumption; deletion during provider inference and media promotion; legacy
queued deletion after upgrade; native non-biological expiry; account switching
during sync; migration preserving an existing correction; protected private
history; immutable pre-dispatch chat context recovery; public authority
revocation; and allowlisted account-deletion materialization. Existing unit
predicates and catalog assertions do not close those integration cases. Native
install-over and UI evidence must use the normal iOS build/migration gates when
those surfaces are implemented.

### Reanalysis dispatch-boundary verification

`ObservationReanalysisExecutorTests` proves that a consumed analyze boundary
performs only exact outcome reads after unknown replies, cancellation and disk
restart. It also covers pre-boundary upload retries, save-before-commit failure,
commit-then-throw, old version-one held/admitted envelopes, and contradictory
ready/server-dispatch evidence. `ObservationReanalysisExecutionTests` checks
whole-snapshot claim replacement and one-time consumption;
`ObservationReanalysisPersistenceTests` rejects ambiguous envelope versions,
booleans, fractional attempts and unknown dispatch shapes. These tests do not
prove permanent server retirement or hosted provider qualification; those remain
separate slice-four and activation requirements.

### Durable confirmation Undo verification

The
[API contract](../backend-and-data/05-api-contracts.md#durable-undo-confirmation)
owns exact receipt eligibility and reader-9/10 wire semantics. The
[History owner](../../apps/ios/Merian/Features/Insights/History/README.md#durable-confirmation-undo)
owns native presentation and recovery. Confirmation Undo is separate from
rejection Undo and selection Undo; passing either older Undo flow does not prove
this one.

| Boundary                               | Executable coverage                                                                                                                                                    | What it establishes                                                                                                                                                                                                                          |
| -------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Eligibility and native admission       | `ConfirmationUndoEligibilityTests`                                                                                                                                     | Matching outer target-review revision despite an older confirmation parent revision or different nested AI counter; primary/name authority, second-device admission without a local receipt, and rejection of stale or foreign associations. |
| Closed lookup and mutation transport   | `ConfirmationUndoLookupTests`, `ObservationAnalysisReviewEndpointTests`, `_shared/analysisHistory/confirmationUndo_test.ts`                                            | Exact bounded request/response shapes, reader 10, owner and attempt fences, timeout and no automatic transport/Auth/route replay.                                                                                                            |
| Shared lookup ownership                | `ObservationConfirmationUndoOwnerTests`                                                                                                                                | Maximum four coalesced scopes, retention until actual lease exit, stale-dispatch denial, and cancellation/await during Auth drain.                                                                                                           |
| Save uncertainty and restart           | `HistoryReviewSaveRecoveryTests`, `IdentificationHistoryReviewModelTests`, `SelectedAnalysisReviewHostTests`, `SelectedAnalysisNameConfirmationTests`                  | Commit-then-throw discovery, offline/reopen recovery, disk-reopened same UUID, failure-before-commit retry identity, explicit opening/save wakes and no render/held rearm.                                                                   |
| Visible authority and retained actions | `ConfidenceReviewPresentationTests` plus the selected host/model tests                                                                                                 | Owner confirmation display is distinct from community authority; current-ticket actions and delayed callbacks remain fenced. These are not direct app UI taps.                                                                               |
| Database integrity                     | `tests/observation_analysis_confirmation.sql`, `_tests/observationConfirmationUndoConcurrencyDb.test.ts`, `_tests/observationAnalysisHistoryMigrationContract.test.ts` | Primary/name reversal, immutable receipt retention, unchanged selection, independent counters, gate/privilege denial, exact replay and real duplicate/review/selection/deletion races.                                                       |

Swift entries name executable test suites, which can differ from their source
filenames. Backend paths above are relative to `services/supabase` or its
`functions` tree. Use `make ios-local-build` for focused native checks; the
final implementation gate remains the complete native target, required UI smokes
and fresh disposable-database/backend gates. Candidate counts and prior failed
runs belong in the
[dated review addendum](../rfcs/identification-history-integrated-review-results-2026-10-07.md#undo-confirmation-addendum--october-7-2026).

Prepared rejection-Undo recovery has a separate backend checkpoint. The
`observation_analysis_review.sql` catalog proves exact association, an older
original parent revision, independent nested/outer counters, malformed receipt
denial, privileges and gates. `observationRejectionUndoConcurrencyDb.test.ts`
serializes lookup against review, selection and deletion using real connections.
The unchanged eight-field Undo request and bounded lookup have strict decoder
coverage in `_shared/analysisHistory/rejectionUndo_test.ts`.
`RejectionUndoEligibilityTests` proves recovered admission without an original
local rejection receipt and denial after selection, legacy-review, deletion,
owner or revision changes. `ObservationRejectionUndoOwnerTests` covers retained
bounded lookup and shared-waiter cancellation; `RejectionUndoLookupTests`
verifies the fixed five-second route and disabled retry paths. The selected-host
regression resolves the server association, exposes Undo and stages exactly one
request without a local original receipt. All activation gates remain false.

The seven-slice capability follow-up adds six direct `PublicationConsentUITests`
scenarios covering primary and named confirmation Undo from History, the
selected menu and Confidence. The real persisted V2 fixture has no original
local confirmation receipt; production admission, delivery and paired
reconciliation verify one exact operation, restored AI review and unchanged
selection. Named scenarios exercise Cancel and the final alert action.
`cancelledPresentationCannotPublishWhileJoinedPresentationCompletes` proves one
shared lookup survives a cancelled waiter and releases its lease and slot only
at actual exit.

The confirmation-coverage shared-worktree run passed 45 unit tests and all eight
tests in `PublicationConsentUITests`. Earlier fixture authority and XCTest query
failures remain retained with their diagnostics. The Confidence badge regression
now checks protected primary/named confirmation separately from legacy display
flags. These focused results do not replace the final full native gate. Direct
UI coverage of stale/dismissed callbacks and imported receipt unavailability
remains separate from the existing model/admission tests.

A cancelled waiter intentionally does not cancel another waiter's shared read.
The RPC timeout is five seconds; Auth teardown cancels and awaits the retained
owner. Device and hosted qualification remain separate. All activation gates
remain disabled; this document does not authorize rollout, deployment or
distribution.

### Immutable candidate correction verification

`ObservationAnalysisReviewEndpointTests` verifies schema-2 nine-field requests,
strict nested references, original confirmation routing and receipt binding,
while retaining schema-1 coverage. `ObservationAnalysisReviewTicketTests` checks
raw ordinals before filtering, duplicate names, unsupported representations and
forged membership. `ObservationAnalysisReviewPersistenceTests` reopens a real
on-disk store and proves the candidate request/receipt survives unchanged and
cannot be rebound to another ordinal or a name-only request.
`ConfirmationUndoEligibilityTests` includes applied candidate corrections with
an older parent revision and an independent nested AI counter.
`AnalysisCandidateReviewModelTests` covers duplicate-name navigation, exact
candidate submission, stale scope/token/authority, pending work, and dismissal
with an uncertain save retained by the host. Its photo tests verify exact
analysis/media lookup, coalescing, unavailable evidence and withholding after
closure or scope loss. Ticket tests distinguish absent legacy provenance from
present invalid provenance. `IdentificationHistoryReviewLifecycleTests` checks
exact historical candidate submission and denial after back, revision, account
or pending-work changes. `CandidateReviewHandoffTests` adds one-use/cancelled
handoffs, stale child scope and replacement-host denial.
`CandidateConfirmationUITests` exercises the selected menu, History preview and
Confidence dismissal using a real enrolled V2 store. Duplicate-name candidates
force confirmation of raw ordinal 1, including scrolling to it. The History path
closes and reopens the candidate deck before admission to exercise parent
session lifetime. The strict synthetic server boundary uses production delivery
and paired reconciliation, asserting the completed request and receipt,
unchanged selection and immutable snapshots. These tests do not replace device,
hosted or complete native acceptance. `ObservationHistoryStateCacheTests`
verifies deterministic nested candidate/pet encoding for V1/V2, compatibility
with equivalent older nested JSON formatting, and denial of changed scores,
candidate order, extra fields or outer display values. The direct Debug fixture
ticket test uses the production cache reader; a passing fabricated review ticket
does not establish this boundary.

## In-Memory Database Containers (`SwiftData`)

Test suites must not pollute the user's iOS files or application store. Ordinary
unit tests that exercise caching state and mutation rollback use an isolated,
volatile `ModelContext`:

```swift
@MainActor
private func createIsolatedContext() throws -> ModelContainer {
    let schema = Schema(CurrentSchema.models)
    let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)
    return try ModelContainer(for: schema, configurations: [modelConfiguration])
}
```

Always use `CurrentSchema` (aliased to the latest active schema owner). Never
pin tests to historical versioned schemas — a pinned schema silently drops new
model fields (e.g. `similarSpecies` added in `MerianSchemaV26`), causing
persistence tests to pass against the wrong shape.

The current persisted schema is V72. Two released-V50 fixtures are required
because builds emitted distinct model checksums under the same schema version.
The original fixture creates `ScanCollection.isDeleted` and opens through
`MerianRecentV50MigrationPlan`; the later processed-release fixture creates
`isPendingDeletion` with `@Attribute(originalName: "isDeleted")` and opens
through `MerianReleasedActiveV50MigrationPlan`. Both assert the active
`isPendingDeletion` value after the V50→V51 preference migration, V51→V52
provenance and V52→V53 primary-identity stages. Keep each fixture's exact
property shape frozen; production tests should use the active property name and
predicate.

An in-memory container is not sufficient evidence for a stored-property rename,
schema migration, restart guarantee, or property-name collision with
`PersistentModel`. Those contracts require a unique temporary disk store that
opens the outgoing schema, closes it, and then opens the same URL through the
production migration/startup-selection path. Collection deletion specifically
must prove its application marker survives save, refetch, container teardown,
restart, and an offline interval before any exact `is_deleted: true` payload or
acknowledgement purge is asserted.

> **Primitive Mapping Constraints:** Ordinary non-migration tests must
> explicitly apply `isStoredInMemoryOnly: true` as the primary isolated context
> configuration. Do **not** bind testing contexts dynamically to disk via
> `.sqlite` caches. Under iOS 17/18 Simulator configurations during concurrent
> execution paths, assigning implicit types like `[String]` primitive arrays to
> dynamically loaded disk caches triggers an unrecoverable `_KKMDBackingData`
> materialization crash. True RAM mappings fundamentally bypass cache
> serialization and safely bridge properties without needing external
> attributes. Purpose-built migration and restart fixtures are the exception:
> they use a unique temporary store URL, fixed outgoing/current schema shapes,
> serial execution, and guaranteed cleanup rather than a shared dynamic cache.

This guarantees that:

1. Operations like `context.save()` happen strictly in RAM securely decoupling
   from native schemas mappings.
2. The user's real `Scans` and `OfflineQueuedScan` records are completely
   shielded from parallel mutations.

Fixture setup must fail loudly. Do not use `try? context.save()` or
`try? modelContext.save()` when seeding SwiftData tests; make helpers `throws`
or call `XCTFail` in non-throwing cleanup so persistence failures do not hide
broken test state.

Keep test code warning-clean. Use immutable bindings for class fixtures when the
reference itself is not reassigned, discard intentionally unused intent results
with `_ =`, and avoid redundant `#require` wrappers around non-optional fixture
values so build logs remain useful.

## Mocking the App DI Environment (`AppDIContainer`)

When previewing complex SwiftUI trees using `#Preview`, running against
`AppDIContainer.shared` will accidentally trigger live production databases,
camera hardware allocators, and background network sync loops.

**ALWAYS** use the `#if DEBUG` mock singleton injection when writing canvas
boundaries:

```swift
#Preview {
    InsightSheetView()
        .environment(AppDIContainer.preview)
}
```

Saved-photo preview adds exact fast-preflight coverage for
`ReanalysisSavedPhotoAccess.swift` and
`ObservationReanalysisAdmissionStore.swift`, both at the existing 600 physical
line ceiling. Its focused suites cover ordered full-cohort reads, admission
wrappers, presentation lifetime and the existing status/admission architecture.
This does not qualify initial-native or video original viewing.

Saved-video preview adds exact preflight coverage for `MemoryVideoAsset.swift`
at the existing 600 physical-line ceiling. Its focused tests exercise a real MP4
via memory after removing the fixture file, bounded range arithmetic,
full-cohort refusal and late playback/presentation callbacks.

The held-queue process-relaunch UI fixture has an exact 600-physical-line fast
preflight rule matching the unchanged global guard. Its marker also belongs to
the existing Release binary seed denylist, and the model integration
architecture check requires its entire source and modifier to stay Debug-gated.
The runtime selector remains in the shared audit manifest; its dedicated
synthetic disk store is retained as explicitly named test evidence, separate
from the normal in-memory UI-test library. See the
[runtime methodology](18-ios-runtime-quality-and-benchmarking.md#november-9--dedicated-held-queue-restart-methodology).

The History interaction owner has an exact fast-preflight rule matching the
unchanged 600-segment Insights integration ceiling.
`IdentificationHistoryViewModelTests` covers command ownership release before
parent acknowledgement, including Undo and a failed post-acknowledgement page.
`IdentificationHistoryReviewLifecycleTests` covers automatic receipt refresh
with and without a revision change. These local checks do not by themselves
resolve the intermittent installed-simulator freeze recorded in completion412.

## November 14 — Insights menu presentation checks

The refined menu removes Review alternatives and Review decision from History
cards.
`IdentificationHistoryUITests/testHistoryPreviewRestoreAndUndoKeepBothEntries`
captures the Insights, Identification, current-card and older-card menus while
retaining the existing selection/Undo check. Alternatives are exercised after
returning to Identification by
`CandidateConfirmationUITests/testHistoryReturnToIdentificationConfirmsExactSavedCandidate`.
The two confirmation-Undo selectors in `scripts/config/ios-runtime-audit.json`
now target `testPrimaryConfirmationUndoFromCurrentHistoryCard` and
`testNamedConfirmationUndoFromCurrentHistoryCard`. These replace the retired
historical review-menu route; they do not claim noncurrent-card Undo coverage.
Existing domain ownership checks remain unchanged.

Fast preflight adds explicit coverage for the History card menu, Identification
summary, top toolbar and its collection menu, confidence sheet and confidence
action components at the existing 600-line ceiling. The banner presentation is
render-only; guarded callbacks remain in the confidence sheet. No limit or
release gate is relaxed.

## Local iOS Build Storage

Local command-line validation uses `scripts/local-ios-build.py`. Reusing a small
set of checkout-local paths avoids accumulating a fresh multi-gigabyte
DerivedData tree for every task. Xcode GUI builds retain Xcode's own DerivedData
location; CI retains its disposable runner-local paths.

```bash
# Compile shared test targets using the reusable simulator cache.
make ios-local-build ARGS='simulator -- build-for-testing -configuration Debug -destination "generic/platform=iOS Simulator"'

# Run tests against those build products on a disposable simulator.
make ios-local-test ARGS='test-without-building -configuration Debug -destination "platform=iOS Simulator,id=SIMULATOR_UDID" -only-testing:merianTests'

# Compile for a device without signing or distribution.
make ios-local-build ARGS='device -- build -configuration Release -destination "generic/platform=iOS"'

# Inspect storage, preview cleanup, then explicitly remove managed build outputs.
make ios-build-storage
make ios-clean-build-cache
make ios-clean-build-cache ARGS=--apply
```

Use `make ios-local-test` for routine simulator testing, including `test` when
compiling and running together. The supplied UDID identifies an installed iOS
device type and runtime. The runner creates a fresh device with those settings
and binds Xcode to that device for the run. It disables parallel simulator
cloning so it can account for every test process in that device. When Xcode
exits, including a test failure or handled interruption, the runner shuts down
and deletes the device it created. This removes its SQLite stores and temporary
fixtures after their processes stop, and retains the `.xcresult` and shared
build cache. The reference simulator and its drafts stay available for manual
review.

`make ios-local-build` with an explicit existing destination and Xcode's Test
action still run on the selected simulator. Use an existing test-only device
when a test or qualification needs state across invocations. An uncatchable
process kill can leave a `Merian Local Test` device in Xcode's simulator list.
The runner prints its unique name at creation so the device can be identified.

The complete target retains the three explicitly armed simulator controls:
`SharedMediaStageProbeTransportTests/testInvocationHandshake`,
`SharedMediaStageExitProbeTests/testNoSaveChildExit`, and
`SharedMediaStageExitProbeTests/testNoSaveReadback`. With all arming variables
absent they return inertly before probe file or store access. An ordinary
complete-suite pass verifies only this arming guard; it is **not** handshake or
process-exit qualification. Partial or malformed arming fails closed. The
complete CI target and its zero-skip predicate remain unchanged, as does the
runtime-audit manifest's zero-skip requirement. Qualification requires explicit
arming, a separately reviewed exact candidate and retained per-method evidence.
The special runner additionally requires its bound durable acknowledgement and
complete process-closure/readback evidence, so an inert pass cannot qualify the
control. Its expected child failure is never counted as a passing test.

The no-save control's test-only location anchor binds the private container and
probe-directory chain to held descriptor identities across child and reader
launches. A pathname change alone does not prove continuity. Relative fixture
paths require the same physical store file, parent, control and fixture roots
before SwiftData construction; identical content or SQLite UUID is insufficient.
`SharedMediaStageExitProbeLocationTests` covers directory rename, copied trees,
traversal/symlinks, identical-byte store replacement, and record publication
versus deleted-directory rejection. Directory device/inode/type remain exact;
positive directory link counts are recorded but may change as entries change. A
deleted directory's held descriptor may still have positive links. Fresh
no-follow capture must reject the missing path, and physical binding comparison
must reject a replacement at the same path while the original descriptor remains
open. Link counts alone do not establish named-entry continuity. Regular store
files still require exactly one link. These checks supplement rather than
qualify the separately armed process-closure control.

The corrected directory regression passed all fourteen safe checks. The later
host/native canonical-path regression and twelve-record Foundation byte oracle
passed, followed by all fifteen safe native checks. Native/production codecs and
strict byte equality remain unchanged; fixture digests cover original native
bytes. Host-only diagnostics also qualified explicit kqueue closure, exact
singleton exit86 failure-message parsing and bounded managed-log corroboration.
The sentinel is exactly one full nonce-marker line in a no-follow single-link
regular file whose identity, size and modification time remain stable. It is
corroboration only; the durable boundary, process watch and physical bindings
remain required.

`stage-exit-nosave07` established child closure but its separate full-owner
reader failed at `openApp` with `conflict`. It does not qualify the no-save
control or transaction-save atomicity. Preserve its failed XCResult and all
prior failures. Once held descriptors are released, an old attempt cannot be
resumed; any corrected candidate needs review and a new nonce. An ordinary
unarmed pass never substitutes for successful armed readback.

The focused profile/bootstrap checks qualified exact legacy receiving/release
snapshot bytes through both existing canonical encoders, explicit format
rejection, mixed-journal rejection and retained version-2 interruption recovery.
New version-3 journal profiles bind physical roots rather than the current
container pathname; copied/replaced roots and symlinks remain rejected by the
complete ownership chain. The new-format metadata is charged under unchanged
limits. Exact cap/cap+1 reservation arithmetic uses explicitly non-persisted
synthetic accounting input; real-owner tests independently derive and verify
below/above-cap inputs from authentic captured fixtures. At most 16 full
projections locate each adjacent legal-text crossing; validation errors abort
and actual persisted projections must match. Report each owner byte count
without claiming byte-exact owner inputs. Source implementation alone does not
qualify these gates, relocation or process-exit readback.

The reviewed correction subsequently passed `stage-exit-nosave08`: one expected
child exit/failure with positive closure, then one passing full-owner readback
with physical continuity. Its observation explicitly leaves save atomicity
unqualified. The new metadata test passed pure exact cap/cap+1 arithmetic and
independent authentic owner inputs at 1,048,533 admitted/replayed and 1,048,619
rejected unchanged, each bracketed within 16 projections. The earlier 69
profile/bootstrap invocations remain unchanged passing evidence; their whole run
retains its two failed old boundary cases. These are focused shared-checkout
results, not full-target, isolated-source, save-boundary or feature acceptance.
Retain all failed attempts; do not reclassify an expected child failure as a
passing test. Exact results and hashes are in
`.artifacts/native-app-capture-handoff-20261020/stage-exit-nosave08-*` and
`stage-profile-decomposition-focused01-*`.

| Location                                        | Ownership and retention                                                       |
| ----------------------------------------------- | ----------------------------------------------------------------------------- |
| `.build/local-ios/simulator`                    | Reusable simulator DerivedData; disposable after builds stop.                 |
| `.build/local-ios/device`                       | Reusable device DerivedData; disposable after builds stop.                    |
| `.build/local-ios/packages` and `package-cache` | Shared dependency downloads; preserved by cleanup.                            |
| `.build/local-ios/temporary`                    | Isolated DerivedData; automatically removed when its run exits.               |
| `.build/.local-ios.lock`                        | Advisory lock shared by wrapper builds and cleanup; never manually remove it. |
| `.artifacts/local-ios/*.xcresult`               | Historical result bundles, including failures; outside cache cleanup and Git. |

The wrapper serializes its builds and cleanup in one checkout. Do not point a
raw `xcodebuild` invocation or Xcode GUI build at these managed directories.
Stop all builds and quit Xcode before applying cleanup. Cleanup also checks for
any active `xcodebuild` process and fails closed when it cannot inspect process
state. That check cannot prevent someone starting an unmanaged build afterward;
the shared lock coordinates wrapper operations only.

Before starting Xcode, the wrapper reports free disk space, warns below 50 GiB,
and refuses a build below 20 GiB. These are local operating thresholds, not
guarantees that a particular build will fit. It owns output paths and signing
settings: simulator actions use local ad-hoc signing so Xcode packages the
runtime entitlements required for Keychain access, while device compilation
remains unsigned. Caller overrides of those settings, including SDK- or
configuration-qualified forms, are rejected. The wrapper refuses
archive/export/provisioning actions. Use Xcode Organizer for releases under the
existing release procedure.

Do not install a simulator build made with `CODE_SIGNING_ALLOWED=NO` for normal
app testing. An unreadable Keychain correctly triggers the startup recovery
barrier and can leave the app showing **Finishing Account Deletion** even when
deletion was never requested. Rebuild through this wrapper and install the
corrected app over the existing installation. A verified absence of a recovery
proof lets the existing startup logic clear only its lookup barrier. Do not
delete recovery markers, Keychain entries, or app data to bypass that check. See
the
[simulator signing incident](../incidents/2026-09-simulator-signing-recovery-loop.md)
for the reproduction and runtime evidence.

For a fresh DerivedData check, use `run --isolated simulator -- test ...` or
`make ios-local-build ARGS='--isolated simulator -- test ...'` with a concrete
destination. Isolation shares package downloads but creates temporary build
products and removes them on success, failure, or handled interruption. Use a
single `test` action when both compilation and execution must be isolated;
isolated `build-for-testing` deliberately does not leave products for a later
`test-without-building`. An uncatchable kill or machine crash can leave scratch
data; the normal managed cleanup removes that remainder after builds stop.

Cache cleanup previews by default and requires `--apply` for deletion. It only
removes the managed simulator, device, and temporary directories, rejects
symlinked managed paths, and preserves packages, reports, archives, source, and
all older `.build` folders. Legacy task directories require individual review;
their names alone do not establish that every file is disposable. The storage
report includes the largest older build folders and historical reports without
deleting them. Keep reports only while needed for diagnosis or reviewed release
evidence; historical logs and results cannot be regenerated. A future test run
creates new evidence for that run, not a replacement for the old result.

Run `make test-ios-local-build` for disposable-fixture tests of cache reuse,
isolation cleanup, evidence retention, low-space refusal, process inspection,
exclusive locking, symlink boundaries, ad-hoc simulator signing, unsigned device
compilation, and qualified build-setting override rejection. The complete
`make test-ios-ci-tooling` gate includes this suite; Python iOS tooling changes
also trigger the iOS scope detector.

## Automated runtime acceptance and performance audit

### Analysis/History storage responsiveness acceptance

The November 7 user acceptance requirement (HQ-232 in the current findings
register) includes checking and fixing demonstrated responsiveness/scaling
impact of repeated native storage audits before the manual-testing handoff.
Retained native230 Debug simulator profiles locate MainActor
`appReceivingQuery → inspectApp → ScopedAudit → header → CleanGraph.pending →
TerminalScan`
work. They identify a production-path hotspot, not a measured Release-device
regression; neither the twenty-hour suite nor the instrumented fixture duration
is a phone-latency claim.

At a safe checkpoint before the next complete regression, use the existing
`SharedMediaNativeAllocationStatusRecoveryTests/allocationStatusAuditMeasurementsPreserveSavedAttempt()`
and
`SharedMediaNativeReceivingTerminalReaderTests/pagesHistoricalTerminalsWithoutCreatingPendingPackages()`
measurements on the same local runtime/configuration. Reuse InspectionTrace and
its component/checkpoint counters. Independently review any production audit
optimization for concurrency/security and compare focused before/after results.
Preserve all selectors, parameter rows, assertions, real durable storage, cold
reopen, source media and race/resource cases. Keep cancellation/account/session/
generation fences, dirty-context and same-revision corruption detection, exact
store/root/file identities, post-await/post-save validation, bounded paging and
crash/recovery protections. Inventory revision alone cannot justify caching or
skipping a check. Do not introduce blanket parallelism, mocks in place of
durable coverage, smaller matrices or an unchanged full diagnostic rerun. If
bounded local work demonstrates no safe benefit, retain the hotspot and continue
implementation; this does not waive final responsiveness acceptance.

Integrated qualification must measure production-like Release/device behavior
for initial submission, saved/history loading, explicit recovery/status refresh,
reanalysis and applicable cleanup/navigation/dismissal. Include small and
realistically larger retained histories, bounded pending-package limits, and
cold/warm entry. Record exact build/environment, workload sizes, action/phase
latency distributions and main-thread stalls using existing tools. Apply
existing product performance requirements and report observed responsiveness; do
not invent a universal wall-clock threshold. No live provider calls are needed
merely to benchmark storage. Fix demonstrated material UI stalls or pathological
history-size scaling and remeasure before final acceptance. Faster simulator
tests alone do not close the requirement. Device installation or profiling that
needs separate authority follows the existing
[qualification packet and target controls](24-identification-history-device-review.md);
pending device evidence must stay explicit.

The acceptance selector manifest is
[`scripts/config/ios-runtime-audit.json`](../../scripts/config/ios-runtime-audit.json).
It reuses the owning unit suites and the existing Debug UI seeds. Do not copy
those behaviors into another fixture framework. The local build wrapper owns one
exclusive cache lease across package resolution, a generic Simulator
`build-for-testing`, acceptance, UI acceptance, and separate performance runs:

```bash
# Obtain a real available Simulator destination; failure means runtime is blocked.
destination="$(bash scripts/select-ios-simulator-destination.sh)"
make ios-local-build ARGS="audit --destination '$destination' --environment-label 'local-hardware-description'"

# Compare with a reviewed baseline captured on the same hardware/runtime.
make ios-local-build ARGS="audit --destination '$destination' --environment-label 'local-hardware-description' --baseline scripts/config/ios-performance-baseline.json"
```

The wrapper resolves only the checked-in package versions, refuses a changed
lockfile, retains the existing disk/process preflight, and never runs stale test
products after compilation fails. Every test phase uses `test-without-building`.
A behavioral failure stays failed while subsequent phases collect diagnostic
evidence. Cancellation still terminates the child process group before releasing
the cache lock. This focused audit supplements the complete `merianTests` gate;
it does not replace it or authorize a release.

### Test ownership and selector matrix

Every selector below has the `merianTests/` prefix unless marked UI. The
manifest is executable and retains each suite's source owner and XCResult
display alias. The evidence validator rejects failed, skipped, empty, or missing
selected suites and requires each selected UI/benchmark case. Source assertions
here cover only selector ownership and build/tooling contracts.

| Behavior                                                             | Existing or new owner                                                                                                                                                                             |
| -------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Capture admission, cancellation, durable enqueue and failure cleanup | `CaptureWorkspaceViewModelRefinementTests`, `CaptureAdmissionTests`, `CaptureScanOperationStateTests`                                                                                             |
| Context grace and bounded retry                                      | `CaptureSubmissionEnvironmentContextGraceTests`, `CaptureSubmissionDeferredContextServiceTests`                                                                                                   |
| Live dispatch, completion, cancellation and generation fences        | `InferenceLivePipelineCoordinatorTests`, `InferenceLivePipelineDurableVisualTests`, `InferenceLiveResultServiceTests`, `InferenceLiveRecoveryIntegrationTests`                                    |
| Durable claims, recovery, duplicate records and restart              | `InferenceLifecyclePersistenceTests`, `LiveCaptureLifecycleTests`, `BackgroundInferenceCompletionTests`, `InferenceReplayTests`, `DiskBackedInferenceAcceptanceTests`                             |
| Insight restoration, media continuity and dismissal                  | `InsightQueuedHandoffTests`, `InsightShellLifecycleTests`, new disk-backed acceptance; six exact UI cases in the manifest                                                                         |
| Resource admission and task ownership                                | `MediaStagingBudgetTests`, `AsyncPermitPoolTests`, `InferenceEngineTests` (including backlog cap and Auth hydration/write drains)                                                                 |
| Startup and V50/V51/V52/V53 compatibility                            | `ModelContainerBootstrapperTests`, `ModelStoreRecoveryCoordinatorTests`, `MigrationPlanTests`                                                                                                     |
| Secondary product and account transitions                            | `OnboardingViewModelTests`, `OnboardingConsentRecoveryTests`, `ExploreFeedViewModelTests`, `AuthLocalSignOutCoordinatorTests`, `AuthSessionLifecycleCoordinatorTests`, `OfflineJobSchedulerTests` |

The new disk-backed test closes and reopens a private SQLite store, reconciles
an interrupted inference, rejects the old generation, races two finalization
contexts, and binds the resulting record to Insight. It preserves the production
split: finalization writes the record, while terminal delivery owns queue
retirement. It explicitly checks the retained queue row; it does **not** claim
to exercise URLSession replay, queue deletion, funding settlement or
publication. The visual-pipeline regressions verify that a completed attempt
cannot dispatch or publish twice, and that cancellation during a suspended
persistence callback prevents late presentation, notification, hydration and
milestone effects.

Debug test execution also isolates the Supabase SDK's Auth storage per client
through `MerianSupabaseClientFactory`. A UI launch cannot adopt a session left
in the simulator Keychain by an earlier run. Tests install synthetic sessions
explicitly where needed; normal Debug launches and Release retain persistent
Keychain storage. `HistoricalSyncCloudClientTests` verifies the storage round
trip, removal and isolation between clients. The UI launcher gives its Keychain
test shim a distinct UUID namespace per scenario, retained when that same
`XCUIApplication` relaunches. This prevents unit-test library ownership and
recovery markers from blocking unrelated UI fixtures.

The formerly unconditionally skipped Photos-based background UI test is replaced
by `testBackgroundInterruptionPreservesQueuedAudioInsight`, which uses the
existing synthetic audio seed, waits for actual background/foreground state and
checks the exact scan/audio identity across dismissal and reopening. The UI seed
uses an in-memory store: this is interruption coverage, not disk relaunch proof.

### Benchmark methodology and supported metrics

`merianPerformanceTests` is a separate unit bundle. The ordinary compiled CI
gate builds it alongside the app and unit bundle in the unit job. The
independent UI job builds and executes with the generated `MerianCIUI` scheme,
whose Debug test action contains only `merianUITests`. The ordinary `Merian`
scheme retains all three test bundles: `-only-testing` limits execution but does
not remove its other testables from `build-for-testing`. The separate UI scheme
avoids compiling unit and performance bundles again under the UI compile budget.
All six UI smoke selectors, simulator boot checks, exact source/toolchain checks
and deadlines remain required. Complete-unit execution still selects every
ordinary `merianTests` method through the compiled inventory and shard
aggregate. The audit selects benchmarks separately from acceptance; use explicit
selectors when running acceptance from the command line. UI benchmarks live in
`RuntimePerformanceTests` and reuse `UITestAppLauncher`; no new production Debug
arguments or services are introduced.

| Benchmark                                                      | Measurement and scope                                                                                                                                                                                                   |
| -------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `PersistencePerformanceTests/testDurableQueueCommit`           | Clock, process CPU and memory for real SQLite queue/job insertion and save. Verification and cleanup are outside timing; each iteration uses a fresh context and empty queue. This excludes capture encoding.           |
| `PersistencePerformanceTests/testLargeLibraryScalarHydration`  | Clock, CPU and memory for 1,000 records' scalar media hydration with a fresh context per sample.                                                                                                                        |
| `PersistencePerformanceTests/testLargeOfflineQueueProjection`  | Clock, CPU and memory for 1,000 queue-row snapshots. This does not measure provider throughput.                                                                                                                         |
| `MediaPerformanceTests/testRepeatedBoundedImageDecode`         | Clock, CPU and memory across 20 real ImageIO decodes per sample, using a synthetic 4,032 × 3,024 image and 512-pixel bound.                                                                                             |
| `MediaPerformanceTests/testAudioVideoFileAdmission`            | Clock, CPU and memory for 100 file-backed budget validations over two 1 MiB sparse files and the shared one-second PCM WAV fixture. This is metadata admission, not WAV/MP4 decoding or playback.                       |
| `MediaPerformanceTests/testInferenceResponseMapping`           | Clock, CPU and memory for 100 synthetic response decodes and domain mappings; excludes provider time and async persistence.                                                                                             |
| `RuntimePerformanceTests/testProcessColdLaunch`                | XCTest launch-until-responsive after process termination; simulator caches/app state stay warm. This is not first-install or post-reboot launch.                                                                        |
| `RuntimePerformanceTests/testWarmForeground`                   | Clock and app CPU for background-to-active return in the existing process.                                                                                                                                              |
| `RuntimePerformanceTests/testRepeatedAudioInsightPresentation` | Clock, app CPU/memory, and iOS 26+ hitch metrics for repeated seeded Insight opening and audio-control hydration. Dismissal occurs between measured samples.                                                            |
| `RuntimePerformanceTests/testProtectedChatProofRefresh`        | Clock, app CPU and memory for freshly seeded durable staging, synthetic no-admission proof and explicit refresh close. Setup/reopening are outside timing; report-only, not retained-heap, provider or device evidence. |

Each benchmark requests ten XCTest iterations; the audit requests three test
iterations, retaining raw samples, count, mean, median, sample standard
deviation, coefficient of variation, min and max. Inspect the actual exported
count rather than assuming the requested samples were collected. XCResult is the
authority for each metric's identifier and unit. Memory metrics expose XCTest's
footprint measurements, not a heap leak diagnosis. Hitch measurements expose UI
hitches, not every possible main-thread stall. Measurements use Debug, without
sanitizer or coverage changes; do not compare them with Release/device numbers.

The app already logs capture tap, durable commit, context grace, dispatch,
response/persistence and first render durations. Those are log boundaries, not
signposts. The new benchmarks do not pretend to convert those logs into measured
end-to-end capture-to-stage, stage-to-dispatch or first-render latency. Device
Instruments traces and a fully composed injected pipeline remain required for
those intervals and for image/audio/video peak-memory attribution.

### Baseline creation, update and CI policy

No numerical baseline is checked in until real repeated runs exist. A missing
baseline is reported as pending, never as zero latency or a passing regression
comparison. To establish one:

1. Use a quiet runner with a recorded hardware label, fixed Simulator model and
   runtime, Xcode version, host OS, Debug configuration and the same workload.
   Disable concurrent test runs; the wrapper disables parallel XCTest execution.
2. Run the audit on a reviewed candidate. Retain its XCResult, `audit.json`,
   source fingerprint, dirty-tree flag, and simulator identity. Keep at least 30
   raw samples per metric; investigate high variance before adopting a baseline.
3. Repeat the run to check reproducibility. Review the measured workload and
   correctness results, then copy the approved `audit.json` to
   `scripts/config/ios-performance-baseline.json`. Commit the evidence reference
   and reason with that baseline. Do not invent numbers or lower a budget to
   hide a regression. Rebaseline intentionally after a toolchain, runtime,
   hardware or workload change, keeping the previous evidence.
4. Supply `--baseline` locally. The manually dispatched **iOS Runtime Audit**
   workflow automatically loads that checked-in file when present. Stable
   model/runtime/toolchain/host metadata must match; simulator UDIDs remain
   evidence only. Never pool measurements from different device/configuration
   identities. Hardware labels must distinguish otherwise identical hosts.

Behavioral failures, missing cases, unreadable results, malformed baselines and
incompatible environments fail the audit. Timing/CPU/memory values are
**report-only** on shared hosted runners. The report marks an increase for
review only when the mean increases by more than both 20% and three combined
standard errors, with at least 30 samples on each side. This is a screening
heuristic, not a statistically independent or hardware-stable release threshold.
CV above 15% is flagged; missing/new metrics are visible. Existing deterministic
byte/count, retry/generation, image-size and retained-task caps remain CI-gated.
Do not add absolute millisecond/RSS gates until dedicated-runner stability is
established.

### Evidence, triage and remaining coverage

The wrapper retains `.artifacts/local-ios/<uuid>.xcresult` and
`.artifacts/local-ios/audit-<uuid>/{audit.json,summary.md}` plus each successful
phase's exported summary, test tree and metrics. Build and test failures retain
their XCResult; a failed preflight has only its explicit failure report. The
manual CI workflow uploads this directory for 14 days even after failure. The
existing complete-unit and six critical UI gates remain required for iOS
release.

Start with `summary.md`, identify the failing phase and open its XCResult in
Xcode. Check the exact case and error before using the console log. Compare
matching environments and raw distributions before investigating a performance
warning. A large-library or media regression should be profiled with Allocations
and Time Profiler; use Animation Hitches for UI intervals. The wrapper's cache
cleanup preserves all evidence. SQLite fixtures deliberately retain temporary
WAL files until the test process exits to avoid Core Data vnode traps; remove
leftover temporary fixtures only after Simulator/test processes stop.

The local staged-photo terminal, sign-out drain and duplicate-callback
composition is covered by `CaptureTerminalAcceptanceTests`. Its audio method
covers ordinary audio submission with optional text, queue-owned WAV
preservation, actual result finalization, retained media, completed Insight
binding and once-only publication. The responses are synthetic. Coverage and
remaining physical boundaries are detailed in the
[runtime quality guide](18-ios-runtime-quality-and-benchmarking.md). Injected
partial-file/save failure across the composed all-media journey and
production-bootstrap V50 plan selection through an injected store URL remain
separate integration gaps. Onboarding and Explore have selected behavioral
suites but lack complete hermetic UI flows. Physical devices are required for
camera, microphone, video codec/playback peak memory, thermal throttling, OS
background transfer/process termination, first-install cold launch, actual
main-thread stalls and sustained full-flow retained-memory growth. Simulator
measurements cannot establish those outcomes or a provider/network performance
baseline.

## Compiled iOS CI Gate

`.github/workflows/ios-build-and-test.yml` is the authoritative compiled
verification gate for iOS changes. It reports a stable
`iOS Build and Test / Production readiness` check on main pushes and optional
pull requests. This exact-SHA hosted result is one release prerequisite, not
complete app acceptance. The repository permits ordinary main development; the
consolidation packet separately requires its scoped prerequisites before merge.
A fail-closed scope job starts the macOS work for:

> **Current consent candidate:** the former Terms-link compile defect and
> foreground-replay consent fixture are fixed and no longer active blockers.
> Account synchronization now also performs its identity check inside the final
> merge before any ledger or analytics mutation. Provider authorization now
> resolves the all-version stream head before disclosure compatibility, so an
> older-disclosure head revocation cannot be hidden by a current-version grant.
> Require a new hosted run on the unchanged candidate SHA; older totals and
> local runs are diagnostic history, not release evidence. See the
> [production consent readiness record](../legal/production-consent-readiness-2026-08-03.md).

- anything under `apps/ios/` or the embedded companion under `apps/watch/`;
- either generated Xcode project, `project.yml`, tracked build configuration,
  SwiftLint configuration, or iOS build scripts;
- every merge-queue commit and every manual dispatch.

For a release candidate whose final commits contain only backend, catalog-test,
or documentation changes after the last iOS input, manually dispatch this
workflow against the final exact SHA. Confirm the scope reason records a manual
dispatch and all three macOS jobs run. A successful scope-only result is valid
changed-file reporting, but it is not compiled iOS release evidence and cannot
replace the ordinary hosted unit suites, all six critical scan UI smokes, and
Release-archive gate. Dedicated integration remains separately qualified.

Do not replace that design with workflow-level pull-request path filters. GitHub
does not report a completed required check when an entire workflow is skipped by
path filtering. The in-workflow scope job also avoids GitHub's path-filter
changed-file ceiling and treats an unresolved event range as in-scope rather
than silently skipping verification.

Two independent arm64 `xcode-27` jobs require Xcode 27.0 build `27A266a` and use
the checked-in `Package.resolved` file. Startup Safety and Runtime Audit require
the same exact compiler. Version and build checks reject beta or unexpected
compilers even when a runner path alias looks correct. Package cache keys
include `runner.arch`, version, and build; the runtime-audit environment label
is `github-xcode-27-arm64-27A266a`, so older performance baselines cannot
silently apply.

The hosted `xcode-27` pool can serve different images during rollout. A compiler
mismatch stops verification before archiving, even if another job received the
reviewed build. A missing archive log in this situation is a setup failure, not
an archive compiler failure. The archive failure summary includes the required
and observed compiler versions when available. For a toolchain-only failure,
rerun the affected job after a runner with `27A266a` is available. A code or
test fix requires a fresh full workflow on the new candidate SHA. Do not relax
the exact-build check or reuse an archive from another SHA. A successful unit
job alone does not establish production readiness.

The Foundation Models adapter now compiles in all these lanes. Its
`AppleFoundationVisualCueProviderTests` requires an iOS 27 destination; the
complete-unit and runtime-audit evidence checks reject skipped tests. The
runtime manifest includes that parser suite, `LocalVisualAnalysisTests`, and
`FeatureFlagsTests`. Project Guardrails runs its portable tooling checks for
runtime workflow, manifest, and parser/tooling changes on both pull requests and
main pushes. Visual observations are enabled by default; Debug Settings →
Feature Flags → **On-device visual observations** supports disabled-state
comparison testing. The
[validation checklist](../system-architecture/04-ai-engineering.md#stable-toolchain-activation-checklist)
tracks outstanding hosted and device evidence. Checkout, Swift package caching,
and artifact retention use reviewed, immutable action commits whose current
major versions run on Node.js 24. The portable workflow contract pins those
exact commits so a downgrade cannot silently restore a deprecated action
runtime.

A Dependabot pull request that crosses an action major is expected to stop at
this guardrail even when its commit SHA is valid. Review the upstream release,
including its runtime and runner requirements and any security changes; update
every use to one immutable commit with its matching inline release comment; then
advance the reviewed major in `scripts/test-ios-build-and-test-workflow.sh`. Do
not relax commit pinning or accept a floating action tag to make the upgrade
pass.

### Staged Foundation visual-cue validation

The canonical
[AI contract and activation checklist](../system-architecture/04-ai-engineering.md#stable-xcode-27-foundation-models-milestone)
own provider eligibility, cancellation, privacy, and the production gate. On
stable Xcode 27, run the focused regression matrix against a concrete iOS 27
Simulator destination using the checkout-local build wrapper. Replace
`IOS27_SIMULATOR_UDID` with an available iOS 27 Simulator; an older runtime
cannot validate the parser suite.

```bash
make ios-local-build ARGS='simulator -- test -configuration Debug -destination "platform=iOS Simulator,id=IOS27_SIMULATOR_UDID" -only-testing:merianTests/AppleFoundationVisualCueProviderTests -only-testing:merianTests/LocalVisualAnalysisTests -only-testing:merianTests/FeatureFlagsTests'
```

| Suite                                   | Evidence supplied                                                                                                                                                                                                                                                                                    |
| --------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `AppleFoundationVisualCueProviderTests` | Real `GeneratedContent` parsing and schema construction: incomplete cue objects, completed objects inside unfinished arrays, malformed fields, stable indices, six-cue bounds, and downstream identity filtering. Requires Swift 6.4 and iOS 27; does not invoke the model.                          |
| `LocalVisualAnalysisTests`              | Request-body admission, fallback and exact-attempt publication fences, explicit producer cancellation on early consumer exit or the sixth accepted cue, and power/thermal notifications cancelling a silent stream without restarting that attempt. Uses injected providers and runtime eligibility. |
| `FeatureFlagsTests`                     | Production default is on and overrides apply only in Debug.                                                                                                                                                                                                                                          |

Confirm every selected suite appears and executes in the XCResult; a successful
command with a missing or skipped parser suite is not acceptance. Retain
evidence outside `.build` using the
[local storage procedure](#local-ios-build-storage). Also run the complete unit
target and required critical UI suite. The existing
`merianUITests/merianUITests/testAnalyzingPillProgressesWithoutEscapingAccessibilityWindow`
smoke uses deterministic seeded phrases; it validates presentation, not real
Foundation inference.

The silent-stream thermal and power regressions require cancellation without a
provider snapshot or explicit fixture finish. Cancellation invokes the producer
callback directly through a task cancellation handler, while normal and early
consumer exits retain their scope-exit fallback. Do not replace this regression
with a yielded snapshot or relax it by finishing the fixture first.

Physical-device acceptance requires an Apple Intelligence-capable iOS 27 device
with stable Xcode 27 and **On-device visual observations** enabled in Debug
Settings → Feature Flags. Record the exact source revision, device, OS/compiler
versions, flag/model state, and observations without retaining scan images,
model text, or personal data in evidence.

| Device scenario                                                                                               | Required observation                                                                                                                                                             |
| ------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Flag disabled, unsupported OS/device, or model unavailable/not ready                                          | Existing generic, Vision, and deterministic visual-trait fallback remains available; no Foundation stream starts.                                                                |
| Eligible visual scan                                                                                          | Gemini upload precedes model admission; at most six complete, unique, valid cues appear without delaying the final result.                                                       |
| Low Power Mode or serious/critical thermal state, including before the first model snapshot                   | Model work stops or is skipped; fallback remains, and eligibility recovery does not restart the same attempt. Measure actual hardware cancellation and resource cost.            |
| App deactivation, Insight dismissal, scan replacement, Auth transition, or Gemini completion                  | Local work stops and late output cannot publish to the retired presentation. Durable inference follows its existing lifecycle contract.                                          |
| Images with embedded instructions, ambiguous traits, or common/scientific names absent from Vision candidates | Cues remain visible-trait wording without identities or invented features. The token filter alone cannot establish this; adversarial model evaluation is required.               |
| Repeated scans                                                                                                | Record latency, memory, and thermal behavior, including model readiness changes and cancellation. No physical-model performance baseline is established by parser or mock tests. |

On September 17, 2026, local unsigned Debug `build-for-testing` passed with
stable Xcode 27.0 (27A266a), Swift 6.4, and the iOS 27 SDK. All 50 tests in the
three focused suites then passed on the iOS 27 iPhone 18 Pro Simulator,
including the real `GeneratedContent` parser cases. Expanded build permissions
resolved the earlier process-inspection and CoreSimulator restrictions.
Compilation caught two missing Debug settings switch cases for the new flag and
unsupported suite-level availability annotations; the passing run includes both
fixes.

The local working-tree build evidence is
`.artifacts/local-ios/fcc6125477a4418e8fde777b882cd947.xcresult`; focused
execution evidence is
`.artifacts/local-ios/e7b32c92bc9544c29f6fddc38a3a29a5.xcresult`. Project
generation, source membership, and portable iOS CI-tooling checks also passed.
The subsequent Xcode 27 migration passed all 4,034 unit tests before the manual
fixture correction described below. The unsigned generic-device Release build
also passed, including the watch app and extensions; its result is
`.artifacts/local-ios/692ba88ffa6a46b2bfe724a149639f47.xcresult`. That build is
not a signed archive or a distribution artifact.

The critical analyzing-pill smoke exposed a Debug fixture lifecycle defect:
inactive/background callbacks discarded a manual presentation because it had no
cadence timer. The coordinator now preserves its exact current manual context,
ignores advances while inactive, and resumes without starting a timer. The
unchanged analyzing-pill UI assertion and all 51 focused tests, including
`manualProgressionSurvivesInactivityWithoutStartingCadence`, passed after the
fix. That combined run is
`.artifacts/local-ios/23f6c927ac094698a7d9177d30f26690.xcresult`; it is not an
overall passing UI gate because the queued-audio case intermittently lacked its
completed-result bottom toolbar. The audio case subsequently reported a pass in
isolation, but Xcode stalled while finalizing its test log and was stopped; the
incomplete result bundle is not acceptance evidence.

After restarting the simulator, the final combined iOS 27 run passed all 4,035
unit tests and all four critical scan UI cases, with zero failures or skips. The
completed result is
`.artifacts/local-ios/58dc33b792894c9f84874b7b9dda8b17.xcresult`. The earlier
audio-toolbar failure remains recorded above as intermittent evidence; the
passing rerun does not establish its cause or a toolbar-specific fix.

The same Xcode 27-built binary also passed 44 local-analysis/feature-flag tests
and the analyzing-pill UI smoke on the iOS 26 simulator, with zero failures or
skips. Its compatibility evidence is
`.artifacts/local-ios/8764e9aa383f4b518b3649d07357c53a.xcresult`; this does not
establish execution on the minimum iOS 17.2 runtime. The result audit also
corrected the stale `CaptureWorkspaceSubmissionTests` selector to the actual
`CaptureWorkspaceViewModelRefinementTests` XCTest class. Portable manifest
checks now require each selected suite to be declared or extended in its owner
source. The final iOS 27 result satisfies every acceptance selection in the
manifest and all four critical UI selections.

This is not a complete runtime audit: its additional background-interruption UI
case and performance phases were not run. The four UI cases above are the
required main Build and Test workflow gate; the runtime-audit manifest retains
its fifth UI case.

These are local candidate checks, not hosted exact-SHA release evidence. A
Release archive, minimum-OS execution, physical-device acceptance, and the
hosted stable-Xcode-27 matrix remain unrun for this staged change. The
production flag is enabled as explicitly requested on September 17, 2026; these
unrun checks remain validation gaps, not a default-off gate. The migration
results above predate this default change. After enabling the default, a fresh
Debug build and all 51 tests in the three focused Foundation/local-analysis/flag
suites passed with zero failures or skips. The enabled-default evidence is
`.artifacts/local-ios/841500e91fbd434cbd5c49f037d77566.xcresult`. The flag suite
now verifies default-on behavior and that only Debug can persist a disabled
override; the complete unit/UI and Release build results above were not rerun
for this flag-only change.

### Privacy Manifest Validation

The app privacy declaration has three independent evidence layers:

1. The portable project guardrail parses
   `apps/ios/Merian/Configuration/PrivacyInfo.xcprivacy`, requires the exact
   reviewed collected-data and required-reason declarations, and proves the
   generated `Merian` target includes it exactly once in Resources.
2. The current-SHA Release archive requires `Merian.app/PrivacyInfo.xcprivacy`
   at the application-bundle root, validates the bundled copy, and records
   `privacy_manifest_valid: true` in archive evidence.
3. The exported-IPA validator requires exactly one
   `Payload/Merian.app/PrivacyInfo.xcprivacy`, validates the extracted plist,
   and rejects a missing, misplaced, malformed, tracking-enabled, or drifted
   declaration.

Run the source and adversarial fixtures with:

```bash
make validate-ios-privacy-manifest
make test-ios-ci-tooling
```

The fixtures cover malformed plists, unexpected keys, missing or duplicate
categories, tracking drift, wrong linking or purpose values, wrong
required-reason codes, missing archive resources, and invalid IPA placement.
These checks establish source and bundle integrity. They do not aggregate SDK
manifests or approve App Store privacy answers. Before release promotion, use
the signed Organizer archive to generate and review Xcode's aggregate privacy
report under the
[iOS App Privacy Manifest Contract](./16-ios-privacy-manifest.md).

### Transport Security Validation

Transport security has the same three evidence layers:

1. `make validate-ios-transport-security` parses the tracked main-app plist,
   rejects every broad/media/web/local/domain ATS exception, and permits only a
   credential-free HTTPS `SUPABASE_URL` or the tracked build-setting
   placeholder.
2. The current-SHA Release archive validator parses the final
   `Merian.app/Info.plist`, rejects unresolved settings and exceptions, and
   records `transport_security: "ats-default"` only after that check passes.
3. The exported-IPA validator repeats the check against the final
   `Payload/Merian.app/Info.plist`.

Run the source and adversarial fixtures with:

```bash
make validate-ios-transport-security
make test-ios-transport-security
```

The Swift suites independently prove `SecureTransportPolicy` rejects HTTP,
non-network schemes, credentials, and missing hosts, while preserving HTTPS and
app-owned local files. The loader fixture verifies rejection happens before an
HTTP request is dispatched. See the
[iOS App Transport Security Contract](./17-ios-transport-security.md).

1. **Hosted iOS unit tests** is the ordinary-suite aggregate for a single
   exact-SHA compiled unit product. A build job resolves only locked package
   versions, verifies generated-project source membership, and compiles the app,
   unit and performance bundles into Xcode's portable `.xctestproducts` format.
   Xcode enumerates the complete `merianTests` target. The planner retains the
   existing opt-in `SharedMediaNativeLiteralRecoveryTests` method in a separate
   integration classification and assigns all other whole suites to at most
   sixteen isolated runner/simulator jobs. That integration requires an owned
   disposable SQL bridge and has its own qualification record; an unarmed skip
   never qualifies it. No other method may leave the hosted partition. Each
   shard runs serially, with Xcode process-level parallel testing disabled. The
   aggregate reconciles every ordinary compiled method exactly once, checks all
   parameter leaves, and applies the unchanged critical-result validator to the
   raw shard trees. The candidate lane pins the observed arm64 iOS 27.2 build
   `24B8117` on an iPhone 18 Pro, guest model `iPhone19,2`, in
   `scripts/ios-unit-shards.py`. The Debug transport guard admits that exact
   tuple for requalification while preserving its previous measured tuple and
   every test/session/receiver guard. Identity observation does not qualify
   transport resources or full coverage; both focused and ordinary native gates
   below remain mandatory. Dedicated integration and app acceptance remain
   separately scoped requirements.

   `discover-ios27-simulator.py --prepare-only` requires the uniquely installed
   matching runtime and supported device type on a disposable GitHub-hosted
   runner, waits for that runtime's cache, creates a fresh owned simulator and
   boots it. It neither installs a fallback nor injects identity values.
   Preparation takes at most twenty minutes, including ten for cache readiness
   and five for boot. Preparation alone cannot qualify a simulator.

   After compilation, the builder launches the single
   `SimulatorRuntimeIdentityTests` case through Xcode. Every shard repeats that
   probe on its own owned simulator using its verified transferred product. Each
   ten-minute probe must produce exactly one passed, unskipped XCTest result and
   one bounded identity attachment. The five-minute verifier binds the case,
   guest runtime/build, device UUID, architecture, configuration, source SHA and
   run/attempt. Console text never supplies identity. The resulting observation
   receipt remains `qualified: false` and `release_eligible: false`; hosted-unit
   reconciliation additionally requires its exact pinned tuple. Each job retains
   the probe's native evidence.

   The builder enumerates every compiled unit method, requires all seven iOS 27
   Foundation parser methods, packs the product and records its SHA-256 in an
   immutable plan. It then verifies and unpacks that same archive into a fresh
   directory for focused requalification. Every compiled method in
   `PinnedPhotoUploadTaskTests`, `CaptureNativePhotoRoleAllocationTests` and
   `AppleFoundationVisualCueProviderTests` must pass. The resource success and
   cancellation method must have two argument leaves; the frozen-capture
   transition method seven; the first-original-PUT method three. These exact
   counts, unique argument identities and zero skips are also enforced when
   those methods execute in the full shards. Resource assertions and the
   session-drain fence remain unchanged.

   Focused evidence includes the full and selected inventories, native summary
   and tree, identity receipt, plan and product digests. Only after the focused
   gate passes can the build job publish products for shard execution. The
   aggregate downloads the focused artifact by its exact build output ID and
   recomputes its receipt against the same plan before reconciling every shard
   and the unchanged critical-result validator. Focused success never replaces
   complete target coverage.

   The builder has a 340-minute job limit, including a 90-minute compilation
   limit and a 120-minute focused-test limit. Its explicit step ceilings total
   320 minutes, preserving twenty minutes for orchestration and finalization. A
   verified fresh unit build took 67 minutes 42 seconds; the compilation
   allowance accommodates that observation without extending any test deadline.
   The historical Capture suite scheduling evidence is 4,429 seconds; a
   thirty-minute focused limit would undercut that evidence. Each shard retains
   its 240-minute test limit inside a 350-minute job, including its own identity
   check and evidence retention. Aggregate reconciliation has fifteen minutes.
   These are ceilings, not performance claims. At most four of the sixteen
   whole-suite shards run concurrently. UI and archive gates remain independent.

   The required iOS 27 Foundation parser coverage uses the pinned iOS 27.2
   runtime above. Earlier iOS 26.5 installation experiments and runtime
   discovery observations are historical diagnostic evidence, not required
   workflows or substitutes for complete native validation. The retained
   simulator helper provides shared bounded process utilities; its legacy
   preparation path does not qualify the ordinary iOS 27.2 workflow.

   Every suite and parameterized method stays intact, with unchanged resource
   guards and assertions. The
   [complete-unit sharding contract](#complete-unit-sharding-contract) defines
   artifact provenance, coverage checks, process-isolation limits and reruns. UI
   and archive validation remain independent gates. The result gate fails if
   Xcode returns success without a `Passed` result, a non-empty test run, zero
   skipped tests, an exact passed/total count match, and at least one passed
   test case from each critical concurrency boundary: `CameraManagerTests`,
   `InferenceEngineTests`, `OfflineQueueManagerTests`, and
   `SyncStateManagerTests`. It also fails closed unless the structured test tree
   contains exactly one matching passed suite for each critical boundary and
   reports every named scan-flow regression exactly once under exactly one
   matching passed suite as `Passed`. A duplicate matching suite, duplicate
   protected case, or failed-suite/passed-child contradiction is invalid
   evidence. The current validator protects 98 exact cases. Twenty-seven were
   added by the joined scan-reliability follow-up. Eleven more form the
   live-connectivity follow-up: nine engine-level ownership, presentation, and
   exact-generation recovery fences plus two network-client replay-policy
   controls. The former consolidated pre-queue admission declaration is now
   three exact Core Data Offline Sync cases:
   `connectivityFailuresSelectQueueOnlyAdmission`,
   `authenticationAndTrustFailuresRemainFailClosed`, and
   `secureTransportFailuresUseOnlyDurableRecovery`. They separately protect the
   reviewed queue-only connectivity codes and wrapper bound, the
   authentication/certificate veto, and the broader post-durability secure-
   transport recovery boundary. Capture Shell protects automatic single-capture
   chrome with `automaticSingleCaptureFencesTheIdentifyTray`: pending automatic
   ownership suppresses `ActiveScanToolbar`, a failed attempt restores the
   staged retry toolbar, explicit confirmation preserves the toolbar, and
   clearing the staged buffer clears the suppression. The separate
   `requiredCropStateFencesCaptureChromeBeforePresentation` case requires a
   pending required crop to suppress capture chrome before the crop cover is
   mounted. The XCTest gallery-flow coverage verifies that runtime ownership.
   The iOS workflow source contract separately requires native leading/trailing
   crop toolbar placements and rejects manual `GeometryProxy.safeAreaInsets.top`
   or `.safeAreaPadding(.top, ...)` positioning, whose zero-inset context caused
   controls to overlap the status bar. It also rejects a workspace-owned crop
   transition shield or persistent transition-state flag and requires the crop
   confirmation button to use the accent tint instead of an illegible white
   prominent fill. One final Shell case protects pre-import admission:
   `exhaustedImageImportAdmissionBlocksBeforePickerAndCrop` requires a valid
   server denial to reach the paywall with no staged image or crop state, while
   proving the prospective single-image RPC shape remains Flash-eligible.
   Capture Scan also protects lifecycle overlap with
   `testLifecycleInterruptionFencesOverlappingStillCapture` and
   `testLifecycleInterruptionCancelsVideoWaitingOnAdmission`. Both resume a
   controlled non-cooperative continuation after interruption and prove stale
   still and pre-recording generations cannot publish. Five menu/Field Notes
   regressions exposed by the prior failed hosted run are individually
   protected, two require the bounded/redacted offline-queue support artifact,
   one prevents needs-attention and live-path-ineligible rows from driving the
   Scan Library recovery loop while preserving staged and
   explicit-video-override eligibility, one preserves the current account by
   refreshing an invalid handler-owned session before replay, one fences
   attention rows from serialized claims, actor-owned global status selection,
   and orphan reconciliation, one proves the pending selector pages beyond
   delayed, locally blocked, and media-less rows instead of starving ready work
   or spending runnable capacity on quarantine candidates, one proves empty
   pending quarantine is state/media bound and cannot touch advanced work, one
   proves upload packing scans beyond empty/non-fitting head rows, admits later
   work that fits, and locks final constrained/expensive request policy for
   normal video, its mixed-media siblings, forced video, and standalone image
   transport, one proves the unsynced count excludes attention-only and
   non-runnable rows, one rejects empty queued staged media before upload
   signing, one rejects an empty foreground playback video before signing, one
   rejects manual retry of a legacy non-runnable import, one keeps required
   consent out of the network circuit while locking the **Approval needed** /
   **Scan saved** UX across visual and nonvisual inference, one keeps exact
   `402`/`429` provider-admission UX out of the network circuit across both live
   pipelines, one keeps exact terminal `400 observation_rejected` UX out of the
   network circuit across both live pipelines, four protect account-owned funded
   consent recovery plus lifecycle-gated onboarding resume, and the
   media-incident compatibility case exercises the actual network-client
   boundary:

   - foreground and background malformed-success rejection, required-consent
     approval UX and network-circuit isolation, provider-admission UX and
     network-circuit isolation, terminal observation-rejection UX and
     network-circuit isolation, confidence-zero source-media durability,
     retryable background HTTP-success disposition, process-single-flight
     inference replay wake coalescing, exact retryable-status dispatch,
     dual-copy durable retry-latch visibility, bounded inference metadata-write
     backlog, retry preservation through media re-staging, monotonic mirrored
     retry accounting, cloud-complete precedence, durable offline enqueue,
     bounded/redacted queue diagnostics, atomic queue/job completion,
     needs-attention library recovery quieting, serialized attention
     claim/status/reconciliation fencing,
     retry-deadline/deferred/network/media-less starvation prevention with the
     forced video override and an independent quarantine budget, atomic
     empty-pending quarantine, bounded upload-packer head-of-line starvation
     prevention with final constrained/expensive transport enforcement,
     runnable-only unsynced counting, empty queued staged-media rejection, empty
     foreground-video rejection, legacy-import retry rejection, newest-owned
     funded consent retry with account/funding fences, lifecycle-gated
     onboarding resume with a missing-account no-op, and indefinite
     privacy-erasure retry under positive server confirmation;
   - foreground request construction, Explore idempotency and contradictory
     response rejection, existing-scan recovery-payload encoding, rejection of
     recovery races with active/retryable ingestion, stable-code-first
     missing-scan classification, exact local/cloud Field Chat identity, stale
     presented-record invalidation, presentation-generation invalidation,
     monotonic reset-time request invalidation, identification-confirmation and
     override subject identity, Field Notes and preferred-name presentation
     identity, queued refresh, direct parent-presentation replacement, and
     completion-promotion identity, exact engine/record/snapshot Explore
     identity, post/request publication target capture, target-scoped sheet
     dismissal, changed-scan and stale same-scan-generation issue-report
     rejection, missing-owner stale publication reset, exact single and bulk
     scan-status response cardinality/identity validation, validated deletion
     confirmation, pre-upload restored-media budget validation, Community
     all-media recovery and response validation, exact Explore reconciliation
     validation, persisted-completion precedence over a stale same-ID queued
     navigation snapshot, queued fallback when no completed record exists, plus
     current/defensive-direct-array media-health incident decoding, actual
     network-boundary empty-array acceptance, and unknown-success-shape
     rejection; and
   - Explore-post identifier routing plus retryable, single-flight, and
     cross-subject-replacement Field Chat preparation, and rejection of stale
     chat-subject completions.

   Swift Testing reports an explicit `@Test("Display Name")` through that
   display name rather than the source function name in Xcode's structured test
   tree. A protected case with an explicit display name must therefore supply
   both its exact Swift function name and that one exact display-name alias to
   the result validator. The portable harness must model the display-name shape
   and independently prove that omitting or skipping it is rejected; never use
   substring or suite-only matching as a workaround.

   `OfflineQueueManagerTests`, `BackgroundTransferOwnershipTests`,
   `BackgroundInferenceLifecycleTests`, `BackgroundInferenceCompletionTests`,
   `BackgroundInferenceWatchdogTests`, `BackgroundInferenceRecoveryTests`,
   `BackgroundInferenceRetryTests`, `CaptureAdmissionTests`,
   `LiveCaptureLifecycleTests`, and `InferenceReplayTests` are explicitly
   serialized because their cases temporarily reconfigure process-wide queue,
   entitlement, URLSession, or generation state. Each focused suite also uses
   the shared offline-queue process-state lease. Main-actor isolation alone does
   not prevent async test cases from interleaving at suspension points.

   The actor-level starvation regression supplies deterministic expensive-path
   eligibility inputs, but it does not drive a physical `NWPathMonitor`. Release
   QA must therefore queue a playback-video scan, keep reachability satisfied
   while moving cellular → WiFi and Low Data Mode → normal, and prove each newly
   eligible transition wakes and completes the same scan UUID. While the path is
   constrained, automatic scheduler and Library wakes must make no status,
   signing, upload, or inference request; opening the Library must not keep a
   periodic refresh/kick log loop alive. During WiFi → cellular, every PUT for a
   non-forced mixed-media video scan must stop rather than transferring only
   part of its manifest on the expensive path; an explicit retry may proceed. A
   path loss while the serialized upload claim or signer is suspended must
   return both the scan and durable job to runnable state without increasing
   attempt count, and a scan must never start only a subset of its local
   manifest. This transition smoke is required in addition to the protected
   source/test result.

   Repository-source assertions must normalize runs of whitespace before
   matching control-flow token sequences, then pin both the sequence and its
   expected occurrence count. Swift indentation is not runtime behavior; an
   indentation-sensitive multiline literal can fail after formatting while all
   guarded network boundaries remain present.

   The exact protected replay function is
   `inferenceReplayReconciliationCoalescesConcurrentWakeSources()`, now owned by
   `InferenceReplayTests`. It proves simultaneous Library, scheduler, reconnect,
   and URLSession wakes produce one active reconciliation and at most one
   trailing pass. The exact durable admission function remains
   `testEnqueueCapture_WithValidData_PersistsQueuedScan(uppercaseInput:)` and
   belongs to `CaptureAdmissionTests`. Its exact `false` and `true` argument
   leaves must both pass, proving lowercase and uppercase input persistence. The
   retired no-argument signature, missing or duplicated arguments, and
   failed/skipped argument leaves cannot satisfy this protected regression.

   The validator also follows eight retained regression names out of the retired
   queue aggregate: background HTTP-success disposition and retryable
   status/upload deadlock evidence belong to `BackgroundInferencePolicyTests`,
   runnable-count evidence belongs to `QueueMaintenanceTests`, upload-batch
   starvation evidence to `MediaUploadSyncTests`, empty staged-file rejection to
   `MediaStagingBudgetTests`, and all three cloud-deletion cases to
   `CloudDeletionSyncTests`. Evidence under `OfflineQueueManagerTests` is
   rejected for those cases even though their function names did not change.

   These checks live in `scripts/validate-ios-critical-test-results.sh`; their
   positive, missing-case, and skipped-case fixtures live in
   `scripts/test-validate-ios-critical-test-results.sh`; failed-suite,
   duplicate-suite, and duplicate-case fixtures prevent contradictory or
   ambiguous structured evidence from passing. Renaming a protected test
   requires updating both files in the same change. Rehoming a protected test
   also requires replacing its exact structured suite name in both files; the
   validator must never keep accepting a retired aggregate merely because the
   case function name survived. `scripts/test-ios-build-and-test-workflow.sh`
   additionally extracts all 98 exact allowlist entries, requires every Swift
   function name to resolve to exactly one declaration bound to `@Test` in
   `MerianTests`, and binds the two explicit Swift Testing display-name aliases
   to their corresponding declarations. It also requires each validator primary
   suite type to be declared in the protected case's source file. This prevents
   a duplicate declaration, helper method, stale evidence name, or stale suite
   mapping from surviving portable checks. The exact-case allowlist validates
   evidence after the complete target runs; it must never replace the
   complete-target selector with a focused test invocation. Successful hosted
   validation records `Critical scan-flow regressions: passed` in the job
   summary.

2. **Critical scan UI smokes** runs independently of the unit and archive jobs,
   immediately after the scope job. It verifies the same exact `GITHUB_SHA`,
   pinned Xcode build, generated-project membership, and locked packages in its
   own checkout. Its `build-for-testing` compiles the app and complete UI bundle
   without the unit or performance bundles; `test-without-building` reuses that
   job's simulator and build output to execute six deterministic runtime UI
   smokes: `testAnalyzingPillProgressesWithoutEscapingAccessibilityWindow`,
   `testLiveInsightConnectivityFailureTransitionsToDurableQueue`,
   `testQueuedRetryPresentationUsesSafeActionableCopy`,
   `testQueuedAudioScanRetainsAudioAcrossCompletionHandoff`,
   `testExactQuestionPersistsAndReopeningKeepsPendingIdentity`, and
   `testStaleQuestionRequiresExplicitRefreshBeforeFreshChat` under
   `merianUITests/merianUITests`. The pending-question test uses the enrolled V2
   Debug seed and real immutable request persistence, with only delivery
   simulated. It checks on-screen button bounds and taps their measured center
   because iOS 27 reports a zero-size native toolbar accessibility ancestor.
   Real composer, save and reopening assertions remain mandatory. The
   stale-question test uses real queue delivery, proof persistence,
   selected-state synchronization and host projection with synthetic response
   bytes. It requires explicit refresh to close the stale chat, followed by an
   explicit reopening with an empty composer and no automatic send. This is
   narrower than the complete UI suite, whose camera/Photos/hardware cases
   remain separate. The focused result must report exactly those six passed
   cases and zero failed or skipped cases. Its structured tree must contain that
   exact named set under `merianUITests`; missing, wrong, duplicated, malformed,
   empty, or contradictory evidence fails the job. After compilation, a separate
   five-minute preflight runs `simctl bootstatus <selected-UDID> -b` and
   requires boot completion before XCTest installs and launches its runner.
   Selecting a simulator or compiling for it does not establish boot readiness.
   The preflight preserves device data and propagates boot failures through log
   capture; its log is retained on success and failure, including when the UI
   invocation is skipped. This addresses cold boot sharing the test deadline,
   but does not establish that the Instruments service hub is healthy. The UI
   invocation enables XCTest timeouts with default and maximum per-test
   allowances of 180 seconds. Its 25-minute outer deadline leaves seven minutes
   beyond the six test allowances for runner startup and result finalization;
   the job has 70 minutes for package resolution, compilation, boot, testing,
   and evidence handling. These are hang-containment limits, not performance
   acceptance thresholds. Failed or timed-out tests are not retried
   automatically. The UI invocation sets `-collect-test-diagnostics never` to
   disable verbose simulator diagnostics such as sysdiagnose within its
   execution budget. This is a mitigation for hosted runs that reported all four
   cases passed and then timed out before Xcode finalized its result bundle; the
   precise cause of those stalls remains unconfirmed. Console pass lines never
   substitute for successful Xcode exit and validated structured results. The
   workflow retains its Xcode log and available result-bundle evidence, but
   verbose diagnostic collection requires a separate diagnostic rerun with this
   option removed. `scripts/validate-ios-focused-test-results.sh` enforces the
   hosted evidence, and `scripts/test-validate-ios-focused-test-results.sh`
   provides portable positive and adversarial fixtures. The seed writes a valid
   one-second PCM WAV into Documents. The test must observe its filename-scoped
   playback control, which appears only after player creation and spectrogram
   decoding, both before and after completion handoff. The outer carousel-page
   identifier is insufficient because it also exists while audio is unavailable.
   The seed must not advance on a fixed sleep or countdown. After every
   queued-state assertion passes, the smoke taps `ScanningStatusBadge`; only
   that explicit app-private Debug handshake may replace the queued fixture with
   its completed record. The fixture transaction must use the exact environment
   `ModelContext` bound to the open Insight sheet and, after saving, directly
   invoke the existing production `promoteQueuedScanIfLocalRecordExists` path
   with that same context. The open destination must complete direct promotion
   before it sends `.scanLibraryChanged` for parent-library refresh; publishing
   the synchronous event first can rebuild the child from its retained queued
   route snapshot. A cross-context event merge must not control the
   deterministic handoff. This keeps slow hosted accessibility startup or a
   stale open context from erasing the state the test is required to prove.
   After the completed result takes over, the same smoke requires
   `FieldChatToolbarButton` and `InsightShareButton`, proving queue promotion
   reconnects the observation to Field Chat and sharing. Because queued and
   completed presentations intentionally reuse the same scan UUID, delayed
   result-toolbar and Field Notes tasks use `scanBoundActionGeneration` as their
   `.task(id:)`; an ID-keyed task can be canceled by queued-state invalidation
   and never restart for the result. Seed implementation is enclosed by the app
   target's `DEBUG` compilation condition. Release retains only
   signature-compatible no-ops with `UITestSeedCoordinator.isEnabled == false`;
   it does not compile fixture arguments, deterministic media, or local
   data-replacement logic. The portable workflow contract pins both branches and
   extracts every `-seed…` argument and deterministic `ui_test_…` identifier
   from the Debug coordinator. That exact source set must match the archive
   denylist. The current-SHA Release archive then extracts the main binary's
   strings and fails if any of those Debug-only seed arguments or deterministic
   fixture identifiers is present.

3. **Current-SHA Release archive** independently checks out `GITHUB_SHA`,
   resolves the same lockfile, and runs a generic-device Release archive with
   signing disabled. It requires production-shaped RevenueCat client
   configuration, verifies app/widget/Messages/watch embedding, checks the
   version and build against `project.yml`, requires the embedded source
   revision/fingerprint/state to match the exact clean workflow checkout, and
   requires the main app dSYM UUID to match the compiled binary. It also
   requires and validates the app-owned privacy manifest at the root of the
   application bundle, and verifies ATS defaults plus HTTPS-only app
   configuration in the final `Info.plist`. It records
   `privacy_manifest_valid: true` and `transport_security: "ats-default"` only
   after those bundled-copy checks. It records
   `ui_test_seed_markers_absent: true` only after the binary-string audit above
   passes. Signing is disabled only because hosted CI has no distribution
   identity; this is compile, link, archive, provenance, privacy-manifest,
   transport-security, dSYM, and shipping-seed exclusion validation—not a
   distributable App Store artifact.

The Release archive job has a 90-minute limit, including 10 minutes for package
resolution and 60 minutes for the unsigned archive. The remaining allowance
covers setup and the unchanged provenance, bundle, privacy, transport-security,
dSYM and evidence checks. The November 23 `24b3b1d88` archive took approximately
35 minutes 30 seconds under the former 38-minute archive limit. The consolidated
`2d33f102f` source adds 217 compiled Swift files and was stopped at that limit
during the main app compile, with no compiler error reported. The bounded
increase provides compilation headroom; it is not evidence that the combined
archive succeeds. Hosted validation on the repaired exact SHA remains required.
No unit/UI execution budget, compiler option or production release workflow is
changed by this archive allowance.

The UI job has a 70-minute limit: 10 minutes for package resolution, 25 for
compilation, five for boot, 25 for execution, and five for setup and evidence.
It restores the same exact-key Swift package cache as the other jobs; the unit
build job remains the cache writer. Each job owns separate build output,
simulator execution, logs, and evidence artifacts. This duplicates app
compilation across the unit and UI jobs to shorten feedback time; it can consume
more runner minutes and needs available macOS capacity to overlap. No hosted
speedup is claimed until measured.

The final Production readiness job uses `if: always()` and requires the unit
aggregate, UI and archive gates to succeed whenever scope says the build is
relevant. For an unrelated change it requires all three to be skipped and
reports success. Missing or invalid scope output, failed, cancelled, or
unexpectedly skipped jobs fail the check. The portable workflow contract
executes this decision across every unit/UI/archive outcome combination. UI,
archive and unit compilation depend directly on scope; the unit pipeline
continues through the shard matrix and the aggregate, which requires successful
compilation and every shard. Hosted evidence remains all ordinary unit suites,
all six UI cases, and the archive on one exact SHA; no smaller ordinary-suite
selection replaces it. It does not qualify the separately recorded native/SQL
integration or an app release. The original consolidation packet preserves
unfinished app work and leaves its activation/distribution acceptance with the
app workstream.

### Complete unit sharding contract

The user-approved CI recovery separates whole unit suites across disposable
GitHub-hosted runners. This revises the former single-process target execution;
it does not add intra-runner test workers or omit compiled inventory. The
November 15 classification below separates the existing opt-in integration from
ordinary hosted execution; it does not mark that integration passed. The
source-side `SharedProcessStateTestTrait` and `OfflineQueueTestCase` lease
shared resources and restore queue context per case. They remain unchanged, as
do their owning architecture tests. Isolation removes concurrent singleton
sharing across runners. Each test still owns completion of its asynchronous
tasks. A task leak can no longer perturb a suite on a different runner; that
incidental cross-suite/process interaction coverage is not equivalent to the
former one process. No declared cross-suite state dependency was identified in
review.

`scripts/ios-unit-shards.py` owns these controls:

- The full compiled inventory comes from Xcode 27's `-enumerate-tests` with flat
  text identifiers: one exact `Plan Merian` header and one tab before each
  selector. The full target also reports the two support-only XCTest bases
  `merianTests/ConsentManagerTestCase` and `merianTests/OfflineQueueTestCase`.
  Neither declares a test method. The parser requires exactly those two bare
  entries in the full inventory, records them in the plan, and rejects unknown
  bare selectors, duplicates or executable methods under either base. Selected
  shard and focused enumerations retain the entire target, with an exact
  `(disabled)` suffix on every unselected method and both support bases. The
  verifier requires their complete union to equal the immutable full plan and
  the enabled set to equal exactly the assigned methods. It never filters away
  an unchecked disabled entry. Full-target enumeration rejects any disabled
  marker. These are selection metadata, not skipped test results: every method
  remains assigned either to exactly one hosted shard or to the one explicit
  separate integration. Empty, malformed, duplicate or foreign-target method
  entries fail. Only exact trailing `()` normalization bridges XCTest result
  spelling; Swift argument labels remain intact. The version-4 plan also binds
  the exact separate integration selector and raw full-enumeration SHA-256;
  focused and aggregate verification recheck the original bytes as well as all
  methods. Hosted enumeration has established this framing; successful hosted
  result reconciliation and complete execution remain required.
- Focused enumeration is reconciled against the exact plan before the lengthy
  resource tests start, then checked again with the retained results afterward.
  A missing complement, unexpected enabled method, disabled assigned method or
  malformed marker fails the gate. The same complete selection-state checks
  apply before every shard and during aggregate evidence verification.
- A deterministic, complete, disjoint partition keeps ordinary suites together.
  The separate classification is exactly
  `merianTests/SharedMediaNativeLiteralRecoveryTests/nativeCandidateAndSQLRepliesRemainLiteralThroughDurableRecovery`.
  A missing selector, additional method in its suite, changed classification or
  overlap with a hosted shard fails plan validation. Unknown ordinary suites
  cannot be silently classified as integrations. The full compiled inventory
  remains unchanged; the ordinary union plus this selector must equal it.
  `scripts/config/ios-unit-shard-weights.json` contains historical scheduling
  hints, including the later measured photo-role suite. These are not comparable
  performance baselines or pass thresholds. Unknown suites remain mandatory and
  receive a method-count weight. There are at most sixteen shards and four
  concurrent shard jobs per workflow. Runtime and runner availability still
  determine elapsed time; additional simulator startup adds compute overhead.
- The build emits one `.xctestproducts` archive, a SHA-256-bound transport
  archive, and a SHA-256-bound version-4 plan naming `source_sha`,
  `origin_run_id`, `build_attempt`, toolchain, runtime, configuration and method
  assignments. The builder outputs bind the plan digest, build attempt and
  immutable product, plan and requalification artifact IDs. These outputs remain
  authoritative when the successful builder is not rerun. Download actions use
  the build's artifact IDs and fail on digest mismatch. Each shard verifies the
  plan and product digests before extraction. Extraction rejects escaping paths,
  link traversal, duplicate entries and special files, while preserving
  executable files and internal framework links.
- Source-reading native architecture tests use compiled `#filePath` locations.
  Every shard checks out the exact source at the same workspace path as the
  build runner. Product portability does not authorize rewriting those paths or
  using a different source checkout. The Linux aggregate does not execute the
  product.
- Each shard independently proves Xcode `27A266a` and the measured simulator
  identity, enumerates its selected compiled suites, and compares that inventory
  to its exact plan assignment before execution. It uses no skip or retry flags.
  Success requires Xcode exit success, readable structured results, passed
  nonempty summary, zero failures/skips, exact method-count reconciliation,
  exactly one occurrence of every assigned method, and only passed tree nodes.
  Parameterized methods must retain passed, uniquely identified argument leaves
  bound to their method. Argument URLs require exactly one `args` query value:
  opaque, nonempty, even-length lowercase hexadecimal, capped at 4,096
  characters. Xcode emits both short value encodings and 64-character
  identities; no hash semantics are assumed. Extra keys, fragments, encoded
  aliases, control characters and duplicate full URLs fail. Xcode's inventory
  supplies method identities, not an independent expected count of dynamically
  generated argument rows; whole-suite selection and unchanged compiled test
  bodies preserve their parameter inputs.
- The aggregate requires the build and entire matrix to succeed, then recomputes
  receipts from every selected raw summary, tree, qualifier and inventory. It
  validates the original requalification against the build execution context and
  each selected shard against its explicit execution context without changing
  the aggregate process identity. It rejects missing/extra shard artifacts,
  changed hashes, stale source/run/build/execution identities, unexpected test
  nodes, duplicate methods/argument identities and incomplete ordinary-suite
  union coverage. Its receipt records `scope=hosted-unit-suites`,
  `complete_target=false`, `release_eligible=false`, the full compiled count and
  the separate integration with `status=not-executed`. Historical evidence never
  changes that status. It wraps the raw trees without editing their suites or
  cases and invokes `validate-ios-critical-test-results.sh` unchanged.
  Production readiness depends on **Hosted iOS unit tests**, plus the unchanged
  UI and Release archive gates. Its summary explicitly disclaims native/SQL
  integration qualification. A green hosted result is not a full app acceptance
  or distribution decision.

For a version-4 run, inspect the failures after the workflow finishes. One
operator-initiated **Re-run failed jobs** may retain the original successful
builder and passing shards while rerunning failed groups and their aggregate.
There is no automatic retry, per-test retry, smaller selector or changed
assertion. Each retried group runs its complete assigned suites on a fresh
hosted runner and independently proves the same toolchain/runtime identity. The
execution attempt must be the build attempt or exactly one greater; a second
recovery attempt is rejected. Persistent failures require diagnosis and a new
build origin, not repeated retries until green.

Every shard has an `if: always()` terminal step that writes `execution.json`
after receipt verification and before artifact upload. Its strict step outcomes
are identity, enumeration, native execution and receipt verification. It binds
source, origin run, build and execution attempts, artifact IDs, plan/product
hashes, suite/method assignment hash, toolchain/runtime and every available raw
evidence digest. Only all-success outcomes plus a recomputed passing receipt
produce a passing envelope. Failed envelopes retain available diagnostic bytes
and never provide coverage. Missing envelopes, including an interrupted runner
that cannot upload one, block aggregation.

Artifact names include the origin run, build attempt, execution attempt and
shard index. The aggregate downloads the build's artifacts without flattening
directories and requires exactly one original envelope per group. An original
pass must have no retry. An original failure must retain its failure envelope
and have exactly one passing retry. Names and internal provenance must agree;
foreign, extra, missing, future, duplicate or relabelled evidence fails closed.
The final coverage receipt lists selected executions and hashes of retained
failures. Every ordinary compiled method still appears exactly once in the
selected passing union, and the unchanged critical regression validator still
runs. UI and archive gates remain mandatory.

Version-3 plans and old receipts cannot be retroactively qualified by this
contract. A full workflow rerun creates a new build origin and cannot reuse the
old origin's shard evidence. Compiled products are retained seven days; plans,
compact per-shard/aggregate evidence and available failure bundles are retained
fourteen days. An unresolved timeout, failed qualifier, missing artifact or
unreadable result remains a failed gate. None of this qualifies Release/device
responsiveness, changes app runtime behavior, or authorizes publication,
deployment or distribution.

Portable verification includes adversarial inventory, parameter, provenance,
archive and workflow tests through `make test-ios-ci-tooling`. Hosted product
transfer, enumeration compatibility and the full ordinary assigned matrix remain
required before consolidation, together with its scoped backend/web and external
control prerequisites. Dedicated native/SQL and app acceptance remain separate
activation/distribution requirements; the hosted result does not clear them.

### Reviewed unit results for internal TestFlight

For an internal build, an owner may request reuse of passing unit groups when
only test inputs changed. The original run keeps its actual conclusion.
`scripts/ios-internal-testflight.py` assesses the new commit separately. This
route cannot qualify an external beta, App Review, production release or backend
change. A manual **iOS Build and Test** dispatch always runs the full matrix.

1. Wait for the source run to finish. Use the previous `main` tip and a
   completed first-attempt **iOS Build and Test** push or manual run on that
   tip. Retain the original plan, compiled-product and requalification artifact
   identities, plus group executions. Product retention is seven days. A group
   can only contribute its own direct execution. Never carry forward another
   combined assessment as if it were a new execution.
2. Compare the complete source trees. Only existing regular Swift files under
   `apps/ios/MerianTests/` and `apps/ios/TestSupport/` are eligible. For each
   file, review its definitions, extensions, target memberships, consumers,
   process state and fixtures. Record **every** affected ordinary suite,
   including all users of shared helpers. Require a full run when impact is
   uncertain or shared performance or separate integration behavior changes.
   Never remove, skip or weaken coverage to make a failing case eligible.
   Changes to the app, dependencies, project, database, workflow or verifier
   take the full route.
3. In the same reviewed source, prepare
   [the impact record](../../scripts/config/ios-internal-testflight.json) with
   `purpose` set to `internal-testflight`, the source `origin_sha` and numeric
   `origin_run`. Map each changed path in `changes` to the full Git blob IDs
   `before` and `after`, plus sorted unique `suites` using compiled
   `merianTests/SuiteName` names. In `arguments`, record the positive expected
   case count for every parameterized method in those suites under its full
   compiled identifier. Use an empty object if there are none. Omit
   `reviewed_sha` at this point. Independent review must check the entire diff
   and this mapping. A filename cannot establish the callers of a helper. Record
   the review and owner decision with the release evidence.
4. After review, add only `reviewed_sha` with that commit's full SHA in a
   separate final commit changing only the impact record. Push both together to
   protected `main` under the usual authorization rules. Missing or disabled
   branch protection requires the full matrix. The verifier compares Git modes,
   names and objects and binds the mapping to the immediate parent. Inherited
   records, pull requests, merge groups, forced pushes, dispatches and other
   ordinary changes cannot request a smaller matrix. A push can also wake
   pending production work. Review the undeployed range first.
5. CI reads original job and artifact metadata from GitHub, checks ZIP digests
   and revalidates each usable execution under its own source, run, plan,
   artifact IDs, runtime and attempt. Failed, missing and affected groups run in
   full on the new product. The fresh build enumerates the entire target. A
   changed inventory, partition, compiler or runtime prevents partial reuse. An
   unfinished origin stops selection. An invalid classification or unusable
   baseline falls back to the full matrix. If evidence changes between selection
   and aggregation, verification stops.
6. Check `internal-coverage.json` in the new unit evidence artifact. Confirm
   every ordinary method appears exactly once, every affected group ran fresh,
   the reviewed argument counts match and protected regression validation
   succeeded. Keep original failures and candidate retry failures. The opt-in
   native/SQL integration remains separate. The **Internal TestFlight evidence**
   job requires fresh runtime requalification, all six UI checks, the unsigned
   Release archive and a successful, fully executed Startup Safety run on this
   SHA. If Startup Safety finishes later, rerun only this final evidence job
   after it succeeds. The completed unit aggregate remains usable.
7. The production verifier checks the workflow conclusion. A mixed run must
   therefore show **Production readiness** as failed and the overall run as
   unsuccessful. Only the independently successful **Internal TestFlight
   evidence** job counts for this internal path. Inspect any other failure
   separately. Do not request a blanket retry to turn the production indicator
   green. Follow the [iOS release procedure](14-ios-release-versioning.md) for
   the separate archive, backend, consent, device and distribution checks.

The December recovery has a one-time reviewed exception. Run `49038589568` on
`42fa2cdd5058` precedes the exact repair `8f41654dd85` and one commit
introducing the explicitly listed controls. The repair changes one Capture test,
Startup Safety simulator boot, its contract and the guide. The affected Capture
group runs fresh with all eight methods and the two, two and three parameter
cases. All 23 Startup Safety suites run again. Neither the exception nor these
checks authorize a release.

The December 13 follow-up is limited to a single protected push from
`a4fe256ffab1`. Its reviewed commit must directly follow `ac25cf69dd6c`, which
includes the Startup Safety correction `02dd59ef6cbd` and the prior tooling read
permission. The final commit still binds only the review record. The verifier
uses the original direct receipts from run `49038589568`. It never imports the
combined assessment or individual passes from either failed group. Invalid
review, missing receipts or a changed compiled partition stop this transition
before another matrix launches. Ordinary pushes and manual runs keep their
existing rules.

- Verify that the exact candidate descends from
  `a4fe256ffab1e9038fcca29af7dc1e28a4f6e808`. Publish all commits together in
  one fast-forward with an explicit lease on that exact `refs/heads/main` value.
  Stop if the remote has moved. Never rewrite history or publish intermediate
  commits.
- Run groups 2 and 8 in full. Check all argument counts for the foreground,
  journal and video suites and revalidate the other 14 direct receipts.
- In the simulator unit-test host only, the sibling ordering fixture holds a
  mocked first upload for up to 240 seconds inside a 300-second transport bound.
  The real video pixel and companion fixtures allow 60 seconds for each native
  frame and playback operation. Both overrides are task-local and require Debug
  and the loaded XCTest runtime. Ordinary 130-second uploads, 8-second frame and
  10-second playback deadlines, cancellation, resource cleanup and all original
  assertions still apply outside those scopes. A fixture pass cannot establish
  device latency.
- On January 2, 2027, hosted simulators blocked the first codec use for over 100
  seconds. Current fixture video operations therefore allow 240 seconds instead
  of 60, including companion audio. The saved-video clip, frame and audio
  workers keep their 30-second step limit, except in the Debug simulator
  unit-test host, where it is also 240 seconds: they run detached, so a
  task-local override cannot reach them. Suites that decode real video use a
  five-minute test limit. None of this changes an app build's deadlines.
- The Debug host changed. Run the six UI checks, runtime requalification and
  complete Startup Safety on the new source. Verify the unsigned archive and
  exact-SHA backend gate independently. The branch discovery run cannot qualify
  a `main` build.

### Consolidation evidence recovery and proportionate acceptance — November 25, 2026

The November 28 native-recovery successor retains this route. Its four focused
methods cover the corrected Debug architecture expectation, both video
orientation parameters, offline-queue media cleanup and cleanup completion
across batches. The original failures remain failures; a passing video replay
does not establish the intermittent timeout's root cause. Removing the redundant
nil fallback from the nonoptional review selection string does not change task
identity, so earlier source-bound review UI evidence remains applicable after
explicit delta review.

Each successor execution may pin its original `.artifacts` directory in a
separate worktree of the same Git repository. The verifier rejects foreign
repositories and linked roots/files/bundles, retains the original absolute
bundle path and command log, and verifies the complete compiled fingerprint
against the historical execution source. Moving a checkout to a later
policy-only commit does not rewrite that provenance. Swift Testing's empty `()`
filter suffix is normalized only for method identity; parameter labels, argument
leaves, deadlines and complete coverage remain mandatory. Exact-source
non-native gates and the unsigned archive remain required; this extension does
not authorize a merge, deployment, site promotion or TestFlight action.

For the reviewed consolidated development baseline only, the owner approved an
alternative native acceptance route for merging and TestFlight preparation. This
supersedes the requirement to start another complete native run after each
narrow change in this candidate. It does not change the standard sharded
workflow, relabel a failed workflow, waive tests, or authorize an operation.
Other candidates continue to use the complete exact-source route unless their
own change-impact policy is reviewed.

The executable policy is
[`ios-consolidation-acceptance.json`](../../scripts/config/ios-consolidation-acceptance.json).
It fixes the original application revision, run/build attempt, immutable product
and plan digests, recovered groups, reviewed product delta, required focused
selectors, complete reviewed source/control object changes and remaining feature
prerequisites. The policy cannot contain its own hash: its exact Git object is
bound by the current verifier commit and trusted recovery check. The verifier
revision and the compiled application revision are separate identities. Changes
outside the reviewed product bytes or changes to reused backend/web/admin
sources fail closed and require affected validation and a new applicability
review.

The native evidence comprises:

1. Thirteen original passing groups from run `45460754856`, built from
   `88ee71ef48fd3a5173574589d1015ad343e21665`.
2. One failed-job recovery attempt for groups **1, 6 and 11**, using the exact
   original compiled products, plan, whole-suite assignments, runtime checks,
   deadlines and assertions. Retain the original failures for 6 and 11.
3. A distinct loss record for group 1. The original native/receipt steps passed
   but both coverage and fallback uploads timed out. GitHub job metadata,
   upload-timeout lines and API-confirmed absence of both artifacts establish
   the loss; they contribute **zero passing coverage**. A fresh complete group 1
   execution supplies its coverage. Never manufacture its original receipt.
4. A clean combined-source build and the 18 integration selectors, plus the
   Library navigation regression and six critical scan UI smokes. The seven
   additions cover the changed shared Capture/navigation presentation. Seven
   existing essential UI checks also run: initial photo/audio/video completion
   with text, their media-specific recovery into History and Undo, and
   background queued-audio interruption. Older accepted reports have changed
   direct fixture/model/schema inputs or unreconstructable dirty source, so they
   cannot close these current checks. The recovery tests already cover rendered
   History restore/Undo; a separate History-preview run would duplicate that
   coverage. Eight additional Field notes hosting/navigation regressions extend
   that plan to 40 methods. All required methods must pass with zero skips under
   one of the two explicit evidence routes below. Preserve the actual XCResult,
   source before/after, full source fingerprint, toolchain and simulator
   identity. An independent review pins that execution receipt in policy before
   assessment. Hash the command log and retain the wrapper-created bundle under
   `.artifacts/local-ios`; this is retained evidence outside `.build`, not a
   disposable cache. Missing or changed original evidence blocks acceptance.
   Later verifier/documentation-only commits can reuse it only with identical
   compiled product/build-input objects and a reviewed full source/control
   delta.

The focused evidence route is explicit and exclusive: policy pins either one
complete successful 40-method result, or the reviewed Capture recovery route
implemented by `ios-focused-recovery.py`. The latter preserves the complete
failed original 40-method execution and reuses only its 14 directly passing
non-Notes flows. It requires one complete, successful 26-method Capture replay
on the independently reviewed repaired compile source. It does not accept a
partial original run, missing methods, skipped tests, selective retries within
the affected 26, or the earlier six-method diagnostic as final evidence.

This recovery is limited to the exact reviewed overlay geometry/accessibility,
inline-notes versus sheet/cover latch, and observed test-host corrections in
`CaptureFieldNotesOverlay.swift`, `CaptureWorkspaceOrchestrationModifier.swift`,
and `CapturePhotoReviewTests.swift`. Every other product/build/dependency object
must be unchanged. Independent review establishes that the 14 reused flows
neither construct this overlay nor open Field notes; the policy records that
branch analysis and exact source objects. Any additional product change blocks
this route and requires renewed impact analysis and affected validation.

The verifier checks separate original-to-compiled and original-to-verifier
manifests. Every replay must match the pinned local compile SHA, tree, source
fingerprint and policy identity. Only explicitly reviewed control/documentation
changes may follow compilation. Both raw XCResults are re-exported and compared
with retained exports, command logs, exact selector plans, source-before/after,
Xcode and simulator identities. The original failed receipt is copied intact,
hashed and retained alongside the enriched evidence; it is never relabelled.
Local generated project identifiers admit only the literal `Merian` and `merian`
spellings, with exact target/suite/method matching.

After each completed managed run, retain its evidence in a new directory with:

```bash
python3 -B scripts/ios-focused-recovery.py \
  --original /absolute/path/to/completed-native-evidence \
  --output /absolute/path/to/new-focused-evidence/original
```

Use a separate `capture26` output for the successful affected replay. Pin both
receipts only after independent evidence review. `assess` requires exactly one
of `focused_evidence` and `focused_recovery`; neither an unreviewed report nor a
failed legacy focused run silently selects the recovery route. The standard
acceptance tooling test entry point also runs the recovery verifier's positive
and adversarial tests, including source mismatch, missing coverage, changed
artifacts, runtime drift, unsafe paths and post-compile product changes.

`ios-evidence-recovery.py` runs collection and verification together in the
read-only **Recovered development evidence** Actions job. It requires exact
Actions/repository/source identity, rejects a preexisting input directory,
re-downloads and hashes immutable artifacts, and verifies every selected raw
receipt and the complete ordinary method/parameter coverage. The normal unit
aggregate still rejects a missing original envelope. GitHub may project earlier
successful jobs into attempt 2 with new IDs; unchanged timestamps and steps, and
absence of new artifacts, distinguish those projections from execution. The old
workflow remains failed. The new check proves recovery at its own verifier
commit; it is not called Production readiness.

After the shared native slot is released, run the focused combined check through
the managed cache/storage wrapper:

```bash
python3 -B scripts/ios-consolidation-acceptance.py run-focused \
  --destination 'platform=iOS Simulator,id=THE-RELEASED-SIMULATOR-UUID' \
  --output /absolute/path/to/new-focused-evidence
```

After the reviewed recovery workflow passes at the same candidate, assess the
merge evidence with a read-only GitHub credential:

```bash
make validate-ios-consolidation-acceptance ARGS='--stage merge --recovery-run RUN_ID --focused /absolute/path/to/focused-evidence --evidence /absolute/path/to/reviewed-feature-evidence --output /absolute/path/to/new-acceptance-result'
```

This command verifies the exact candidate delta, fresh original/recovery GitHub
metadata and artifacts, the exact-verifier recovery check, unchanged-source
backend/web/admin workflow passes, and the original combined XCResult. It also
requires policy-pinned, independently reviewed reports for capture/import,
photo/video/audio and supported mixed media, Field notes, Identify, History,
Reanalyze/Undo, interruption recovery and first-scan consent. Historical reports
need their actual source revision and a reviewed dependency/change-impact
justification and unchanged concrete owned paths; a naked success flag or
unreviewed JSON cannot close a journey. The policy initially has no accepted
journey reports: populate it only after inspection, rather than inventing
acceptance. Merge-stage reports may establish controlled native/service,
disposable-database and rendered-fixture acceptance; they must name that scope
and never claim live backend or device behavior. Source-applicable mixed-media
ordering/submission evidence can support engineering merge acceptance while
rendered/live mixed-media remains unverified. Do not require beta deployment
before an engineering merge assessment merely to create the backend that the
later live journey needs. Compatible beta/live and physical-device evidence
remain TestFlight/activation prerequisites below. A successful ordinary-unit
recovery still records the separate native/SQL integration as not executed;
review its existing source-applicable evidence when that feature requires it.

For TestFlight acceptance, use the same command with `--stage testflight`. That
adds the reviewed exact signed archive/privacy/ATS/History evidence, compatible
beta backend, schema install-over, consent rollout and device media checks.
Missing evidence returns a nonzero exit and names unresolved items. Neither
stage requires another complete native run solely because the reviewed UI delta
exists. Broaden testing only for an actual shared-dependency change or new
failure; preserve valid earlier passes with their original source identity. This
is a real alternative native merge/TestFlight acceptance route, not merely a
development report followed by an implicit full-suite requirement.

The local assessment is an explicit operator prerequisite, not a GitHub status
check or an automatic Organizer preflight. The existing clean-source/signing
preflight does not evaluate it. Retain and review the assessment before an
authorized merge or TestFlight operation. It cannot satisfy or bypass an
independently enforced required status check.

A passing acceptance result is **engineering evidence only**. Merge approval,
PR152 publication/holds, PR150 exclusion, final main identity, fresh Vercel
controls, exact-SHA backend deployment validation, cleanup cutover, feature
activation and target-specific release authority remain separate. In particular,
reusing unchanged backend evidence for development acceptance does not replace
the protected deployment job's exact-SHA Candidate Validation. Organizer remains
the only uploader; no script here merges, changes a gate, deploys, cancels a
run, allocates a build number, uploads or distributes an app. Before an
authorized operation, read back actual repository requirements; a required old
check cannot be bypassed by presenting the alternate report.

Portable verification: `make test-ios-ci-tooling` includes strict-mode
regression checks, recovery provenance/archive adversarial cases,
combined-method coverage, change-impact and reviewed-report tests. Keep the
source policy and its review with the acceptance result.

#### November 29 History incident evidence

The incident successor adds scoped library-opening, legacy-import, History
navigation and reanalysis checks over the frozen November 26 follow-up policy.
`ios-consolidation-incident.py` keeps that predecessor policy and product source
immutable. The complete source/control delta and current backend, web, admin,
Agent Quality and unsigned archive requirements still apply to the final clean
candidate. Native evidence reuse never labels a dirty local execution clean.

Journey applicability compares the record's complete owned Git entries with the
frozen predecessor. Exact equality needs no intermediate change review; any
addition, deletion, mode or object difference requires the existing predecessor
review. In both cases, every subsequent incident change still requires its exact
reviewed delta and accepted regression coverage, and the final product must
match the qualified source.

`ios-native-baseline.py` independently revalidates the successful full native
run's exact source, attempt, complete job inventory and all sixteen original
shard ZIPs, plan and requalification evidence. Original archive digests and
extracted contents must match before aggregation is recomputed. The products
archive is bound by API metadata and the plan/receipt digest; its bytes are not
downloaded or claimed verified by this collector. CI uses its existing read-only
`GITHUB_TOKEN`. This collector runs no native tests and grants no release
authority. The baseline's separately required integration method remains a
separate coverage requirement.

Each incident execution binds the actual managed command, selected methods,
configuration, SDK, simulator, original XCResult and regenerated exports. Its
complete compiled map must match the embedded source fingerprint and an exact
reviewed add/delete/mode/object delta from the recorded Git head, including
inputs outside native product ownership. Contemporary before/after maps must be
identical. A later complete map is usable only with the same original embedded
fingerprint and explicit provenance review; a scoped file list is insufficient.
Every changed native owner requires accepted method coverage. Each retained run
names its immutable applicability source; it cannot qualify a later change to
that owner. The final asynchronous UI run requires contemporary full source maps
and the exact audit-manifest selector/owner. The two Debug/UI source changes,
History documentation and the exact new Release-seed exclusion line belong only
to that fresh layer. The exclusion must be the sole workflow change, and the
final exact-source archive remains mandatory. Original failed executions remain
failed and require a later applicable pass for each failing method. A successful
replay without compiled-input binding is diagnostic only.

The asynchronous History UI fixture covers route opening, retry, imported-origin
presentation, selection and Undo using synthetic domain values. Composition and
persistence tests separately qualify the import owner and preserved saved first
entry. These checks do not establish provider dispatch, hosted enrollment,
camera frames or the installed phone journey. Those retain their applicable
backend, processed-build and physical-device prerequisites. Incident backend
additions require a closed list of approved exact regular-file Git objects,
separate from the native mapping; deletions, symlinks and mode changes remain
ineligible. This records new forward-migration and test/observer source
ownership without allowing historical backend results to replace current
candidate CI. Automatic prompts remain paused; no acceptance command changes
that setting.

#### November 27 dependency successor validation

The all-branches successor preserves the qualified native product tree while
updating backend SDKs, both web applications and the pinned Codex Action. Its
closed `revalidated_surfaces` policy replaces historical backend/web/admin reuse
with fresh exact-commit validation. `ios-revalidated-surfaces.py` permits
exactly backend, public web, admin and deterministic Agent Quality ownership,
with reviewed before/after Git objects for every changed file; native ownership
cannot overlap any revalidated surface. The full source/control manifest still
binds the verifier and documentation.

Supply `--backend-run`, `--web-run`, `--admin-run` and `--agent-run` to the
acceptance command. Each must be a completed successful run of its expected
workflow on the final candidate, with complete current-attempt job metadata and
executed required steps. Backend validation retains the complete tooling,
disposable database, Edge suite and exact-attempt C1 artifact checks. Public web
and admin require frozen install, audit, unit tests, type-check and production
build. Agent Quality requires its deterministic gate; existing optional live
model evaluations remain nonblocking. Missing, skipped, stale, wrong-workflow or
mixed-attempt evidence cannot pass.

No backend or web surface is declared unchanged in this successor. Native
compiled revisions remain explicitly distinct from the candidate verifier: their
source applicability and retained method/parameter coverage are unchanged, while
backend/web/admin results must belong to the successor. This does not require
another full native suite for dependency-only changes. It does require a new
exact-source unsigned archive, signed Organizer archive and refreshed applicable
backend, consent, install-over and device evidence before the respective release
stage. The old signed archive and its assessment remain historical. This route
confers no merge, deployment, site promotion or Apple publication authority.

#### November 26 Capture follow-up evidence

The successor at `101c3208952e979179c5b9f6f33e0e79869260b4` adds the reviewed
fixed toolbar floor and midpoint sizing, photo-selection gesture settlement, and
the automatic-review assertion. `ios-consolidation-followups.py` layers these
checks over the frozen `7d84a7f` acceptance policy. It loads the original
verifier and all imported helpers only after comparing their bytes with that Git
revision in the retained checkout of the same repository. It does not extend the
old three-file repair exception or change the original failures.

Four pinned executions supply 44 unique passing methods; nine overlap the legacy
40, yielding 75 unique methods. The original toolbar run remains failed; its
Pro-slot failure is covered by the later midpoint execution. The 17 supplemental
initial-photo owner passes are retained but are not credited by this successor
verifier. Its final photo execution supplies 23 methods and 31 expanded cases.
The original hosted complete-unit evidence remains separate.

The November 26 hosted backend check exposed one tooling permission gap: the
documentation-link validator could not stat this acceptance policy. The only
reviewed backend control exception adds the literal
`scripts/config/ios-consolidation-acceptance.json` read grant to
`services/supabase/scripts/test_supabase_tooling.sh`. The verifier pins both Git
objects and checks that this insertion is the entire script delta; every other
backend change still invalidates reuse. It does not label backend controls
unchanged. Assessment now also requires `--backend-run RUN_ID`: a successful
manual Supabase Candidate Validation on the exact candidate, all three jobs,
executed tooling/disposable database/Edge/C1 steps, and the nonexpired
exact-run, exact-attempt C1 artifact with its API digest. Successful execution
of the scope-guarded validation job proves full scope was selected. The failed
original run and its missing C1 evidence remain failed; historical runtime
passes do not clear this new control gate. This permission-only repair requires
no native test rerun, while the exact-source archive requirement remains in
force.

Dirty execution is not relabelled clean. Midpoint and automatic-review receipts
must match complete canonical source maps and the embedded build fingerprint,
including paths, modes and symlink objects. The photo receipt uses the distinct
`dirty_manifest_equivalent_with_reviewed_post_native_nonruntime_delta` kind:
exactly four reviewed documentation/Release-denylist objects differ after
compilation. One document was reconstructed from retained output and must match
its independent pre-native SHA-256 and Git object. No runtime, test or project
bytes may be hidden in this exception. Before/after maps, the original command,
managed cache destination, log-bound XCResult, exact method/parameter inventory,
SDK/runtime and original result disposition are checked again. Exports are
regenerated from the original bundles, not accepted as self-authored passes.

Journey reuse names every changed owned path, its accepted run/method mapping,
and required essential methods. The six Insight/queue/chat smokes remain in the
legacy 40: exact method-body hashes and unchanged fixture/runtime dependencies
are checked rather than automatically rerunning them. A changed assertion,
fixture or owner invalidates that reuse. Signed archive, backend, install-over,
consent and physical-device prerequisites cannot use this journey exception.

The new Debug-only photo harness requires a current-source unsigned Release
archive and binary exclusion check. The **iOS Consolidation Release Archive**
workflow runs only the standard archive job, with identical toolchain, limits,
assertions and artifact retention. `check-ios-release-archive-workflow.py`
requires byte parity; only the parent scope dependency becomes its contract
check. It runs on the prepared branch or manual dispatch, never publishes to
Apple and does not start unit shards. **iOS Evidence Recovery** also runs on
that prepared branch. Publication of either remains separately authorized. The
normal native workflow and its Production readiness result are unchanged.

For this successor, add `--archive-run ARCHIVE_RUN_ID` to `assess`. The verifier
requires successful exact-source recovery and archive workflows, rehashes the
small archive evidence download, verifies its embedded source fingerprint,
version, dSYM, privacy, ATS, normal OAuth and Debug-seed exclusion, and binds
the separately retained unsigned archive's ID, SHA-256 digest and size. Missing
archive evidence blocks acceptance. The unsigned object cannot be distributed;
Organizer still owns the eventual signed archive. The final assessment records
compiled application revisions separately from the verifier/control revision. No
full suite is required solely for these reviewed follow-ups, and no publication,
merge, backend mutation or distribution authority is granted.

`--stage qa-upload` is a distinct preparation assessment, requiring the exact
signed archive, compatible beta backend and a reviewed consent-rollout readiness
record. It only prepares an authorized Organizer upload/Apple processing; it
does not permit assignment to any tester group. Completed consent distribution
safety and explicit bounded migration-QA group authorization precede that
assignment. The processed build can then supply the physical install-over and
device evidence which cannot exist before processing. Final `--stage testflight`
continues to require all five prerequisites before general beta distribution.
The
[current schema gate](14-ios-release-versioning.md#current-consolidated-candidate-source-derived-v74-target)
uses the actual prior-store identity and current V74 source, not stale V50/V51
expected values. No stage grants operation authority.

### Repository Rule Setup

Use the
[direct-main development policy](../release-evidence/README.md#direct-main-development-policy--september-22-2026):
allow ordinary main pushes without a required PR or pre-push status check,
retain administrator enforcement, and prohibit force pushes and branch deletion.

`iOS Build and Test / Production readiness` remains the stable result to inspect
for the exact main commit on the standard route. This reviewed consolidation may
instead satisfy native acceptance through the policy-bound alternative above.
Standard hosted validation requires every ordinary unit suite, all six critical
UI smokes, and Release archive on that SHA; a scope-only success cannot
substitute. Dedicated integration and app-release acceptance are separate
requirements; see the
[literal qualification contract](./18-ios-runtime-quality-and-benchmarking.md#literal-native-disposable-sql-recovery-qualification).
Existing PR and merge-group triggers remain optional validation support, not a
required development path. A direct main push runs the applicable iOS gate once
and needs no merge or post-merge rerun. Admin Vercel promotion still requires
its same-commit Deployment Check independently of branch rules.

### Xcode Organizer Distribution Contract

Distribution is deliberately outside CI. Only after exact-SHA **iOS Build and
Test** (or the reviewed consolidation TestFlight assessment for this beta
candidate, or
[combined test results](14-ios-release-versioning.md#combined-test-results-for-internal-testflight)
for an internal-only upload), applicable dedicated integration and app-release
acceptance pass, and distribution is explicitly authorized, an operator archives
the clean revision with Xcode and uploads it with Organizer **TestFlight & App
Store**. Automatic signing and **Manage version and build number** remain
enabled. Apple credentials stay in Xcode and the macOS Keychain; no workflow
receives signing certificates or App Store Connect private keys.

`scripts/test-ios-xcode-release-workflow.sh` proves that:

- the retired GitHub TestFlight workflows and publisher/export scripts remain
  absent;
- CI's Release archive remains explicitly unsigned and validation-only;
- the Release preflight authorizes only clean automatic-signing Organizer
  archives with synchronized version values and production client config;
- no GitHub workflow contains an Apple signing or upload implementation;
- the canonical runbook keeps Xcode as the sole distribution authority; and
- the agent workflow remains a pointer to that runbook rather than a competing
  release recipe.

`scripts/test-ios-versioning.sh` supplies an isolated Git fixture for the source
fingerprint and both preflight modes. It proves that CI cannot sign or allocate
a validation build, Organizer requires automatic signing and a local team, all
resolved version values match the repository baseline before archive, RevenueCat
production configuration is present, and dirty or hidden Git source is rejected.

Repository source tests cannot prove current Apple account access, signing
profiles, upload delivery, processing, aggregate SDK declarations, App Store
privacy answers, or physical-device behavior. Release managers collect
Organizer, Xcode privacy-report, App Store Connect, beta, and device evidence
during an authorized release. Follow the
[operator runbook](./14-ios-release-versioning.md) for setup, archive, upload,
promotion, and emergency recovery.

Successful `main` and manual runs retain the unsigned validation archive for
seven days. Every run retains compact SHA/toolchain/test or archive evidence for
fourteen days; failed runs also retain the raw `.xcresult`, package-resolution
log, and `xcodebuild` log. The validation archive must never be exported or
uploaded to App Store Connect.

The startup-safety lane allows 35 minutes for a cold build within a 65-minute
job. The build creates a fresh DerivedData directory and compiles the
`merianTests` target with the locked packages. After the build, the lane waits
up to five minutes for the selected simulator to finish booting with
`simctl bootstatus -b`. A build or boot failure stops the job before test
execution. The failure artifact includes the simulator boot log when available.

After boot, the lane has up to eight minutes to discover the selected methods
with `-enumerate-tests`. This launches the test host without executing the tests
and records the compiled inventory before the 12-minute execution step.
Discovery and execution both use `test-without-building -xctestrun` with the
same single Merian simulator manifest, destination and 23 suite selectors.
Neither invocation reopens the project or resolves Swift packages. The job
rejects missing, ambiguous or filtered products and checks the Debug host and
test bundle. Xcode runner parallelism is disabled on the selected simulator.
Swift Testing peers can still overlap within that process. Discovery rejects
disabled methods within selected suites. The failure artifact includes the
compiled inventory when available. The result must contain the expected unit
target, every selected method exactly once and only passing results.

The cheap workflow contracts run with:

```bash
make test-ios-ci-tooling
```

That portable target tests the fail-closed scope detector, immutable action
pins, exact-SHA checkout, generated-project source membership, complete compiled
unit inventory/shard reconciliation, merge-queue trigger, unsigned
validation-only Release archive, embedded source provenance, product/dSYM
checks, automatic-signing Organizer preflight, exact privacy-manifest
declarations, project/archive/IPA manifest placement, version-baseline
synchronization, rejection of hidden `assume-unchanged`/`skip-worktree` source
state, generated release-phase cardinality and ordering, focused-result
validation, and structured failure diagnostics. It also proves the retired
GitHub signing/upload path remains absent. The hosted project-guardrail lane
runs this target on Ubuntu without booting a simulator. Its Ruby parser is
pinned by `scripts/ios-tooling/Gemfile.lock`; CI installs the locked bundle and
runs `bundle exec make test-ios-ci-tooling` with `BUNDLE_GEMFILE` pointing at
that manifest. The generated-identity test uses the tracked lowercase
`merian.xcodeproj` path on case-sensitive runners. This lane does not replace
compilation, simulator execution, Organizer upload validation, or
physical-device QA.

The membership implementation and its adversarial missing, unexpected, and
orphan-source fixtures run in the macOS unit job. They can also be run locally
when the Ruby `xcodeproj` gem is installed:

```bash
bash scripts/test-ios-project-source-membership.sh
bash scripts/check-ios-project-source-membership.sh
```

If the current-project check fails after a source-layout change, update
`project.yml`, run `make xcodegen`, and commit both the source-of-truth and
generated project changes.

### Evidence And Failure Triage

Start with the job summary, then use the retained artifact that matches the
failure:

| Failure                                                               | Artifact or local action                                                                                                                                                                                                                                                                                              |
| --------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Simulator identity                                                    | Inspect `ios-unit-build-identity-<run-id>-attempt-<attempt>` or `ios-unit-identity-<run-id>-attempt-<attempt>-<index>`; host preparation and a model observation alone do not qualify resources.                                                                                                                      |
| Focused runtime requalification                                       | Inspect `ios-unit-requalification-<run-id>-attempt-<attempt>`; require its exact product/plan digests, all three compiled suites and every protected parameter case.                                                                                                                                                  |
| Unit compilation or inventory                                         | Inspect `ios-unit-build-<run-id>-attempt-<attempt>` for build and enumeration diagnostics.                                                                                                                                                                                                                            |
| Unit shard execution                                                  | Inspect `ios-unit-failure-<run-id>-attempt-<attempt>-<index>` for that shard's `.xcresult` and execution log, and its corresponding `ios-unit-shard-<run-id>-build-<build-attempt>-attempt-<execution-attempt>-<index>` coverage receipt.                                                                             |
| Unit result is empty, skipped, incomplete, or misses a critical suite | Inspect `ios-unit-test-evidence-<run-id>-attempt-<attempt>` and the shard receipts; inspect original and retry envelopes; use one **Re-run failed jobs** only under the version-4 contract, otherwise diagnose and create a new build origin. Do not weaken inventory reconciliation or the critical-suite validator. |
| Critical scan UI smokes or focused-result validation                  | Inspect `ios-critical-scan-ui-evidence-<run>-attempt-<attempt>` and `ios-critical-scan-ui-failure-<run>-attempt-<attempt>`; require the exact six protected cases.                                                                                                                                                    |
| Privacy manifest source or target membership                          | Run `make validate-ios-privacy-manifest` and `make validate-ios-project`; compare the declaration with the canonical privacy contract rather than weakening the validator.                                                                                                                                            |
| Privacy manifest missing or invalid in the archive                    | Download `ios-release-archive-failure-<run>-attempt-<attempt>`; inspect `Merian.app/PrivacyInfo.xcprivacy` and regenerate the project if Resources membership drifted.                                                                                                                                                |
| ATS exception or insecure source origin                               | Run `make validate-ios-transport-security`; remove the exception or repair the HTTP/credentialed origin rather than weakening the validator.                                                                                                                                                                          |
| ATS or configured-origin drift in the archive                         | Download `ios-release-archive-failure-<run>-attempt-<attempt>` and inspect the final `Merian.app/Info.plist` plus resolved `SUPABASE_URL`.                                                                                                                                                                            |
| Release archive, embedding, or dSYM                                   | Download `ios-release-archive-failure-<run>-attempt-<attempt>` and compare it with `ios-release-archive-evidence-<run>-attempt-<attempt>`.                                                                                                                                                                            |
| Intended release SHA was out of scope                                 | Use the reviewed proportionate route for this consolidation candidate; otherwise manually dispatch **iOS Build and Test** on the intended ref for complete current-SHA evidence.                                                                                                                                      |

For a unit shard failure, inspect Xcode's structured result summary
(`summary.json`) and result tree (`tests.json`) in its retained coverage
evidence. If those files are unavailable, use `xcresulttool` on the retained
shard `.xcresult`; inspect structured `testFailures`, failed test cases and
descendant failure messages before falling back to the shard execution log. The
Linux aggregate emits a coverage summary only after successful reconciliation
and protected-case validation. Its retained aggregate files, when produced,
remain available even if the protected-case validator fails. Do not infer the
failed test from arbitrary application messages containing `error:`.
Negative-path tests intentionally exercise reply failures, unreadable stores,
cancellation, and network errors while passing.

The hosted run is authoritative for simulator and archive behavior. A local
source-contract pass cannot substitute for its exact-SHA test and archive
results.

Full-target tests must not depend on files or singleton state left by another
test. Create media fixtures under a unique temporary directory and remove them
afterward; when the behavior specifically resolves a Documents reference, create
a unique real Documents file and clean it up. A test that exercises a shared
manager must capture and restore every stateful dependency it uses, including
injected contexts, and explicitly select the durable-context or `UserDefaults`
fallback path it intends to verify. View-model fixtures must also set routing
identifiers and active media rather than relying on presentation side effects
that are absent in a unit test.

Swift Testing's `.serialized` trait serializes descendants within one suite; it
does not prevent a different suite from mutating the same process-wide resource
at the same time. Tests that temporarily own shared network-client overrides
must use `.sharedProcessState(.networkClientOverrides)`; queue fixtures use
`.sharedProcessState(.offlineQueueManager)`; gamification suites use
`.sharedProcessState(.gamificationManager)`; and badge suites use
`.sharedProcessState(.appIconBadgeCoordinator)`. The recursive trait lives in
`MerianTests/Support/SharedProcessStateTestTrait.swift`. Claim every required
resource in one trait when a case owns more than one; never nest overlapping
traits or acquire resources separately. Apply the trait at suite scope when
every case uses the resource, or only on individual tests otherwise.
`SharedProcessStateGate` admits whole resource sets atomically, preserves FIFO
among overlapping requests, removes cancelled waiters, and rejects stale/double
releases. Disjoint resource sets may execute concurrently.
`SharedProcessStateGateTests` covers those contracts.

Capture's XCTest fixture inherits `Support/OfflineQueueTestCase.swift`, which
holds the same two-resource lease from async setup through synchronous teardown
and async cleanup. `OfflineQueueTestState` restores the prior model context
before releasing either framework's queue lease; it is not a complete manager
reset. Each test must restore other fields it changes and await only the work it
started. Do not cancel or drain app-host tasks as fixture cleanup. Queue enqueue
fixtures use `startSyncImmediately: false` and the `onQueued` continuation
instead of sleeping while a live upload starts. Generic Insight context fixtures
return an explicit context without configuring shared repositories or launching
startup tasks. Lifecycle admission tests inject inert consent/maintenance
actions; the live scheduler route remains source-guarded. The mirrored
`OfflineJobSchedulerTests` exercises the actual drain ordering with inert
operations, suspends each async effect in turn, and checks future-wake admission
and offline cancellation on a fresh scheduler. Its structured child and
cancellation-aware streams finish before queue state is restored. This is
dispatch-policy coverage, not a durable staged claim or provider replay; those
remain separate queue concerns. Route and paywall tests inject private request
sinks rather than observing app-host presentation singletons.

Scan-bound Insight fixtures must reproduce the production identity topology: the
inference engine's completed `SpeciesData.scanId`, `activeLocalRecord`,
`activeLocalRecordId`, and `toolbarRecordSnapshot` must identify the same scan
before a toolbar or persisted Field Notes assertion is meaningful. Do not make
the runtime identity guard permissive to accommodate a fixture that binds only
an ID. Similarly, an Edge mock that represents a handler-owned `404` must
include `X-Merian-Handler: 1`; omit that marker only when testing the platform
route-unavailable path, which deliberately retains optimistic local state.

## Core Suites

Tests are organized under `apps/ios/MerianTests/Core` and
`apps/ios/MerianTests/Features`:

- `Core/<CoreArea>/` mirrors cross-feature services, managers, actors,
  infrastructure, and shared app policies from `apps/ios/Merian/Core`.
- `Features/<Feature>/<ProductArea>/` mirrors user-facing product areas from
  `apps/ios/Merian/Features`.
- If a test covers a Core manager that happens to surface in a feature screen,
  keep the test under `Core`.
- If a test covers local product-area behavior, view models, display policy, or
  feature-only helpers, keep the test under the matching feature folder.

Example:

```text
MerianTests/
  Core/Data/OfflineSync/
  Features/Capture/Describe/
  Features/Scans/Library/
  Features/Scans/Collections/
  Features/Scans/Map/
  Features/Profile/UserProfile/
  Features/Profile/Settings/
```

### Profile UserProfile

`apps/ios/MerianTests/Features/Profile/UserProfile/` mirrors the visible Profile
product area. The cache integration test remains under the Core manager that
owns the cache:

- `AchievementsCalculatorTests` and `ProfileDatabaseActorTests` cover pure award
  policy, projection fields, inserted and in-place mutation invalidation,
  heatmap/streak values, and achievement-detail mapping.
- `Core/Data/OfflineSync/ProfileActorCacheTests` locks replacement of the
  long-lived award actor when the owning `ModelContainer` changes.
- `ProfileTabViewModelTests` cover local-only refresh, cached then authoritative
  Field trip progress, server failure fallback, app-event invalidation, and late
  account response fencing.
- `ProfilePublicationsViewModelTests` cover normalized owner loading, cursor
  pagination, stable deduplication, owner replacement, and refresh supersession
  and cancellation retry for an in-flight append.
- `AchievementDetailViewModelTests` cover foreground/background load behavior,
  overlap cleanup, telemetry, stale completion fencing, and cancellation.
- `UserProfileAvatarCoordinatorTests` cover live presentation-slot admission,
  empty crops, preparation and server failures, and account replacement during
  upload.
- `ProfilePublicationRecoverySummaryTests` and `UserPersonaTests` lock recovery
  presentation and exact persona tier boundaries.

Keep wire decoding and endpoint request construction in Core Network tests;
feature tests replace the narrow dependency closures and must not instantiate a
live Supabase or network client.

After `make xcodegen` and build-for-testing, run the canonical Profile matrix
against the same built products:

```bash
xcodebuild test-without-building \
  -scheme Merian \
  -project Merian.xcodeproj \
  -destination 'id=<booted-simulator-id>' \
  -only-testing:merianTests/AchievementsCalculatorTests \
  -only-testing:merianTests/ProfileDatabaseActorTests \
  -only-testing:merianTests/ProfileActorCacheTests \
  -only-testing:merianTests/ProfileTabViewModelTests \
  -only-testing:merianTests/ProfilePublicationsViewModelTests \
  -only-testing:merianTests/AchievementDetailViewModelTests \
  -only-testing:merianTests/UserProfileAvatarCoordinatorTests \
  -only-testing:merianTests/ProfilePublicationRecoverySummaryTests \
  -only-testing:merianTests/UserPersonaTests
```

Then run the complete `merianTests` target. Manually verify account transitions,
Profile event refresh, avatar picker/crop/upload/error timing, achievement
detail navigation and Insight return, Field trip badge routes, publication
recovery and pagination, VoiceOver, large Dynamic Type, and light/dark
appearance.

### Profile Settings

`apps/ios/MerianTests/Features/Profile/Settings/` mirrors the Settings product
area. Keep shared manager and transport contracts in their Core suites; use
injected closure dependencies for Settings state tests:

- `AccountSettingsViewModelTests` locks confirmation and auth-transition fences,
  purchase-continuity refusal, fresh and recovery deletion paths, stable error
  mapping, local purge delegation, overlapping-deletion feedback isolation, and
  sign-out failure copy.
- `ExportScansViewModelTests` covers successful queue presentation, the stable
  24-hour rate-limit message, single-flight overlap rejection, logging, and
  unexpected failure recovery.
- `FeedbackSurveyViewModelTests` covers required ratings, exclusive choices,
  stable request ordering, success reset, submission failure, and overlapping
  submission rejection. `FeedbackSurveyTests` retains only prompt/cooldown
  policy, without a shared network override. `ProductFeedbackEndpointTests` owns
  its rehomed survey endpoint regression and Community feedback encoding;
  `ExportEndpointTests` owns export request coverage. Cross-boundary changes
  also require the
  [Core Network enrichment/export/feedback matrix](../../apps/ios/Merian/Core/Network/README.md#enrichment-export-and-feedback-verification).
- `NotificationSettingsViewModelTests` covers authorization decisions, deferred
  enablement, disable behavior, stale-refresh fencing, and exact
  remote-registration reason values. The live adapter delegates to Core
  Notifications' `PushNotificationManager`; it does not own push payload
  construction. `NotificationEndpointTests` and
  `NotificationAndPublicProfileEndpointTransportTests` retain wire/replay
  coverage. Cross-boundary changes also require the
  [Core Network notification/public-profile matrix](../../apps/ios/Merian/Core/Network/README.md#notification-and-public-profile-verification).
- `PlanViewModelTests` covers plan-display policy, restore single-flight,
  cross-action fencing, subscribed dismissal, and provider error feedback for
  paywall and plan management, including single-flight manual offering retries
  after an unavailable result and rejection of already-cancelled loads.
- `SettingsPreferenceInteractionTests` covers geoprivacy write serialization and
  latest-selection coalescing plus expedition-mode persist-before-reconcile
  ordering.
- `SettingsArchitectureTests` enforces the 600-line production-file ceiling and
  prevents Settings views/components from resolving endpoint, Supabase,
  notification-center, application-container, platform-action, repository, or
  RevenueCat action owners directly.
- `ChangelogTests` retains local catalog decoding, ordering, optional metadata,
  and user-facing terminology coverage.

After `make xcodegen` and build-for-testing, run the Settings matrix against the
same built products:

```bash
xcodebuild test-without-building \
  -scheme Merian \
  -project Merian.xcodeproj \
  -destination 'id=<booted-simulator-id>' \
  -only-testing:merianTests/AccountSettingsViewModelTests \
  -only-testing:merianTests/ExportScansViewModelTests \
  -only-testing:merianTests/FeedbackSurveyViewModelTests \
  -only-testing:merianTests/NotificationSettingsViewModelTests \
  -only-testing:merianTests/PlanViewModelTests \
  -only-testing:merianTests/SettingsPreferenceInteractionTests \
  -only-testing:merianTests/SettingsArchitectureTests \
  -only-testing:merianTests/FeedbackSurveyTests \
  -only-testing:merianTests/ExportEndpointTests \
  -only-testing:merianTests/ProductFeedbackEndpointTests \
  -only-testing:merianTests/EnrichmentExportFeedbackTransportTests \
  -only-testing:merianTests/EnrichmentExportFeedbackBoundaryTests \
  -only-testing:merianTests/ChangelogTests
```

Then run the complete `merianTests` target. Manually verify Settings route and
sheet presentation, theme and Workspace preference persistence, rapid geoprivacy
changes, expedition-mode hardware reconciliation, notification permission
outcomes, conflicting purchase/restore actions, feedback-survey focus and
cooldown, export loading/success/error states and repeated taps, sign-out and
deletion recovery, VoiceOver, large Dynamic Type, and light/dark appearance.

### Analytics & Telemetry

- **`AppTelemetryTests.swift`**: Installs a local capture handler and calls
  `AppTelemetry.initialize()` in `setUp()` so the `isInitialized` guard passes
  without touching the live PostHog SDK. The tests cover every public signal,
  preserved event names, `event_source = "ios_client"`, and the Pro
  paid/complimentary/historical-trial/free scan payload matrix.
- **`PostHogManagerTests.swift`**: Must use an observable SDK/network boundary,
  not only no-crash singleton calls. It must prove no setup, identification,
  capture, feature-flag reload, or network request before a current-disclosure
  grant at the all-version provider head and after withdrawal/account change. It
  must also lock every disabled automatic capture mode. The host-scoped
  transport gate must close before the preserved `reset → optOut → close`
  sequence so reset-time feature-flag reload is rejected locally.
- **`ConsentLedgerStore` failure matrix**: Inject ledger read/write, revocation
  journal read/write/cleanup, and restart failures independently. Onboarding may
  complete only after a verified atomic ledger write. A failed analytics
  withdrawal must close the in-memory gate immediately, retain the exact event
  in the Keychain journal across restart, replay it without changing immutable
  evidence, and preserve multiple account-owned withdrawals while storage is
  unavailable. Also test the independent fallback where journal write fails but
  the atomic ledger succeeds.
- **Consent lifecycle matrix**: Cover all three final-screen switch
  combinations; no Gemini request without current age plus Terms/Gemini
  evidence; optional analytics grant and withdrawal across devices; offline
  revocation; ghost-to-permanent-account merge; account switching; foreground
  synchronization; Realtime startup/failure recovery; idempotent retry; and
  immutable/timestamp-protected RLS rows. Absence of an analytics grant must
  remain off and analytics must never gate core functionality. The launch matrix
  must distinguish unresolved evidence from resolved absence: clear the local
  ledger for a completed account, verify no Ready frame appears while remote
  evidence is restored, then verify the restored-evidence path opens the
  workspace and the truly-absent path opens Ready. Also cover first-launch
  Welcome and every non-cancellation restoration failure boundary. Network-like
  and durable-ledger-write failures must keep root presentation at
  `.restoringConsent`, advance through 5-, 10-, and 20-second retry attempts,
  remain retryable after exhaustion, and route to Ready only after a later
  successful empty authoritative merge. Cover immediate manual retry, duplicate
  same-account auth without retry-budget consumption, stale retry rejection
  after account switch, and synchronization invalidation returning a canceled
  wait to `.reconciling` with a fresh budget. Cancellation during account
  replacement must remain unresolved; duplicate same-account auth after
  resolution must not reopen restoration. For both Gemini and analytics, cover
  both inverse cross-device orders: a delayed offline grant after a synchronized
  revocation is rejected, while a delayed offline revocation after a
  synchronized grant is accepted and rebased to that grant. Repeat the
  revocation case across an app upgrade: create it under the prior disclosure
  and old observed parent, append a current-version grant, then upload the
  queued revocation. Database coverage must assert that both RPCs rebase its
  stored parent to the current grant; Edge and iOS coverage must assert that the
  all-version revoked head denies even while a current-version grant row exists.
  Retry the latter with its originally observed parent to prove event-ID
  idempotency, assert iOS persists the server-returned accepted parent and
  revision, and retain database assertions that the account-row lock precedes
  the provider-stream advisory lock. The disposable database suite must execute
  `_tests/legalConsentConcurrencyDb.test.ts`, which blocks both provider callers
  on the account row, releases them together, and requires a revoked final head
  for both lock-acquisition orders. Cross-disclosure ownership is split
  deliberately: `legal_consent_security.sql` executes the stale-parent rebase
  and Gemini denial in PostgreSQL; `_shared/posthog_test.ts`,
  `_shared/aiQuota_test.ts`, and `_tests/legalConsentMigrationContract.test.ts`
  lock the Edge queries, denial mapping, head-before-rollout source contract,
  exact iOS wire DTOs and live query shape, service retry mapping, policy
  versions, and manager-supplied synchronization fence; and
  `SupabaseManagerTests` proves both iOS gates remain closed after merge and
  restart when an older-disclosure revocation owns the greater revision. Release
  closure additionally requires one exact-SHA new-install transaction: complete
  Ready under a new anonymous account, observe all three required rows upload
  and refetch for that same account, then complete the first ordinary scan with
  exactly one Identify/provider dispatch. A forced missing-row variant must
  return `403 ai_consent_required`, preserve scan/media across relaunch, consume
  no included-Pro or daily-Flash allowance, schedule no automatic inference
  retry while consent is invalid, and automatically resume exactly one eligible
  original scan ID only after fresh head-anchored approval. Prove released,
  deferred, mismatched, and cross-account rows stay paused. Run a real
  `402 pro_required` and `429 ai_quota_daily_exceeded` case separately to prove
  neither enters consent recovery. Source type-checking or an injected
  network-unit test cannot replace this account/Edge/database/device evidence.
  See the
  [first-scan consent-policy incident](../incidents/2026-08-first-scan-consent-policy-retry-loop.md).
- **`GamificationManagerTests.swift`**: Validates persistence, asserting correct
  math updates against user local scores so UI progression trackers do not skew
  unexpectedly. It directly locks the account reset's observable and persisted
  state; account-cleanup coverage separately locks the exact key inventory and
  post-persistence runtime delegation.
- **`UsageManagerTests.swift`**: Validates the advisory daily capture meter
  without treating it as a live API constraint. The suite exercises the normal
  default plus DEBUG override; `FeatureFlagsTests` locks the shipped
  `.unlimitedFreeScans` default to `false`. Server authorization is covered
  separately by the Edge and database quota suites.

### AI & Data Architectures

- **`scripts/test-check-ios-migration-source-guardrails.sh`**: Runs the source
  guardrail against isolated fixtures, including a valid V47 plan padded beyond
  pipe capacity, missing source/stage entries, a forbidden recent source, and a
  safe-mode factory that incorrectly reintroduces the historical plan. A
  separate adversarial fixture replaces the independent full-plan initialization
  with a recent-source plan and proves the guard rejects that weakened coverage.
  Extracted-text checks use here-strings so an early `grep -q` match cannot
  produce a `printf` SIGPIPE failure under `pipefail` or hide a forbidden match.
  Run this regression through `make test-ios-ci-tooling`.
- **`MigrationPlanTests.swift`**: Two-tier structural guard for the SwiftData
  migration plan.
  - `migrationPlanContainerInitializesWithoutCrash`: exercises the full
    `MerianMigrationPlan` through the Objective-C-exception-safe construction
    boundary. It catches init-time stage validation failures on iOS 26 as an
    independent plan contract; fresh/current persistent stores and the empty
    in-memory safe-mode store intentionally open without a migration plan and
    have separate disk-backed, bootstrap, architecture, and source-guardrail
    coverage.
  - `migrationFromV30ToV33DoesNotCrash`: creates a real V30 disk store then
    reopens with a short source-isolated V30→V33 test plan. On iOS 26+ this
    keeps the historical lightweight/custom hop covered without forcing the
    fixture through unrelated recent-stage validation. The separate
    `fullHistoricalEqualReferenceFailureIsLegacyRescueEligible` test covers the
    production startup contract for full-historical equal-reference failures:
    classify them as non-corrupt legacy migration failures that are eligible for
    `store-rescue/`. The V30→V33 test validates the V31 (`isFlagged`)
    lightweight addition, the V32 (`isUploaded`) lightweight addition, and the
    V33 custom `migrateV32toV33` stage (backfilling `scanStateRaw` from the old
    booleans) in a single migration pass. Update the "from" version and
    description when a new schema is added. Run both tests on an iOS 26
    simulator on every schema bump.
  - `knownGoodV48RequiredValueFailureUsesLegacyRescue` and
    `optionalQueueV48RequiredValueFailureUsesLegacyRescue`: synthesize the
    required-value validation errors seen in TestFlight and assert that
    recent-source V48 failures are archived under `store-rescue/` instead of
    returning to safe mode. The V48 migration source contract remains covered by
    source guardrails because current SwiftData can reject malformed historical
    rows before a repair migration gets a save boundary.
  - Media-schema coverage now includes reusable disk-store fixture helpers,
    `testFullMigrationV39ToV40BackfillsMediaJSON()`,
    `testFullMigrationV40ToV41BackfillsCapturedMediaEntries()`, typed
    `StoredMediaReference` round-trips, and
    `testCapturedMediaSnapshotBuildsSharedDerivedViews()`. V47→V49 coverage also
    keeps disk-based queued-scan fixtures for image, video, audio,
    description-only, and mixed-media submissions, with display video media,
    inference-only frame paths, durable retry defaults, and a
    `scan-ingestion:{id}` scheduler row so startup-safe-mode regressions are
    caught before release. The V47 fixture also guards the snapshot-backed
    scheduler-row migration shape that prevents SwiftData from casting stale V47
    queued rows as the current model during `didMigrate`. This is the preferred
    place for schema-version migration fixtures and SwiftData checksum
    regressions.
  - V49→V50 coverage verifies that the lightweight migration preserves existing
    queued scans and permits a new `OfflineQueuedScanGoalHint` companion with
    the same scan ID. V50→V51 coverage verifies that the collection tombstone,
    queue, media, and goal-hint graph survives while unowned device-global
    species preferences are discarded. Before opening each fixture, the test
    calls the production metadata decision path and proves the real disk store
    reports major `49` or `50` and selects `.recentSource(.v49)` or
    `.recentSource(.v50)`. The V50 fixtures must additionally prove checksum
    classification as `.frozenSnapshot` or `.releasedActive`. The V49 fixture
    opens with `MerianRecentV49MigrationPlan` (`[V49, frozen V50, V51]` and two
    hops); original V50 opens with `MerianRecentV50MigrationPlan`, and
    processed-release V50 opens with `MerianReleasedActiveV50MigrationPlan`.
    Each V50 plan contains its exact source graph and one custom hop to V51.
    Store-recovery tests keep the exhaustive recent-source enum consecutive and
    ending at `CurrentSchema - 1`; container-factory dispatch has no default
    branch, so a future source case cannot silently use the full historical
    plan. Queue and collection tests cover hint/tombstone persistence through
    foreground and background completion, inbound shielding, acknowledgement
    purge, and deletion/orphan cleanup. The real-device install-over gate
    remains separate release evidence; simulator-created stores cannot satisfy
    it.
- **`Core/Data/StoreRecovery/ModelStoreRecoveryCoordinatorTests.swift`**:
  Launch-recovery guard for configuration, store metadata parsing, V50 checksum
  routing, migration hints, corruption-only quarantine eligibility, legacy
  rescue eligibility, and safe-mode policy.
- **`Core/Data/StoreRecovery/ModelContainerBootstrapperTests.swift`**: Verifies
  the live plan-free in-memory safe-mode factory, an injected successful
  fallback, and the terminal blocked outcome when even in-memory container
  construction fails.
- **`Core/Data/StoreRecovery/StartupStoreDiagnosticTests.swift`**: Verifies
  fresh-store metadata behavior, opaque metadata-identifier and custom-domain
  fingerprints, telemetry projection, and rescue outcome flags.
- **`Core/Data/StoreRecovery/StoreRecoveryArtifactArchiverTests.swift`**:
  Verifies exact SQLite/WAL/SHM moves, rescue manifests, and rejection of raw
  paths, emails, custom domains, and failure prose from support artifacts. Its
  injected failure cases prove a move that mutates before throwing and a failed
  manifest write both restore every source artifact at its original path with
  its original bytes and never report archive success.
- **`Core/Data/StoreRecovery/StoreRecoveryArchitectureTests.swift`**: Freezes
  declaration ownership, pure-layer imports, mirrored test ownership, the
  600-line boundary, safe mode's independence from historical plan validation,
  and the Store Recovery-wide exclusion of Auth, Keychain, Supabase, sign-out,
  and current-user state. The focused drift lane is
  `.github/workflows/ios-startup-safety.yml`; it runs all five Store Recovery
  suites, the App-root architecture and presentation suites, and
  `MigrationPlanTests` alongside the loader, cloud-repair, and image-ownership
  suites, `LocalScanMediaRecoveryRevisionTests`, and `ScanThumbnailLoaderTests`.
  It also selects recovery registration, Core Data integration, and
  queue-container cache regressions so startup recovery and post-startup
  image-loading boundary failures are caught together. Native admission and
  account-lifetime suites cover failed-opening propagation, borrower shutdown,
  and fence retention until borrowers exit. `NativeMediaSceneLifecycleTests`
  covers coalesced drain/renewal, failed cleanup, bounded foreground retry and
  stale completion; `AppLifecycleManagerTests` preserves the independent privacy
  erasure wake when scene renewal fails. The fast preflight applies the existing
  App root 600-segment ceiling to `App/Lifecycle`; `AppRootArchitectureTests`
  and `IOSHygieneClosureArchitectureTests` remain the owning architecture
  checks. The cheap `.github/workflows/ios-project-guardrails.yml` lane runs
  `make validate-ios-project`, `make validate-ios-migration-guardrails`, and
  `make validate-ios-event-routing` first, so known-bad source shapes fail on
  Ubuntu before the slower macOS simulator job spends time resolving packages,
  building, or booting a simulator. Startup Safety has no outer event path
  filters: every pull request and main push reaches its full-history scope
  detector. The simulator steps may skip only after a complete push or PR
  merge-base diff resolves without startup/schema/recovery, image-loading, or
  scope-control changes. Missing commits, malformed events, or comparison
  failures require simulator verification. Manual, scheduled, and merge-queue
  runs always execute the focused lane. The temporary-repository regressions in
  `scripts/test-ci-detect-startup-safety-source-changes.sh` cover shallow
  history, empty valid diffs, PR divergence, renames, and fail-closed
  resolution. `scripts/test-ios-build-and-test-workflow.sh` also preserves the
  retained-image UI/modifier trigger paths and focused suite selectors; the
  migration guardrail verifies the canonical detector retains the released V50
  snapshot. Broad iOS changes also enter the full compiled gate described above.
  - Source-level migration guardrails fail if `SchemaVersions.swift`
    reintroduces `try? context.save()` / `try? modelContext.save()` in custom
    stages, active/global `FetchDescriptor` types inside `MerianMigrationPlan`,
    active model convenience helpers such as `replaceCapturedMedia(...)`, or
    bare active `CapturedMediaEntry` relationship targets inside retired
    schemas. V40→V41 media-entry backfill coverage also requires new
    relationship rows to be inserted through the migration `ModelContext` before
    assignment. They also keep the duplicate-prone V44/V45/V46 recent cluster
    collapsed out of the full historical runtime migration path so SwiftData
    cannot reject startup with duplicate version checksums. Disk-backed
    migration tests should open `ModelContainer` through the Objective-C
    exception bridge so SwiftData `NSException`s are reported as test failures
    with their original reason instead of aborting the whole test runner. V47
    must reuse the V45 checksum representative for unchanged local-scan,
    captured-media, and collection models, while V45 and V46 recent plans must
    keep those sources isolated from each other and route directly to V49 before
    the shared V49→V50→V51→V52→V53 tail. The full historical plan must remain a
    single linear chain through V42→V49→frozen V50→frozen V51→frozen V52→V53;
    V43...V48 belong only to source-isolated plans. V49 must select a dedicated
    `[V49, frozen V50, V51, V52, V53]` plan. V50 must select either
    `[released-active V50, V51, V52, V53]` or `[frozen V50, V51, V52, V53]` from
    an allowlisted store checksum, and an unknown V50 graph must not be guessed.
    The source guardrail must preserve retry order as current store, V51,
    released-active V50, frozen V50, V49, V48, then V47 through V42; checking
    only that every label exists is insufficient. It must also keep the
    V35...V48 `UserSpeciesPreference` aliases chained to the immutable V34
    model; pointing any retired schema at a mutable active type rewrites that
    source schema's checksum. Disk-backed SwiftData migration tests should use
    unique temporary store URLs and must not unlink the `.sqlite`,
    `.sqlite-shm`, or `.sqlite-wal` files during the test process. Core Data may
    keep those file descriptors alive after the visible `ModelContainer` scope
    ends; deleting them in-process can surface as sqlite
    `vnode unlinked while in use` traps in later tests. The workflow's Swift
    package cache key depends on the checked-in
    `Merian.xcodeproj/project.xcworkspace/xcshareddata/swiftpm/Package.resolved`
    lockfile and runs with automatic package resolution disabled so startup
    failures are not hidden behind cold dependency resolution or silent package
    upgrades. The workflow also uploads the raw `xcodebuild` log and appends
    build diagnostics to the job summary when Xcode fails before the selected
    startup tests run, because `xcresulttool get test-results summary` reports
    those build-only failures as `unknown` with zero tests. The startup-safety
    workflow also runs on a daily schedule as a drift check, but it is separate
    from the Supabase production deploy gate.
- **Captured-media focused suites**: `CapturedMediaRecordPersistenceTests.swift`
  locks scalar-JSON-first read precedence for both active record types and
  relationship/active-media round trips. This guards the May 12, 2026 TestFlight
  crash class where SwiftUI layout faulted `CapturedMediaEntry.kindRaw` through
  an invalid SwiftData future backing object. `CapturedMediaValuesTests.swift`
  locks `ObservationContext` normalization and Codable behavior, reference
  Codable compatibility, canonical description/audio order, and audio-path
  filtering; `CapturedMediaResolutionTests.swift` locks HTTPS-only remote
  resolution; `CapturedMediaCloudHydrationTests.swift` locks compatibility
  hydration and replacement; and `CapturedMediaArchitectureTests.swift` locks
  focused owners, the unchanged V51 persisted shape, the retired aggregate, and
  the 600-line review ceiling. Queued inference format admission remains in
  `QueuedInferenceMediaPolicyTests.swift`.
- **`InferenceEngineTests.swift`**: Asserts decoding of `EdgeResponseWrapper`
  and `EnrichScanResponse` payloads via `JSONDecoder`. Also covers
  `activeScanId` lifecycle: `testPrepareForNewScanClearsActiveScanId` verifies
  the pre-scan reset clears the stale ID;
  `testActiveScanIdClearedByInferenceTaskDefer` documents the generation-fenced
  defer contract; `testCancelActiveRequestClearsActiveScanId` verifies explicit
  cancellation clears both the presentation UUID and paired scan ID, because the
  invalidated task defer no longer owns that slot.
  `staleAttemptForSameScanCannotOverwriteReplacementGeneration` fixes the ABA
  contract independently of scan ID: attempt A is rejected while replacement B
  owns the same queued scan and only B may publish result state.
  `dailyQuotaRequestsPaywallWithoutPublishingInsightPlaceholder` injects a
  private paywall-request recorder. It proves each exact daily-quota response
  requests the paywall for visual and nonvisual inference without publishing an
  Insight placeholder or mutating process-wide `UsageManager` presentation
  state.
  - **`/identify` response**: Validates `EdgeResponse` fields (`scan_id`,
    `common_name`, `confidence_score`, `taxonomy`, `insight_data`,
    `species_insights.habitat_description`). Asserts that `species_insights` is
    nil on cache-miss responses and non-nil on cache-hit responses. Note:
    `aiReasoning` is populated from `insight_data.ai_reasoning` (per-scan,
    always present when `insight_data` exists) — it is **not** a separate
    `premium_insights` block.
  - **`/enrich-scan` response**: Validates flat
    `similar_species: [EnrichScanResponse.SimilarSpeciesEntry]` array decoding
    with all four fields (`scientific_name`, `common_name`,
    `reference_image_url`, `iucn_red_list_status`). Asserts sparse entries (only
    `scientific_name`) decode with `nil` optional fields. Asserts absent
    `similar_species` key decodes as `nil`, not empty array.
  - **`load(from:)` integration**: Retains public-engine coverage for historical
    presentation replacement, registered-task exposure, reference-state
    publication, enrichment results, and review-state restoration. Exact
    persisted-field mapping and hydration-plan decisions belong to
    `InferenceHistoricalRecordProjectionTests`; synchronous startup order, Auth
    admission, replacement overlap, and compatibility-reset scheduling belong to
    `InferenceHistoricalLoadCoordinatorTests`; deferred sequencing and
    suspension races belong to `HistoricalHydrationCoordinatorTests` below.
  - **Inference tier**: Validates Flash vs Pro confidence band thresholds via
    `InferenceConfidencePolicy.bands(forInferenceTier:)`. Asserts nil tier
    resolves to Flash for safety. The exact values and fallback are owned by
    `Core/AI/Inference/InferenceConfidencePolicyTests.swift`.
  - **Legacy moderation state**: Asserts `isFlagged` restores from
    `LocalScanRecord` on cold boot (`testLoadFromRecordPopulatesIsFlagged`).
- **`Core/AI/Inference/InferenceWriteCoordinatorTests.swift`**: Executes the
  extracted bounded-write owner directly. It covers the eight-active/eight-
  pending ceiling, overflow rejection, presentation-reset cancellation,
  cancellation-ignoring Auth quiescence, ordered review writes, stale-action
  rejection, confirmation/review generation independence, and bounded per-scan
  action history. `SpeciesMetadataPersistenceTests` separately locks atomic
  local override admission, the effective identity fence for enrichment and
  reference writes, destructive reset/identity replacement, and non-destructive
  historical override refresh.
- **`Core/AI/Inference/InferenceLiveQueueServiceTests.swift`**: Executes the
  injected foreground durable-queue boundary without resolving the live
  singleton. It records exact optional-generation release, claim and
  current-owner decisions, retirement values, generation lookup, adopted-media
  deletion, terminal rejection, and false-result propagation.
- **`Core/AI/Inference/InferenceLiveAttemptCoordinatorTests.swift`**: Executes
  the contained foreground task/identity owner directly. It locks exact
  local-plus-durable validation, queue-less attempts, full-invalidation and
  exact-current retirement callback ordering, re-entrant replacement
  preservation, failed-finalization retirement, recovered-background admission,
  partial durable-identity rejection, the Auth follow-up authorization epoch,
  and suspended same-scan replacement races. Invalidation must detach task and
  identity before durable callbacks and preserve a callback-installed
  replacement. Late successful deletion cannot clear or authorize replacement
  ownership, an Auth-admitted cancellation-ignoring deletion cannot authorize
  follow-up work, and late failed deletion cannot retire it.
- **`Core/AI/Inference/InferenceSessionLifecycleCoordinatorTests.swift`**:
  Executes cross-owner session ordering without constructing the engine or any
  live effect adapter. It locks complete new-scan reset, visual and nonvisual
  replacement including displaced owner, queued-context, and render-clock
  cleanup, coherent visual queue handoff, cancellation, historical-load
  replacement, and the Auth drain's wait for cancellation-ignoring current and
  already-displaced attempt tasks, hydration, and write work. The submission
  suite separately proves a same-scan visual replacement without a new clock
  cannot report its predecessor's first-render duration. The architecture
  sibling freezes critical source order, method-local engine/submission
  delegation, the absence of facade-owned recovery guards or mutations, semantic
  attempt-task operations, effect exclusions, and the 600-line ceiling.
- **`Core/AI/Inference/InferenceSessionLifecycleRecoveryTests.swift`**: Executes
  recovered-result admission directly against the lifecycle owner. It locks
  exact background ownership transfer plus displaced-task detachment and
  cancellation before publication, stale same-scan replacement rejection, every
  queued-result presentation fence, accepted queued-result cleanup/publication,
  and queued-record callback ordering. Shared lifecycle test support supplies
  only inert collaborators and value fixtures; the recovery suite does not
  construct `InferenceEngine` or a managed `LocalScanRecord`.
- **`Core/AI/Inference/InferencePresentationCoordinatorTests.swift`**: Executes
  the non-observable presentation-lifecycle owner directly. It locks prepared
  versus active visual handoff, exact scan/attempt validation, nonvisual
  exclusion from phrase/media context, stale-owner cleanup, exact active finish,
  reset, Auth-admission cleanup, post-drain rejection of re-entrant owner and
  queue context, pending-metric preservation across both Auth phases, and one-
  shot case-insensitive first-render consumption plus exact-source clock
  rebinding. The architecture suite separately prevents effects, observable UI
  state, or the extracted mutable fields from returning across this boundary.
- **`Core/AI/Inference/InferencePresentationStateTests.swift`**: Executes the
  stored observable-value owner directly. It locks complete scan preparation,
  successful-result and queue-handoff publication, cancellation, historical
  replacement including displaced-loader cleanup, visual-to-nonvisual subject-
  distance isolation, and Swift Observation invalidation through the engine's
  source-compatible scalar and value-type media accessors. The architecture
  suite rejects tasks, persistence, networking, logging, filesystem access,
  singleton resolution, and lifecycle identity in this owner, and freezes the
  result-publication order.
- **`Core/AI/Inference/InferenceLiveMediaProjectorTests.swift`**: Executes the
  value-only live media boundary with injected Documents/temporary roots, file
  existence, and secure-URL policy. It locks display-image preference, default
  timeline filtering, explicit owner ordering, aligned audio/video/context
  projection, focus-region carry-through, video poster suppression and fallback,
  retention of a distinct still immediately before video, persisted-image
  remapping, moved-file and temporary-path compatibility, HTTPS rejection
  behavior, and the legacy nonvisual audio-modality decision.
  `InferenceArchitectureTests` separately requires engine delegation and rejects
  the retired mapping/path helpers plus direct `FileManager` access in the
  engine.
- **`Core/AI/Inference/InferenceLiveSubmissionCoordinatorTests.swift`**:
  Executes the singleton-free startup owner against deterministic focused
  collaborators. It locks synchronous visual media/telemetry/identity staging,
  exact one-shot scan-matched first-render benchmarking, audio and Describe
  copy, execution-task registration, Auth-fenced release then retirement, visual
  empty-payload release then retirement, and the retained nonvisual retirement-
  only compatibility behavior. The pipeline architecture suite separately
  freezes both startup orders, engine-only facade delegation, effect exclusions,
  sole task-handle ownership, and the 600-line ceiling.
- **`Core/AI/Inference/InferenceLivePipelineCoordinatorTests.swift`**: Executes
  the singleton-free visual/nonvisual pipeline with deterministic request,
  result, completion, failure, and presentation callbacks. It covers admission,
  empty visual encoding, queue-less modality order, durable nonvisual
  finalization, circuit failure routing, and suspended replacement rejection.
  `InferenceLivePipelineDurableVisualTests.swift` locks the complete
  queue-backed visual success sequence, including exact deletion before
  notification and later benchmark, hydration, milestone, and cleanup effects.
  The architecture sibling freezes the core/`+Live` split, AppDI wiring,
  synchronous queue-less branch, engine delegation, retired ownership, and the
  Pipeline production-file ceiling.
- **`Core/AI/Inference/InferenceLivePresentationCoordinatorTests.swift`**:
  Executes the effect-acquisition-free callback bridge against deterministic
  focused owners. It locks exact accepted and stale publication, suppression of
  stale persisted-media projection, queue-less first-render transfer from the
  process-local request ID to the server scan ID, rejection of that transfer for
  a stale attempt, publication-before-event order, callback-session finish
  identity, all three typed failure mappings, exact request-body session
  forwarding, phrase-deck preservation during visual cancellation, and captured
  hydration policy plus `ModelContainer` forwarding. The suite uses the standard
  one-minute async limit. `InferenceLivePresentationTestSupport.swift` contains
  only its reusable fakes, gates, recorders, and harness; the architecture
  sibling freezes sole callback construction, the attempt fence before
  projection, engine delegation, and dependency/effect exclusions.
- **`Core/AI/Inference/InferenceLiveCompletionCoordinatorTests.swift`**:
  Executes the singleton-free accepted-result coordinator with recording
  dependencies. It locks persisted and confidence-zero normalization, exact
  discovery/replacement/circuit/telemetry order, rejected-persistence inertness,
  biological event gating, coordinator-minted permits, synchronous nil-identity
  queue-less authorization, notification preference gating, successful and
  failed durable finalization, settlement only through a post-deletion permit,
  mismatched settlement-carrier rejection, and local-owner replacement, Auth
  admission, or durable-generation retirement while deletion is suspended. The
  sibling `InferenceLiveCompletionArchitectureTests` freezes AppDI composition,
  the core/`+Live` dependency split, retired engine effects, visual/nonvisual
  benchmark and follow-up order, and the 600-line production ceiling.
- **`Core/AI/Inference/InferenceHydrationCoordinatorTests.swift`**: Executes the
  hydration lifecycle and request-policy owner with injected clocks and storage.
  It covers replacement-task retention, exact-task awaiting when a review is
  replaced, cancellation-ignoring Auth drain, closed-fence admission, stale
  completion isolation, bounded Wikipedia and historical-attempt histories,
  persisted TTL pruning, and enrichment-backoff expiry/reset.
  `InferenceEngineTests` separately locks the `prepareForNewScan()` reset,
  Auth-fenced review mutation, stale confirmation rejection after an override,
  and rejected-override field-clearing integrations. The architecture suite
  rejects a detached/duplicate GBIF owner and verifies that historical override
  hydration uses the displayed species.
- **`Core/AI/Inference/InferenceSpeciesHydrationCoordinatorTests.swift`**:
  Executes the singleton-free species orchestration boundary with injected
  public-reference transport, scoped enrichment, persistence, logging, and
  presentation callbacks. The suite locks the complete live
  Wikipedia/enrichment/GBIF sequence, enriched taxon-key handoff, independent
  scope completion, reference-loading transitions, stale Wikipedia rejection
  without consuming its retry, immutable persistence-work emission,
  post-cancellation suppression for Wikipedia, GBIF, metadata, and lookalikes,
  pre-start stale-presentation rejection, exact-generation protection for
  deferred reference cleanup after same-scan replacement, and 429 backoff.
  `InferenceLookalikeCacheResetServiceTests` separately freezes reset-required
  and nil-container admission without touching UserDefaults or a live database
  actor.
- **`Core/AI/Inference/InferenceSpeciesPresentationCoordinatorTests.swift`**:
  Executes the hydration/presentation bridge with deterministic injected state,
  write, review, and hydration owners. It locks species/reference/loading
  publication, shared review callbacks, case-insensitive exact identity,
  presentation and review-generation fencing, exact/mismatched alternatives-
  exhausted admission, background versus serialized review-write routing,
  stale/Auth-fenced write rejection, and biological-only live hydration
  admission. The architecture sibling requires the sole production callback
  factory and engine delegation, freezes the exact fences and write routes,
  rejects mutable state/tasks/live effects, and applies the 600-line ceiling.
- **`Core/AI/Inference/InferenceHistoricalRecordProjectionTests.swift`**:
  Executes the value-only historical-load boundary directly. It locks the full
  persisted `SpeciesData` and media projection, override/original identity,
  Human/unresolved suppression, reference admission, rich/legacy lookalike
  precedence, independent metadata/lookalike/Wikipedia planning, cache-reset
  behavior, candidate decoding after deleting the source record, and
  malformed-candidate compatibility without networking or a retained SwiftData
  model. `InferenceArchitectureTests` separately locks projection ownership and
  rejects any managed-record capture inside the deferred task.
- **`Core/AI/Inference/InferenceHistoricalLoadCoordinatorTests.swift`**:
  Executes synchronous persisted-record startup with injected lifecycle,
  presentation, hydration, review, and compatibility-reset owners. It locks
  publication before deferred hydration, Auth-fenced rejection without
  presentation mutation, replacement of a cancellation-ignoring prior decode,
  and reset scheduling with the source record's model container. The
  architecture suite freezes lifecycle admission, identity, media release,
  projection, reset, publication, generation, callback, and scheduling order;
  the engine remains a thin source-compatible delegate.
- **`Core/AI/Inference/InferenceHistoricalHydrationCoordinatorTests.swift`**:
  Executes the registered historical follow-up owner with injected decoding,
  public-reference, enrichment, persistence, and presentation callbacks. It
  locks decode-before-override ordering, concurrent Wikipedia and enrichment
  branches, enrichment-before-GBIF taxon-key handoff, independent species-cache
  and per-scan lookalike admission, replacement rejection after a
  cancellation-ignoring decode, and cancellation after a non-cooperative
  override callback. Empty-provider coverage locks terminal reference-state
  cleanup without allowing a stale presentation to publish.
- **`Core/AI/Inference/InferenceSpeciesEnrichmentServiceTests.swift`**: Injects
  a recording scoped fetch dependency and locks exact request forwarding,
  metadata trimming, wire-taxonomy-to-domain mapping, raw persistence versus
  sanitized presentation names, absent-field preservation, explicit name
  clearing, complete lookalike field mapping, empty payloads, and
  transport-error propagation without networking or SwiftData effects.
- **`Core/AI/Inference/InferenceHydrationPersistenceServiceTests.swift`**:
  Executes the injected persistence boundary with isolated current-schema
  stores. `InferenceHydrationPersistenceTests` locks exact immutable snapshot
  and `ModelContainer` forwarding; its live-adapter cases prove reference and
  domain-taxonomy metadata writes plus rich-lookalike encode/persist/decode in
  the existing blob without invoking the enrichment endpoint.
- **`Core/AI/Inference/InferenceLiveRequestServiceTests.swift`**: Executes the
  injected live request boundary without networking. It locks visual and
  nonvisual provider fields, inline-image staging-key omission, JPEG/WebP
  detection, descriptor-count alignment, observation-context JSON, canonical
  audio/timeline forwarding, staged-video upload order, request-body callback
  forwarding, empty-encode short circuiting, and exact-attempt revalidation
  after image encoding, video upload, and provider return.
- **`Core/AI/Inference/InferenceLiveResultServiceTests.swift`**: Executes the
  injected response/persistence boundary with a recording parser and explicit
  continuation gates. It locks image requirements, empty-display forwarding for
  the actor-owned fallback, canonical media order, original observation-context
  JSON, model-context identity, exact persistence-fence forwarding, typed
  completion/rejection, missing mapped results, stale/cancelled actor returns,
  and error propagation. Live-adapter tests execute the unchanged actor for
  matching/mismatched confidence-zero scan IDs, positive confidence without
  persistence, the server-assigned queue-less nonvisual identity, and malformed
  responses without networking or durable stores.
- **`Core/AI/Inference/InferenceResponsePreparationServiceTests.swift`**:
  Executes the pure foreground/background response boundary with generated-wire
  JSON fixtures. It locks case-insensitive exact scan identity, immutable domain
  settlement projection, settlement suppression for mismatched scan IDs, and
  server-assigned identity compatibility when no client ID was sent, plus
  graceful omission when the settlement account ID is malformed. Architecture
  coverage separately rejects entitlement, usage, queue, task, and persistence
  effects in this service.
- **`Core/AI/Inference/InferenceLiveResultIntegrationTests.swift`**: Exercises
  both queue-less engine pipelines with injected request/result services. It
  proves confidence-zero presentation, exact engine-to-service media timeline,
  request-appropriate expected-ID forwarding, ordered context-JSON forwarding,
  persisted-result media ordering, withheld rejected results, and uncancelled
  persistence returns losing to replacement local attempts. Injected parsed
  outcomes deliberately omit a response scan ID, so durable queue transitions,
  notifications, milestones, and reference-network effects remain outside this
  suite. Persisted outcomes are injected parser results, not a substitute for
  the database actor's durable-save tests. The service suite separately checks
  exact fence forwarding and revalidates an injected same-scan replacement
  identity. Shared global engine setup uses the existing process-state
  serialization trait without replacing queue-manager state.
- **`Core/AI/Inference/InferenceLiveFailurePolicyTests.swift`**: Locks
  Swift-task cancellation precedence, logical-versus-transport interruption,
  stable status/code pairs, malformed/unknown-code fallback, shared connectivity
  security vetoes, modality-specific retirement reasons, and telemetry, circuit,
  and feedback decisions. Visual decoding remains a special non-circuit failure;
  audio and Describe retain their existing generic path.
- **`Core/AI/Inference/InferenceFailurePresentationTests.swift`**: Locks exact
  recovery copy, saved-versus-direct fallback, the absence of a quota
  placeholder, and `.inferenceError`/telemetry mapping independently of titles.
- **`Core/AI/Inference/InferenceLiveFailureCoordinatorTests.swift`**: Records
  the synchronous queue and effect boundary without using live singletons. It
  locks release-before-retirement, recoverable-ID timing, terminal effect order,
  stale-attempt suppression, retired-owner/transport/connectivity queue handoff,
  quota-only paywall behavior, rejection before feedback and presentation, and
  replacement attempts installed synchronously by release, retirement, or
  rejection callbacks.
- **`Core/AI/Inference/InferenceLiveFailureArchitectureTests.swift`**: Freezes
  the singleton-free coordinator and `+Live` effect split, AppDI composition,
  the three narrow live-presentation coordinator actions, the post-retirement
  ownership guard, retired engine effect helpers, and the no-task/no-suspension
  failure-commit boundary.
- **`Core/AI/Inference/InferenceLiveRecoveryIntegrationTests.swift`**: Uses
  injected result failures after request preparation, not a consent-preflight
  shortcut. Both queue-less engine paths cover known 409 restoration,
  non-cooperative failures losing to task cancellation or a replacement attempt,
  logical/transport cancellation, and injected quota paywall requests. Decoding
  tests separately exercise visual, audio, and Describe presentation and the
  three-failure circuit threshold. Pure policy tests assert telemetry/feedback
  decisions; these integration cases do not assert live telemetry or haptic
  delivery, durable queue handoff, or recovery saves.
- **`Core/AI/Inference/InferenceLiveEngineTestSupport.swift`**: Owns injected
  result/recovery fixtures and the single-operation `InferenceOperationGate`,
  not a standalone test suite. The original queue-less integration suites claim
  `.sharedProcessState(.networkClientOverrides)`; `InferenceEngineTests` and
  `InferenceIntegrationAuditTests` claim that and the queue resource together
  before the helper sets the lookalikes-reset UserDefaults value and resets
  `CircuitBreakerManager.shared`. Teardown restores the previous defaults value
  and resets the circuit; it never swaps global queue state. Suite-local
  `.serialized` cannot coordinate peer suites or XCTest. The circuit-breaker
  XCTest suite uses a fresh manager per case, so it does not reset the shared
  inference fixture's state.
- **`Core/AI/Inference/InferenceScanReplacementTests.swift`**: Uses isolated
  current-schema stores to prove persisted-outcome admission, missing/blank/same
  IDs, pending-only replacement rejection, durable tags/collections/notes,
  retained replacement notes, fresh review state, and save-failure restoration
  without discarding unrelated pending user edits.
- **`Core/AI/Inference/InferenceReviewSnapshotServiceTests.swift`**: Uses
  isolated current-schema stores to verify the bounded species-ID and
  original-reasoning projection, including the distinct missing-row result.
  Injected store failures prove confirmation and reset return before changing
  observable review state; source-order coverage separately prevents downstream
  work from starting first.
- **`Core/AI/Inference/InferenceIdentificationReviewCoordinatorTests.swift`**:
  Uses injected persistence, transport, refresh, milestone, lookup, and logging
  closures to prove local-before-cloud and refresh-before-milestone order,
  failed-sync effect suppression, replacement and Auth-fence rejection, typed
  snapshot/lookup failure, and the silent species-ID compatibility fallback.
- **`Core/AI/Inference/InferenceReviewWorkflowCoordinatorTests.swift`**: Uses
  continuation gates and injected review/hydration owners to prove atomic local
  admission precedes dictionary and cloud work, dictionary patches serialize
  before the review mutation, a newer override rejects a cancellation-ignoring
  older lookup, a missing dictionary row completes enrichment before the ID
  fallback, and stale historical displayed-override dictionary and species-ID
  fallback results cannot publish, persist, or escape to their caller.
- **`Core/AI/Inference/InferenceIdentificationReviewPresentationTests.swift`**:
  Locks the full-value override placeholder, confirmation-only mutation, AI
  reset, Species Dictionary common-name/taxonomy/habitat/reference mapping, URL
  admission, and the matching durable patch. It also proves a stale or absent
  live presentation does not erase the already-admitted persistence result.
- **`Core/AI/Inference/InferenceIntegrationAuditTests.swift`**: Exercises
  visual, audio, and Describe pipelines. It covers original-scan preservation
  after confidence-zero or missing-ID results, Auth quiescence with a
  cancellation-ignoring live parser returning success or failure, closed Auth
  admission, and suspended queue-backed positive-confidence results losing to
  cancellation or a new exact generation. It asserts retained durable queue
  rows, no foreground completion event, no published result/hydration, exact
  retirement, and intact replacement ownership. Parser success is injected, so
  these overlap cases do not replace database-actor persistence tests or device
  feedback verification.
- **`Core/Data/OfflineSync/OfflineJobSchedulerTests.swift`**: Executes the six
  ordered scheduler effects, including inference replay, through inert injected
  operations. Each async boundary is suspended independently to prove later work
  cannot overtake it and a persisted future wake is already armed. An offline
  drain cancels the fixture-owned wake and invokes no effect. The queue-resource
  lease protects context/online-state setup; the tests neither cancel the shared
  scheduler's task nor launch live Auth/network work.
- **`Core/SpeciesReference/SpeciesReferenceHydrationServiceTests.swift`**:
  Injects a deterministic data loader and locks Wikipedia/GBIF URLs, timeouts,
  User-Agent policy, HTML/entity normalization, missing-description media
  compatibility, first-still-image selection, and non-200 empty behavior without
  resolving live networking. Its architecture suite ensures Inference and scan-
  thumbnail recovery reuse this shared transport/parser instead of duplicating
  wire DTOs or sessions.
- **`Core/AI/Inference/InferenceEngineAssemblyArchitectureTests.swift`**:
  Freezes the one-shot main-actor graph builder as the sole production
  construction site for focused inference owners; locks their construction order
  and injected edges, exhaustive initializer dependency forwarding and
  consumption, the stable engine initializer surface, and private engine
  retention; and rejects mutable runtime state, tasks, transport, persistence,
  filesystem, logging, singleton resolution, or files above the 600-line ceiling
  in the assembly boundary.
- **`Core/AI/Inference/InferenceEngineFacadeArchitectureTests.swift`**: Freezes
  the engine's 600-line ceiling and private owner retention; the pure
  compatibility-file boundary; DEBUG-only diagnostic compilation and stable
  forwarding signatures; and first-render and alternatives-exhausted delegation
  to focused owners.
- **`Core/AI/Inference/InferenceArchitectureTests.swift`**: Prevents mutable
  write, hydration, live-attempt, session-lifecycle, presentation-lifecycle, or
  local-analysis registries, historical record mapping, planning, or synchronous
  or asynchronous orchestration, live provider payload/dispatch, and shared
  reference wire state from drifting back into `InferenceEngine`; requires the
  historical-load coordinator to own the exact synchronous sequence, the
  historical-hydration coordinator to capture only the immutable projection,
  private coordinator state, a singleton-free queue core plus sole live adapter,
  and AppDI-owned live request/result/queue/enrichment/persistence injection;
  prevents direct parse/save adaptation, enrichment endpoint calls, database
  actor construction, and lookalike encoding from crossing their focused
  boundaries; keeps request-format and result/enrichment-mapping helpers
  file-private; requires stateless recovery policies; freezes the
  identification-review action/effect coordinator, workflow coordinator, live
  adapter, pure mapper, AppDI wiring, effect placement,
  preflight-before-generation and admission-before-hydration ordering; requires
  the workflow to source current species and presentation generation only from
  the species-presentation bridge's nested hydration callback bundle; rejects
  the retired `LocalVisualAnalysis.swift` aggregate; requires session
  transitions to route through their effect-free lifecycle owner; requires
  request-body durable release to retain its coordinator independently of the
  weak live-presentation coordinator callback; and keeps every extracted owner
  and split local-analysis policy file below 600 lines. The Species Reference
  architecture suite applies the same ceiling to the shared transport owner. The
  cross-surface `services/supabase/scripts/documentation_contract_test.ts`
  additionally locks the
  engine-to-species-presentation-to-review/write-coordinator forwarding chain
  and the species-hydration-to-species-presentation write-admission chain used
  by the TestFlight recovery contract.
- **`Core/Architecture/CoreIntegrationArchitectureTests.swift`**: Freezes the
  complete Core domain and root-file inventory, requires each domain README,
  tracks the remaining production file above 600 lines, keeps Policies stateless
  with an exact allowlist for documented file/clock/jitter inputs, keeps shared
  UI components free of transport/persistence, rejects `try?` SwiftData fetches
  across Core, and self-validates the patterns that prevent raw errors,
  localized descriptions, local media paths, or server terminal-failure messages
  from being logged as public values.
- **`Core/Network/Decoding/SpeciesDictionaryAPIModelsTests.swift`,
  `SpeciesDictionaryCatalogAPIModelsTests.swift`, and
  `SpeciesObservationStatsAPIModelsTests.swift`**: Own the rehomed public
  Dictionary/detail/catalog/overview and stats wire-decoding regressions,
  including legacy optional schemas, additive content quality, reference-image
  metadata, unknown image sources, and public chart buckets.
  `SpeciesDictionaryResponseValidatorTests` separately validates exact
  Dictionary schema 1, stats schema 2-or-newer, UUID/name equality, stale-ID
  local recovery, and name-only canonical/external identities.
- **`Core/Network/Endpoints/SpeciesDictionaryDetailEndpointTests.swift`,
  `SpeciesDictionaryCatalogEndpointTests.swift`, and
  `SpeciesObservationStatsEndpointTests.swift`**: Retain the prior request,
  schema-rejection, response-identity, recovery, and memoization regressions.
  `SpeciesDictionaryNetworkEndpointTests` adds 17 independent payload variants
  across six public method signatures, input/Unicode bounds, cache isolation,
  DEBUG reset/session replacement, warm-cache cancellation, ID-first stats hits,
  and reset-during-dispatch compatibility. The parameterized
  `rejectedSchemasNeverWarmRequestedAliases` and
  `rejectedIdentityNeverWarmsReturnedAliases` regressions cover both detail
  overloads and stats. They require another dispatch for the requested or
  returned aliases, so inserting a response before throwing cannot silently
  poison the memo; a first-call rejection alone is not a sufficient test oracle.
  Architecture tests require the client's cache reference and GET helper to
  remain private and enforce fixed-result lookup/load/validate/insert bridges
  without caller-provided responses or loaders. Transport tests preserve raw
  decode errors, unclassified denials, single auth refresh, bounded safe-read
  replay, exact POST bytes/GET URLs, and cold-task versus independent transport
  cancellation. Each case uses a private client and scoped mock session, never
  the shared client. Run the
  [Dictionary matrix](../../apps/ios/Merian/Core/Network/README.md#species-dictionary-verification)
  plus the complete unit target and shared-bridge matrices when applicable.
- **`Core/Network/Caching/SpeciesDictionaryResponseCacheTests.swift`**: Uses an
  injected clock, not sleeps, to cover exact 10-/5-minute insertion-time expiry,
  replacement age, ID-first lookup, returned-only detail aliases, stats alias
  union, separate stores/instances, 64-alias-key capacity, expired-first
  pruning, oldest-insertion rather than LRU eviction, unspecified timestamp
  ties, reset, and single clock sampling. The former mixed
  `SpeciesDictionaryTests` suite is removed; pure cache/validator execution is
  not candidate iOS transport or host verification.
- **`Features/SpeciesDictionary/Detail/`**: Mirrors Detail production ownership.
  `SpeciesDictionaryPageViewModelTests` owns normalized identity, visible state,
  telemetry, retry, and stale success/failure fencing, plus reference retention,
  failed-resolution retry, cancelled page retry, and retry-task replay during a
  replacement load; `SpeciesCommunitySightingsViewModelTests` owns initial
  loading, pagination, de-duplication, species replacement, and
  refresh/pagination overlap; `SpeciesDictionaryDetailPresentationTests` owns
  route, share, gallery, attribution, alternate-name, Field Chat, grid policies,
  and canonical/reference merge precedence;
  `SpeciesDictionaryDetailServiceTests` owns UUID-first and scientific-name
  endpoint adaptation, error classification, verified-receipt sequencing, and
  rejection of mismatched receipt names or replacement UUIDs; and
  `SpeciesDictionaryDetailArchitectureTests` enforces Services-only live
  resolution, platform-neutral Models, Core-owned wire DTOs, separated root
  views, grouped components, retired aggregate-file removal, and the 600-line
  production-file ceiling.
- **`Features/SpeciesDictionary/Catalog/`**: Mirrors Catalog production
  ownership. `SpeciesDictionaryCatalogRouteTests` owns catalog-item and
  featured-species route identity/name and entry-point propagation; wire and
  payload cases live in the Core Network suites above.
  `SpeciesCatalogPresentationTests` owns country flags, visible regions,
  category routing/order, and group-row policy;
  `SpeciesDictionaryCatalogViewModelTests` owns normalized initial loading,
  duplicate-task suppression, pagination, refresh/search/reverted-selection
  overlap fencing, failed-replacement page suppression, and retained-content
  failures; `SpeciesDictionaryOverviewViewModelTests` owns normalized and absent
  country reuse, the 299/300-second freshness boundary with an injected clock,
  explicit refresh, retained content during refresh and failure, country
  replacement, cancellation/re-entry, and stale completion. Model tests do not
  exercise SwiftUI lifetime: Species/Community, root-tab, and pushed-page return
  paths plus Explore dismissal must also satisfy the
  [manual overview acceptance checks](../features-and-hardware/16-species-dictionary.md#testing).
  `SpeciesDictionaryRegionMapViewModelTests` owns stale completion and
  cancellation cleanup; and `SpeciesCatalogArchitectureTests` enforces
  Services-only live resolution, platform-neutral Models, Core-owned wire DTOs,
  separated root views, pre-debounce selection fencing, and the 600-line
  production-file ceiling.
- **`Features/SpeciesDictionary/Shared/`**:
  `SpeciesDictionarySharedPresentationTests` owns route normalization, taxonomy
  adaptation, and reference-image source/attribution behavior;
  `SpeciesDictionarySharedArchitectureTests` locks that cross-surface ownership
  while rejecting networking, SwiftUI, and files above the 600-line ceiling.
- **`Features/Explore/Feed/ExplorePostFieldChatPresentationPolicyTests.swift`**:
  Locks the post-detail async commit gate: the post identity must remain
  current, cancellation must be false, and the typed modal slot must be empty.
  It also proves Field Notes, composer, Field Chat, and paywall cases have
  disjoint stable identities.
- **`ProfileViewModelTests.swift`**: Locks shared public-identity resolution,
  sign-out presentation, and user-facing authentication copy. Avatar-crop
  admission belongs to the feature-owned `UserProfileAvatarCoordinatorTests`.
- **`ViewfinderIntelligenceTests.swift`**: Validates real-time analysis logic,
  ensuring frames are evaluated correctly before inference is triggered.
- **`ArchiveManagerTests.swift`, `SyncStateManagerTests.swift`,
  `ScanRepositoryTests.swift`, `BackgroundDatabaseActorTests.swift`,
  `CapturedMediaPersistenceServiceTests.swift`,
  `QueueSelectionPersistenceTests.swift`,
  `UploadLifecyclePersistenceTests.swift`,
  `BackgroundAccountWorkPersistenceTests.swift`,
  `InferenceLifecyclePersistenceTests.swift`, and
  `InferenceRetryPersistenceTests.swift`, plus
  `CoreDataIntegrationArchitectureTests.swift`**: Exercises Core Data
  persistence and lifecycle behavior through isolated SwiftData containers and
  deterministic process-state fixtures. Coverage is assigned below to the suite
  that owns each boundary. `ScanRepositoryTests.swift` is now the
  selector-compatible suite root and shared isolated-container support. Its
  historical decoding, ingestion, and reconciliation tests live under
  `Core/Data/HistoricalSync`; model round-trip and repository-deletion tests
  have focused sibling files. The rehomed
  `testIngestScansTimestampGuardSkipsNilAndUnparseableTimestamps` verifies the
  real `HistoricalDatabaseActor.ingestScans` boundary: missing, malformed, and
  date-only timestamps do not create records, while both supported ISO 8601
  forms do. The focused model persistence tests also include
  `testV26SimilarSpeciesRoundTrip` — inserts a `LocalScanRecord` with
  `similarSpecies: [String]?` and verifies the array round-trips through
  SwiftData without corruption; and `testV27LookalikesDataRoundTrip` — inserts a
  `LocalScanRecord` with `lookalikesData: Data?` (JSON-encoded
  `[SimilarSpeciesEntry]`) and verifies the blob round-trips and decodes
  correctly (covering the `MerianSchemaV27` field added for rich lookalike
  persistence). `QueueSelectionPersistenceTests` uses `CurrentSchema` and a
  disk-isolated container to validate actor-boundary `Sendable` payload
  extraction across a `Task.detached` boundary.
  `UploadLifecyclePersistenceTests` owns upload reconciliation on both sides of
  an `observedThrough` cutoff, proving the older orphan resets while newer
  replacement work remains claimed. `BackgroundAccountWorkPersistenceTests` owns
  exact account/generation retirement for upload and inference, including the
  callback race that advances upload to staged before Auth quiescence, plus
  activation-time ingestion-job creation for a legacy scan without one.
  `InferenceLifecyclePersistenceTests` owns inference claims, retreats, durable
  generation checks, timestamp-fenced orphan reconciliation, terminal-state
  revalidation after a persistence-fence wait, missing-job compatibility, and
  cancellation fence release. `InferenceRetryPersistenceTests` owns mirrored
  retry authority, cloud-complete veto, media restaging, server-result evidence,
  both missing-job compatibility paths, and cancellation fence release.
  `BackgroundDatabaseActorTests` retains cross-domain paused-state,
  finalization, post-lock cancellation, and end-to-end persistence coverage. Its
  cancellation overlap case holds the per-scan lock, cancels the waiting
  finalizer, and proves no record commits after the lock becomes available. Its
  terminal replay test accepts an absent queue only for the exact generation's
  completed durable job, while rejecting nonterminal and mismatched-generation
  jobs. Its inference-claim coverage also proves an unsupported queued-audio
  manifest cannot cross the serialized `.staged` → `.inferencing` transition.
  `CapturedMediaPersistenceServiceTests` separately locks explicit/default media
  order, invalid-item filtering, video companions, and standalone-audio source
  identity through injected file-adoption closures. Its generic-constrained
  compile guard also requires the complete finalization response/result graph to
  remain `Sendable`. `ScanFinalizationArchitectureTests` freezes the
  declaration-only actor file, exact finalization owners, dependency direction,
  coordinator containment, shared response preparation, explicit
  checked-sendability declarations, the absence of an unchecked
  prepared-response conformance, and focused production-file ceilings.
  `CoreDataIntegrationArchitectureTests` scans the complete `Core/Data` surface
  to ban silently discarded SwiftData fetch failures. It also freezes the exact
  bounded `BackgroundDatabaseActor` file/import inventory, declaration-only
  root, one-context mirrored queue-authority read, exact authority consumers,
  and the throwing absence/failure boundaries used by scan finalization, Field
  Trip goal hints, queue maintenance, cloud deletion, and historical
  reconciliation. It additionally freezes the exact four-file Historical Sync
  production inventory, imports, dependency exclusions, mirrored test files, and
  600-line ceilings. The post-refactor integration assertions also require
  rescue registration to leave `MerianApp` startup, use throwing bounded reads,
  run its complete strong-evidence phase before timestamp fallback, and accept
  completion only for the repository's exact current container.
  `ScanMediaRecoveryRegistrationTests` verifies the corresponding two-pass page
  order and no-index fast path. `LocalImageLoaderTests` additionally proves the
  registry atomically admits timestamp groups and removes the complete group
  when stronger evidence later owns the same URL or local file.
  `QueueActorCacheTests` complements `ProfileActorCacheTests` by proving both
  manager-retained persistence actors replace their context when the
  `ModelContainer` changes. `ScanRepositoryTests` complements that static
  contract by proving historical inserted counts exclude invalid-timestamp rows
  and a pre-cancelled collection reconciliation preserves every local
  collection. `HistoricalSyncCloudClientTests` verifies that injected account
  leases and scan/collection request values cross the service seam unchanged.
  `SyncStateManagerTests` also locks the generation-fencing contract: a stale
  upload completion cannot clear a replacement batch; a completion delivered
  after `forceIdle()` cannot remove a newer inference token; a stale finalizing
  transition cannot advance the replacement's UI phase; and
  `GenerationTaskRegistry` rejects compare-before-clear and owner-cancel
  attempts from a replaced slot.
  `QueueSelectionPersistenceTests.testFetchPendingScansExcludesNonPendingScans`
  (V33) seeds scans in all five states (`.pending`, `.uploading`, `.staged`,
  `.inferencing`, `.failed`) and asserts `fetchPendingScans` returns only the
  `.pending` record — directly validating the V33 `scanStateRaw == 0` predicate
  that prevents re-dispatching in-flight or tombstoned scans.
- **`Core/Data/Database/SpeciesMetadataPersistenceTests.swift`**: Owns the
  extracted species-metadata actor behavior. It verifies stale Wikipedia and
  enrichment work cannot overwrite a replacement identification; all supplied
  enrichment fields persist; Wikipedia and enrichment use the effective
  override-or-original identity; Wikipedia reports no-op writes; lookalike
  recovery clears biological rows across batches only; and identification
  override, reset, confirmation, sparse historical refresh, and legacy
  unflagging preserve their prior semantics. `SpeciesMetadataArchitectureTests`
  scans every Swift file under the production `Merian` and `MerianTests` trees,
  requiring one focused owner for each of the seven extracted methods and each
  mirrored behavior test. It also freezes both private helper boundaries, exact
  framework imports, forbidden dependencies, and the 600-line ceilings for
  production and behavior-test files.
- **`Core/Data/Database/NonBiologicalRetentionPersistenceTests.swift`**: Owns
  the extracted non-biological retention actor behavior. It proves database
  commit precedes local-path return, an existing cloud-deletion task is reused,
  missing-row retries remain idempotent, commit-time reclassification preserves
  biological rows and their media, and bounded purge selects expired records in
  oldest-first batches. The companion `NonBiologicalRetentionArchitectureTests`
  scans the complete production and test Swift trees for sole ownership of both
  methods, both nested values, and all six behavior tests. It also freezes exact
  framework imports, committed erasure/deletion-count ownership, repository
  effect routing, forbidden endpoint/Auth/file/UI dependencies, and both
  600-line focused-file ceilings.
- **`FileIOActorTests.swift`**: Covers the audio persistence resolver across the
  current supported path shapes: bare Documents filename, bare temp filename,
  and absolute temp path. This is the regression suite for "audio disappears
  after identification" class bugs. It also covers bounded chosen-video copying,
  cancellation/partial cleanup, source mutation and replacement,
  symlink/hardlink refusal and identity-checked cleanup.
  `ObservationReanalysisLocalVideoInputTests` checks owner/descriptor/deletion
  fences around copy and exact child/text/cohort reuse. These prepared-only
  selectors do not qualify an installed route.
- **Insights Shell and product-area suites**: The Shell owner contains
  `InsightShellArchitectureTests`, `InsightShellCapabilitiesTests`,
  `InsightShellLifecycleTests`, `InsightShellPresentationTests`,
  `InsightShellRecordTests`, `InsightToolbarRecordSnapshotTests`,
  `InsightQueuedHandoffTests`, and `InsightFieldTripContributionTests`.
  `SelectedAnalysisReviewTests` covers frozen displayed authority and
  parent-only reconciliation; `SelectedAnalysisReviewHostTests` covers uncertain
  exact-save retries, stale alert tokens, one-time applied receipt consumption,
  negative terminal lockout and account/presentation loss. Product-area mirrors
  contain `InsightContentActionsTests`, `UserTagsViewModelTests`,
  `QueuedContentViewModelTests`, `QueuedScanningPresentationTests`,
  `InsightQueuedRetryPresentationTests`, and `InsightContentArchitectureTests`
  in Content. FieldNotes owns `FieldNotesEditPolicyTests`,
  `FieldNotesEditorViewModelTests`, `InsightFieldNotesStateTests`, and
  `FieldNotesArchitectureTests`; Core Data Field Notes owns
  `FieldNotesRepositoryTests`. Media owns `InsightMediaAvailabilityTests`,
  `InsightMediaGalleryTests`, `InsightMediaSuppressionTests`,
  `InsightMediaFocusPresentationTests`, `InsightAudioBoostPolicyTests`,
  `InsightMediaExportLifecycleTests`, and
  `InsightMediaCarouselArchitectureTests` in Media. Core Media owns
  `AudioPlaybackPresentationTests`, `AudioBoostRequestStateTests`, and
  `MediaExportServiceTests`; Core UI owns `ModelTierBadgePresentationTests`.
  `InsightsIntegrationArchitectureTests` spans the complete feature boundary.
  Sharing owns `InsightSharingPresentationTests`,
  `InsightSharePresentationModelTests`, `InsightSharingOperationStateTests`,
  `CommunityIdentificationRequestViewModelTests`,
  `InsightExploreSharingViewModelTests`, `InsightSharingCacheRefreshTests`, and
  `InsightSharingArchitectureTests`.

  Together they verify carousel handoff integrity across queued/analyzing/result
  states, including mixed media. The key regression is that an audio page
  present during analysis remains present, with the same ordering, after
  `speciesData` arrives. They also prove a lookup miss for a different presented
  scan clears stale scan-bound state and that Explore cannot combine mismatched
  engine, local-record, and toolbar-snapshot IDs. A direct record switch proves
  the prior action generation and all scan-bound busy/editor state—including
  media exports, the exact post/request, Safari, candidate, and delayed-toolbar
  presentation targets—is invalidated. Completed-scan deletion is
  identity-bound, returns only an accepted mutation result from the view model,
  and leaves the session-aware dismissal action with the Shell view. Queued
  presentation regressions prove a delayed scan-A poll cannot replace scan B's
  context and promotion requires the exact queued subject before releasing
  queued routing. The mounted view additionally exits a canceled completion
  delay rather than continuing the poll. The delayed Explore-onboarding
  regression proves the retained timer is bound to scan ID plus presentation
  generation and is cancelled by reset. Field Notes tests cover the same
  ID-plus-generation boundary while preserving editing for queued/offline scans.
  The focused editor suite additionally locks no-op and failed saves,
  disappearance during an active save, effective visibility, stable-baseline
  transcription, late-result rejection after automatic termination,
  pending-start cancellation, serialized replacement startup, and ownership-safe
  stop. Its architecture suite requires the final folder tree, platform-neutral
  Models, Services-only live effects, no networking in Views or Components,
  retired aggregate paths, and the 600-line ceiling.

  Sharing tests separately lock exact Share copy/action projection,
  dependency-routed publication, cache/event/feedback commits, stale
  authoritative-refresh rejection after a same-scan mutation,
  replacement-request fencing for the Community editor, and reset/replacement
  invalidation of request tokens. Detail-identity regressions prove a mismatched
  Community request cannot replace the editor draft and a mismatched advisory
  post detail cannot overwrite confirmed Share metadata. The Sharing
  architecture suite requires `Models`, `Services`, `ViewModels`, `Views`, and
  `Components`; platform-neutral Models; Services-only live resolution; no
  network client in Views or Components; removal of the former aggregate
  locations; and the 600-line production-file ceiling.

  The Shell architecture suite locks its six ownership folders, platform-neutral
  Models, live resolution in Services, absence of direct networking in
  views/view models, aggregate removal, and the 600-line ceiling. The Media
  architecture suite independently locks Carousel folder ownership,
  platform-neutral Models, feature-only effect adaptation in Services, private
  co-located playback state, Core gallery/audio/video ownership, extracted root
  composition, absence of SwiftUI-backed page types from Models, and the same
  file-size ceiling. The integration architecture suite adds the top-level
  ownership inventory, cross-feature owner locations, session-fenced export
  dependency boundary, Shared/Toolbars live-service ban, and complete Insights
  file ceiling.
- **Insights focused feature tests**: Mirrored
  `Features/Insights/IdentificationReview` suites cover candidate visibility,
  skip/reject/confirm/restart/exhausted transitions, scan/generation-owned modal
  state, rejection of pre-dismissal consumption, one-time nested and outer
  dismissal-action consumption, inert default dependencies, confidence bands and
  copy fallbacks, injected refinement routing, and overlapping or invalidated
  refinement snapshot loads. `IdentificationReviewArchitectureTests` locks
  Candidate/Confidence/Shared ownership, platform-neutral Models, Services-only
  live effects, retired component locations, absence of unchecked sendability,
  and the 600-line production-file ceiling. The mirrored
  `Features/SpeciesReference/SpeciesObservationStatsReducerTests.swift` suite
  covers projected SwiftData aggregation, reducer normalization, empty-bucket
  behavior, and seasonality presentation.
  `SpeciesObservationStatsViewModelTests.swift` covers injected local/public
  adapters, failure independence, identity normalization, missing-public-ID
  behavior, cross-species presentation reset, pre-entry cancellation,
  cancellation after uncooperative dependencies, and late-response fencing.
  `GBIFHeatmapViewModelTests.swift` covers endpoint construction, response
  classification, presentation states, pre-entry cancellation, and overlapping
  taxon loads. `SimilarSpeciesImageFetcherTests.swift` covers endpoint
  construction, service-owned image ordering, fallback naming, empty output,
  cleared identities, pre-entry cancellation, and overlapping species loads.
  `SpeciesReferenceArchitectureTests` locks
  Models/Services/ViewModels/Views/domain-Component ownership, platform-neutral
  Models, Services-only live effects, the absence of feature-owned
  `@unchecked Sendable` conformance, retired aggregate paths, and the 600-line
  production-file ceiling.
- **Cross-feature Field Chat tests**:
  `Core/Network/FieldChatAPIModelsTests.swift` owns request/response,
  feedback/summary, and prompt-suggestion wire decoding.
  `Features/FieldChat/FieldChatPresentationTests.swift`,
  `FieldChatViewModelStateTests.swift`, and
  `FieldChatPresentationPreparationTests.swift` cover fallback/generated prompt
  policy, uncertainty-category preservation, failed-send recovery,
  unavailable-state policy, identification-review buckets, clipboard-only copy,
  the draft cap, subject replacement, preparation single-flight behavior,
  activation/clear invalidation, and canceled-waiter fencing.
  `FieldChatEndpointTests.swift` replaces every source/effect dependency and
  proves stale load/send completions cannot mutate a replacement subject,
  canceled current-subject sends remain retryable with their original UUID,
  prompt refresh triggers are latest-wins even when responses finish out of
  order, and a pre-execution connectivity change clears prompt loading state.
  `FieldChatArchitectureTests.swift` enforces the cross-feature owner,
  Services-only live resolution, platform-neutral Models, aggregate removal, and
  the 600-line production-file ceiling.
- **Network Field Chat validation**:
  `Core/Network/Endpoints/FieldChatNetworkEndpointTests.swift` owns 60 request
  variants across all 17 methods and three routes, including nil omission, raw
  text/notes, source-specific keys, deadlines, supplied send UUIDs, and
  generated Insight action UUIDs. `FieldChatNetworkTransportTests.swift` covers
  all-method malformed/oversized success, handler denials, classified-401
  refresh, cancellation, five keyed operations' bounded ambiguous replay, twelve
  unkeyed operations' replay refusal, exact body/key preservation, generated-key
  lifetime, and encoding failure before dispatch. Every case uses a private
  client and scoped mock session. Field Chat and post-management retry tests
  compare the `NetworkEndpointRequestSnapshot` returned by the shared POST
  assertion: the exact body bytes are captured once alongside the key and
  timeout, not read again from a potentially consumed stream.
  `Core/Network/Endpoints/NetworkEndpointTestSupportTests.swift` covers both
  data- and stream-backed requests, exact-byte versus semantic JSON equality,
  key/timeout identity, and scalar/null/omission distinctions. Run this shared
  helper suite whenever an endpoint assertion or replay fingerprint changes.

  `FieldChatConversationEndpointTests.swift`,
  `FieldChatActionEndpointTests.swift`, and
  `SpeciesDictionaryChatEndpointTests.swift` rehome five named regressions from
  `MerianNetworkClientTests` without changing their behavioral assertions. They
  reject cross-/missing-subject, cross-conversation, unknown-role,
  non-UUID-message, invalid-limit, or mismatched send-pair success before the
  feature applies it. Action cases reject false/mismatched feedback, empty or
  internal-ID-leaking summaries, and malformed, duplicate, unsafe, oversized, or
  unknown-category suggestions. Dictionary cases preserve the exact `species_id`
  payload and idempotency header and require one saved pair after an ambiguous
  retry. Source-specific unavailable feedback, manual-retry UUIDs, and
  identifier-free telemetry remain feature-owned coverage.

  `Core/Network/Decoding/FieldChatResponseDecoderTests.swift` directly tests the
  stateless validator's inclusive 1 MiB bound, Unicode character limits,
  subject/conversation/message identity, semantic UUID uniqueness, exact send
  acknowledgement, fixed quotas, date parsing/order/metadata, action
  confirmation, summary trimming, and prompt allowlist/safety rules.
  `MerianNetworkArchitectureTests` guards the 17-method endpoint inventory,
  contained validation constants, encoded-body bridge, and private transport.
  `FieldChatAPIModelsTests` keeps standalone wire decoding, while
  `OwnedScanRecoveryPolicyTests` keeps the cloud identity fence and recovery
  admission policy. `ScanPublicationRecoveryArchitectureTests` guards the
  relocated preflight. Run the
  [Core Network Field Chat matrix](../../apps/ios/Merian/Core/Network/README.md#field-chat-verification)
  plus the
  [publication/recovery matrix](../../apps/ios/Merian/Core/Network/README.md#scan-publication-and-owned-recovery-verification)
  and complete unit target on fresh candidate products; native decoder and
  source tests do not replace iOS URLSession/host execution.

  The remaining aggregate Network tests prove malformed Community enums become
  `MerianError.invalidResponse`, and exact handler-owned
  `403 ai_consent_required` becomes `MerianError.aiConsentRequired` at
  foreground identify. Backend tests retain bounded same-UUID quota replay
  coalescing and safety coverage that distinguishes direct harvesting/handling
  requests from educational species names and behavior questions. This client
  refactor does not change backend admission or release gates.
  `Features/Insights/Content/UserTagsViewModelTests.swift` verifies bounded,
  control-free validation, deduplication, rollback, local commit before external
  cloud/search effects, and ordered account-attributed cloud snapshots. The same
  Content suite owns injected name-preference/refinement routing, queued retry
  single-flight and stale completion fencing, queued phrase/rotation policy,
  safe retry copy, and an architecture guard for Services-only live resolution,
  render-layer network isolation, legacy-owner removal, and the 600-line
  ceiling.
- **`Core/AI/Models/CaptureTelemetryTests.swift`**: Directly validates that
  offline/historic captures explicitly decouple live sensor leakage (like LiDAR
  distance vectors or view-finder zoom scopes) away from EXIF bounds.
- **`Core/AI/Models/SpeciesDataEdgeResponseTests.swift`**: Preserves the sole
  handwritten Edge-response-to-domain mapping, including unresolved and Human
  presentation, novelty, candidates, pet identification, habitat trimming, and
  identification-review defaults.
- **`Models/Species/*Tests.swift`**: Preserves the shared `SpeciesData` value
  graph, presentation and identity policy, Codable observation values, rich
  lookalike behavior, and the absence of Edge DTO coupling. The architecture
  suite locks exact focused ownership, unique declarations, Foundation-only
  shared models, absence of live effects, retired aggregate paths, and the
  600-line ceiling.
- **`Models/ModelsIntegrationArchitectureTests.swift`**: Audits the complete
  Models boundary after the Species and Captured Media slices. It freezes the
  root and V53 active-schema inventories, rejects filesystem/network/task and
  `ModelContext` workflow ownership there, verifies the queued-row projection,
  queued-byte, queued-media-presentation, and cloud-deletion persistence
  adapters have one owner each, requires the live queued-row projection to stay
  on `@MainActor`, and applies the 600-line ceiling to every nonhistorical
  Models source. `SchemaVersions.swift` remains the explicit ordered
  migration-registry exception and is still covered by `MigrationPlanTests`.

After a successful current-source `build-for-testing` through
`make ios-local-build`, reuse its managed simulator cache for the Models closure
matrix. This matrix covers value behavior, declaration ownership, the V51
migration boundary, queued-row projection and storage policy, and the
Insight/Capture adapters moved out of shared Models. It supplements, rather than
replaces, the complete `merianTests` target:

```bash
models_test_destination="$(bash scripts/select-ios-simulator-destination.sh)"
make ios-local-build ARGS="simulator -- test-without-building \
  -configuration Debug \
  -destination \"$models_test_destination\" \
  -parallel-testing-enabled NO \
  -only-testing:merianTests/ModelsIntegrationArchitectureTests \
  -only-testing:merianTests/SpeciesModelsArchitectureTests \
  -only-testing:merianTests/SpeciesDataTests \
  -only-testing:merianTests/SpeciesObservationModelsTests \
  -only-testing:merianTests/SimilarSpeciesTests \
  -only-testing:merianTests/CaptureTelemetryTests \
  -only-testing:merianTests/SpeciesDataEdgeResponseTests \
  -only-testing:merianTests/CapturedMediaArchitectureTests \
  -only-testing:merianTests/CapturedMediaValuesTests \
  -only-testing:merianTests/CapturedMediaResolutionTests \
  -only-testing:merianTests/CapturedMediaCloudHydrationTests \
  -only-testing:merianTests/CapturedMediaPersistenceServiceTests \
  -only-testing:merianTests/CapturedMediaRecordPersistenceTests \
  -only-testing:merianTests/QueuedScanExtractionTests \
  -only-testing:merianTests/OfflineQueuePolicyTests \
  -only-testing:merianTests/OfflineSyncFoundationArchitectureTests \
  -only-testing:merianTests/InsightQueuedHandoffTests \
  -only-testing:merianTests/InsightMediaSuppressionTests \
  -only-testing:merianTests/InsightFieldNotesStateTests \
  -only-testing:merianTests/CaptureSubmissionPolicyTests \
  -only-testing:merianTests/MigrationPlanTests"
```

### iOS hygiene closure architecture

`IOSHygieneClosureArchitectureTests` scans the complete main-app Swift tree and
requires the oversized inventory to remain exactly the Debug-only UI-test seed
coordinator, the measured residual `SupabaseManager` facade, and the cohesive
ordered migration registry, together with the immutable V51 model snapshot and
`InferenceEdgeDTOs.swift`, plus the sealed native original owner and storage
repository. Both this suite and `CoreIntegrationArchitectureTests` cap
`SharedMediaNativeOriginalOwner.swift` at 610 physical lines and
`SharedMediaNativeStorageRepository.swift` at 622. These narrowly bounded
exceptions preserve private capability minting and validation fences in their
owning files; they grant no growth allowance or wider constructor access. The
DTO file's generated V1/V2 wire decoders share one executable contract;
`make validate-edge-dto-contract` verifies their generated content. This
explicit generated-file entry does not exempt ordinary source files or permit
hand edits to DTOs. The inventory therefore catches a new ordinary production
file crossing the 600-line review ceiling even when a local domain suite has not
yet been added. Domain architecture tests still own imports, live-effect
placement, inventories, retired paths, and tighter budgets.

The shared source counter treats a trailing newline as a line terminator rather
than an additional empty physical line. The closure suite locks empty,
newline-terminated, and unterminated inputs so every suite using the helper
enforces its documented ceiling consistently.

The closure matrix also runs the Feed post-detail state suite and the Field
Notes behavior/architecture suites. This preserves post-detail loading while
rejecting a line-count-only forwarding helper, and locks the colocation of the
Field Notes visibility request/feedback with its edit policy plus the caller
configuration with editor dependencies. After a successful current-source
`build-for-testing`, run:

```bash
ios_hygiene_destination="$(bash scripts/select-ios-simulator-destination.sh)"
make ios-local-build ARGS="simulator -- test-without-building \
  -configuration Debug \
  -destination \"$ios_hygiene_destination\" \
  -parallel-testing-enabled NO \
  -only-testing:merianTests/IOSHygieneClosureArchitectureTests \
  -only-testing:merianTests/ExplorePostDetailViewModelTests \
  -only-testing:merianTests/FieldNotesEditPolicyTests \
  -only-testing:merianTests/FieldNotesEditorViewModelTests \
  -only-testing:merianTests/FieldNotesArchitectureTests"
```

The focused matrix supplements the complete `merianTests` target. It does not
prove visual parity, live Auth/provider behavior, or migration execution.

- **`ScansManagerTests.swift`**: Validates local string-index mapping (group
  name taxonomies, semantic tags, explicitly added `customTags`, and
  one-character unigram candidates). Asserts typed, main-actor `AppEvent`
  invalidation dynamically patches specific payloads
  (`testCustomTag_DynamicHotSwap`) without OOM-burst re-renders. Search and
  indexing assertions now wait on `ScansManager.SearchDebugEvent` completions
  instead of fixed `Task.sleep` windows, including explicit
  debounce-cancellation coverage that proves a superseded query never emits
  `searchCompleted`. Also verifies the indexed query path preserves substring
  behavior (`testSubstringSearchFilteringPreservesContainsSemantics`) so the
  candidate index does not regress the user-facing `contains` search contract.
  Advanced filter tests wait for `filterIndexingCompleted`, verify cached option
  dimensions refresh after a targeted mutation, confirm selected values are
  normalized without changing matching semantics, and exercise rapid targeted
  reindexes so a superseded task cannot drop another document. Batch-export
  coverage also locks the selected-ID set and selection mode while
  `isDownloading` is true, then proves normal selection teardown resumes after
  the export fence clears.
- **`ScansLibraryActionsTests.swift`**: Injects the Library's export,
  publication, durable-share-state, event, error, and haptic closures. It
  verifies batch share/save success and failure, exact selection teardown,
  missing and ineligible scan rejection before the endpoint, publication state
  followed by event and success feedback only after endpoint success, and
  failure feedback without a false local publication commit.
- **`Core/Routing/AppRoutePolicyTests.swift`**: Locks identifier normalization,
  semantic coalescing, account sensitivity, source priority/lifetime/session
  survival, and outcome terminality independently of mutable coordination.
- **`Core/Routing/AppRouteCoordinatorTests.swift`**: Locks priority/FIFO
  ordering, semantic coalescing, latest lightweight pending payload with stable
  identity, stronger-source promotion, bounded overflow, pending/deferred expiry
  without expiring an already viewed presentation, explicit initial-session
  restoration versus runtime sign-in fencing, session generations, defer/resume,
  exact presentation dismissal, duplicate/stale callback rejection, and
  external-route timeout suppression. Deferred-resume regressions additionally
  prove that resume cannot exceed the pending bound, a stronger live resume
  evicts exactly one eligible route, and an expired resume cannot evict valid
  queued work.
- **`Features/Capture/Shell/CaptureWorkspaceRoutingTests.swift`**: Locks root
  route application and deferral against the concrete Capture workspace. It
  proves that missing-target rejection releases the in-flight slot, that a route
  remains deferred during root interactive teardown, and that feature-local
  presentation remains deferred until its exact `onDismiss` callback.
- **`Core/Notifications` suites**: `PushNotificationPolicyTests` locks token,
  registration, Explore/Community/scan routing, foreground presentation, and
  local descriptor contracts. `PushRegistrationCoordinatorTests` proves
  changed/latest/equal in-flight snapshots drain or coalesce correctly and
  failed equal work remains retryable. An equal token/settings snapshot under a
  different account scope must still drain. `PushNotificationManagerTests`
  injects system, preference, endpoint, account, identifier, and route effects
  to cover category setup, idempotent permission persistence, permission
  generations, prompt/status-poll overlap, prompt completion before remote
  synchronization, APNs tokens, scheduling retry/deduplication, and typed route
  emission without touching global OS or app-route state.
  `AppIconBadgeControllerTests` covers count normalization/aggregation, overflow
  saturation, single-flight loads, the ten-second reuse window, clock rollback,
  failure retry, and stale-result rejection after both local mark-read and
  account cleanup. `NotificationArchitectureTests` locks live-effect ownership,
  local-only account scope, stable facades, retired paths, and the 400-line
  production ceiling. `BackgroundScanNotificationServiceTests` covers the four
  enabled/suppressed combinations and duplicate/retried delivery through the
  real notification manager with an injected system center.
  `BackgroundInferenceArchitectureTests` proves source ordering after durable
  queue cleanup and before milestones for both direct and recovered completions.
  `CaptureWorkspaceNotificationPromptTests`, in the existing
  `CaptureWorkspaceViewModelRefinementTests` selector, exercises completed
  Insight dismissal, duplicate callbacks, declined/disabled preferences,
  existing system authorization, incomplete/error results, and local/global
  navigation priority. `AppSettingsTests` locks default-on Discovery alerts,
  preservation of saved on/off choices, and opt-out persistence across reloads
  without granting OS authorization. Run the Core suites with
  `NotificationSettingsViewModelTests` boundary cases using the canonical
  [Core Notifications focused matrix](../../apps/ios/Merian/Core/Notifications/README.md#verification).
- **`Core/Routing/AppEventPublisherTests.swift`**: Locks synchronous and
  reentrant `AppEvent` delivery plus cancellation behavior.
- **`Core/Routing/CoreRoutingArchitectureTests.swift`**: Locks exact production
  ownership/imports, effect-free Models and Policies, retired Utilities paths,
  feature route-consumption coverage in feature-owned suites, and the 600-line
  production ceiling. Run all four Core suites with Capture's concrete
  missing-target regression using the
  [Core Routing focused matrix](../../apps/ios/Merian/Core/Routing/README.md#verification).
- **`Core/Hardware/FrameworkPublisherBridgeTests.swift`**: Locks main-actor
  ordering for framework publisher bridges.
- **`Core/Media/MediaPlaybackObservationTests.swift`**: Locks generation-fenced
  media observation after player replacement and detach.
- **`Core/Utilities/CoreUtilitiesIntegrationArchitectureTests.swift`**
  (`CoreUtilitiesArchitectureTests`): Freezes the exact two-file Foundation-only
  Utilities inventory, the focused owner of every relocated declaration/member
  and behavior suite, retired paths, effect exclusions, and the 100-line
  production ceiling. Date and string behavior remain in the two sibling
  Utilities suites; the ownership inventory separately freezes both the
  `DetachedWorkCategory` taxonomy and `DetachedWork` executor in their shared
  Concurrency source. App lifecycle, detached execution, Field Notes, Offline
  Sync, Hardware, Media, Core UI, and Species Reference tests mirror their
  production owners.
- **`App/AppRootArchitectureTests.swift`,
  `App/Presentation/AppRootPresentationTests.swift`, and
  `App/Routing/AppURLRoutingTests.swift`**: Freeze the focused App inventory,
  the production line ceiling, Store Recovery bootstrap delegation,
  Debug/Release UI-test seed separation, root scene and fallback-Auth-task
  ownership, deterministic root presentation and notice composition, and Google
  → app route → file import → Supabase URL precedence. Required-consent UI
  seeding follows the consent manager's adopted account as well as initial
  launch, since test mode suppresses cloud evidence binding.
  `ConsentManagerLedgerDurabilityTests` covers unowned-to-owned fixture consent
  and verifies a fresh process-memory store cannot inherit those approvals. The
  existing missing-video UI flow verifies the workspace remains reachable before
  testing image fallback; it must not bypass the production root policy.
- **`App/WhatsNewLaunchTests.swift`**: Covers once-per-highlight-set
  acknowledgement, suppression for onboarding-incomplete installations, recovery
  deferral without acknowledgement, test-process isolation, and
  onboarding/consent priority. `CaptureWorkspaceViewModelRefinementTests`
  additionally covers announcement dismissal, one-shot Explore launch, and
  deep-link precedence.
  `WhatsNewUITests/testLaunchDismissalRevealsMountedWorkspace` verifies
  Continue, Close, and swipe with retained screenshots. Manually verify device
  camera restart, relaunch suppression, Settings replay, light/dark appearance,
  and accessibility text sizes against the
  [What’s New contract](./12-in-app-changelog.md#whats-new-sheet).
- **`AppDIContainerTests.swift`**: Proves preview graphs receive independent
  event publishers, route coordinators, milestone presenters, and host
  registries. The event-routing source guard separately rejects any shared
  feedback host that bypasses this isolation through `AppDIContainer.shared`.
- **`Core/Preferences` suites**: `AppSettingsTests` owns typed defaults,
  normalized persistence, explicit reload behavior, and external-change
  observation; `KeyedPreferenceStoreTests` owns Explore-share and field-note
  normalization plus prefix isolation; `SpeciesPreferredNameStoreTests` owns
  fail-closed device-global cleanup plus account-partitioned pending-delete and
  sync-diagnostic values, normalized duplicate markers, and monotonic delete
  generations; `AccountScopedPreferencesTests` locks the direct account-cache
  key/prefix inventory, read-back erasure, preservation of device settings, and
  exact process-state reset delegation; `UserDefaultsKeysTests` freezes the
  complete exact installed-key map; and `PreferencesArchitectureTests` locks the
  exact extracted-file production inventory, declaration ownership, dependency
  exclusions, and 600-line extracted-owner ceiling.
- **`Core/Data/SpeciesPreferences` suites**:
  `SpeciesPreferredNameRepositoryTests` retains account-isolated SwiftData CRUD,
  legacy discard, display-map, resource-limit, and conflict-policy coverage
  formerly embedded in `AppDIContainerTests`;
  `SpeciesPreferenceCloudModelsTests` locks the exact decoded row and
  explicit-null upsert shape; `SpeciesPreferredNameCloudSyncCoordinatorTests`
  uses an injected client, clock, page size, resource limit, and account leases
  to cover push, mutation-safe keyset pagination, remote and pending-union
  overflow, account-specific and last-outcome-aware freshness, remote
  application, future-clock recovery, unavailable/failing sessions, post-upsert
  account invalidation, confirmed and equal-time tombstones, interrupted local
  mutation repair, monotonic tombstone acknowledgement, post-upsert local-edit
  fencing and local-state refetching, and force-preserving trailing
  reconciliation; `SpeciesPreferredNameCloudCanonicalizationTests` proves
  malformed local and remote whitespace aliases select one newest normalized row
  without a dictionary-key trap or duplicate upsert; and
  `SpeciesPreferencesArchitectureTests` freezes file and declaration ownership,
  imports, Supabase resolution, endpoint strings, deterministic page order, and
  the 600-line production-file ceiling. `ScanRepositoryPurgeTests` exercises the
  complete `CurrentSchema` plus account-preference cleanup and compares the
  explicit purge type inventory with `CurrentSchema.models` and the repository's
  actual delete calls so a later schema addition or implementation omission
  cannot silently survive account deletion.
- **`Core/Network/Inference/InferenceIdentificationReviewServiceTests.swift`**:
  Locks the Species Dictionary PostgREST projection, explicit-null review RPC
  payload, all coherent typed mutation factories and their exact raw-state
  encoding, and the typed injected handler surface. `InferenceArchitectureTests`
  also prevents reintroducing a string review-state path or a public initializer
  that permits contradictory review fields. It and
  `CoreNetworkIntegrationArchitectureTests` keep Supabase query/RPC ownership in
  that service and the live instance in `AppDIContainer`.
- **`speciesPreferenceRLSMigrationContract.test.ts` and
  `services/supabase/tests/species_preference_rls_security.sql`**: Lock the
  forward migration's policy/grant source and prove the preference table's
  authenticated owner isolation, foreign-write rejection, anonymous denial,
  least-privilege table grants, and 200-character constraint against a migrated
  disposable database.
- **`ToastPayloadTests.swift`**: Locks typed title/body splitting, severity and
  action identity, plus a fresh presentation UUID when equivalent copy replaces
  an existing toast. It also proves milestone suppression applies only when the
  ordinary and milestone surfaces share an alignment, leaving independent
  top/bottom feedback visible, and that passive or incompletely wired action
  toasts never claim hit testing.
- **Milestone feedback suites**: `MilestoneToastPresenterTests.swift` and
  `MilestoneAchievementPolicyTests.swift` run with the serialized gamification
  process-state lease because compatibility notification assertions share
  process UserDefaults. `ScanMilestoneCoordinatorTests.swift` owns progress,
  contribution-event, retry, session, race, ordering, and injected-effect
  behavior. Its shared factory always supplies isolated account, Offline Sync,
  cache, and achievement dependencies, so those tests neither resolve `.live`
  nor require the process-state serialization used by the compatibility suites.
  `ScanMilestonePolicyTests.swift` owns normalized scan identity and
  progress-receipt mapping; `MilestoneFeedbackArchitectureTests.swift` freezes
  declaration ownership, live-service isolation, retired aggregates, focused
  test ownership, and the 600-line production/test ceiling. Together they lock
  injectable queue bounds, stable duplicate coalescing, case-insensitive
  foreground/background scan-ID race deduplication without rewriting the
  resolver's caller-supplied ID, account/session stale-callback rejection,
  one-time haptic/accessibility claims with remaining lifetime across remounts,
  nested-host restoration, bounded stale-host retention, and one-payload stack
  projection. The coordinator suite also covers an account transition while a
  retryable resolver is suspended, same-key processing in the replacement
  session, completed-scan deduplication across same-account session advance, the
  global retry-task bound, and routing account/cache/acknowledgement/
  achievement effects only through injected dependencies. The stacked-toast
  rendering regression keeps its visible-backing and transparent-single-toast
  alpha thresholds. It draws the real SwiftUI view into a synchronous Core
  Graphics bitmap and holds the pixel buffer inside `withUnsafeMutableBytes`
  through context creation and drawing. Transparent, half-opaque, and opaque
  calibration cases cover the same renderer and sampler; missing images or
  contexts fail immediately instead of returning zero alpha.
- **Source guardrails**: `make validate-ios-event-routing` scans production
  sources; `make test-ios-event-routing` exercises missing canonical model/bus,
  multiline, alias, application-name/post, duplicate-subject, singleton,
  allowlist, and test-target-exclusion fixtures. An adversarial leaky-owner
  fixture also proves a raw Combine `.sink` outside the six exact reviewed
  lifetime owners is rejected. The reviewed-feed fixture accepts the exact
  `ExploreFeedViewModel.swift` owner and rejects the same subscription in a
  neighboring unreviewed file. Native visibility tests prove same-turn account
  and report invalidation, request fencing, and subscription teardown. These
  fixtures are part of `make test-ios-ci-tooling`. The fast
  `ios-project-guardrails.yml` lane and the compiled iOS workflow both validate
  the live repository, and both are path-sensitive to the checker, its exact
  allowlist, and its fixture script.
- **Verification tiers**: A recursive `swiftc -frontend -parse` catches syntax
  errors quickly. A direct iOS module/test-target type-check can add useful
  compile evidence when CoreSimulator is unavailable, but neither runs XCTest,
  links the application, validates resources, or replaces the hosted
  `xcodebuild build-for-testing` and complete `merianTests` execution. Record an
  environment failure as such; do not reinterpret it as a passing native build.
- **`Core/Data/Images/ImageDownsamplerTests.swift`**: Exercises the shared
  synchronous ImageIO owner with a generated 4000x4000 payload and both file-
  and data-backed bounded UIKit previews. It mirrors the production owner rather
  than remaining in the generic Utilities suite.
- **`Core/Data/Images/LocalImageLoaderTests.swift`**: Locks concurrent network
  payload boundaries and deterministic injected request coalescing to prevent
  multi-grid fetch flooding. The async decode permit tests prove concurrency
  remains bounded and a cancelled waiter cannot consume the next released slot.
  Recovery cases cover promoted basename compatibility, registered scan-ID
  mapping after cloud renaming, configured-root-before-legacy rescue archive
  ordering, high-confidence timestamp groups, Explore fallback rendering from
  Documents, canonical registry identity across equivalent secure URLs, and
  strong-evidence precedence over interleaved timestamp guesses, plus rejection
  of credentialed, unrelated, non-image, or otherwise unsafe URLs. The suite is
  serialized because its resolver cases intentionally mutate one process-local
  recovery registry. Its request-coalescing case uses a unique cache key instead
  of clearing the process-global image cache.
- **`Core/Data/Images/LocalImageLoaderTests+RecoveryEvidence.swift`**: Extends
  the same serialized loader suite. A one-record registration page reproduces a
  later direct-filename claim that must be reserved before timestamp fallback,
  even without a rescued row. Other cases prove timestamp-only evidence cannot
  authorize repair, stronger evidence evicts the guess, and both cached and
  suspended decodes use obsolete identities after invalidation rather than
  replacing the corrected image.
- **`Core/Data/Images/LocalScanMediaRecoveryRevisionTests.swift`**: Verifies
  source-specific revisions, canonical aliases, complete timestamp-group
  eviction, unchanged identities for unrelated sources and duplicate claims,
  monotonic reset, and the terminating stream for non-recovery sources.
- **`Core/Data/Images/CloudScanImageRepairActorTests.swift`**: Uses injected
  endpoint/file/event effects to verify canonical source normalization, exact
  inspect → sign → file upload → repair → invalidation order, and single-flight
  de-duplication when another enqueue arrives during suspended inspection.
  Parameterized cases invalidate evidence at admission, inspection, signing, and
  upload; no following side effect may run, and later verified evidence must be
  able to retry successfully. The suite injects admission rather than depending
  on process-global test detection.
- **`Core/Data/Images/ScanMediaRecoveryRegistrationTests.swift`**: Uses an
  in-memory V51 container and injected registration probes to verify
  cancellation, the hard 200-record cap, stable pages, the complete
  strong-evidence pass before timestamp fallback, and the no-index fast path.
- **`Core/Data/Images/ImageLoadingArchitectureTests.swift`**: Freezes focused
  declaration ownership, pure policy/recovery imports, live-effect containment,
  post-startup bounded and throwing registration, downsampler/test rehoming,
  retired Utilities paths, and the 600-line production guard.
- **`BackgroundTransferOwnershipTests.swift`**: Covers lock-protected terminal
  completion, synchronous URLSession delegate registration, durable-before-
  cancel Auth-transition quiescence, relaunched task lease adoption, and bounded
  retirement retry. Its completion cases prove that multiple waiters remain
  suspended until the last active token finishes, the system handler is consumed
  exactly once, duplicate finishes are harmless, and an idle tracker returns
  immediately. The suite is serialized and leases shared `.offlineQueueManager`
  process state.
- **`OfflineQueueManagerTests.swift`**: Covers the remaining integrated
  background upload and accepted inference-result processing, retry, status
  recovery, diagnostics, and queue behavior.
- **`InferenceFundingReconciliationOwnerTests.swift`**: Uses injected
  continuation gates to prove concurrent accepted settlements retain every
  account lease while coalescing into one trailing reconciliation pass. It also
  proves Auth cancellation awaits non-cooperative work, suppresses queue resume,
  releases the lease, and leaves the owner restartable.
- **`BackgroundInferenceLifecycleTests.swift`**: Covers exact/idempotent
  process-generation claims, retired-generation rejection, legacy generation
  adoption, and stale completion against a replacement owner under serialized
  shared queue state.
- **`BackgroundInferenceDispatchTests.swift`**: Covers request-preparation
  success, deterministic timeout cancellation without awaiting a non-cooperative
  loser, caller cancellation, generation/preparation revalidation across
  suspensions, and durable retirement-before-cancel dispatch ordering.
- **`BackgroundInferencePolicyTests.swift`**: Covers platform-route and response
  classification, retry/restaging policy, server-ingestion status recovery, and
  dispatch admission through the actor-independent policy owner.
- **`BackgroundInferenceCompletionTests.swift`**: Covers exact cancellation
  retirement and status-probe cleanup, stale transport-failure fencing, and
  stale task-result file cleanup while preserving the active replacement
  generation, completion lock, dispatch timestamp, and status-probe owner. The
  suite is serialized and leases shared `.offlineQueueManager` process state.
- **`BackgroundInferenceWatchdogTests.swift`**: Covers exact probe-owner
  replacement, current and legacy parsed scan identity with terminal-task
  rejection, exact probe/generation revalidation after task-enumeration
  suspensions, and the recovery-before-cancellation plus retirement-before-retry
  ordering. The suite is serialized and leases shared `.offlineQueueManager`
  process state.
- **`BackgroundInferenceRecoveryTests.swift`**: Covers durable found-result
  evidence before local hydration and terminal server-result contract mismatch
  handling without a retry loop. The suite is serialized, leases shared
  `.offlineQueueManager` process state, and cancels any singleton scheduler wake
  it arms before restoring the manager context.
- **`BackgroundInferenceRetryTests.swift`**: Covers recovery of the durable
  server-failure marker when queue-row state drifts, cancellation-independent
  restoration of a committed retry wake, and compare-before-clear rejection of a
  replaced server-poll token. The suite is serialized and leases shared
  `.offlineQueueManager` process state.
- **`BackgroundInferenceArchitectureTests.swift`**: Freezes focused
  policy/lifecycle/dispatch/completion/finalization/watchdog/recovery/
  reconciliation/retry ownership, imports and declaration/consumer allowlists,
  direct generation-map containment, completion result-file cleanup registration
  before generation claim, compare-before-clear completion/watchdog ordering,
  absence of direct network-client/session access from completion, durable retry
  persistence before central wake restoration in both retry paths with no
  intervening suspension, post-save ownership revalidation before process-local
  replacement, shared response preparation without a
  finalization-to-processing-actor hop, mirrored behavioral tests, and the
  600-line production-file ceiling.
  - **Temporary-store isolation**: Spins up a `@MainActor ModelContext` on a
    unique test-store URL to isolate test data from the user's real offline
    queue while preserving save/context behavior.
  - **Media staging contract drift**: Loads
    `docs/contracts/media-staging-upload-manifest.json` and asserts
    `MediaStagingContract` and `ScanMediaPayloadPolicy` match the documented
    file counts and image, audio, and video budgets, and locks the exact signed
    `Content-Length`/`Content-Type` response contract, including WAV-only
    inference audio and purpose-scoped M4A restore audio. File-mutation coverage
    proves a signing-time size mismatch is discarded for re-signing before task
    creation. Persisted M4A fixtures prove pending and staged queue rows fail
    closed before signing or inference; the queue does not rewrite legacy audio.
    Purpose-scoped historical publication playback and restore retain their
    separate M4A compatibility. Coverage also includes the canonical video scan
    upload shape: five sampled inference frame files plus one playback video
    file must fit in one signing batch.
  - **Historical audio preparation**: `InferenceAudioPreparerTests.swift`
    transcodes a real stereo 48 kHz PCM input to the Documents-owned mono 44.1
    kHz Int16 WAV contract, proves hardware-rate PCM WAV remains
    Edge-compatible, and rejects extension-spoofed or URL-scheme inference
    sources. A custom unknown-length HTTPS transport crosses the byte ceiling
    and proves the bounded downloader rejects it while removing the partial
    file. Refinement tests inject the preparation boundary to prove remote audio
    stages only as a local WAV filename, unusable images fall through to audio,
    legacy video-companion audio remains a deliberate fallback, and unavailable
    audio falls back to the saved description. Edge contract tests separately
    lock WAV-only inference signing and the explicit M4A scan-share restore
    exception.
  - **Background task identity and single-flight ownership**: Verifies current
    `upload_v2` descriptions round-trip the Auth owner, underscored scan IDs,
    media indices, and batch UUID; verifies current
    `inference_v3|ownerUUID|generation|scanId`, generation-only v2, and legacy
    `inference_scanId` parsing; and proves inference preparation rejects a
    second claimant and ignores a compare-clear from the wrong UUID. Upload
    ownership tests prove a delayed batch UUID is rejected after replacement,
    one completion callback cannot remove another callback's membership token,
    and an old batch cannot release the replacement's global latch or UI
    activity.
  - **Disk Teardown**: Confirms that sandbox files in `URL.documentsDirectory`
    are deleted during purges to prevent storage bloat.
  - **`isSyncing` Latch Safety
    (`testSyncPendingScansResetsIsSyncingOnEmptyTasks`)**: Seeds a single
    `OfflineQueuedScan` with a non-existent image path, calls
    `syncPendingScans()`, awaits the `syncTask`, and asserts
    `isSyncing == false`. Guards against the background-task expiration or
    zero-task failsafe path leaving the latch permanently locked.
  - **`replayInferenceForUploadedScans` pickup
    (`testReplayInferencePicksUpStagedScans`)** (V33): Inserts a scan with
    `scanState: .staged` and `stagedR2Keys` set, calls
    `replayInferenceForUploadedScans()` with `isOnline=true` and
    `hasReconciledStartupState=true`, then polls a fresh `ModelContext` for up
    to 8 s until the scan's `queueState == .inferencing`. The
    `.staged → .inferencing` transition is performed by `tryClaimForInference`
    before the background download task is dispatched — it is the reliable,
    network-free observable that the pipeline was triggered. Validates the
    happy-path connectivity-restore replay without any in-memory lock set.
  - **`replayInferenceForUploadedScans` skip
    (`testReplayInferenceSkipsAlreadyClaimedScans`)** (V33): Inserts a scan with
    `scanState: .inferencing` (already claimed by another pipeline). Calls
    `replayInferenceForUploadedScans()` and waits 500 ms; asserts the durable
    queue metadata remains unchanged. Guards against dispatching a second
    pipeline for a scan already in `.inferencing` state — the function only
    queries `.staged` scans.
  - **Durable retry backoff math**: Asserts `OfflineQueueRetryPolicy` floors
    short retries, clamps long retries to `maximumRetryDelay`, and stops
    scheduling automatic work once `maximumAutomaticRetryAttempts` is exhausted.
  - **Consent-policy response classification**: Asserts an exact
    `403 ai_consent_required` becomes `.consentRequired`, while another `403`
    remains `.needsAttention`. This keeps the policy transition out of automatic
    inference backoff while the queued media remains available for explicit
    recovery.
  - **Post-approval consent recovery**: After explicit reapproval, assert the
    queue resumes only its newest needs-attention row with stable
    `ai_consent_required`, an exact scan-ID match, the current account ID, and
    an unreleased dispatchable funding reservation. It must resume no more than
    one row and must skip unrelated, released, missing, deferred, mismatched,
    and cross-account work.
  - **Description-only manual retry
    (`testManualRetryResetsBudgetForDescriptionOnlyScan`)**: Starting from a
    needs-attention staged observation and scan job at the automatic limit,
    assert explicit retry preserves the scan UUID, resets both bounded counters,
    clears transient errors, and returns both records to runnable state without
    relying on an upload-success transition. Hosted result validation requires
    this exact regression to execute and pass.
  - **Multi-file generation retry accounting**: A successful upload member must
    not clear `queueAttemptCount` or the last durable error while sibling
    outcomes remain unresolved. Retry metadata resets only in the same actor
    save that persists the exact all-member manifest and staged transition, so
    one good file plus one persistently failing file cannot loop forever at
    attempt one and a missing queue/job read, save rollback, or mismatched
    already-staged manifest cannot advance inference.
  - **Cloud-complete local recovery**: If status is `found` but exact-owner
    hydration, local promotion, or queue deletion fails, assert the queue first
    persists its completed-result recovery marker, remains `.inferencing`,
    preserves server status fields, advances retry accounting, and returns
    `waitForServer`. Pre-dispatch, watchdog, and relaunch-orphan paths must not
    move that scan to `.staged` or dispatch another provider request even when
    the next status probe is unavailable or inconsistent. Exhaustion must pause
    in needs-attention state, and manual retry must retain the durable
    owner-result marker while resuming server-result recovery. A deterministic
    Captured Media decode mismatch is a separate first-attempt terminal path:
    assert it skips the full-history fallback and retry scheduler, writes
    `server_result_local_recovery_contract_mismatch`, retains cloud `complete`
    status and the no-redispatch prefix, and remains manually retryable after a
    compatible app update. History pagination must also prove that one rejected
    row is quarantined without changing the remote-row offset or blocking valid
    neighbors.
  - **Atomic Explore publication**: Assert the final RPC revalidates exact owner
    media, preserves request-before-scan lock ordering, rejects a locked
    `needs_id` community request as conflict, and rolls back the prior post,
    media, hashtags, timestamp, and community state after a forced late failure.
  - **Atomic Ask the Community creation**: Assert taxonomy resolves before the
    final relational mutation, the RPC locks request before exact owner scan,
    and post/media plus `needs_id` state roll back together. Reopen coverage
    must reset old publication, vote, and worker generations without deleting
    audit rows. Simulate the absent-request race and require one relational-only
    retry to return the committed request without a second moderation/provider
    call; simulate concurrent direct sharing and require the write-time trigger
    to reject its late `shared_at` update.
  - **Durable queue retry policy**: `OfflineQueueRetryPolicy` tests should cover
    transient network/server failures, local-media terminal failures, persisted
    `queueNextRetryAt`, server `retry_after`, and app relaunch behavior. An
    already-stale server retry timestamp must assert a one-second recheck, not
    the maximum five-minute delay. Video cases must assert durable playback
    media remains required while image, audio, and description-only scans use
    the same scheduler. Scheduler coverage must separately prove that a future
    persisted deadline creates a real `scheduledWakeDate`, needs-attention rows
    cannot preempt it, and claiming the scan clears both `queueNextRetryAt` and
    the ingestion job's `nextRunAt`.

  For any change to offline task ownership, the minimum regression matrix is:

  1. generation A is replaced by B before A resumes from a suspension point;
  2. A attempts to clear a registry slot, global upload latch, or UI phase;
  3. A attempts to cancel URLSession work after `allTasks` enumeration;
  4. connectivity loss invalidates A, B starts after reconnect, then A
     completes;
  5. orphan reconciliation snapshots at A, work is updated at B, and the
     `observedThrough` cutoff preserves B;
  6. current and legacy task-description parsers recover the intended scan ID.

  Assertions must prove B remains registered and active, not merely that A
  reports `Task.isCancelled`. Swift task cancellation is cooperative and is not
  an ownership assertion.
- **`CaptureAdmissionTests.swift`**: Owns visual, nonvisual, and Describe queue
  admission; canonical image/audio/video/description ordering; separate display
  and inference media; valid-WAV admission; durable queue insertion; and
  idempotent deferred-upload release. Every case explicitly installs and
  restores the queue manager's context, online state, and published count, and
  awaits visual persistence through `onQueued` instead of sleeping.
- **`LiveCaptureLifecycleTests.swift`**: Owns body-upload handoff and durable
  compare-before-clear generation fencing so stale foreground cleanup cannot
  release or delete replacement work.
- **`InferenceReplayTests.swift`**: Owns process-single-flight replay wake
  coalescing. `OfflineQueueAdmissionArchitectureTests.swift` freezes those test
  owners together with their exact Swift type/display identities and required
  `.serialized` plus `.sharedProcessState(.offlineQueueManager)` traits. It also
  freezes the nine focused production files, private helper containment, the
  exact `OfflineCaptureFileStore` consumer allowlist, retained funding owner and
  Auth-drain order, framework imports, durable-before-dispatch ordering, retired
  aggregate, and 600-line ceiling.
- **`ScansShellViewModelTests.swift`**
  (`apps/ios/MerianTests/Features/Scans/Shell/`): Locks default and
  Non-biological initial navigation, incident summary/signature presentation,
  account-scoped overview dismissal, one-time recovery filtering, offline and
  recovery-owner endpoint fences, in-flight account-change rejection, canceled
  response rejection with prior-state preservation, account-replacement trailing
  handoff, one trailing refresh during ordinary overlap, failure-state
  preservation, and resolved-filter cleanup. Time, sleep, session, endpoint,
  events, preferences, and badge updates are injected; these tests do not
  require live Supabase or networking.
- **`ScansShellDataStoreTests.swift`**
  (`apps/ios/MerianTests/Features/Scans/Shell/`): Uses an in-memory SwiftData
  container to prove pending and needs-attention rows become value snapshots,
  completed and non-runnable rows are suppressed, biological/selected queries
  preserve sorting and limits, and deletion crosses the injected repository
  boundary in order.
- **`ScansThumbnailPipelineTests.swift`**
  (`apps/ios/MerianTests/Features/Scans/Shell/`): Proves recovery mappings see
  the full record set, image/audio prefetch stays bounded to the leading 18,
  offline refresh skips cloud repair, online owner URLs enqueue recoverable
  local copies, and a durable reference backfill publishes one library
  invalidation.
- **`CollectionMutationServiceTests.swift`**
  (`apps/ios/MerianTests/Features/Scans/Collections/`): Uses an in-memory
  SwiftData container plus injected save, rollback, event, sync, and feedback
  effects to lock name validation, protected Favorites handling, related-record
  creation, membership mutation, explicit pre-mutation restoration before
  rollback for every mutation kind, and exact
  save-before-invalidation-before-sync ordering. The
  `testDeleteUsesDurableSyncBoundary` case verifies the active V53
  `ScanCollection.isPendingDeletion` save-first tombstone boundary and must
  remain enabled; it is a release-blocking regression if it fails.
- **`CollectionsViewModelTests.swift`**
  (`apps/ios/MerianTests/Features/Scans/Collections/`): Locks membership and
  non-biological projections from the Shell-owned record set, catalog search and
  independent empty states, private-map/default/smart/featured composition,
  injected Explore share mapping, detail and selection membership, smart-detail
  refresh, catalog/detail/selection membership-sensitive refresh identity, and
  typed catalog/smart-detail invalidation when same-length review payload data
  changes in place.
- **`NonBiologicalScansViewModelTests.swift`**
  (`apps/ios/MerianTests/Features/Scans/NonBiological/`): Locks stable visible
  copy and correction routing, the non-biological projection from Shell-owned
  records, eligibility-sensitive refresh identity, ordered mixed-media erasure
  snapshots, database/file/event/feedback/sync completion order, failure
  restoration, overlap rejection, retention purge, and single-delete feedback
  without resolving the app container or live actors.
- **`ScansFilterPresentationTests.swift`**
  (`apps/ios/MerianTests/Features/Scans/Library/`): Locks normalization of
  underscore-, hyphen-, whitespace-, and empty filter labels; empty/single/many
  selection summaries; Date/Naturalist/Taxonomy group summaries; and taxonomy
  section visibility independently of the SwiftUI sheet.
- **`ScanThumbnailPresentationTests.swift`** (`apps/ios/MerianTests/Core/UI/`):
  Locks cross-feature thumbnail projection for audio-only reference fallback,
  terminal unknown/Describe state, backfill eligibility, and
  archived-versus-remote failure presentation.
- **`ScanThumbnailLoaderTests.swift`** (`apps/ios/MerianTests/Core/UI/`): Locks
  audio/reference loader selection, no-source short-circuiting, and the
  cancellation fence that prevents a stale audio request from entering visual
  fallback after a tile is reused.
- **`ScansSharedPolicyTests.swift`**
  (`apps/ios/MerianTests/Features/Scans/Shared/`): Locks detached queued-row
  recovery against durable state, connectivity, constrained-network, and
  large-video policy; legacy image restoration; grid identity; shared manual
  retry eligibility with queued Insight; and exact feedback-before-callback
  ordering for queued, completed, and add tiles. The critical-result validator
  protects `queuedSnapshotRecoveryRespectsDurableAndNetworkPolicy` under this
  suite; do not point that selector back at the Library integration suite.
- **`ScanDeletionServiceTests.swift`**
  (`apps/ios/MerianTests/Features/Scans/Shared/`): Uses an in-memory SwiftData
  container plus injected fetch, erasure, and feedback effects to prove existing
  records erase in order, already-absent records complete without mutation, and
  a missing selection resolves no dependency or presentation completion.
- **`CompositeLibraryTests.swift`**
  (`apps/ios/MerianTests/Features/Scans/Library/`): Retains Library/queue
  integration guards whose owner is not the extracted Shared presentation
  policy.
  - **Unique ID Guarantee**: Inserts three `OfflineQueuedScan` records and
    asserts all three `id` values are distinct, guarding against accidental
    identifier collisions inside the grid's `ForEach` key space.
  - **Optional cover safety**: Asserts a new queued row has no required cover
    image, so Shared presentation must continue to accept a missing visual.
  - **`queueState` Default (`testQueueStateDefaultsPending`)** (V33): Asserts a
    freshly constructed `OfflineQueuedScan` has `queueState == .pending` (raw
    value 0), so new records are always picked up by the next `syncPendingScans`
    pass.
  - **Queue visibility policy
    (`testQueueVisibilitySeparatesRunnableAndUserRecoveryRows`)**: Mirrors the
    `ScansShellDataStore` predicate and asserts runnable rows plus explicit
    needs-attention failures remain visible, while legacy `externalImport` and
    purgeable failures remain excluded.
  - **Selection Engine Decoupling**: Injects an `OfflineQueuedScan` ID directly
    into `ScansManager.selectedScans` (the adversarial case) and confirms
    `getSelectedLocalRecords()` returns nothing for it. Because
    `getSelectedLocalRecords()` filters from `filteredScans: [LocalScanRecord]`,
    the queued scan ID cannot reach the batch-share / batch-delete pipeline
    regardless of what is in `selectedScans`.

Run the focused Shared and image-pipeline matrix after changing the grid,
thumbnail projection/renderer, deletion service/modifier, queued snapshot, or
backfill candidate:

```bash
xcodebuild -quiet -scheme Merian -project Merian.xcodeproj \
  -destination 'id=<BOOTED_SIMULATOR_ID>' \
  -only-testing:merianTests/ScanThumbnailPresentationTests \
  -only-testing:merianTests/ScanThumbnailLoaderTests \
  -only-testing:merianTests/ScansSharedPolicyTests \
  -only-testing:merianTests/ScanDeletionServiceTests \
  -only-testing:merianTests/CompositeLibraryTests \
  -only-testing:merianTests/ScansThumbnailPipelineTests \
  -only-testing:merianTests/PrivateScanMapTests test
```

Manually verify Library, Collections, Non-Biological, and Map grid density;
queued retry/delete visibility; completed/add selection haptics; delete copy and
completion; cross-feature reference/spectrogram fallbacks; VoiceOver; large
Dynamic Type; and light/dark appearance.

- **`ImageCacheTests.swift`**: Ensures the Swift RAM cache does not exceed
  maximum system allocation limits.

### Live inference request/result verification

After changes anywhere under `Core/AI/Inference/`, to `InferenceEngine.swift`,
to their AppDI wiring or either engine call site, to reanalysis replacement
safety or foreground lifecycle/scheduler dispatch, or to the shared inference/
queue test fixtures, run `make xcodegen`, `make validate-ios-project`,
`bash scripts/test-ios-project-source-membership.sh`,
`make validate-ios-event-routing`, and `make test-ios-event-routing`. Follow
with the generic iOS Simulator build and `build-for-testing`, with code signing
disabled, described in the [compiled iOS gate](#compiled-ios-ci-gate).

After a successful `build-for-testing`, run this focused matrix from the
repository root. Replace the derived-data placeholder with that build's output
directory; do not reuse products built before the candidate changes.

```bash
inference_test_destination="$(bash scripts/select-ios-simulator-destination.sh)"
xcodebuild test-without-building \
  -scheme Merian \
  -project merian.xcodeproj \
  -derivedDataPath '<build-for-testing-derived-data>' \
  -destination "$inference_test_destination" \
  -parallel-testing-enabled NO \
  -only-testing:merianTests/InferenceEndpointTransportTests \
  -only-testing:merianTests/InferencePayloadBuilderTests \
  -only-testing:merianTests/InferenceMediaPolicyTests \
  -only-testing:merianTests/InferenceRequestPolicyTests \
  -only-testing:merianTests/InferenceNetworkArchitectureTests \
  -only-testing:merianTests/InferenceLiveQueueServiceTests \
  -only-testing:merianTests/InferenceLiveAttemptCoordinatorTests \
  -only-testing:merianTests/InferencePresentationCoordinatorTests \
  -only-testing:merianTests/InferencePresentationStateTests \
  -only-testing:merianTests/InferenceLifecycleCoordinatorTests \
  -only-testing:merianTests/InferenceLifecycleRecoveryTests \
  -only-testing:merianTests/InferenceLifecycleArchitectureTests \
  -only-testing:merianTests/InferenceLiveMediaProjectorTests \
  -only-testing:merianTests/InferenceLiveSubmissionCoordinatorTests \
  -only-testing:merianTests/InferenceLivePipelineCoordinatorTests \
  -only-testing:merianTests/InferenceLivePipelineDurableVisualTests \
  -only-testing:merianTests/InferenceLivePipelineArchitectureTests \
  -only-testing:merianTests/InferenceLivePresentationTests \
  -only-testing:merianTests/InferenceLiveCompletionCoordinatorTests \
  -only-testing:merianTests/InferenceLiveCompletionArchitectureTests \
  -only-testing:merianTests/InferenceLiveRequestServiceTests \
  -only-testing:merianTests/InferenceLiveResultServiceTests \
  -only-testing:merianTests/InferenceResponsePreparationServiceTests \
  -only-testing:merianTests/InferenceLiveResultIntegrationTests \
  -only-testing:merianTests/InferenceLiveFailurePolicyTests \
  -only-testing:merianTests/InferenceFailurePresentationTests \
  -only-testing:merianTests/InferenceLiveFailureCoordinatorTests \
  -only-testing:merianTests/InferenceLiveFailureArchitectureTests \
  -only-testing:merianTests/InferenceLiveRecoveryIntegrationTests \
  -only-testing:merianTests/InferenceScanReplacementTests \
  -only-testing:merianTests/InferenceIntegrationAuditTests \
  -only-testing:merianTests/SharedProcessStateGateTests \
  -only-testing:merianTests/InferenceHydrationCoordinatorTests \
  -only-testing:merianTests/SpeciesHydrationCoordinatorTests \
  -only-testing:merianTests/SpeciesPresentationCoordinatorTests \
  -only-testing:merianTests/SpeciesPresentationArchitectureTests \
  -only-testing:merianTests/InferenceLookalikeCacheResetServiceTests \
  -only-testing:merianTests/InferenceHistoricalRecordProjectionTests \
  -only-testing:merianTests/InferenceHistoricalLoadCoordinatorTests \
  -only-testing:merianTests/HistoricalHydrationCoordinatorTests \
  -only-testing:merianTests/InferenceSpeciesEnrichmentServiceTests \
  -only-testing:merianTests/InferenceHydrationPersistenceTests \
  -only-testing:merianTests/InferenceWriteCoordinatorTests \
  -only-testing:merianTests/InferenceReviewServiceTests \
  -only-testing:merianTests/InferenceReviewSnapshotServiceTests \
  -only-testing:merianTests/InferenceReviewCoordinatorTests \
  -only-testing:merianTests/InferenceReviewWorkflowCoordinatorTests \
  -only-testing:merianTests/InferenceReviewPresentationTests \
  -only-testing:merianTests/LocalVisualAnalysisTests \
  -only-testing:merianTests/SpeciesReferenceHydrationServiceTests \
  -only-testing:merianTests/InferenceEngineAssemblyArchitectureTests \
  -only-testing:merianTests/InferenceEngineFacadeArchitectureTests \
  -only-testing:merianTests/InferenceArchitectureTests \
  -only-testing:merianTests/CoreIntegrationArchitectureTests \
  -only-testing:merianTests/InferenceEngineTests \
  -only-testing:merianTests/CircuitBreakerManagerTests \
  -only-testing:merianTests/BackgroundDatabaseActorTests \
  -only-testing:merianTests/CapturedMediaPersistenceServiceTests \
  -only-testing:merianTests/ScanFinalizationArchitectureTests \
  -only-testing:merianTests/ScanMediaRecoveryRegistrationTests \
  -only-testing:merianTests/ImageDownsamplerTests \
  -only-testing:merianTests/ImageLoadingArchitectureTests \
  -only-testing:merianTests/CoreDataIntegrationArchitectureTests \
  -only-testing:merianTests/QueueSelectionPersistenceTests \
  -only-testing:merianTests/QueueSelectionArchitectureTests \
  -only-testing:merianTests/UploadLifecyclePersistenceTests \
  -only-testing:merianTests/UploadLifecycleArchitectureTests \
  -only-testing:merianTests/BackgroundAccountWorkPersistenceTests \
  -only-testing:merianTests/BackgroundAccountWorkArchitectureTests \
  -only-testing:merianTests/InferenceLifecyclePersistenceTests \
  -only-testing:merianTests/InferenceRetryPersistenceTests \
  -only-testing:merianTests/InferencePersistenceArchitectureTests \
  -only-testing:merianTests/SpeciesMetadataPersistenceTests \
  -only-testing:merianTests/SpeciesMetadataArchitectureTests \
  -only-testing:merianTests/NonBiologicalRetentionPersistenceTests \
  -only-testing:merianTests/NonBiologicalRetentionArchitectureTests \
  -only-testing:merianTests/OfflineQueueManagerTests \
  -only-testing:merianTests/BackgroundTransferOwnershipTests \
  -only-testing:merianTests/BackgroundTransferArchitectureTests \
  -only-testing:merianTests/BackgroundInferenceLifecycleTests \
  -only-testing:merianTests/BackgroundInferenceDispatchTests \
  -only-testing:merianTests/BackgroundInferenceCompletionTests \
  -only-testing:merianTests/BackgroundInferenceWatchdogTests \
  -only-testing:merianTests/BackgroundInferenceRecoveryTests \
  -only-testing:merianTests/BackgroundInferenceRetryTests \
  -only-testing:merianTests/BackgroundInferencePolicyTests \
  -only-testing:merianTests/BackgroundInferenceArchitectureTests \
  -only-testing:merianTests/CaptureAdmissionTests \
  -only-testing:merianTests/LiveCaptureLifecycleTests \
  -only-testing:merianTests/InferenceReplayTests \
  -only-testing:merianTests/InferenceFundingReconciliationOwnerTests \
  -only-testing:merianTests/OfflineSyncTests \
  -only-testing:merianTests/SyncStateManagerTests \
  -only-testing:merianTests/OfflineQueueRetryPolicyTests \
  -only-testing:merianTests/MediaStagingContractTests \
  -only-testing:merianTests/MediaStagingBudgetTests \
  -only-testing:merianTests/MediaStagingIdentityTests \
  -only-testing:merianTests/MediaStagingCompletionStateTests \
  -only-testing:merianTests/InferenceURLSessionTaskContractTests \
  -only-testing:merianTests/GenerationTaskRegistryTests \
  -only-testing:merianTests/QueuedScanExtractionTests \
  -only-testing:merianTests/OfflineSyncFoundationArchitectureTests \
  -only-testing:merianTests/QueueMaintenanceTests \
  -only-testing:merianTests/OfflineQueueMaintenanceArchitectureTests \
  -only-testing:merianTests/OfflineQueueAdmissionArchitectureTests \
  -only-testing:merianTests/CloudDeletionSyncTests \
  -only-testing:merianTests/CollectionSyncTests \
  -only-testing:merianTests/MediaUploadSyncTests \
  -only-testing:merianTests/MediaUploadCompletionTests \
  -only-testing:merianTests/OfflineQueueSyncArchitectureTests \
  -only-testing:merianTests/OfflineQueuedScanDeletionTests \
  -only-testing:merianTests/OfflineJobSchedulerTests \
  -only-testing:merianTests/ScanRepositoryTests \
  -only-testing:merianTests/HistoricalSyncCloudClientTests \
  -only-testing:merianTests/QueueActorCacheTests \
  -only-testing:merianTests/ProfileActorCacheTests \
  -only-testing:merianTests/HardwareOrchestratorTests \
  -only-testing:merianTests/AppLifecycleManagerTests \
  -only-testing:merianTests/FieldNotesRepositoryTests \
  -only-testing:merianTests/InsightToolbarRecordSnapshotTests \
  -only-testing:merianTests/CaptureWorkspaceStagingTests \
  -only-testing:merianTests/CaptureWorkspaceViewModelRefinementTests \
  -only-testing:merianTests/MerianNetworkClientTests
```

`InferenceLivePipelineCoordinatorTests` deterministically cover incomplete,
unavailable, and duplicate admission; empty visual encoding refund and exact
retirement; queue-less visual and nonvisual success order; durable nonvisual
finalization before follow-ups; circuit-gated failure routing; and a suspended
stale result that must not publish or clear a replacement.
`InferenceLivePipelineDurableVisualTests` separately verifies the complete
queue-backed visual success order and exact deletion before notification,
benchmark completion, hydration, and milestone follow-ups.
`InferenceLivePipelineArchitectureTests` freezes the singleton-free core/live-
adapter split, AppDI wiring, visual/nonvisual startup ordering, synchronous
queue-less branch, exact-attempt-before-render-clock-transfer order, engine
delegation, sole live-task-handle ownership, and retired request/result/failure
ownership. The completion architecture suite continues to lock the exact visual
and nonvisual effect orders at their new pipeline owner.
`scripts/test-ios-build-and-test-workflow.sh` also requires both provider
dispatches to derive durable-recovery policy from the admitted pipeline session
and requires that ownership flag to stay out of the presentation façade.

Then repeat against the same products with the individual suite selectors
replaced by `-only-testing:merianTests`. This includes the existing offline
queue, capture, and persistence suites; the queue-less result integration suite
cannot substitute for their durable-owner or post-result-effect coverage.
Disabling Xcode runner parallelism does not serialize Swift Testing peer suites
that mutate a shared singleton. New global queue fixtures must join the shared
lease described above, restore non-context state, and await their own work
before allowing the next test to replace the context.

Keep parsing, isolated typechecking, lint, project guards, and executed
simulator tests distinct in validation evidence. Focused frontend typechecking
with primary test files verifies those test bodies against available
declarations; it does not compile every engine/dependency body or link the app.
Cached modules and successful simulator discovery do not replace a
current-source build, and a build blocked during package resolution does not
execute the focused matrix. Dated local results and outstanding checks belong in
the
[cleanup plan](../rfcs/codebase-cleanup.md#phase-2-behavior-preserving-file-splits).
The XcodeGen-owned `SwiftLint Validation` build phase runs
`swiftlint lint --strict --no-cache`. With SwiftLint installed, a lint warning
fails the build phase; a missing installation still emits the existing explicit
tool warning. Run `swiftlint lint --strict --no-cache` for the complete
production-source baseline. Keep justified domain-name, nested-state and tuple
exceptions local to their declarations with explanations. Do not suppress
compiler concurrency warnings.

Run strict SwiftLint on affected production sources when SourceKitten is
functional, format changed Markdown with `deno fmt`, and finish with
`make validate-markdown-format` and `git diff --check`.

### Reanalysis description verification

The production contract is in
[Describe mode](../features-and-hardware/11-describe-and-voice-dictation.md).
Free permits one physical item plus one note; Pro permits two physical items
plus one note. Reanalysis also preserves historical text separately from its
current supplement. The supplementary marker stays local to staging and is
absent from HTTP and durable payloads.

| Coverage                   | Owner and assertions                                                                                                                                                                                                                                                                                                                                                                             |
| -------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Draft and session behavior | `CaptureWorkspaceRefinementDescriptionTests.swift`, under `CaptureWorkspaceViewModelRefinementTests`: direct Analyze, shared-text staging then Analyze, updates without duplication/reordering, both image/audio insertion orders, blank/rejected drafts, busy submission, historical descriptions, tray edits/removal, and starting replacement reanalysis with only the new target's evidence. |
| Capacity and controls      | `CaptureStagingToolbarPresentationTests` and `CaptureControlBarPresentationTests`: reserved description allowance, no third physical-media slot, shared Describe remains usable at physical capacity, and chronological evidence presentation.                                                                                                                                                   |
| Queue and request body     | `CaptureRefinementReplayTests.swift`, under the same workspace selector: original + image/audio + description persists three entries, replay matches the staged projection, and the actual HTTP body builder emits the expected media arrays, one text context, and exact owner-timeline indexes. This constructs JSON without contacting a provider.                                            |
| Speech lifecycle           | Existing `DescribeInputViewModelTests` cover cancellation and stale-session callbacks. The mounted transcript binding additionally ignores callbacks after the request ends; simulator checks must exercise submission, historical-editor entry, and replacement routing while dictation is active.                                                                                              |

The Free tray's locked Pro media slot is covered by
`CaptureStagingToolbarPresentationTests` (visible upgrade versus usable
capacity, text-only and media-first drafts, full capacity, and reanalysis) and
`CaptureWorkspaceViewModelRefinementTests` (default paywall routing, draft
preservation, admission locks, and paid/complimentary unlocks).
`testStagedProSlotOpensDefaultPaywallAndPreservesDraft` verifies the mounted
upgrade action and paywall dismissal; it is registered in the runtime audit's UI
group. `testNoteAtMediaCapacityWithLargerText` also requires the upgrade slot to
remain reachable.

After `make xcodegen` and `make validate-ios-project`, run the focused matrix on
an available simulator through the checkout-local build wrapper. Replace
`SIMULATOR_UDID` with a real local destination:

```bash
make ios-local-build ARGS='simulator -- test -configuration Debug -destination "platform=iOS Simulator,id=SIMULATOR_UDID" -only-testing:merianTests/CaptureWorkspaceViewModelRefinementTests -only-testing:merianTests/CaptureStagingToolbarPresentationTests -only-testing:merianTests/CaptureControlBarPresentationTests -only-testing:merianTests/DescribeInputViewModelTests -only-testing:merianTests/CaptureShellArchitectureTests -only-testing:merianTests/CaptureStagingArchitectureTests -only-testing:merianTests/CaptureSubmissionArchitectureTests -only-testing:merianTests/CaptureDescribeArchitectureTests'
```

Manual acceptance must cover typing on Describe, switching to Scan/Record, and
tapping Analyze; adding text before and after an extra image/audio item;
editing/clearing the shared supplement and independently editing historical
text; and opening a different scan's reanalysis. Repeat the submission and
tray-edit steps with dictation active to ensure late transcripts do not restore
cleared text. On a narrow screen and with larger text, confirm the media row
scrolls only when needed and Discard/Analyze and all media review actions remain
reachable.

**Local handoff evidence (2026-09-12):** Swift parsing, changed-source
SwiftLint, generated-project guardrails, and formatting for the feature
documentation passed. The repository-wide Markdown gate reported formatting
issues in unrelated working-tree edits to `25-field-trips.md`,
`02-zero-oom-and-concurrency.md`, and `09-core-managers.md`; those edits were
preserved. The local build wrapper refused to proceed because this session could
not inspect running `xcodebuild` processes; CoreSimulator was also inaccessible.
The added XCTest cases, full compilation, and simulator/manual acceptance have
**not run** in this session. A passing parser or lint result is not compilation
or runtime proof. Complete the focused matrix and the normal iOS CI gate before
treating this change as verified for release.

### Camera verification

After changes to `CameraManager.swift` or `Core/Hardware/Camera/`, regenerate
the project and validate ownership before compiling:

```bash
make xcodegen
make validate-ios-project
bash scripts/test-ios-project-source-membership.sh
```

Run the generic Simulator build and `build-for-testing`, with code signing
disabled, from the [compiled iOS gate](#compiled-ios-ci-gate). After a
successful current-source `build-for-testing`, run the focused matrix from the
repository root using that build's DerivedData:

```bash
camera_test_destination="$(bash scripts/select-ios-simulator-destination.sh)"
xcodebuild test-without-building \
  -scheme Merian \
  -project merian.xcodeproj \
  -derivedDataPath '<build-for-testing-derived-data>' \
  -destination "$camera_test_destination" \
  -parallel-testing-enabled NO \
  -only-testing:merianTests/CameraManagerTests \
  -only-testing:merianTests/CameraPhotoCaptureCoordinatorTests \
  -only-testing:merianTests/CameraVideoRecordingCoordinatorTests \
  -only-testing:merianTests/CameraSessionPolicyTests \
  -only-testing:merianTests/CameraSessionControllerTests \
  -only-testing:merianTests/CameraVideoAudioSessionTests \
  -only-testing:merianTests/AudioSessionCoordinatorTests \
  -only-testing:merianTests/CameraArchitectureTests
```

Then execute the complete `merianTests` target against the same products. Record
a package-resolution, build, simulator-service, or test-run failure as an
unexecuted gate; source parsing, standalone policy tests, cached modules, and
successful simulator discovery are not substitutes for that result. The focused
suites prove deterministic photo and video continuation ownership,
session/zoom/frame-rate and recording policy, lazy capture-stack construction,
inert pre-resolution controls, idempotent stop completion, and static ownership
boundaries, not camera hardware behavior. Complete the physical-device matrix in
the
[Core Hardware README](../../apps/ios/Merian/Core/Hardware/README.md#camera-verification)
before release.

### Hardware & Ecosystem Integrations

- **`CameraManagerTests.swift`**: Validates camera state routing, target-FPS
  debounce ownership, the video-generation correlation policy, and inert
  construction of the video service. Injected session and movie-output creation
  closures prove that creating the service resolves neither AVFoundation object.
  A controlled async sleeper proves the FPS debouncer reads the current target
  after its delay and rejects a replaced generation even when the sleeper
  intentionally ignores cooperative cancellation. Focused recording tests prove
  callback URLs bind to the intended temporary file, generation-A
  callbacks/actions are rejected while generation B is active, and cooperatively
  cancelled timeout/stop tasks are rejected after their action token is
  replaced. These policy and construction tests do not require simulator camera
  hardware.
- **`Core/Hardware/Camera/CameraSessionPolicyTests.swift`**: Freezes the 15x
  presentation cap, optical-stop filtering, independent UI/hardware zoom
  clamping, supported frame-duration bounds, the min/max assignment order
  required by AVFoundation device constraints, and
  `CameraSessionPresentationState` generation/coalescing across duplicate and
  changed running-state intent.
- **`Core/Hardware/Camera/CameraSessionControllerTests.swift`**: Proves
  construction creates no capture object; controls and both stop APIs remain
  inert before first resolution; the callback-based stop still completes in that
  state; and concurrent root-session access initializes exactly one
  `AVCaptureSession`. It also proves a failed required-input configuration
  releases its reservation so a later start retries without publishing a false
  start callback. The architecture suite additionally freezes the controller's
  hardware-lifecycle callback fence and the facade's observable presentation
  generation for start/stop ordering. `CameraSessionPolicyTests` proves
  duplicate same-intent requests retain that generation while an actual
  start/stop transition advances it. These tests exercise the lock-backed lazy
  ownership and idempotent lifecycle contract without starting camera hardware.
- **`Core/Hardware/Camera/CameraPhotoCaptureCoordinatorTests.swift`**: Proves
  cancellation before continuation registration is retained, every active
  terminal path has one winner, simultaneous cancellation/completion has exactly
  one winner, late completion and cancellation are ignored without evaluating
  rejected photo data, the five-second timeout retains the existing
  `CameraManager` error contract, and a terminal request leaves no identifier
  tombstone. The injected sleeper makes timeout behavior deterministic without
  AVFoundation hardware.
- **`Core/Hardware/Camera/CameraVideoRecordingCoordinatorTests.swift`**: Proves
  exact-generation installation and terminal claiming, callback-URL correlation,
  one-shot start metadata, copied-completion double-resume rejection,
  stop-before-start propagation, scheduled-action replacement, stale
  timeout/stop rejection, cancellation-ignoring sleeper behavior, and exactly
  one winner across 100 concurrent cancellation/delegate-completion races. The
  suite runs without AVFoundation hardware.
- **`Core/Hardware/Camera/CameraVideoAudioSessionTests.swift`**: Exercises audio
  lease ordering, delayed playback cleanup, silent capture, failure/retry,
  cancellation, and overlapping admission. Live-input adapter tests use an empty
  capture session and an injected unavailable microphone to prove silent
  preparation and cleanup never discover input, and audio-enabled attempts
  discover it only after lease activation. These tests do not activate real
  audio hardware.
- **`Features/Capture/Scan/CaptureScanDependenciesTests.swift`**: Also covers
  recording failure UI reset and repeated admission, recording-specific error
  copy, and preparation failure cleanup with staging-specific error copy.
- **`Core/Hardware/Camera/CameraArchitectureTests.swift`**: Inventories the
  exact owners of camera recording values, deterministic policies, photo/video
  request coordination, FPS coordination, the session controller, the
  movie-output service, and the live manager. It enforces focused imports,
  prevents the extracted layers from acquiring network, persistence, or UI
  dependencies, keeps frame/depth/photo delegate processing in
  `CameraManager.swift`, confines session/device/output AVFoundation to
  `CameraSessionController`, and confines movie-output AVFoundation and
  file-output delegates to `CameraVideoRecordingService`. The value, policy, and
  FPS owners remain capped at 100 lines, the lock-owning photo and video
  coordinators are capped at 220 and 380 lines, and the session controller,
  recording service, and live manager are capped at 600 lines.

- **`apps/ios/MerianTests/Features/Capture/Shell/`**: Mirrors the Shell owner
  instead of placing workspace coverage in the former root `merianTests.swift`
  aggregate. The stable `CaptureWorkspaceViewModelRefinementTests` selector is
  split across Shell-owned presentation/import, refinement, and routing files
  plus the Submission-owned submission file, with shared fixtures in
  `CaptureWorkspaceTestCase.swift`. It drives `startRefinementScan(from:)`
  through the injected `PreparedStagedImageLoader` seam, asserting both the
  success path (bounded display-sized refinement request is committed into
  `stagedCapture.images`) and the failure path (`isStagingRefinement` drops back
  to `false` without appending a stale image).
  `CaptureShellPresentationPolicyTests` covers extracted goal/layout/binding
  policy; `CaptureControlBarPresentationTests` covers capacity, control
  visibility, staged-action chrome, mode-specific recording progress, and
  latent-audio isolation; `CaptureWorkspaceOperationStateTests` covers one-shot
  timeout, route/sheet, deterministic overlapping-import retry coalescing, sheet
  resume, the dismissal-before-task-release handoff, idempotent receipt
  feedback, and ordered-crop state; `CaptureWorkspaceDependenciesTests` proves
  the view model uses injected control entitlement, keyboard, paywall, haptic,
  feedback, and account seams while a disabled prewarm remains idle; and
  `CaptureShellArchitectureTests` enforces the live-service and platform-neutral
  deterministic Models boundaries, Capture ownership of the control surface,
  confines every reference to the split leaf controls to their `CaptureControls`
  group, locks mode/scene/interaction invalidation and the stale-release guard
  for a pending primary press, confines raw `NotificationCenter.default` access
  outside Views, Components, and Modifiers, verifies the ownership directories,
  and enforces the 600-line production-file ceiling. Shared inference-audio
  fixture generation lives in
  `apps/ios/TestSupport/InferenceAudioTestFixtures.swift`, not in an unrelated
  Core test class. This gives deterministic coverage without simulator-driven UI
  automation. The complete unit target, including these workspace and
  camera-generation tests plus `InferenceEngineTests`,
  `OfflineQueueManagerTests`, `BackgroundTransferOwnershipTests`,
  `BackgroundTransferArchitectureTests`, `BackgroundInferenceLifecycleTests`,
  `BackgroundInferenceDispatchTests`, `BackgroundInferenceCompletionTests`,
  `BackgroundInferenceWatchdogTests`, `BackgroundInferenceRecoveryTests`,
  `BackgroundInferenceRetryTests`, `BackgroundInferencePolicyTests`,
  `BackgroundInferenceArchitectureTests`, `CaptureAdmissionTests`,
  `LiveCaptureLifecycleTests`, `InferenceReplayTests`, and
  `SyncStateManagerTests`, runs in `.github/workflows/ios-build-and-test.yml`
  for every relevant source change. The post-run XCResult validator additionally
  requires the exact critical scan, offline-finalization, Community/Explore, and
  Field Chat regressions described above to pass, so one unrelated passing case
  cannot stand in for a protected workflow.
- **`apps/ios/MerianTests/Features/Capture/Scan/`**: Mirrors the visual modality
  owner. `CaptureScanMediaPolicyTests` locks deterministic five-frame sampling,
  short-duration clamping, and prepared playback presentation.
  `CaptureScanOperationStateTests` proves replacement cancels and generation-
  fences still, recording, and progress tasks, including stale task
  installation. `CaptureScanDependenciesTests` proves focus, stop/cancel, and
  optical/regular zoom feedback use injected semantic actions; it also resumes
  non-cooperative still-capture and video-admission continuations after a
  lifecycle interruption to prove neither can publish stale work.
  `CaptureScanTemporaryFileLeaseTests` proves unaccepted artifacts are deleted
  and accepted artifacts survive ownership transfer. The shared Core Concurrency
  `DetachedWorkTests` proves parent cancellation reaches a detached value worker
  and is observed by its caller; Capture media and inference request preparation
  both rely on that boundary. `CaptureScanArchitectureTests` enforces the
  Models/Services/ViewModels/Views/Components/Modifiers ownership tree, removes
  the former aggregate `Capture.swift`, rejects direct service resolution,
  including `CameraManager.shared`, keeps Models platform-neutral, and caps
  every production Scan Swift file at 600 lines. Build-for-testing typechecks
  these suites without camera hardware; actual execution still requires a
  functioning simulator or device test destination.
- **`apps/ios/MerianTests/Features/Capture/Shared/`**: Owns cross-modality
  Capture contracts. `CaptureSharedArchitectureTests` freezes the Capture focus
  telemetry façade, Core worker/resolver ownership, dependency exclusions,
  retired Utilities paths, test locations, and 600-line production ceiling. Core
  Media's `ImageFocusRegionResolverTests` owns deterministic Vision candidate,
  geometry, padding, area, and ambiguity resolution coverage.
  `ImageFocusEngineTests` covers cancellation, request installation, immutable
  outcomes and actual worker drain; `SharedMediaNativePreparationTests` covers
  the native account-owner transition while a focus worker remains blocked.
- **`apps/ios/MerianTests/Features/Capture/Describe/`**: Mirrors typed/dictated
  observation presentation. `DescribePromptViewModelTests` locks standard,
  funnel, Insight, and reanalysis prompt state plus taxonomy-to-subject mapping.
  `DescribeTextCompositionTests` locks append/removal punctuation, dictation
  baselines, blank transcripts, and stable frequency/default/source-order tag
  ranking. `DescribeInputViewModelTests` proves text and prompt-flow replacement
  generation-fence stale inference, manual funnel selection wins an overlap,
  stale speech callbacks cannot mutate a replacement session, startup failure
  clears only its request, replacement startup waits for non-cooperative
  canceled startup teardown without concurrently stopping its configuring audio
  engine, an inactive/busy speech start ends cleanly, and overlapping starts
  remain single-owner. `CaptureDescribeArchitectureTests` requires Models/
  Services/ViewModels/Views/Components, rejects the retired Managers owner and
  direct live-service resolution in presentation, keeps Models platform-neutral,
  keeps concrete hardware adapter construction out of ViewModels, verifies Core
  speech ownership, and caps production files at 600 lines. Shared
  `SpeechManagerTests` remain under `Core/Hardware`.
- **`apps/ios/MerianTests/Features/Capture/Submission/`**: Mirrors the durable
  admission/dispatch owner. `CaptureSubmissionPolicyTests` locks deterministic
  media, native-default zoom normalization, goal-preference, admission, and
  latency mapping. `CaptureSubmissionMediaTimelineTests` locks chronological
  staging conversion, legacy grouped fallback order, and source-file cleanup
  inventory. `CaptureSubmissionMediaProjectionTests` locks interleaved
  video/standalone audio alignment, sparse source identities, compact omission
  behavior, descriptor JSON keys, local-only Codable provenance, and focus
  lookup. `CaptureSubmissionEnvironmentContextGraceTests` proves the one-shot
  150 ms race returns a sendable snapshot, rejects a late loser, and leaves
  telemetry work outside the deadline.
  `CaptureSubmissionDeferredContextServiceTests` locks local-before-remote
  ordering, success, exactly one 500 ms retry, and endpoint, transport, delay,
  and post-delay cancellation without a second endpoint call. The rehomed
  `CaptureWorkspaceSubmissionTests` retains the stable workspace test selector
  and exact queue-first, scan/generation identity, presentation, and
  visual/nonvisual behavior, including cancellation of captured environment work
  when queue rejection or queue-only routing leaves no live consumer.
  `CaptureSubmissionArchitectureTests` rejects old aggregate files, endpoint
  calls in ViewModels, live resolution or UI imports in Models, unchecked
  sendability, misplaced size-estimation ownership, and production files over
  600 lines. `SizeEstimatorTests` retains corrupt and empty bounded input
  failure coverage for the optional LiDAR/Vision telemetry service.
- **`apps/ios/MerianTests/Features/Capture/Staging/`**: Mirrors the ephemeral
  mixed-media draft owner. `StagedCaptureTests` covers state, capacity, cleanup,
  chronological nodes, stable tray identities, allowed combinations, and image
  replacement without importing Shell globals. `CaptureStagingArchitectureTests`
  keeps request/replay declarations in Submission, enforces Models/Views
  ownership and the 600-line ceiling, rejects network/persistence resolution,
  confines UIKit to `StagedImage`, and prevents the toolbar from restoring a
  duplicate sort. `CaptureWorkspaceStagingTests` lives under Shell for import
  admission, automatic-submit/crop chrome fences, and selected-media removal.
  `ScanConnectivityFailurePolicyTests` lives under Core Data Offline Sync for
  queue-only versus fail-closed transport classification.
- **`MediaPreparationActorTests.swift`**: Pins the production still-image
  contract directly: file URL inputs return bounded inference/display payloads,
  metrics stay within byte and dimension limits, avatar/crop previews return
  bounded sendable `CGImage` values, and invalid files are rejected before any
  staged media is produced.
- **`ExternalImageImportStoreTests.swift`**: Covers the Photos document-import
  boundary without UI automation. `AppURLRoutingTests` locks
  Google/deep-link/file/Supabase URL precedence; the store suite proves security
  scope begins before validation, verifies the inbox survives a new store
  instance, and checks orphan recovery, interrupted copies and onboarding-safe
  terminal feedback. Native import tests keep provider originals while retiring
  an exact invalid inbox copy, including a lost receipt write after unlink. Its
  preflight entry matches the image owner’s existing 600 physical-line ceiling.
  Metadata tests exercise real ImageIO plus dictionary fixtures for date/GPS,
  date-only, coordinate-only, absent, incomplete, and malformed metadata.
  Telemetry tests prove a gallery item never falls back to the current device
  location.
- **`QueuedScanExtractionTests` gallery replay cases**: Persist gallery
  provenance in the existing visual-media manifest and prove offline replay
  keeps embedded dates while omitting a queue bookkeeping timestamp when the
  photo contained coordinates only or no date. Local-only provenance must remain
  absent from the edge request JSON.
- **`CaptureWorkspaceViewModelRefinementTests` external-import cases**: Inject a
  temporary `ExternalImageImportStore` and prepared-image loader to prove a
  pending image is staged with the required crop and acknowledged only after
  commit. Separate cases prove a full tray retains the receipt until capacity
  clears, an exhausted free quota retains the receipt while the paywall is
  mounted and through its dismissal, and Pro entitlement retries it only after
  the matching root-sheet dismissal callback. The retry case also proves a
  direct worker call cannot stage or present crop behind the paywall. An
  unreadable file is removed with terminal feedback. Confirmation and crop
  cancellation continue to be owned by the shared gallery staging tests rather
  than a second import-only pipeline.
- **Launch presentation and explicit-route precedence**: `AppSettingsTests`
  proves `opensExploreOnLaunch` defaults off, persists an enabled value, and
  reloads external `UserDefaults` changes. `AppDIContainerTests` requires both
  completed onboarding and opt-in before opening Explore and locks the root
  matrix: incomplete onboarding presents onboarding, completed/current consent
  presents the workspace, completed/pending consent presents restoration, and
  completed/resolved missing consent returns to onboarding.
  `CaptureWorkspaceViewModelRefinementTests` initializes generic Explore, then
  verifies Photos/Files imports, Explore post routes, community requests, scan
  routes, and the Scans library replace it. The import case also sends the
  foreground timeout event and asserts the staged image and required crop
  survive. Foreground returns must never be modeled as another launch-policy
  evaluation.

Run the focused Capture Shell matrix after changing its models, services, state,
view-model extensions, root view, components, or modifiers:

```bash
xcodebuild -quiet -scheme Merian -project Merian.xcodeproj \
  -destination 'id=<BOOTED_SIMULATOR_ID>' \
  -only-testing:merianTests/CaptureWorkspaceViewModelRefinementTests \
  -only-testing:merianTests/CaptureShellPresentationPolicyTests \
  -only-testing:merianTests/CaptureControlBarPresentationTests \
  -only-testing:merianTests/CaptureControlHapticPolicyTests \
  -only-testing:merianTests/CaptureNavigationViewModelTests \
  -only-testing:merianTests/MediaModeToggleTests \
  -only-testing:merianTests/CaptureWorkspaceOperationStateTests \
  -only-testing:merianTests/CaptureWorkspaceDependenciesTests \
  -only-testing:merianTests/CaptureWorkspaceStagingTests \
  -only-testing:merianTests/CaptureShellArchitectureTests test
```

Run the focused Capture Shared matrix after changing cross-modality values,
feedback policy, or focus detection:

```bash
xcodebuild -quiet -scheme Merian -project Merian.xcodeproj \
  -destination 'id=<BOOTED_SIMULATOR_ID>' \
  -only-testing:merianTests/CaptureControlHapticPolicyTests \
  -only-testing:merianTests/ImageFocusRegionResolverTests \
  -only-testing:merianTests/ImageFocusEngineTests \
  -only-testing:merianTests/CaptureSharedArchitectureTests test
```

Run the focused Capture Staging matrix after changing its aggregate, modality
values, ordering, crop/description views, tray projection, or the boundary into
Shell and Submission:

```bash
xcodebuild -quiet -scheme Merian -project Merian.xcodeproj \
  -destination 'id=<BOOTED_SIMULATOR_ID>' \
  -only-testing:merianTests/StagedCaptureTests \
  -only-testing:merianTests/CaptureStagingToolbarPresentationTests \
  -only-testing:merianTests/CaptureStagingArchitectureTests \
  -only-testing:merianTests/CaptureWorkspaceStagingTests \
  -only-testing:merianTests/CaptureSubmissionMediaTimelineTests \
  -only-testing:merianTests/CaptureSubmissionMediaProjectionTests \
  -only-testing:merianTests/CaptureSubmissionArchitectureTests \
  -only-testing:merianTests/ScanConnectivityFailurePolicyTests test
```

Run the focused Capture Scan matrix after changing visual capture actions, media
preparation, recording task ownership, viewfinder interaction, or its dependency
boundary:

```bash
xcodebuild -quiet -scheme Merian -project Merian.xcodeproj \
  -destination 'id=<BOOTED_SIMULATOR_ID>' \
  -only-testing:merianTests/CaptureScanMediaPolicyTests \
  -only-testing:merianTests/CaptureScanOperationStateTests \
  -only-testing:merianTests/CaptureScanDependenciesTests \
  -only-testing:merianTests/CaptureScanArchitectureTests \
  -only-testing:merianTests/CaptureScanTemporaryFileLeaseTests \
  -only-testing:merianTests/DetachedWorkTests \
  -only-testing:merianTests/CaptureWorkspaceViewModelRefinementTests test
```

Run the focused Capture Record matrix after changing Audio Listen Mode
presentation, session/task ownership, lifecycle transitions, DSP policy, or
shared spectrogram rendering:

```bash
xcodebuild -quiet -scheme Merian -project Merian.xcodeproj \
  -destination 'id=<BOOTED_SIMULATOR_ID>' \
  -only-testing:merianTests/AudioRecordingPresentationTests \
  -only-testing:merianTests/AudioRecordingViewModelTests \
  -only-testing:merianTests/CaptureRecordArchitectureTests \
  -only-testing:merianTests/AudioCaptureArchitectureTests \
  -only-testing:merianTests/AudioRecordingEngineControllerTests \
  -only-testing:merianTests/AudioRecordingWAVFormatPolicyTests \
  -only-testing:merianTests/AudioReviewPlaybackControllerTests \
  -only-testing:merianTests/AudioCaptureManagerTests \
  -only-testing:merianTests/AudioCaptureTransitionStateTests \
  -only-testing:merianTests/AudioSessionCoordinatorTests \
  -only-testing:merianTests/AudioPlaybackSessionControllerTests \
  -only-testing:merianTests/SpectrogramActorTests \
  -only-testing:merianTests/AudioSpectrogramRendererTests test
```

For mounted Record selection or accessibility changes, also keep
`merianUITests.testAudioFirstLaunchSelectsRecordMode` in the simulator matrix.
Simulator success does not replace Record's physical-device acceptance pass:
verify first-use microphone permission, Camera-to-Audio startup, real input,
record/pause/resume and early-stop direct staging, mode/background preservation,
15-second direct staging with Auto-submit on and off, feedback, review
playback/scrubbing, and the Audio-to-Describe handoff on a signed build. The
same pass must prove that an idle Insight or Explore audio page does not
interrupt recording or dictation, then exercise first play, seek-resume, owner
replacement and reacquisition, background/disappearance during activation, and
headphone or route changes.

Run the focused Capture Describe matrix after changing prompts, subject
inference, text/tag composition, dictation orchestration, the UIKit scroll host,
or speech-manager ownership:

```bash
xcodebuild -quiet -scheme Merian -project Merian.xcodeproj \
  -destination 'id=<BOOTED_SIMULATOR_ID>' \
  -only-testing:merianTests/CaptureDescribeArchitectureTests \
  -only-testing:merianTests/DescribePromptViewModelTests \
  -only-testing:merianTests/DescribeTextCompositionTests \
  -only-testing:merianTests/DescribeInputViewModelTests \
  -only-testing:merianTests/SpeechManagerTests test
```

For Describe layout, focus, accessibility, or workspace-presentation changes,
also run the paired UI selectors. The lower-region test locates the multiline
control by its stable identifier because simulator runtimes may expose the same
SwiftUI field with either a TextField or TextView accessibility role.

```bash
xcodebuild -quiet -scheme Merian -project Merian.xcodeproj \
  -destination 'id=<BOOTED_SIMULATOR_ID>' \
  -only-testing:merianUITests/merianUITests/testDescribeFirstLaunchRendersAndOpensPrompts \
  -only-testing:merianUITests/merianUITests/testDescribeTextAreaFocusesFromLowerRegion test
```

Run the focused Capture Submission matrix after changing admission, staged
payload normalization, context acquisition, deferred-context delivery, or
visual/nonvisual/Describe submission orchestration:

```bash
xcodebuild -quiet -scheme Merian -project Merian.xcodeproj \
  -destination 'id=<BOOTED_SIMULATOR_ID>' \
  -only-testing:merianTests/CaptureSubmissionPolicyTests \
  -only-testing:merianTests/CaptureSubmissionEnvironmentContextGraceTests \
  -only-testing:merianTests/CaptureSubmissionDeferredContextServiceTests \
  -only-testing:merianTests/CaptureSubmissionMediaTimelineTests \
  -only-testing:merianTests/CaptureSubmissionMediaProjectionTests \
  -only-testing:merianTests/SizeEstimatorTests \
  -only-testing:merianTests/CaptureSubmissionArchitectureTests \
  -only-testing:merianTests/CaptureWorkspaceViewModelRefinementTests test
```

- **`AppTelemetryTests.testExternalImageImportEventContainsOnlyOutcomeAndClientSource`**:
  Guards the privacy boundary by asserting the event contains only `outcome` and
  `event_source`.
- **`HardwareOrchestratorTests.swift`**: Mocks
  `ProcessInfo.processInfo.thermalState` boundaries to verify the camera
  throttles FPS dynamically without restarting instances. Verifies the injected
  preference (`isExpeditionModeActive`) locks to 24fps and removes glass without
  entitlement, and disabling it restores ordinary thermal evaluation. The suite
  checks background-sync suppression and initializes `AppTelemetry` in its test
  initializer.
- **`SpeechManagerTests.swift`**: Lives under `Core/Hardware` and locks that
  preflight cleanup does not initialize the microphone plus cancellation resets
  recording and level state. Describe session fencing remains in the
  feature-owned view-model suite.
- **Environment context suites**: Live under `Core/Hardware/EnvironmentContext/`
  and use initializer-injected probes rather than
  `EnvironmentContextManager.shared` or Apple services. Debug unit-test host
  composition selects denied, inert location hardware before any Core Location
  construction or authorization read; the explicit UI-test process keeps live
  hardware, and Release excludes this substitution.
  `TestExecutionCoordinatorTests` verifies the unit/UI signal boundary and
  `EnvironmentLocationControllerTests.unitTestHostDependenciesRemainInert`
  verifies no authorized location or prompt path is available. The shared
  preflight policy mirrors the controller's existing 375-segment ceiling.
  `EnvironmentLocationPolicyTests` locks authorization/prompt decisions, the
  inclusive 0...30 m accuracy boundary, invalid-fix rejection, cache precision,
  placemark display, and ISO-region normalization.
  `EnvironmentLocationControllerTests` covers authorization coalescing, prompt
  suppression, overlapping one-shot requests, coarse timeout fallback without
  accurate-cache promotion, request-scoped and high-level cancellation,
  authorization revocation, stale timeout-generation rejection, and
  authorization-delayed live tracking. `EnvironmentGeocodingServiceTests` covers
  shared placemark projection, same-coordinate request coalescing, retryable nil
  and empty results, and bounded eviction. `EnvironmentContextManagerTests`
  covers observable state projection, stable static policy wrappers,
  authorization-gated cached-coordinate presentation, unauthorized effect
  suppression, revocation during a suspended deferred-location request,
  concurrent geocode/weather work, weather failure fallback, historical
  capture-date preservation, and passive no-prompt resolution. Controller
  coverage also locks restoration of both composing accuracy and its distance
  filter after an idle one-shot request. `EnvironmentContextArchitectureTests`
  freezes focused ownership, framework exclusions, facade compatibility, retired
  aggregates, and production line ceilings.
- **Haptic feedback suites**: `HapticManagerTests` exercises the injected facade
  admission gates, all four impact routes, selection, success, delayed error,
  audio-session preparation, and attempt projection without constructing
  platform generators. `HapticFeedbackPolicyTests` covers pure
  feedback/profile/intensity decisions; `HapticFeedbackControllerTests` covers
  exact generator routing, Core Haptics plus UIKit dual delivery, UIKit-only
  fallback, both stopped/reset Core Haptics replacement fences, and the
  audio-session adapter boundary. `HapticArchitectureTests` freezes declaration
  ownership, main-actor hardware closures, framework separation, test rehoming,
  and focused line ceilings. Capture's pure release policy lives in
  `CaptureControlHapticPolicyTests` under `Features/Capture/Shared`; Shell's
  `CaptureControlBarPresentationTests` separately covers control visibility,
  capacity, staging, progress, and cross-mode state isolation.

Run the focused environment-context matrix after changing authorization,
location accuracy, timeout/cancellation, geocoding/cache, WeatherKit, passive
region/name, or deferred/historical context behavior:

```bash
xcodebuild -quiet -scheme Merian -project Merian.xcodeproj \
  -destination 'id=<BOOTED_SIMULATOR_ID>' \
  -only-testing:merianTests/EnvironmentLocationPolicyTests \
  -only-testing:merianTests/EnvironmentLocationControllerTests \
  -only-testing:merianTests/EnvironmentGeocodingServiceTests \
  -only-testing:merianTests/EnvironmentContextManagerTests \
  -only-testing:merianTests/EnvironmentContextArchitectureTests test
```

The boundary currently contains 34 deterministic tests. The final Environment
Context cleanup checkpoint, including focused and complete-target execution
evidence, is recorded in
[Core Hardware Environment Context Boundary](../rfcs/codebase-cleanup.md#core-hardware-environment-context-boundary).
Before release, use a signed physical device to grant, deny, and revoke Location
access during live camera tracking and an in-flight shutter request. Confirm
revocation immediately hides retained facade coordinates and prevents deferred
geocoding/weather work; after regrant, confirm coarse tracking, accurate or
bounded-fallback shutter acquisition, and restoration of hundred-meter accuracy
plus the 100 m distance filter.

Run the focused haptic matrix after changing a semantic trigger, global gate,
hardware adapter, fallback, engine lifecycle, or Capture control mapping:

```bash
xcodebuild -quiet -scheme Merian -project Merian.xcodeproj \
  -destination 'id=<BOOTED_SIMULATOR_ID>' \
  -only-testing:merianTests/HapticManagerTests \
  -only-testing:merianTests/HapticFeedbackPolicyTests \
  -only-testing:merianTests/HapticFeedbackControllerTests \
  -only-testing:merianTests/HapticArchitectureTests \
  -only-testing:merianTests/CaptureControlHapticPolicyTests test
```

- **`PhotoLibraryManagerTests.swift`**: Validates that the injected default-off
  `saveToCameraRoll` preference drops automatic photo and video payloads before
  Photos authorization, photos map to `.photo`, videos map to `.video`, video
  processing preserves the source file, and photo processing still removes GPS
  metadata.
- **`Core/Media/MediaExportServiceTests.swift`**: Validates absolute, file-URL,
  and Documents-relative resolution; exact-host approval for HTTPS
  `media.merian.app` resources; rejection of cross-host redirects and unapproved
  remote hosts; the 2,048 px single/1,024 px batch policies; real
  oversized-image output constrained to the batch bound; primary/fallback order
  for single and batch shares; and separate mixed-media attempted/saved counts
  with partial-failure copy.
- **`Features/Insights/Media/InsightMediaExportLifecycleTests.swift`**: Holds
  save/share dependencies past cancellation and proves dismissal prevents stale
  feedback, alert, task ownership, or UIKit presentation. It also locks
  idempotent presentation-session invalidation.

PhotoKit completion, recorded-video audio, source-file lifetime during an actual
import, and permission-denial UI require the physical-device checklist in
[Camera Roll and Captured-Media Export](../features-and-hardware/27-camera-roll-media-export.md).

### Security, Network & Identity

- **Media storage endpoints and signed uploads**: `MediaStorageEndpointTests`
  rehomes structured signing and checks lowercase explicit/resolved
  payload-owner mapping, unresolved-current-session refusal, raw/optional
  manifests, encoding order, and plain decoding failures.
  `ScanImageCloudEndpointTests` rehomes inspect/repair and checks raw values,
  optional keys, required envelopes, statuses, and count defaults.
  `MediaStorageTransportTests` locks denials, classified refresh with exact
  single-read body identity, ambiguous-replay refusal, and cancellation for all
  three endpoints. `MediaStorageAPIModelsTests` owns wire decoding.
  `Core/Network/Media/` owns `PresignedMediaUploadTests`,
  `StagedVideoUploadPlanTests`, `MediaUploadTests`, and
  `StagedVideoUploadTests`: URL/header validation ordering, strict HTTP-200
  success, raw transport errors, Data/file PUTs, pre-upload re-stat, local
  fallback and whole-input planning, count/byte limits, and failed or mismatched
  signing/upload results. A private held-request transport in `MediaUploadTests`
  exercises cancellation of the owning task for both Data/file PUTs, requires
  raw `URLError.cancelled`, and observes the underlying request stop. Its start,
  completion, and stop waits are independently bounded; completion timeout
  invalidates the session rather than joining a potentially stuck task. The
  raw-upload mock compares body bytes only for Data; file cases and source
  guards do not prove the bytes received by storage. Follow the
  [integration checklist](../../apps/ios/Merian/Core/Network/README.md#media-storage-integration-checklist)
  for real iOS transfer, receiver-side bytes/length, live-session changes,
  background continuation, and consumer-workflow acceptance.
  `MediaStorageBoundaryTests` guards the five production owners, private
  bridges, retained caller workflows, file-backed transfer, and six rehomes. The
  critical-result gate requires
  `StagedVideoUploadTests/testUploadStagedVideoFilesRejectsEmptyFileBeforeSigning`
  under `Staged Video Uploads`; adversarial fixtures reject its retired
  `MerianNetworkClientTests` owner. Run the
  [focused matrix](../../apps/ios/Merian/Core/Network/README.md#media-storage-and-upload-verification),
  shared endpoint matrices, complete unit target, and
  `make test-ios-ci-tooling`. DEBUG mocks bypass live Auth leases: signing tests
  prove payload selection, not real-session fencing. The existing
  `AuthTransitionFoundationTests` exact-session lease tests,
  `AuthTransitionPolicyTests` transition-admission tests, and
  `AuthenticatedRequestRetryPolicyTests` retry-account tests retain that pure
  state/policy coverage. Native pure/source tests plus cached-dependency
  typechecking do not replace candidate iOS URLSession, background transfer, or
  real-session account-switch execution.
- **Inference endpoint and request policy**: `InferenceEndpointTransportTests`
  owns eight regressions moved from the aggregate network suite: pinned-session
  prewarming, request-body completion, consent admission/mapping, `/identify`
  dispatch and budget refusal, and the queue-backed 15-second/no-transient-
  transport-replay versus direct 90-second/one-replay contract. An additional
  cancellation regression proves an already-cancelled owner cannot dispatch,
  while the prewarm case locks its header/body-free `OPTIONS` shape.
  `InferencePayloadBuilderTests`, `InferenceMediaPolicyTests`, and
  `InferenceRequestPolicyTests` cover the exact telemetry/media/timeline JSON,
  geoprivacy, body and WAV limits, request-account binding, staged-object owner,
  and stable `409` allowlist without a session. Debug simulator fixed-context
  audio also runs under `CaptureWorkspaceViewModelRefinementTests`:
  stage/admission ownership, cancellation, mixed-input rejection, queue context
  omission and reset isolation, plus the normal live request service through
  intercepted HTTP serialization. `InferencePayloadBuilderTests` freezes its
  synthetic context and ordinary-request isolation. These use local synthetic
  media and mocked transport; they do not execute Gemini or qualify background
  recovery as a controlled result. See the
  [fixed-context replay contract](./21-identification-app-measurement.md#fixed-context-for-foreground-audio-comparisons).
  `InferenceNetworkArchitectureTests` protects the endpoint/stateless owners,
  five narrow main-client bridges, cancellation-propagating detached-work seam,
  non-concatenating overflow-safe byte accumulator, 600-line ceiling, and exact
  rehome. `DetachedWorkTests` separately proves parent cancellation reaches the
  detached value-operation handle. The critical-result gate keeps all three
  existing protected case names under `InferenceEndpointTransportTests` /
  `Inference Endpoint Transport`; adversarial fixtures reject their retired
  `MerianNetworkClientTests` owner. Run the
  [focused matrix](../../apps/ios/Merian/Core/Network/README.md#inference-verification),
  the broader live-inference matrix above, `make test-ios-ci-tooling`, and the
  complete unit target. DEBUG transports do not prove a real-session switch,
  device upload-progress callbacks, or live connectivity handoff.
- **Scan enrichment, export, and product feedback endpoints**:
  `ScanEnrichmentEndpointTests` rehomes three aggregate regressions and adds
  optional/raw context, early no-context return, serialization/UUID/cancellation
  ordering, canonical enrichment keys, both scopes and legacy raw scopes, and
  plain hand-written enrichment DTO decoding. `ExportEndpointTests` rehomes
  export and locks default/raw scopes, Boolean precision, its 15-second
  deadline, and release/rate denials. `ProductFeedbackEndpointTests` rehomes
  survey transport from Settings and covers both submissions' existing
  constructors and wire fields. Feature prompt/state tests stay feature-owned
  and no longer require shared network overrides.
  `EnrichmentExportFeedbackTransportTests` locks ignored 2xx bodies/statuses,
  classified refresh, bounded keyed-enrichment replay, replay refusal for the
  other four mutations, single-read request identity, cancellation, and exact
  prepared-body forwarding. `EnrichmentExportFeedbackBoundaryTests` guards the
  three stateless owners, private transport, DTO locations, and rehome. No
  protected CI selector moves in this slice. Run the
  [focused matrix](../../apps/ios/Merian/Core/Network/README.md#enrichment-export-and-feedback-verification)
  plus the shared endpoint and complete-unit gates. Mock Auth bypass, native
  source tests, and cached-dependency typechecking do not replace candidate iOS
  execution or account-switch integration checks.
- **Scan lifecycle endpoint and decoding boundary**:
  `Core/Network/Endpoints/ScanStatusEndpointTests.swift` and
  `ScanDeletionEndpointTests.swift` retain all six legacy status/deletion method
  selectors. The critical-result gate requires the new suite owners for
  `testCheckScanStatusRejectsMalformedOrMismatchedSuccess`,
  `testBulkScanStatusRejectsDuplicateMissingOrForeignRows`, and
  `testDeleteScanRejectsUnconfirmedSuccessResponse`; adversarial fixtures reject
  those results if placed back under `MerianNetworkClientTests`. The aggregate
  retains shared Auth tests; missing-row recovery policy now lives in
  `OwnedScanRecoveryPolicyTests`. `ScanLifecycleNetworkEndpointTests` adds 18
  independent request cases, raw caller-key/out-of-order bulk mapping,
  empty/invalid input short circuits, and recovery encoding failures.
  `ScanLifecycleNetworkTransportTests` locks exact-body replay snapshots,
  unclassified denials without refresh, ordinary classified-401 refresh, the
  bulk funding probe's durable-owner recovery deferral, bounded status retries,
  deletion's ambiguous-replay refusal, and pre-dispatch/in-flight/independent
  cancellation. The scoped DEBUG transport bypasses live Auth lease acquisition;
  source guards for expected recovery-owner forwarding do not replace
  real-session integration tests.
  `Core/Network/Decoding/ScanLifecycleAPIModelsTests.swift` owns explicit wire
  keys, optional state, and the legacy failure alias;
  `ScanLifecycleResponseDecoderTests.swift` owns strict single/bulk identity,
  cardinality, attempt counts, and Boolean deletion confirmation.
  `ScanLifecycleNetworkArchitectureTests` guards the four-method owner,
  configuration/encoding order, private raw-response bridge, retained recovery
  owners, and test rehome. Run the
  [scan lifecycle matrix](../../apps/ios/Merian/Core/Network/README.md#scan-lifecycle-verification),
  complete unit target, and `make test-ios-ci-tooling`. Native pure/source and
  cached-dependency frontend checks are supplemental, not candidate iOS runtime
  evidence.
- **Core Network integration architecture boundary**:
  `MerianTests/Core/Network/Endpoints/CoreNetworkIntegrationArchitectureTests.swift`
  protects the cross-slice inventory after the focused endpoint extractions. It
  requires exactly 28 endpoint owners, rejects duplicate endpoint entry points
  in `MerianNetworkClient.swift`, applies the 600-line ceiling to every Swift
  owner in `Auth/`, `Endpoints/`, `Inference/`, `Media/`, `Models/`,
  `Recovery/`, and `Transport/`; the client façade consumes its independently
  reviewed 604-line policy. It requires the exact sixty-five Auth foundation
  paths and caps Auth, Purchase Identity, `SupabaseManager.swift`, and their
  combined production surface at 7,945, 2,016, 3,792, and 13,748 lines,
  respectively. The November 22 review accounts for 41 lines in existing
  account-deletion/sign-out owners and the 17-line scoped token loader; exact
  inventories and individual owner limits remain enforced. The November 9
  approved test-instrumentation allowance subtracts at most 66 Debug-only
  physical lines from Auth (61 in `AuthSessionLifecycleLiveProvider.swift`, five
  in its `+Live` factory). Each complete file must match its independently
  reviewed SHA-256 before subtraction; any edit requires renewed independent
  review and an intentional hash update. All other Auth lines, purchase/facade
  counts and individual 600-line ceilings remain physical and unchanged. It
  includes the effect-free observable runtime owner for transition, generation,
  analytics-token, exact-session lease/drain, and local sign-out state; focused
  listener/current-state and historical-sync task owners; lifecycle diagnostics;
  the listener's generation/context/transition-observation order; the bootstrap
  dependency/coordinator pair plus focused SDK service/live adapter and
  diagnostics owner; the recovery dependency/coordinator and local-sign-out
  coordinator with its colocated dependency boundaries; one shared task-free
  Supabase Auth service/live adapter and diagnostics owner for OAuth, recovery,
  and local sign-out; keyed bootstrap and local-sign-out tasks,
  true-missing-only creation, exact-session refresh, anonymous readiness,
  terminal local clear, cancellation, and final-session guards; the lifecycle
  event model, dependency boundaries, coordinator, and deferred-event replay
  owner; the OAuth model, identity-token policy, replacement/retry workflow,
  completion dependency package/coordinator, provider-admission dependency
  package/coordinator, focused provider presentation/mapping Services, and the
  Apple credential-registration service/live-adapter pair, plus canonical OAuth
  profile-metadata mapping in the shared Supabase Auth service/live adapter. The
  guard scans every Core Network Swift source to prove that OIDC and
  `UserAttributes` construction remain exclusive to the service core and that
  direct Supabase Auth link, ID-token install, callback-URL install, and
  metadata-update calls remain exclusive to the live adapter. The
  callback-install token deliberately excludes the argument expression so
  renaming the URL variable cannot evade the ownership scan, and callback
  assembly is forbidden from reading `client.auth.currentSession` directly. It
  also freezes the shared account-deletion dependency package, separate
  fresh/recovery coordinators, the purchase-sign-out and destination-handoff
  dependency and route owners, the source-handoff dependency
  package/coordinator, the Auth journal adapter, and the Core Security
  preparation owner; relocated declarations and helper functions; absence of
  current and legacy aggregate account-deletion, purchase-safe sign-out,
  purchase-handoff, and ghost-merge helpers; the public-author refresh and Apple
  credential-revocation dependency/coordinator pairs; the fallback
  authentication-callback dependency package, coordinator, and live-diagnostics
  split; ten explicit main-actor task owners; provider-neutral SDK/singleton
  exclusion; and the narrow provider-service framework boundary. It separately
  freezes the Core Security ghost-merge model/service/store and purchase-handoff
  model/store owners, exact persisted fields, device-only verified persistence,
  sole live endpoint ownership, and 600-line boundaries. It also requires the
  exact Transport owner inventory, including the scoped
  `ObservationAudioAnalysisTransport` and
  `ObservationSourceReservationTransport` and
  `ObservationVideoEvidenceTransport`. The suite freezes the disjoint safe-read
  and idempotency-aware ambiguous-replay sets, requires exactly one endpoint
  owner for each classified route, and records the exact owners allowed to
  acquire the pinned session, private transport, request executor,
  consent/profile context, Auth manager, recovery Species Dictionary query, or
  detached preparation bridge. That inventory records the Auth
  historical-session `+Live` adapter as one permitted `AppDIContainer.shared`
  owner, limited to offline-queue context and scan-repository composition, and
  rejects nullable live-dependency fallback in the Apple and Google
  authorization providers. The eleven policy tests own URL/route/error
  classification, unavailable-route scheduling, retry account binding,
  value-only Auth-recovery selection, and replay allowlists. Eleven
  request-executor tests cover exact body/account replay, ordinary,
  transition-owned, durable-owner-deferred, and missing-guest Auth recovery,
  payment and consent effects, bounded route recovery, failed-attempt upload
  release plus successful-attempt response fallback, pre-dispatch cancellation,
  and cancellation after an unauthorized refresh before Auth mutation. The
  body-release case expects two callback invocations across a failed attempt
  followed by a successful replay, proving the logical-request callback must be
  idempotent while each attempt retains its own delegate fence. Seven
  pinned-transport tests cover configuration, SHA-256 pins, exact Supabase host
  matching, concurrent single-session initialization, full-chain matching,
  missing/empty/unmatched-chain rejection, rejection when platform trust fails
  despite a known pin, and the DEBUG session seam; one dispatcher test covers
  value-only account resolution and exact request construction.
  `AuthTransitionFoundationTests`, `AuthRuntimeStateTests`,
  `AuthTransitionPolicyTests`, `AuthSessionBootstrapCoordinatorTests`,
  `AuthSessionBootstrapLiveServiceTests`, `AuthSessionRecoveryCoordinatorTests`,
  `SupabaseAuthSessionServiceTests`, `AuthLocalSignOutCoordinatorTests`,
  `AuthLocalSignOutFacadeTests`, `AuthSessionLifecycleCoordinatorTests`,
  `AuthLifecycleReplayCoordinatorTests`, `AppleRevocationCoordinatorTests`,
  `AppleRevocationLiveProviderTests`, `OAuthIdentityTokenPolicyTests`,
  `OAuthSignInModelsTests`, `OAuthSignInWorkflowTests`,
  `OAuthSignInCoordinatorTests`, `OAuthSignInCancellationTests`,
  `OAuthProviderSignInCoordinatorTests`,
  `AuthenticationCallbackCoordinatorTests`, `GoogleOAuthLiveProviderTests`,
  `AppleOAuthAuthorizationLiveProviderTests`,
  `AppleOAuthRegistrationServiceTests`, `AccountDeletionTransitionPolicyTests`,
  `AccountDeletionIntakeWorkflowTests`, `AccountDeletionCleanupWorkflowTests`,
  `AccountDeletionCoordinatorTests`, `AccountDeletionRecoveryCoordinatorTests`,
  `PurchaseIdentitySignOutWorkflowTests`,
  `PurchaseIdentitySignOutCoordinatorTests`, `SourceHandoffCoordinatorTests`,
  `PurchaseIdentityHandoffAuthJournalTests`,
  `HandoffPreparationCoordinatorTests`,
  `PurchaseIdentityHandoffCoordinatorTests`,
  `PurchaseIdentityHandoffStoreTests`,
  `LegacyPurchaseHandoffRemoteServiceTests`, `GhostProfileMergePolicyTests`,
  `GhostProfileMergeWorkflowTests`, `GhostProfileMergeCoordinatorTests`,
  `GhostProfileMergeRemoteServiceTests`, and `GhostProfileMergeStoreTests`
  retain the value-state, exact-session, admission, deletion/ghost
  classification, route policy, phase-sequencing, and durable journal/queue
  invariants. The OAuth suites own token/metadata policy, session replacement,
  Apple registration retry, strict receipt validation and transport-error
  propagation, shared route/completion order, provider admission, provider
  callback/task ownership and value mapping, Apple controller/nonce retention,
  Google pre/post-return cancellation, explicit replacement disposition,
  fail-closed provider/transition and registration configuration, and
  cancellation/failure fences after every suspended completion phase. The
  fallback-callback suite owns success order, pending-handoff and transition
  overlap, anonymous/different-account rejection, exact-account refresh,
  mutation-aware cleanup, cancellation, purchase readiness, and final-session
  drift without live Supabase, RevenueCat, entitlement, or Keychain effects. The
  bootstrap suite owns gates, sign-out/quiescence order, current-session reuse,
  account-work validity, ownerless sharing, transition isolation, true-missing
  anonymous creation and failure, identity preservation, cancellation/session
  drift, task replacement, cancellation during loaded and newly created purchase
  readiness for caller-owned transitions, and final publication admission.
  Ownerless restored/new-session cases prove request admission opens before
  purchase readiness. The bootstrap live-service suite owns SDK identity/expiry
  and anonymous-fresh projection, SDK and compatibility missing-session
  classification, unrelated-error rejection, and SDK failure forwarding. The
  lifecycle suite owns deletion/transition deferral, independent durable-store
  fail closure, session projection and cleanup order, purchase/entitlement
  sequencing, post-suspension generation and transition fences, deferred
  sign-out replay, signed-out postflight rejection, and malformed events. The
  replay suite owns replacement-safe task cancellation, transition
  carry-forward, stable-event obligation clearing, owner release during
  suspension, and the no-deferred-event no-op boundary when replay is not
  forced; `SupabaseManagerTests` retains Supabase SDK/Auth effect assembly while
  focused provider suites own provider-specific adapter classification. The
  source guard rejects actor/async/global effects in stateless Transport
  policies, prevents the executor from acquiring a session/client singleton,
  keeps session construction in `PinnedNetworkTransport` and per-attempt Auth
  leasing in `AuthenticatedTransportDispatcher`, and verifies both executor
  refresh branches. Run the guard for every endpoint inventory, shared bridge,
  replay-policy, or live-dependency ownership change, followed by all affected
  endpoint matrices and the complete `merianTests` target. The backend
  `get-filtered-discovery-feed` route is deliberately absent from these iOS
  classifications because no iOS endpoint owns or calls it; this does not remove
  or change the Edge Function. Final pre-extraction audit evidence included 53
  focused Core Network tests and the complete 2,802-test `merianTests` target.
  The Transport candidate's fresh generic Simulator build, focused selector
  matrix with 202 passed XCResult cases, and complete 2,809-case target pass
  with zero failures, skips, or expected failures. After the final pure-target
  correction, an arm64 generic Simulator `build-for-testing` compiled the full
  app and test bundles and a native probe executed both selection branches;
  CoreSimulatorService was unavailable, so those prior XCResults are not labeled
  as post-fix runtime evidence. This is a source architecture guard, not proof
  of a live backend request or real-session account transition. The subsequent
  executor review corrected its successful attempt's transport fake and the
  architecture guard's `/functions/v1/` source token, then ran the production
  executor/policies through a native deterministic harness: all nine executor
  and five architecture tests passed. A fresh Xcode attempt was blocked before
  compilation by the host SwiftPM sandbox while CoreSimulatorService remained
  unavailable, so the previous XCResults remain the latest Simulator/full-target
  evidence. The final transport-ownership candidate and its
  concurrency/domain/trust follow-ups then passed native typechecking, all seven
  pinned-transport cases, the dispatcher case, and all 50 affected architecture
  cases. The trust review made platform trust a prerequisite for pin acceptance
  and added its negative assertion without changing the seven-case inventory.
  Byte-stable XcodeGen, project/source membership, event routing, CI-tooling,
  transport security, strict SwiftLint, Swift parsing, documentation contracts,
  Markdown formatting, and whitespace validation also passed. Fresh Xcode
  attempts again stopped before compilation on denied SwiftPM manifest-cache
  writes and unavailable CoreSimulatorService, so they add no new Simulator or
  complete-target runtime evidence. The purchase-safe sign-out/storage slice
  subsequently restored complete candidate execution: a generic Simulator
  `build-for-testing` compiled both architectures, its focused workflow/store/
  manager/architecture matrix passed 56 tests, and a final hardening review
  passed 32 workflow/store/architecture tests. The complete `merianTests` target
  passed 4,904 parameter-expanded runs across 2,920 unique tests with no
  failures or skips on an iPhone 17 Pro iOS 26.4.1 Simulator. See the
  [Core Network integration audit](../../apps/ios/Merian/Core/Network/README.md#core-network-integration-audit).
  The closure audit also gives the shared URLProtocol fixtures a dedicated
  `Core/Network/NetworkTransportTestSupport.swift` owner. The architecture suite
  rejects those declarations in the aggregate client suite; endpoint-specific
  request assertions remain in `Endpoints/NetworkEndpointTestSupport.swift`.
  Closure verification typechecked all 980 current production sources plus the
  affected aggregate/support/publication test sources and executed all 50
  current Network architecture tests across eight suites in a native harness.
  Project, source, routing, CI-tooling, DTO, transport-security, lint, parse,
  Supabase-tooling, documentation, formatting, and whitespace gates passed.
  Fresh device-specific and generic Simulator builds both stopped before
  compilation because CoreSimulatorService disconnected and the host denied
  SwiftPM's nested `sandbox-exec`; no new Simulator or complete-target runtime
  result is inferred from the direct typechecks. The subsequent Auth-coordinator
  integration audit passed the 11-case native request-executor suite, the
  13-case native Core Network architecture suite, the 16-case cross-language
  purchase-principal contract, and all 1,944 Edge Function tests with zero
  failures and one ignored case. Byte-stable XcodeGen, project/source
  membership, event routing, transport security, iOS CI tooling, Swift parsing,
  strict affected-source SwiftLint with zero violations, all 26 documentation
  contracts, formatting, and whitespace validation also passed. The canonical
  generic Simulator build was attempted through `make ios-local-build`, but its
  safety wrapper stopped before Xcode because the sandbox could not inspect
  active `xcodebuild` processes; no fresh Simulator build or XCTest runtime
  result is claimed for that audit.
- **Field Trips endpoint boundary**:
  `Core/Network/Endpoints/FieldTripEndpointTests.swift` owns 48 request-mapping
  cases across every Field Trips client operation, including optional fields,
  explicit nulls, trimming, limits, complete/incomplete cursors, and the two
  15-second progress routes. Canonical JSON comparison preserves wire scalar
  types and null/omission while ignoring object-key order; regression cases
  prevent Foundation's Boolean/number equality from masking a payload change.
  Additional tests cover typed snake-case responses, achievement projection,
  malformed success, handler failure, refresh-once behavior, refusal to replay
  an ambiguous mutation with the exact transport error code preserved, and
  cancellation before dispatch. Each request case owns a private
  `MerianNetworkClient` and `ScopedMockTransport`; it must not replace the
  shared client's session or use the legacy `MockURLProtocol.mockEndpoints`
  registry. `MerianNetworkArchitectureTests.swift` guards endpoint ownership and
  the private transport boundary. DTO decoding remains in
  `FieldTripAPIModelsTests`; `FieldTripNetworkModelArchitectureTests` freezes
  the eight focused network-model owners, production-wide declaration
  uniqueness, their effect exclusions, the retired aggregate, and relocated
  non-wire responsibilities. View-model/presentation behavior remains in
  `Features/Explore/FieldTrips`. Run the canonical
  [Field Trips focused matrix](../features-and-hardware/25-field-trips.md#verification)
  and the complete `merianTests` target after changing this boundary. Its
  per-case client and JSON comparison now live in
  `NetworkEndpointTestSupport.swift`, composed over the scoped transport in
  `NetworkTransportTestSupport.swift` and shared with Community Identification,
  Explore browsing/interactions, notifications, public-profile, post-management,
  Field Chat, Species Dictionary, scan lifecycle, enrichment, export, and
  product feedback endpoints. Changes to that support, a shared JSON bridge, or
  the configuration guard must follow the complete
  [Core Network verification requirements](../../apps/ios/Merian/Core/Network/README.md#endpoint-verification),
  including `NetworkEndpointTestSupportTests` and every linked endpoint matrix.
  `ExploreNetworkModelArchitectureTests.swift` separately freezes the thirteen
  focused `Models/Explore/` owners, representative declaration uniqueness,
  effect exclusions, the retired aggregate, cross-feature location-redaction
  placement, the layered Core-wire/Explore-presentation ownership of post
  location sharing, and the 600-line model ceiling.
  `ExploreLocationSharingAPIModelsTests.swift` locks raw values,
  case-insensitive decode, legacy `hidden`, and fail-safe unknown-value
  decoding; `ExploreLocationSharingPresentationTests.swift` locks visible copy
  and SF Symbols. Exact-source macOS checks of pure Foundation/architecture
  behavior and focused frontend typechecking are supplemental evidence; neither
  executes the hosted iOS client or replaces candidate-build runtime tests. The
  [cleanup record](../rfcs/codebase-cleanup.md#phase-2-behavior-preserving-file-splits)
  separates those checks from the unrun local iOS matrix and accepted earlier
  merged-CI baseline.
- **Community Identification endpoint boundary**:
  `Core/Network/Endpoints/CommunityIdentificationEndpointTests.swift` owns 32
  independent payload cases across the eight browsing/contribution methods.
  These lock defaults, limit forwarding, paired/incomplete/blank cursors,
  independently forwarded coordinate arguments, nullable notes/reasoning,
  untrimmed text, pinned taxonomy versions, Boolean values, and 30-second
  deadlines. Typed projection tests retain detail timelines, all three Activity
  types, GBIF taxa without Dictionary rows, and distinct submit/withdraw/restore
  lifecycle timestamps. Transport tests cover malformed success, handler-owned
  400/401/404 denials with zero auth refreshes, auth refresh, the existing
  ambiguous network/503 replay allowlist, and cancellation before dispatch.
  Repeated network/503 failures and failed post-refresh 401/503 responses must
  stop at the existing single-replay ceiling. Nonzero, out-of-range coordinate
  sentinels detect dropped or swapped values without using observed locations.
  Taxonomy search is allowlisted despite its backend cache-enrichment side
  effects; it is not classified as a pure read.
  `NetworkEndpointTestSupport.swift` shares the isolated fixture and
  type-preserving JSON assertion with Field Trips, Explore
  browsing/interactions, notifications, public-profile, post-management, Field
  Chat, Species Dictionary, scan lifecycle, enrichment, export, and product
  feedback and scan-publication endpoints; no extracted endpoint suite writes
  the shared client's overrides or legacy global endpoint handlers. The
  architecture suites keep all extracted endpoint owners below 600 lines;
  scan-publication mapping, owned-row recovery, and media restoration have
  dedicated Endpoint, Recovery, and Media owners. Run the
  [Identify focused matrix](../../apps/ios/Merian/Features/Explore/Identify/README.md#verification)
  and the complete unit target. Shared helper, JSON bridge, or
  configuration-guard changes also require the full
  [Core Network verification matrix](../../apps/ios/Merian/Core/Network/README.md#endpoint-verification).
  Runtime coverage is not inferred from parsing or frontend typechecking.
- **Explore browsing endpoint boundary**:
  `Core/Network/Endpoints/ExploreBrowsingEndpointTests.swift` owns 40
  independent request cases across eight stateless reads and rehomes nine
  aggregate Feed, Map, author, and species request regressions. Expectations
  retain defaults, raw IDs/hashtags, caller limits, omitted fields, Feed
  category-priority versus Map lexical ordering, independent coordinate/ranking
  values, Nearby-only radius, explicit ISO cutoff, paired/incomplete/blank
  cursors, and nil/zero species quality scores. Typed projections lock
  media-only card ordering, Map modes/facets, profile/owner metadata, post
  detail, and full author/species envelopes including cursors on empty pages.
  `ExploreBrowsingEndpointTransportTests.swift` covers malformed success,
  handler-owned 400/401/404 denials with zero refreshes, a single auth-refresh
  replay, bounded ambiguous network/503 replays, terminal failed replays, and
  pre-dispatch cancellation for every route. These tests use the shared scoped
  fixture, not the global mock registry or shared client. The architecture suite
  protects all eight declarations and private transport state. Standalone DTO
  decoding stays in Core; feature state remains in its mirrored suites. Run the
  [Core Network browsing matrix](../../apps/ios/Merian/Core/Network/README.md#endpoint-verification)
  and complete `merianTests` target. Shared bridge/helper changes require every
  focused matrix and the helper suite listed in that guide; cached-module
  typechecking or native Foundation checks never count as iOS runtime execution.
  `ExploreNetworkModelArchitectureTests.swift` additionally freezes the focused
  `Core/Network/Models/Explore/` inventory, sole representative declaration
  ownership, retired aggregate, effect exclusions, cross-feature
  `ExploreLocationPrivacy` placement, layered post-location-sharing ownership,
  and the 600-line ceiling.
- **Explore interaction endpoint boundary**:
  `Core/Network/Endpoints/ExploreInteractionEndpointTests.swift` owns 41
  independent request cases across 12 comment/reply/mention, like/follow,
  comment mutation, report, and blocking methods. Six aggregate regressions move
  here with their names preserved. Cases retain complete/partial/blank cursor
  pairs, caller limits, raw query/body/report text, parent omission, Boolean
  false, user-report-only trimming, and the exact `blocked_id` key. Typed
  coverage preserves public avatars, reaction/mention metadata, server order,
  legacy optional fields, authoritative counts, and caller-owned success flags
  and deletion actions. `ExploreInteractionEndpointTransportTests.swift`
  distinguishes seven typed operations from five `Void` operations: malformed
  success throws only for typed results; body-ignoring calls accept empty
  200/204, non-JSON, false-success, and other 2xx bodies. All 12 retain
  handler-denial and classified-401 behavior; the three reads retain bounded
  network/503 replay, while the nine mutations refuse ambiguous replay.
  Task-owned pre-dispatch cancellation and independent `URLError.cancelled`
  remain distinct. Per-case fixtures never mutate the shared client.
  Architecture checks lock all 12 declarations and both narrow POST overloads
  without widening transport access. Run the
  [Core Network interaction matrix](../../apps/ios/Merian/Core/Network/README.md#explore-interaction-verification),
  including all extracted endpoint groups and affected Feed, Author Profile,
  Notifications, Identify, and social-guard suites, plus the complete unit
  target. Record cached-dependency typechecking/native source checks separately
  from fresh candidate iOS build/runtime evidence.
- **Notification endpoint boundary**:
  `Core/Network/Endpoints/NotificationEndpointTests.swift` owns 19 independent
  request cases across four catalog/count/read/push methods. These retain caller
  limits, paired/incomplete/blank cursors, every independent push-preference
  combination, raw token/environment values, and explicit Boolean false. Typed
  checks preserve row/actor order, optional routing metadata, read flags,
  timestamps, and unclamped top-level counts. Mark-read still requires a
  decodable `success` field but returns its count even when that flag is false.
  Unknown notification types and missing required fields remain decoding errors.
  `testRegisterPushDeviceEndpoint` moves here from the aggregate suite.
  Catalog/view-model, route, permission, and badge lifecycle ownership does not
  move into transport.
- **Public-profile endpoint boundary**:
  `Core/Network/Endpoints/PublicProfileEndpointTests.swift` owns 16 independent
  request cases across four username/display-name/avatar update and availability
  methods. Raw, blank, and overlong values are forwarded without new
  normalization; response values remain server-authoritative. Coverage includes
  display-name clearing/alias fallback, staging keys/MIME types, unavailable
  usernames, and optional availability errors. Three display-name/avatar
  regressions move from the aggregate suite with their names preserved.
  `ProfileViewModelTests` retains shared identity defaults/display-name
  coverage; `UserProfileAvatarCoordinatorTests` retains selection,
  error-presentation, and account-fence coverage.
- **Notification/public-profile transport**:
  `NotificationAndPublicProfileEndpointTransportTests.swift` covers all eight
  methods with the existing isolated per-case fixture. Seven typed operations
  reject malformed success; push registration alone ignores empty, non-JSON, or
  false-success 2xx bodies. Handler 400/401/404/409 failures cannot refresh.
  Classified 401 refreshes once for all eight methods, while ambiguous
  network/503 failures replay only the notification list, unread count, and
  username-availability reads, never the five mutations. Failed replays stop
  after two attempts; pre-dispatch task cancellation and independent
  `URLError.cancelled` preserve distinct behavior. Architecture guards cover
  both exact four-method inventories and the unchanged private transport. The
  protected
  `MerianNetworkClientTests.testEdgeFunctionSelfHealingRefreshesInvalidSessionBeforeRetry`
  remains in the aggregate suite: its push request exercises shared Auth
  recovery, and its CI identity must not be rehomed as an endpoint regression.
  Run the
  [notification/public-profile matrix](../../apps/ios/Merian/Core/Network/README.md#notification-and-public-profile-verification)
  and complete unit target. The matrix includes all extracted endpoint groups
  and affected notification, push/routing, notification-settings, and shared
  Profile suites. Run the other focused matrices above when shared bridge/test
  helpers change.
- **Explore post-management endpoint boundary**:
  `Core/Network/Endpoints/ExplorePostManagementEndpointTests.swift` owns 36
  independent payload cases across six methods and five routes, including both
  edits on `update-explore-field-notes`. Cases retain independently optional
  composer IDs, raw IDs/notes/hashtags, explicit null notes, nil-versus-empty
  media, ordered media fields, all location choices, and common-name-only outer
  trimming/blank omission. Typed composer/edit projections preserve server
  order, optional selection metadata, nullable fields, and caller-owned success
  flags. `ExploreShareStateEndpointTests.swift` owns matching scan identity,
  valid post/time/Community topology, authoritative visibility/location, hidden
  publications, and malformed/contradictory-response rejection.
  `ExploreMediaIncidentEndpointTests.swift` owns canonical and exact
  legacy-array compatibility, including empty arrays, metadata/order, and strict
  entry decoding. Six endpoint regressions retain their names in these two
  owners; mixed DTO and Insight cache-reset tests stay in
  `MerianNetworkClientTests`.
  `ExplorePostManagementEndpointTransportTests.swift` preserves three raw
  decoding operations, two `invalidResponse`-mapped decoders, and body-ignoring
  unshare success without remapping HTTP/auth/cancellation errors. Three reads
  and full content edits allow one ambiguous replay; legacy notes and unshare
  refuse it. Content keys are lowercase UUIDs, stable with exact body bytes
  across replay, distinct across edits, and still supplied when media is absent.
  Unclassified handler denials must not trigger refresh. A classified
  refreshable 401 permits one auth refresh/replay for all six methods; the
  auth-replay tests require exactly two requests and propagation of a failed
  second response without another replay. Cancellation coverage distinguishes
  zero sends for an already-cancelled task from an independently cancelled
  transport, whose `URLError.cancelled` must propagate without retry or
  decoding-error mapping. Four critical selectors in
  `validate-ios-critical-test-results.sh` name the new suite/type owners. Its
  adversarial fixture preserves required case names and count and checks missing
  suites/cases and skipped results. Run `make test-ios-ci-tooling` after
  changing these references, the
  [post-management matrix](../../apps/ios/Merian/Core/Network/README.md#explore-post-management-verification),
  the other focused matrices for shared bridge/test-helper changes, and the
  complete unit target. Feed, Insight Sharing, and Scans Shell retain state
  tests; source checks do not replace candidate iOS runtime or manual checks.
- **`MerianNetworkClientTests.swift`, `SupabaseManagerTests.swift`**: Tests API
  routing, including `.401` retry cycles for Ghost User flows and JSON body
  payload serialization, plus live Auth workflow orchestration.
  - **MockURLProtocol Contamination & shared-state isolation:** Swift Testing
    may execute suites concurrently under the current Xcode toolchain. Generic
    static closures and `MerianNetworkClient.shared` overrides can therefore
    race while intercepting requests and corrupt expectations. The legacy
    interceptor is owned by `Core/Network/NetworkTransportTestSupport.swift`;
    new endpoint suites should use its scoped transport through
    `NetworkEndpointTestSupport.swift`. Keep each suite that still uses the
    process-global interceptor `.serialized` for its own descendants and apply
    `.sharedProcessState(.networkClientOverrides)` to every suite that owns the
    same global client state; `.serialized` alone does not exclude a peer suite.
  - **`testEndpointURLPathContainsFunctionsV1Segment`**: Verifies
    `endpointURL(_:)` produces the full `/functions/v1/<endpoint>` path
    structure by capturing the outbound URL in a mock handler. Guards against
    `supabaseUrl` misconfiguration producing a silent wrong-URL path.
- **`AuthTransitionFoundationTests.swift`**: Owns the deterministic
  transition-coordinator, exact-session account-work lease, sign-out
  single-flight, Guest-presentation, and Auth-transition error-copy coverage
  rehomed from `SupabaseManagerTests`. Its signed-out-event regression verifies
  that a still-signed-in SDK event cannot advance a transition expecting a nil
  session.
- **`AuthRuntimeStateTests.swift`**: Owns six deterministic cases for observable
  transition invalidation, exclusive transition and analytics-generation
  completion, expected and unexpected Auth-event generation, dual-projection
  exact-session lease admission, drain completion only after every lease
  finishes, and local sign-out generation invalidation. The integration
  architecture guard also freezes the live listener's generation-advance,
  credential-context-change, then transition-observation order.
- **`AuthTransitionPolicyTests.swift`**: Owns the deterministic cold-start
  adoption, transition admission, listener/request fencing, Apple callback,
  OAuth rollback/metadata, authentication-callback target, direct
  anonymous-to-permanent provider-link admission, and purchase-handoff policy
  coverage rehomed from `SupabaseManagerTests`. Its focused boundary matrix also
  freezes nil-session rollback, missing Apple-transition rejection, ownerless
  ordinary-request admission, stale-owner rejection, pre-update metadata
  admission, and rejection of an anonymous or different-UUID link result. The
  integration architecture suite requires SDK readback, same-UUID permanent
  admission, transition adoption, and exact-session revalidation before durable
  ghost-merge recovery retirement. Run both extracted suites with
  `SupabaseManagerTests`, `ConsentManagerRestorationTests`, and
  `CoreNetworkIntegrationArchitectureTests` through the
  [Core Network integration matrix](../../apps/ios/Merian/Core/Network/README.md#core-network-integration-audit),
  then run the complete `merianTests` target.
- **`AuthSessionLifecycleCoordinatorTests.swift`**: Owns fifteen deterministic
  provider-neutral listener-orchestration cases: account-deletion and active-
  transition deferral, independent fail-closed durable-store reads, anonymous
  handoff-before-entitlement order, identity-change reset order, immediate local
  server-verified entitlement projection closure at the deletion barrier,
  restored-source abandonment and relinking, stale Auth-generation and
  transition-overlap rejection after purchase or entitlement suspension,
  awaiting-refresh projection, authenticated and refresh rejection during
  sign-out, replay-owner-driven deferred signed-out cleanup, stale signed-out
  postflight rejection, signed-out cleanup order, and inconsistent-event
  rejection. Run it with `AuthTransitionPolicyTests`, `SupabaseManagerTests`,
  and `CoreNetworkIntegrationArchitectureTests`; live SDK stream/task assembly
  belongs to `AuthSessionLifecycleLiveProvider`, and the architecture suite
  rejects strong facade capture in either lifecycle dependency assembly.
- **`AuthLifecycleReplayCoordinatorTests.swift`**: Owns five deterministic task-
  owner cases: a replacement cancels stale replay, a newly admitted transition
  carries the obligation forward, a newer stable event clears it, owner release
  does not wait for a suspended operation, and a stable transition with no
  deferred listener event schedules nothing unless replay is forced. Run it with
  `AuthSessionLifecycleCoordinatorTests`, `SupabaseManagerTests`, and
  `CoreNetworkIntegrationArchitectureTests`.
- **`AuthSessionLifecycleLiveProviderTests.swift`**: Owns nine deterministic
  live-boundary cases covering SDK-state projection, listener prelude order,
  deferred current-state replay, stale snapshot rejection, replacement-listener
  replay cleanup, canceled trailing-effect rejection, and provider release while
  the SDK stream is suspended. Forced bootstrap reconciliation additionally
  proves purchase/entitlement effects without a deferred SDK event and rejects a
  newly admitted transition before replay.
- **`AuthHistoricalSessionSyncLiveServiceTests.swift`**: Owns deterministic
  retained-task cases covering stamp/preference/scan order, session drift,
  teardown cancellation, same-session foreground/listener coalescing, and
  account/generation replacement while cancellation-uncooperative preferences
  are suspended. Stale admission/completion cannot displace the replacement, and
  completed work permits a later refresh.
- **`AuthSessionRecoveryCoordinatorTests.swift`**: Owns eighteen deterministic
  recovery cases for ordinary and transition-owned refresh, cancelled admission
  and in-flight work, expected-session drift, anonymous purchase/entitlement
  readiness, final SDK replacement, pending-handoff preservation, local SDK
  sign-out failure, cancellation after SDK sign-out begins, caller-owned
  transition lifetime, and cleanup entry for a cancelled OAuth owner that
  already mutated the SDK session, exact adopted-target cleanup, plus rejection
  of a replacement session installed during account-work quiescence. Run it with
  `AuthenticatedRequestExecutorTests`, `SupabaseManagerTests`, and
  `CoreNetworkIntegrationArchitectureTests`; live provider SDK calls and
  diagnostic adaptation remain outside this provider-neutral coordinator.
- **`SupabaseAuthSessionServiceTests.swift`**: Owns fourteen deterministic
  request-scoped SDK-boundary cases covering OAuth session reads, OIDC and
  callback installation, profile metadata, refreshed/loaded recovery projection
  and failures, and exactly-once local sign-out plus failure forwarding. Run it
  with `AuthSessionRecoveryCoordinatorTests`,
  `AuthLocalSignOutCoordinatorTests`, `SupabaseManagerTests`, and
  `CoreNetworkIntegrationArchitectureTests`; the service owns no transition,
  task, retry, purchase, entitlement, publication, or cleanup policy.
- **`AuthLocalSignOutCoordinatorTests.swift`**: Owns eight provider-neutral
  cases for exact phase order, overlap sharing, best-effort SDK failure, failed
  quiescence, transition loss, cancellation while bootstrap teardown is
  suspended, canceled-task ownership through deferred cleanup, and post-SDK
  external cleanup. The separate colocated `AuthLocalSignOutFacadeTests` suite
  retains the request-gate regression rehomed from `SupabaseManagerTests`.
- **`PublicAuthorIdentityRefreshCoordinatorTests.swift`**: Owns eighteen
  deterministic cases for restored-session scheduling gates and stale-target
  rejection, Ghost completion and nested-lease order, same-target coalescing,
  replacement compare-before-clear safety, cancellation before scheduled or
  direct admission and across remote suspension, cancellation-diagnostic
  suppression, stale leases, current-user drift, remote failure,
  transition-owned preflight/postflight fencing, ownerless refresh, and
  completed-marker reset. Run it with `CoreNetworkIntegrationArchitectureTests`,
  `ghostProfileMergeClientContract.test.ts`, and `SupabaseManagerTests`; the
  live Supabase operation, application event, and privacy-safe diagnostic
  adapters remain outside the provider-neutral coordinator.
- **`AppleCredentialRevocationCoordinatorTests.swift`**: Owns seventeen
  deterministic cases for no-identity admission, transition deferral, authorized
  preservation, every fail-closed outcome, same-identity generation drift,
  identity replacement, transition overlap during lookup and terminal-clear
  admission, stable-context revalidation after rejected clear admission,
  recovery deferral without immediate retry, explicit stable resume, context-
  change replay without a lost wakeup, notification coalescing, cancellation,
  owner release during a suspended lookup, and exactly-once clear. Run it with
  `AppleRevocationLiveProviderTests`, `AuthSessionLifecycleCoordinatorTests`,
  `SupabaseManagerTests`, and `CoreNetworkIntegrationArchitectureTests`. The
  four-case live-provider suite owns the AuthenticationServices state mapping
  plus observer replacement, explicit stop, deinitialization cleanup, and
  off-main delivery into the main-actor handler; source architecture coverage
  freezes notification ownership, retained task identity, context generation,
  exact-identity postflight, compare-before-clear cleanup, weak coordinator
  lifetime across suspension, and provider-only live lookup capture.
- **`AccountDeletionTransitionPolicyTests.swift`**: Owns exact stable HTTP/code
  classification for definitive intake rejection, matched-expired recovery,
  unknown v2 proof, and exact cached-session restoration eligibility.
- **`AccountDeletionIntakeWorkflowTests.swift`**: Owns durable-intent behavior,
  ambiguous-response retention, definitive-rejection cleanup, exact
  transition-session verification on both successful and failed results, and
  exact prepare/marker/commit ordering. A stale definitive failure must retain
  the durable intent; stale prepared-v2 prepare/commit failures must stop before
  outer recovery classification.
- **`AccountDeletionCleanupWorkflowTests.swift`**: Owns accepted cleanup,
  acknowledgement and proof-retirement failure boundaries, proof-only rejection
  retirement, deferred-session adoption/revalidation/marker/publication
  ordering, and pending local cleanup. Marker removal must precede publication
  and be the final failable stage. These three closure-injected suites are
  deterministic; run them with `SupabaseManagerTests` for live Auth/effect
  assembly and with the full account-deletion matrix for endpoint, secure-store,
  and purge integration.
- **`PurchaseIdentitySignOutWorkflowTests.swift`**: Owns sixteen deterministic
  ordinary and purchase-safe sign-out regressions rehomed from
  `SupabaseManagerTests` and extended with focused cancellation regressions. It
  locks preflight cancellation, cancellation between every identity phase and
  before the legacy server destination bind, preparation-before-sign-out, one
  anonymous replacement, retained proof after a post-commit failure, exact
  legacy bind/link/sync/server/entitlement/session/removal ordering,
  cancellation checkpoints, and proof removal only after every check. Injected
  error reporting keeps the workflow free of logging ownership while preserving
  the manager's existing diagnostic.
- **`PurchaseIdentitySignOutCoordinatorTests.swift`**: Owns seventeen
  deterministic route-level cases across stable and compatibility preparation,
  initial and post-retirement unreadable journals, existing anonymous
  destinations, unrelated stable and legacy linked sources, failed-attempt
  source restoration, unverified linked sessions, ordinary anonymous
  replacement, account-work quiescence before exact anonymous recovery retry,
  cancellation after pending-proof anonymous initialization, cancelled
  transition admission, and recovery-only reset admission. The companion test
  support injects every session, journal, provider-readiness, and diagnostic
  boundary without loading Supabase, RevenueCat, StoreKit, or Keychain.
- **`PurchaseIdentitySourceHandoffCoordinatorTests.swift` and
  `PurchaseIdentityHandoffAuthJournalTests.swift`**: Own fifteen deterministic
  source-side fencing/restoration cases and three exact journal-adaptation
  cases. Coverage includes aggregate fail closure, stable and compatibility
  post-preparation drift, cancellation during compatibility preparation's final
  SDK-session read, exact-source retirement, stale stable-cancel proof
  retention, unowned account-work lifetime and pre-dispatch/pre-removal
  invalidation, restoration ordering, pending-proof refusal, preflight
  cancellation, exact Auth error translation, and underlying clear-error
  propagation. Their harness resolves no SDK, RevenueCat, Keychain, or endpoint.
- **`PurchaseIdentityHandoffPreparationCoordinatorTests.swift`**: Owns five
  deterministic Core Security cases for stable `preparing`-before-remote and
  `prepared`-after-remote durability, stable and compatibility post-response
  cancellation, exact compatibility-proof mapping, and invalid-binding refusal
  before any effect.
- **`PurchaseIdentityHandoffCoordinatorTests.swift`**: Owns eleven deterministic
  completion cases across already-cancelled caller preflight, stable claim and
  compatibility handoff order, destination/Auth-generation/transition-owner
  single-flight, same-session transition-owner replacement,
  replacement-generation cancellation before proof removal, suppression of late
  cancelled-task projection/proof mutations, stale-session retention, terminal
  versus transient legacy failures, unreadable route selection, and restored-
  source abandonment. Its focused support injects all session, journal,
  provider, entitlement, remote-operation, and diagnostics effects.
- **`LegacyPurchaseHandoffRemoteServiceTests.swift`**: Owns typed
  prepare/bind/complete/cancel forwarding and the exact terminal proof
  classifier independently of Auth and journal orchestration. The Purchase
  Principal architecture and Deno migration contracts separately freeze its
  private live DTOs, three route invocations, response validation, and domain
  confinement.
- **`PurchaseIdentitySessionCoordinatorTests.swift` and
  `PurchaseIdentityReadinessCoordinatorTests.swift`**: Own provider-neutral
  purchase resolution and foreground repair. The session suite covers stable and
  legacy linking, pending/unreadable handoff fence projection and fail closure,
  exact-generation rejection, stale final-admission cache rejection,
  already-ready elision, same-context single-flight behavior, and differently
  keyed task supersession. The readiness suite covers lifecycle admission,
  account-work completion, fail-closed journal publication, anonymous
  completion, restored-source retirement, ready-state reuse, entitlement
  sequencing, and the final SDK/session/provider fence. Their shared harness
  resolves no SDK or singleton.
- **`PurchaseIdentitySessionLiveServiceTests.swift`**: Typechecks and executes
  the task-free live-boundary core without Supabase or provider SDKs. Six cases
  freeze Auth-over-public profile precedence, blank-Auth public fallback,
  profile-query failure fallback, exact anonymous/authenticated account-kind
  mapping, provider/entitlement/diagnostic forwarding, exact-account legacy
  readiness, and rejection of deferred facade-owned effects after service
  release. Run it with `PurchasePrincipalArchitectureTests`,
  `CoreNetworkIntegrationArchitectureTests`, `SupabaseManagerTests`, and the
  cross-language purchase-principal contract.
- **`LegacyPurchaseIdentityProfileServiceTests.swift`**: Freezes exact account
  and profile-projection forwarding through the typed service independently of
  the live Supabase query adapter. `PurchasePrincipalArchitectureTests` and the
  cross-language migration contract pin that adapter's sole query/DTO ownership.
- **`PurchaseIdentityHandoffStoreTests.swift`**: Owns the two
  purchase-continuity journals independently of live Auth and RevenueCat. It
  locks absent-state behavior, exact camel-case JSON fields, legacy and
  protocol-3 decoding, `preparing`/`prepared` expiry policy, malformed-evidence
  rejection before writes and after reads, `WhenUnlockedThisDeviceOnly`, exact
  byte read-back, exact-key removal, and propagation of secure-store failures.
  Run it with the workflow suite, `SupabaseManagerTests`, and
  `CoreNetworkIntegrationArchitectureTests`.
- **`GhostProfileMergePolicyTests.swift` and
  `GhostProfileMergeRemoteServiceTests.swift`**: Own stable case-insensitive
  replacement of one source proof without reordering unrelated handoffs, typed
  remote operation forwarding, provider-conflict classification, the exact two
  terminal server codes, and the live `FunctionsError` adapter. Retryable,
  forbidden, malformed, and transport failures retain proof.
- **`GhostProfileMergeWorkflowTests.swift`**: Owns server → purchase →
  local-evidence → proof-removal order, failure at each phase, cancellation
  before the first server effect and after each asynchronous phase, and
  exact-session failure before provider work. Injected effects keep the suite
  deterministic and free of Supabase, RevenueCat, consent, and Keychain access.
- **`GhostProfileMergeCoordinatorTests.swift`**: Owns server-returned proof
  persistence before cancellation, stable queue replacement,
  provider-to-transition rejection before remote work, post-response
  source-session drift rejection before persistence, target-and-owner keyed
  single-flight and supersession, unreadable-queue fail closure,
  retryable/terminal completion, cancellation before terminal evidence sync,
  later-proof progress, suppression reopening, and source-scoped clearing.
- **`GhostProfileMergeStoreTests.swift`**: Owns queue absence and round trips,
  exact camel-case JSON fields, version-1 and legacy compatibility,
  proof-preserving deferred migration, fail-closed validation before writes and
  after reads, server-owned expiry, `WhenUnlockedThisDeviceOnly`, byte
  read-back, case-insensitive exact removal, and secure-store error propagation.
  Run these five suites with `SupabaseManagerTests` and
  `CoreNetworkIntegrationArchitectureTests`.
- **`PinnedNetworkTransportTests.swift`**: Owns nine focused transport cases.
  The three regressions moved from `MerianNetworkClientTests` protect
  intermediate-CA fallback, missing/empty/unmatched or platform-untrusted chain
  rejection, and nonempty valid SHA-256 pins. Two additional cases lock the
  30/90-second configuration, six-connection/cookie/cache policy, and the DEBUG
  injected-session dispatch seam. Two bounded-dispatch cases prove the injected
  pinned session receives the caller's no-cache/request timeout and that a
  non-completing request is cancelled at its wall-clock deadline. The remaining
  cases prove exact Supabase hostname admission—including suffix-lookalike
  rejection—and concurrent first use retains one production session. The
  architecture suite separately locks the Release `SecTrustEvaluateWithError`
  call and cancellation paths.
- **`AuthenticatedTransportDispatcherTests.swift`**: Uses an injected session
  and account UUID to verify value-only owner resolution and exact authenticated
  JSON request construction without live Auth or network access. Auth lease and
  transition correctness remain covered by `AuthTransitionFoundationTests`,
  `AuthTransitionPolicyTests`, and `SupabaseManagerTests`; executor
  replay/effect behavior remains in `AuthenticatedRequestExecutorTests`.
- **`DeviceIdentityManagerTests.swift`,
  `Core/Security/PurchaseIdentity/PurchasePrincipalResolverTests.swift`,
  `EntitlementManagerTests.swift`,
  `Core/Security/RevenueCat/RevenueCatManagerTests.swift`**: Isolates
  authentication loops away from live production identifiers.
  `DeviceIdentityManagerTests` reads `DeviceIdentityManager.shared.deviceId`
  (the public `@Observable` property) — it does **not** call the private
  `getOrGeneratePersistentIDFV()` method directly. The test wipes the relevant
  Keychain item via `SecItemDelete` before and after the assertion to prevent
  cross-run contamination. `RevenueCatManagerTests` also locks the required
  current-offering product set to `pro_week` plus `pro_annual`, pending-identity
  mutation fences, stable-versus-legacy identity policy, and privacy-safe
  offerings error classification without provider text or unknown domains.
  Resolver tests lock exact DTO decoding and reject malformed or
  RevenueCat-anonymous IDs; the interaction and architecture suites separately
  lock typed operation forwarding, secure-state ownership, and the sole live
  resolver-route adapter. Source contracts require serialized SDK identity
  mutation and no stable-mode account PII attributes or receipt sync.
  `MerianNetworkClientTests` separately proves that a generic `401` cannot
  rotate an anonymous UUID or discard pending identity evidence. This does not
  replace dashboard/App Store smoke testing or prove either stable principal
  continuity or legacy provider transfer on a physical device.
  `EntitlementManagerTests` lock current-launch verification, buffered replay
  metadata, stale-version rejection, account isolation, balance validation,
  exhaustion, and the difference between functional access and new-scan
  capacity.
- **`Core/Security/RevenueCat/RevenueCatArchitectureTests.swift`**: Freezes the
  exact RevenueCat Models/Policies/Coordinators inventory, source-wide
  declaration uniqueness, one production literal per legacy subscriber-attribute
  key, and provider dependency boundaries. It excludes SDK calls, UIKit,
  logging, and application singletons from the identity coordinator; excludes
  observation, tasks, and live dependencies from deterministic values and
  policies; caps every extracted file at 200 lines; and enforces the final
  600-line ceiling for the live manager. It also freezes handoff-only StoreKit
  context capture before provider suspension and the exact context recheck after
  completion. The original manager cases are rehomed beside this guard with only
  pre-existing trailing whitespace removed; one new manager case locks nested
  coordinator observation.
- **`Core/Security/RevenueCat/RevenueCatIdentityCoordinatorTests.swift`**:
  Deterministically suspends injected link work to prove replacement
  serialization despite cancellation-uncooperative provider calls, stale-commit
  rejection, explicit resolution invalidation, same-provider Auth/binding
  rebinding, account-grant and handoff readiness, a monotonic handoff fence
  overriding grants captured by older suspended work whether it resumes before
  or after handoff completion, post-fence binding admission once the handoff is
  clear, provider-operation context changes across every identity and handoff
  fence, and stable-versus-legacy sign-out retention. The manager suite
  separately proves its public handoff read-through remains observable after
  state ownership moves into the nested coordinator.
- **`Configuration/MerianEnvironmentTests.swift` production-environment
  coverage**: Verifies that a Debug simulator pointed at production Supabase
  reports a configuration issue by default, remains configured so deliberate
  smoke tests can proceed, and suppresses only the warning when
  `MERIAN_ALLOW_PRODUCTION_SUPABASE_IN_DEBUG_SIMULATOR=1`. It also verifies that
  non-production projects and non-simulator/release contexts do not warn.
- **`Configuration/TestExecutionCoordinatorTests.swift` process-detection
  coverage**: Freezes the exact UI-test environment value, XCTest configuration
  marker, loaded-runtime fallback, non-test result, sole Configuration owner,
  and absence of duplicate raw signal reads. Startup and reusable Core
  side-effect gates—including live cloud-image repair—consume that policy.
- **Domain policy suites**: `InferenceConfidencePolicyTests`,
  `InferenceLookalikeCachePolicyTests`, `ScanningPhrasePolicyTests`,
  `HistoricalSyncPolicyTests`, `NonBiologicalRetentionPolicyTests`,
  `ImagePreparationPolicyTests`, `OfflineQueuePolicyTests`, and
  `ScanMediaPayloadPolicyTests` freeze the values formerly mixed into Core
  Utilities. `CorePolicyOwnershipArchitectureTests` freezes their sole
  declaration and test owners, exact declaration-name boundaries, effect-free
  imports, retired aggregate paths, pure-policy line ceilings, and the retained
  image-policy links in recrop and live/full-screen display consumers.
- **`SocialGuardManagerTests.swift`**: Asserts offline logic ensuring blocked
  users do not re-populate the feed.
- **`CircuitBreakerManagerTests.swift`**: Covers the failure threshold and reset
  policy using a fresh manager per XCTest case. It does not reset the production
  singleton shared by inference suites, whose Swift Testing process-state gate
  cannot serialize XCTest cases.

### First-launch account readiness verification

The [Auth startup contract](09-core-managers.md#supabasemanager) separates
ordinary Auth availability from purchase readiness. The
[first-launch incident](../incidents/2026-09-first-launch-auth-transition.md)
records observed symptoms and candidate evidence; it does not establish device
or release verification.

| Boundary                          | Regression owner                                                                   | Required result                                                                                                                                                           |
| --------------------------------- | ---------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Internally owned bootstrap        | `AuthSessionBootstrapCoordinatorTests`                                             | Restored and newly created sessions admit ordinary requests while purchase readiness is suspended; explicit caller-owned transitions still await purchase readiness.      |
| Transition completion and replay  | `CoreNetworkIntegrationArchitectureTests`, `AuthSessionLifecycleLiveProviderTests` | A validated successful anonymous-bootstrap finish schedules retained replay without requiring a deferred SDK event; a newer transition invalidates it before effects.     |
| Explore initial feed              | `ExploreFeedViewModelTests`                                                        | A readiness-triggered retry recovers the initial error, preserves a successfully loaded page, and rejects a late cancelled predecessor.                                   |
| Species and Community task wiring | `SpeciesDictionaryCatalogArchitectureTests`                                        | Initial browsing tasks observe account-work readiness; Species also includes region in its task identity. This source check does not replace SwiftUI device verification. |

The initial request must still be allowed to start anonymous bootstrap while
readiness is false. Other requests can briefly receive “Authentication is
changing. Try again in a moment.” The recovery requirement is automatic reload
when account work becomes available, without an app restart. A failed fresh
bootstrap must not cause repeated automatic requests; the existing user retry
remains available. Successful feed content and Species freshness are retained.

For candidate QA on a dedicated test device:

1. Record the exact candidate build, OS version, install state, and test time.
   Use a fresh test installation; reinstalling alone can retain Keychain state,
   so record whether this is first setup or restored-session startup. Do not
   erase a user's installation or credentials for this check.
2. On first launch, open Explore Observations, Identify → Species, the Community
   dashboard, and Profile before setup completes. With network access working,
   verify browsing recovers and provider sign-in becomes available without
   closing the app. Confirm a successful initial page is not repeatedly reset.
3. Repeat with temporarily unavailable connectivity, then restore it and use the
   existing refresh/retry control. Verify there is no automatic retry loop while
   fresh Auth setup is failing and no relaunch is needed after a successful
   retry.
4. Exercise delayed purchase readiness with the synthetic coordinator fixtures;
   do not infer that a real provider delay occurred solely from a transition
   error. Confirm paid operations still require their existing readiness checks.
5. Record each outcome independently. The complete unit target, critical UI
   smokes, Release archive, and authorized TestFlight fresh-install verification
   remain separate evidence under the existing candidate/release gates.

### UI & shared image infrastructure

- **`Core/Data/Images/ImageDownsamplerTests.swift`**: Tests Core Graphics memory
  constraints by processing 4000x4000 payloads under safe metric limits,
  preventing Out-of-Memory JetSam crashes. `ImageLoadingArchitectureTests`
  freezes the Core Data Images production/test ownership and retired Utilities
  paths.
- **`MessageScanShareCacheTests.swift`**: Verifies the Messages App Group cache,
  generated description text, field-notes opt-in behavior, public Explore URL
  inclusion, canonical `naturebook://` generation, and legacy `merian://`
  deep-link parsing.
- **`Features/Explore/Feed/ExploreHashtagSuggestionTests.swift`**: Covers the
  share composer's AI-assisted hashtag suggestions, including
  species/taxonomy/location/field-note ranking, selected-tag exclusion, five-tag
  slot handling, optional Field trip Challenge `eventHashtags`, and
  normalization of typed hashtag input before publishing.
- **`ScansManagerTests.swift`**: Verifies text/filter-index construction,
  incremental and coalesced reindexing, sort behavior, and selection limits for
  the Scans library, including the batch-media export selection-mutation fence.
- **`ScansLibraryActionsTests.swift`**: Verifies the initializer-injected batch
  export, Explore publication, local share-state/event, and feedback adapters
  without live services, including endpoint → durable state → event → feedback
  ordering.
- **`Features/Scans/Map/PrivateScanMapTests.swift`**: Locks coordinate-only and
  rich projection, presentation-field isolation, inclusion/privacy policy, exact
  owner-coordinate preservation, extent fitting, filters, camera/viewport state,
  actor-index revisions, and deletion recovery.
- **`Features/Scans/Map/PrivateScanMapClusteringTests.swift`**: Locks bounded,
  deterministic interactive/preview clustering for 5,000 records, zero-size
  deferral, and wrapped spatial-index candidates.
- **`Features/Scans/Map/PrivateScanMapScreenProjectionTests.swift`**: Locks
  exact 56-point MapKit/Web-Mercator cells at ordinary and high latitudes and
  across the antimeridian, projected anchors, and rendering-only polar clamping.
- **`Features/Scans/Map/PrivateScanMapLifecycleTests.swift`**: Locks pending
  refresh recovery after an in-flight failure, synchronous sensitive reset with
  view-owned presentation clearing, active preview retirement, stale
  refresh/preview rejection, durable-state recovery, cancellation before startup
  location access, and reset during in-flight startup and manual location
  lookups.
- **`Core/Data/OfflineSync/CollectionSyncTests.swift` collection transaction**:
  Creates member and unrelated scans plus Favorites, then verifies
  `collectionSyncSnapshots()` returns only the non-Favorites collection's
  direct, deterministically sorted membership IDs. The same suite injects the
  account and remote effects to cover unavailable leases, a stale lease before
  dispatch, a transition after the response, remote failure, confirmed purge,
  and a collection reactivated while the request is in flight.
- **`Core/Network/Endpoints/CollectionSyncEndpointTests.swift` wire mapping**:
  Executes a private client through the scoped transport and freezes the exact
  `/sync-collections` path, snake-case JSON, 30-second timeout, and absence of
  an idempotency key. A classified-401 regression also proves the endpoint
  returns after one attempt without entering ordinary Auth recovery from inside
  the durable collection task.
- **`Core/Data/SpeciesPreferences/SpeciesPreferredNameRepositoryTests.swift`
  preferred-name coverage**: Verifies matching normalized cloud values and
  existing tombstones are converged without an upsert, while real conflicts
  retain timestamp ordering. This coverage no longer belongs to
  `AppDIContainerTests`.
- **`Features/Onboarding` suites**: `OnboardingViewModelTests`,
  `OnboardingDependencyTests`, `ReadyStepViewModelTests`, and
  `ReadyConsentPresentationTests` validate ordered progression, expected-step
  overlap fencing, returning-user Ready routing, durable-consent-before-gate
  effect order, consent-blocked scan recovery, editable consent projection, the
  full inline Terms destination, and every required/optional switch combination.
  `OnboardingArchitectureTests` locks source groups, explicit app-root manager
  injection, platform-neutral Models, native-permission and live-effect
  confinement, Core Location's main-actor hop-before-authorization-read order,
  and the 600-line production-file ceiling.
- **`Core/Security/Consent` suites**: The shared `ConsentManagerTestSupport`
  fixture backs owner-named restoration, ledger durability, lifecycle,
  reapproval, and authority suites. They prove initial session and expired-cache
  root behavior, authoritative merge and persistence failure retry, bounded
  5-/10-/20-second recovery, account/generation fencing, withdrawal durability,
  cloud-head proof, durable `.ready` reapproval routing, and stale-account
  isolation. `ConsentLedgerOwnershipPolicyTests` directly protects synchronized
  versus pending ghost-evidence and withdrawal-journal rebinding, including the
  per-account reapproval fence. `ConsentLedgerRepositoryTests` directly protect
  fail-closed decoding and independent read uncertainty, failed-write
  nonpublication and notification suppression, verified write-ahead withdrawal
  recovery, ledger fallback, exact-intent retry, and journal-first Ghost
  rebinding. `ConsentRemoteServiceTests` and its focused support owner validate
  exact adult/Terms inserts, both causal append payload adapters, accepted and
  superseded results, malformed-present-row rejection, immutable receipt/event
  read-back validation and ambiguous-write recovery, exact timestamp matching
  after wire precision normalization (including fractional-second round-trip
  drift and rejection of millisecond or sub-millisecond differences),
  current-disclosure versus all-version-head mapping, and suspension-time
  synchronization fencing. `ConsentRealtimeCoordinatorTests` exercise same-owner
  idempotency, inactive-channel replacement, account replacement, stale-event
  fencing, stream-completion and subscribe-failure retries, bounded backoff,
  stop-time cancellation, explicit and deinitialization cleanup with a
  cancellation-uncooperative listener, coalesced exactly-once removal, a
  cancellation-uncooperative physical-removal drain, its inclusion in the
  manager Auth-transition barrier, and the disabled-live policy.
  `ConsentSynchronizationMergePolicyTests` protect deterministic remote-evidence
  upsert, duplicate current/head handling, authority derivation, and
  authoritative absence. `ConsentSynchronizationCoordinatorTests` protect
  same-account single-flight behavior and one failure notification, exact task
  cancellation/drain for current, superseded, and previously invalidated work,
  including different-account active-task replacement, stale-generation
  rejection before persistence, and the adult/Terms/Gemini/PostHog push order
  before authoritative fetch. `ConsentRestorationCoordinatorTests` protect
  duplicate-session retry preservation, the bounded failure budget and manual
  reset, stale-account rejection after a cancellation-uncooperative sleep, the
  returned cancellation snapshot remaining unfinished until that sleep actually
  resumes and terminates, and stable compare-before-clear ownership when an
  older retry completes after its replacement starts. They also force manual
  retry to reuse the same attempt number, resume the canceled prior timer, and
  require caller-cancellation admission to reject it. `ConsentArchitectureTests`
  freezes the exact twenty-one-file
  Models/Policies/Coordinators/Repositories/Services inventory, declaration and
  raw-storage relocation, 600-line review ceiling for every extracted owner and
  the facade, infrastructure exclusions for deterministic owners, runtime
  composition, and mutation, state-projection, cloud-session, synchronization,
  restoration, and Realtime boundaries. PostgREST/RPC, account-session,
  app-metadata, and analytics-consent Realtime effects remain confined to their
  separate live adapters, while `ConsentManager` remains the public observable
  compatibility facade. `ConsentStateProjectionPolicyTests` cover cold-start and
  resolved Auth ownership, pending-count isolation, cloud readiness, and
  fail-closed analytics permission. `ConsentMutationServiceTests` cover
  deterministic evidence values, privacy-close-before-write ordering, failure
  behavior, and no-op withdrawal restoration.
  `ConsentCloudSessionCoordinatorTests` cover lease adoption and completion,
  post-suspension stale-lease and stale-generation rejection, first-scan binding
  of unowned required evidence through pending receipt/event pushes, exact
  read-back, authoritative fetch, durable merge, and cloud-ready projection,
  plus rejection of another account's persisted evidence. A separate overlap
  regression invalidates the synchronization generation during inference and
  requires `activeAccountChanged` with an empty durable reapproval set. The
  suite also covers runtime-repository Ghost rebinding with final-session
  verification. The module-internal wire namespace is separately confined to the
  remote models, service core, and live adapter. These deterministic regressions
  do not claim the exact-SHA new-account release transaction described above has
  run.
- **`ghostProfileMergeClientContract.test.ts` cross-language owner references**:
  The Deno client contract directly reads `SupabaseManager`,
  `OAuthSignInCoordinator`, `OAuthIdentityTokenPolicy`, `OAuthSignInWorkflow`,
  `GhostProfileMergeCoordinator`, its dependency package,
  `GhostProfileMergeRemoteService` and live adapter, `GhostProfileMergeStore`,
  `GhostProfileMergePolicy`, `GhostProfileMergeWorkflow`, and their focused
  tests to pin verified device-only persistence, provider-to-transition
  admission, post-response source-session validation, restoration retry,
  terminal-only retirement, cancellation fences, proof-removal-last ordering,
  and every exact retired aggregate-manager helper exclusion. It also reads the
  Consent facade, runtime, cloud-session coordinator and live adapter,
  synchronization, merge, state-projection, Realtime, restoration, repository,
  and retry owners plus their focused authority, cloud-session, synchronization,
  Realtime, and restoration tests to pin current-account synchronization,
  account-work lease adoption, owner-filtered Realtime construction,
  generation/retry fencing, retention and Auth-transition drain of every
  scheduled and active task handle and started channel removal, verified
  restoration-retry retention through exact completion and the combined drain,
  canceled-retry admission after manual attempt-number reuse, verified
  persistence before in-memory publication, pending-consent flush before remote
  refetch, and authoritative merge before analytics application. Moving any
  direct Swift input requires an atomic contract-path update and the focused
  Deno contract run.
- **`AuthTransitionPolicyTests.swift` auth-adoption coverage**: Locks the three
  cold-start classifications: nil is signed out, a current session is
  authenticated, and an expired cached session is awaiting refresh rather than
  signed out. `ConsentManagerRestorationTests.swift` consumes that same policy
  to protect the expired-cache launch root.

### Explore Map

Explore Map has separate presentation/state and wire-contract owners. Do not
move DTO decoding or request-payload tests into the feature suite, and do not
return Map view-model policy to the former root `merianTests.swift` aggregate.

- `Features/Explore/Map/ExploreMapPresentationTests.swift` locks singular and
  plural visible-count copy plus camera zoom thresholds and clamping.
  `ExploreMapViewModelTests.swift` locks selection order and wrapping,
  species/media composition, zero-count facets, focus and camera continuity,
  focused-post refresh, stale-response generation fencing, canonical
  post/privacy synchronization, public-detail focus mapping, exact versus
  approximate presentation, viewport/zoom/filter request forwarding, 500-row
  limit ownership, fresh cache reuse, stale cache revalidation, and
  stale-content retention across an offline area refresh.
- `Core/Network/MerianNetworkClientTests.swift` retains standalone Map DTO
  decoding, including media-only rows.
  `Core/Network/Endpoints/ExploreBrowsingEndpointTests.swift` owns the rehomed
  `species_categories` / `media_types` request regression and typed
  mode/facet/card projection. `ExploreBrowsingEndpointTransportTests.swift`
  covers its failure/replay boundary. Wire changes require the
  [Core Network browsing matrix](../../apps/ios/Merian/Core/Network/README.md#endpoint-verification)
  in addition to the Map feature suites.
- Generated-project source membership must include every Swift file below
  `Features/Explore/Map/` and both mirrored test files. Production Map Swift
  files must remain below the feature's 600-line review ceiling, and a static
  scan must find `MerianNetworkClient` only below `Explore/Map/Services/`.

After `make xcodegen` and a successful build-for-testing, run:

```bash
xcodebuild test-without-building \
  -scheme Merian \
  -project Merian.xcodeproj \
  -destination 'id=<booted-simulator-id>' \
  -only-testing:merianTests/ExploreMapPresentationTests \
  -only-testing:merianTests/ExploreMapViewModelTests
```

Then run the complete `merianTests` target. The focused suite proves pure state,
request, cache, filtering, focus, and public-coordinate presentation contracts;
it does not prove MapKit rendering or gesture timing. Manually regress Feed/Map
switching, initial/recenter/search-area camera behavior, cluster zoom,
dot-to-thumbnail transition at zoom 11.5, exact/approximate waypoints, quick and
sheet filters, empty/offline/503/error states, discoveries sheet, preview
horizontal wrapping and vertical dismissal, all preview actions, detail/back
navigation, VoiceOver, large Dynamic Type, and light/dark appearance. Also
confirm the owner-only Scans map still shows no public actions or Explore data.

### Scans Collections

Collections has separate persisted mutation, derived presentation, and cloud
sync owners. Feature tests replace the closure-based `CollectionsDependencies`;
they do not call `AppDIContainer`, `OfflineQueueManager`, Explore share state,
or a network endpoint. Existing `SmartCollectionTests` retain suggestion
thresholds, ordering, filtering, and cover policy, while
`CollectionMutationServiceTests` and `CollectionsViewModelTests` cover the
extracted service and observable state. Wire DTO and durable sync-job tests
remain with their Core/network and offline owners.

After `make xcodegen` and build-for-testing, run:

```bash
xcodebuild test-without-building \
  -scheme Merian \
  -project Merian.xcodeproj \
  -destination 'id=<booted-simulator-id>' \
  -only-testing:merianTests/CollectionMutationServiceTests \
  -only-testing:merianTests/CollectionsViewModelTests \
  -only-testing:merianTests/SmartCollectionTests
```

Then run the complete `merianTests` target. The focused suites prove pure
catalog/detail/selection/smart state, explicit failed-save restoration, and
local save/rollback side-effect ordering, including typed smart-state refresh
projection; they do not prove SwiftUI navigation, alert focus, animations,
VoiceOver, Dynamic Type, or durable queue execution. Manually regress search;
map, featured, smart, custom, Favorites, and Non-biological placement and
counts; create/rename/delete; detail removal and multi-selection; smart
hide/restore; Insight and Back navigation; VoiceOver; and large Dynamic Type.
Generated-project membership must include every Swift file below both mirrored
Collections directories, and each production Collections file must remain under
the feature's 600-line review guard.

The V53 matrix keeps the durable-delete regression enabled. It verifies that the
renamed application tombstone survives `ModelContext.save()`, refetch, disk
migration from V49, both released-V50 graphs migrating through frozen V51 into
V53, and a second context, while both V50 fixture graphs remain frozen. Run the
complete `MigrationPlanTests` suite with the disk-backed V49→V50→V51→V52→V53,
both V50→V51→V52→V53, V51→V52→V53 and direct V52→V53 fixtures, the focused
Collections suites without exclusions, startup recovery coverage, and the full
`merianTests` target. Any duplicate-checksum initialization failure remains a
release blocker and must be fixed in the migration plan rather than bypassed.

### Scans Non-Biological

The Non-biological suite replaces `NonBiologicalDependencies` with deterministic
closures. It verifies feature-owned filtering, routing, presentation, and
mutation orchestration without calling live persistence actors, the file system,
the app event publisher, the offline queue, or haptics. Core
`NonBiologicalRetentionPersistenceTests`, `ScanRepository`, `FileIOActor`, and
offline-deletion tests remain authoritative for their lower-level durability and
cleanup contracts, including the actor-side eligibility recheck that prevents a
stale Clear All snapshot from deleting a row reclassified as biological. The
retention architecture suite freezes that focused actor/test ownership.

After `make xcodegen` and build-for-testing, run:

```bash
xcodebuild test-without-building \
  -scheme Merian \
  -project Merian.xcodeproj \
  -destination 'id=<booted-simulator-id>' \
  -only-testing:merianTests/NonBiologicalScansViewModelTests \
  -only-testing:merianTests/NonBiologicalRetentionPersistenceTests \
  -only-testing:merianTests/NonBiologicalRetentionArchitectureTests
```

Run the focused navigation regression against the same built test products:

```bash
xcodebuild test-without-building \
  -scheme Merian \
  -project Merian.xcodeproj \
  -destination 'id=<booted-simulator-id>' \
  -only-testing:merianUITests/merianUITests/testNonBiologicalCollectionBackReturnsToCollectionsTab
```

Then run the complete `merianTests` target. The focused unit suites prove stable
copy/route values, shared-query projection, immutable erasure mapping, ordered
effects, failure recovery, one-owner overlap behavior, actor-side durability,
and the commit-time eligibility fence. The UI case proves the seeded typed
destination, native Back behavior, preserved Collections selection, and visible,
hittable Non-biological card. It does not prove the cross-feature route, alert
timing, file deletion, retention purge, correction, VoiceOver, Dynamic Type, or
deletion-queue delivery. Manually regress both entry paths (Collections card and
cross-feature route), Back to Collections, empty and populated states, retention
purge, single deletion, Clear All success/failure, correction confirmation and
refinement, progress interactivity, VoiceOver, large Dynamic Type, and
light/dark appearance. Generated-project membership must include every Swift
file below both mirrored NonBiological directories, and each production file
must remain below the feature's 600-line review guard.

### Private Scan Map

The focused UI case
`merianUITests.testPrivateScanMapCollectionNavigationFiltersAndInsight` uses the
Debug-only `-seedPrivateScanMapFlow` fixture. It verifies card visibility and
placement with 305 synthetic mapped records, card responsiveness, native
**Collections** back navigation, absence of Scans-root and Explore chrome,
bottom-safe-area controls, local filtering, the true viewport count, the **Your
scans / Private** sheet, zooming across the dot/thumbnail threshold while the
gesture surface and count control remain responsive, point-to-preview-to-Insight
navigation, sheet dismissal before embedded Insight, and Back returning to
Collections.

The fixture is also the minimum regression floor for the Collections freeze: the
card must remain hittable while its asynchronous static snapshot is absent,
loading, or degraded, and a populated Map must complete preview-to-Insight and
sheet-to-Insight transitions without an event-loop idle timeout. Zooming into
thumbnail waypoints must not require `OfflineQueueManager` from MapKit's hosted
annotation environment; connectivity is resolved by the map owner and passed as
a value. The Scans root must own both typed route values; the Map view may emit
a selected scan ID but must not install or mutate its own Insight destination.
The unit target compiles the short-lived SwiftData actor, revisioned index,
bounded in-memory snapshot renderer, and cancellable viewport projector;
simulator/device execution remains required to validate actual MapKit tile and
gesture behavior.

Unit coverage must also prove that the rich map projection carries a saved
reference URL behind the captured path; a missing or unreadable owner image can
form a bounded fallback candidate; a corrected identification fences the durable
write and does not reuse the former GBIF key; repeat writes report a no-op; and
unresolved, human, domestic-cat, and domestic-dog records cannot request
third-party imagery. The reference lookup is not a location test: no coordinate
may enter its candidate, request, log, or fixture.

The shared UI launcher also supplies `-seedLocationPermissionPromptSuppressed`,
so this test exercises the saved-scan fallback and cannot serve as evidence for
a real permission prompt, current location, or MapKit user annotation. The
focused private-map case is not one of the hosted critical UI smokes; run it
explicitly and retain its result alongside the complete `merianTests` result. A
permission-path test must launch without the suppression argument.

The focused unit suites include deterministic regressions that:

- start refresh A, request refresh B while A is running, make A throw, and prove
  B remains pending and publishes the later durable generation;
- invoke destructive account/local-library reset while snapshots, spatial work,
  and preview rendering exist, then prove observable values and caches are empty
  and stale completions cannot repopulate them, active preview work is retired,
  and a failed purge can recover the still-durable projection;
- cancel the destination during a delayed initial refresh and prove no location
  request begins afterward;
- invalidate the reset generation during a location lookup and prove it cannot
  publish a stale startup camera or manual-location result afterward; and
- compare clustering in wrapped MapKit/Web-Mercator projected space at ordinary
  and high latitudes, including an antimeridian viewport, so each cell is truly
  56 screen points rather than a raw coordinate fraction.

After `make xcodegen` and build-for-testing, the minimum focused selectors are:

```bash
xcodebuild test-without-building \
  -scheme Merian \
  -project Merian.xcodeproj \
  -destination 'id=<booted-simulator-id>' \
  -only-testing:merianTests/PrivateScanMapTests \
  -only-testing:merianTests/PrivateScanMapClusteringTests \
  -only-testing:merianTests/PrivateScanMapScreenProjectionTests \
  -only-testing:merianTests/PrivateScanMapLifecycleTests

xcodebuild test-without-building \
  -scheme Merian \
  -project Merian.xcodeproj \
  -destination 'id=<booted-simulator-id>' \
  -only-testing:merianUITests/merianUITests/testPrivateScanMapCollectionNavigationFiltersAndInsight
```

Focused passes do not replace `make validate-ios-project`,
`make validate-ios-privacy-manifest`, the complete `merianTests` target, or
candidate-build manual QA. The authoritative privacy, accessibility, deletion,
destructive-purge, location, appearance, large-library, offline, and
release-readiness matrix is in
[Private Scan Map](../features-and-hardware/28-private-scan-map.md#verification-contract).

## Testing Identify Requests and Activity

Identify has a three-layer contract: root navigation/mode policy, concurrent iOS
dashboard/full-feed state, and a service-only PostgreSQL Activity projection. Do
not accept one layer as evidence for another.

iOS focused coverage:

- `Features/Explore/Identify/CommunityIdentificationPresentationTests.swift`
  locks Species/Community mode order and titles, 12/10 preview limits, 30-row
  complete page size, independent request/Activity presentation state, filter
  mapping, empty copy, and current-filter route propagation.
- `Features/Explore/Identify/IdentifyDashboardViewModelTests.swift` verifies
  dashboard request construction, stale-content retention, independent errors,
  refreshes, and section-only retries.
- `Features/Explore/Identify/IdentifyFeedViewModelTests.swift` verifies request
  and Activity cursor advancement, location forwarding, near-end policy,
  de-duplication, end detection, and initial error state.
- `Features/Explore/Identify/CommunityIDDetailViewModelTests.swift`,
  `CommunityTaxonomySearchViewModelTests.swift`, and
  `CommunityFeedbackViewModelTests.swift` verify detail ownership and mutation
  adapters, exact `postId` routing for **Report post**, typed request-change
  events, mutation-state restoration and success ordering, pinned-version
  search, debounce-independent search outcomes, 4,000-character feedback
  validation, trimming, success, and failure restoration.
- `Features/Explore/Shell/ExploreShellNavigationPolicyTests.swift` locks the
  exact three root tabs plus species-to-Species and request-to-Community
  deep-link policy. Identify presentation and asynchronous state tests remain
  with Identify. Catalog routing, presentation, asynchronous state, and
  architecture tests live in `Features/SpeciesDictionary/Catalog/`; detail
  state, presentation, Services, and architecture tests live in
  `Features/SpeciesDictionary/Detail/`; cross-surface model ownership lives in
  `Features/SpeciesDictionary/Shared/`. Wire, strict schema/identity, cache, and
  observation-stats compatibility now live in the mirrored Core Network
  `Decoding`, `Endpoints`, and `Caching` suites.
- `Core/Network/Endpoints/CommunityIdentificationEndpointTests.swift` owns the
  former feed/activity/request-edit endpoint regressions and expands them to all
  eight browsing/contribution methods. It verifies complete typed Activity
  projection and shared scope/group filters, both paired cursor contracts,
  nullable fields, distinct mutation lifecycle responses, and the existing
  transport replay allowlist and ceiling. Handler-denial tests explicitly reject
  auth refresh. `MerianNetworkArchitectureTests.swift` protects the endpoint
  owner and private shared transport. The
  [Identify README matrix](../../apps/ios/Merian/Features/Explore/Identify/README.md#verification)
  includes both suites.
- `Core/Network/Endpoints/ExploreInteractionEndpointTests.swift` owns the
  rehomed Community detail post-report payload regression for
  `/report-explore-post`, preventing scan/request identifiers from re-entering
  that report path. Its transport suite guards body-ignoring success and
  mutation replay refusal; both are in the Identify matrix.
- `Core/Network/Endpoints/ScanPublicationEndpointTests.swift` and
  `ScanPublicationEndpointTransportTests.swift` own direct publication mapping,
  response integrity, replay, and cancellation. The mirrored Recovery and Media
  policy suites own missing-row admission and restore budgets; the architecture
  suite protects the source boundaries. Run the
  [scan-publication matrix](../../apps/ios/Merian/Core/Network/README.md#scan-publication-and-owned-recovery-verification).
  `Core/Network/CommunityIdentificationModelsTests.swift` retains standalone
  DTO/model compatibility tests.
- `Features/Explore/Shared/ExploreErrorFormatterTests.swift` owns all sixteen
  customer-safe mapping cases, including cancellation, technical-error
  sanitization, publication recovery, Field Trip detail, Recent activity, and
  observation-statistics copy. `ExploreSharedArchitectureTests.swift` pins the
  sole production and focused test owners, rejects the retired Utilities path,
  keeps the formatter's import set Foundation-only and its implementation
  effect-free, and enforces the 600-line ceiling across Explore Shared
  production sources.

Backend focused coverage:

- `get-community-identification-activity/db_test.ts` verifies the service
  adapter forwards verified viewer identity, scope, group, limit, and paired
  cursor arguments to the RPC and propagates failures.
- `_tests/communityIdentificationActivityMigrationContract.test.ts` statically
  locks internal tables, RLS, direct-role revocations, service-role grants,
  trigger sources, current-generation backfill, stable RPC signature/order, and
  configuration.
- `_tests/communityIdentificationActivityDb.test.ts` runs against PostgreSQL and
  covers the inclusive 60-minute boundary, chained/repeated suggestions,
  distinct top-three actor ordering, submission consensus folding, standalone
  consensus changes, separate resolutions, owner/group filters, equal-time
  cursor stability, blocking, shadowban, tombstone, unshare, quarantine, missing
  media, and reopened request generations.
- `flag-issue/db_test.ts` covers the atomic owner-RPC adapter, exact old-client
  Community fingerprint, one-request resolution, exact post/scan matching, and
  fail-closed database/projection errors.
- `_tests/flagIssueMigrationContract.test.ts` locks the owner check, row-count
  insert detection without a review-table SELECT grant, scan row lock,
  all-or-nothing review/scan mutation, empty search path, and service-only
  execution grant. `_tests/jsonEndpointSecurityCoverage.test.ts` independently
  rejects sequential Edge scan/review writes and requires the compatibility post
  upsert to follow both owner and Community-visibility decisions.
- `tests/flag_issue_submission_security.sql` proves the service-only invocation
  ACL, INSERT-only review-table access, owner/non-owner/tombstone outcomes,
  internal review grouping, scan notes, and transaction rollback under a forced
  scan-update failure on the fully migrated disposable database.

The PostgreSQL suite may explicitly return early when no test database is
available. That is discovery/compile evidence only. Production acceptance still
requires the fully migrated disposable catalog and the complete
`make test-supabase-privileged-routines` gate.

Manual root-UI acceptance requires:

1. Exactly Observations, Field trips, and Identify in bottom navigation.
2. Species/Community at the Identify root, with Species leading/default, and no
   separate taxonomy visualization entry point.
3. Species overview, catalog, and regions navigation retaining their established
   loading, empty, error, search, refresh, pagination, VoiceOver, and large
   Dynamic Type presentation.
4. Rapid catalog search replacement, selection reversion, refresh/pagination
   overlap, and map navigation never publishing stale content or leaving a
   loading state stuck; a current-selection refresh failure retains usable rows.
5. **Identification requests**, banner, 12-card cap, larger section gap, then
   **Recent activity** with 10-row cap.
6. Shared filter behavior across both previews and independent outage/Retry
   presentation.
7. **See all requests** and **See all activity** preserving the filter and
   opening **Identify requests** / **Identify activity** stack titles.
8. Root tab/mode chrome hidden on pushed feeds, with native Back returning to
   the dashboard.
9. Activity rows opening existing request detail.
10. **Report post** on a non-owned Community detail submitting successfully
    while leaving the detail visible and never changing the backing scan's
    identification-review presentation.

## Testing the Species Lookalike Pipeline

The `SimilarSpecies` / `SimilarSpeciesEntry` domain model has two distinct data
paths that require separate coverage:

### 1. Rich path (live scan + `enrich-scan` response)

`EnrichScanResponse.SimilarSpeciesEntry` (Codable DTO, snake_case) is decoded
from the `/enrich-scan` JSON payload and mapped to the domain
`SimilarSpeciesEntry` (camelCase) by the initializer-injected
`InferenceSpeciesEnrichmentService`. `InferenceSpeciesPresentationCoordinator`
owns current-presentation callbacks and admitted write scheduling, while
`InferenceEngine` remains the stable delegating facade;
`InferenceSpeciesEnrichmentCoordinator` owns independent scope application and
retry, while the live persistence adapter owns off-main encoding into the rich
SwiftData blob. Wire decoding is covered by `InferenceEngineTests`, exact domain
mapping by `InferenceSpeciesEnrichmentServiceTests`, and orchestration/stale-
presentation behavior by `SpeciesHydrationCoordinatorTests`:

```swift
// Verify flat array decodes with all four optional fields
@Test func testEnrichScanResponseDecodesRichLookalikes() throws {
    let json = """{ "data": { "similar_species": [
        { "scientific_name": "Procyon cancrivorus", "common_name": "Crab-eating Raccoon",
          "reference_image_url": "https://...", "iucn_red_list_status": "LC" }
    ]}}"""
    let response = try JSONDecoder().decode(EnrichScanResponse.self, from: json.data(using: .utf8)!)
    // assert entries[0] fields ...
}
```

Key assertions: absent key decodes as `nil` (not `[]`); sparse entries (only
`scientific_name`) decode with `nil` optionals without crashing.

### 2. Historical path (`load(from:)`)

When opening a scan from the library, `InferenceHistoricalRecordProjection`
snapshots `LocalScanRecord.similarSpecies: [String]?` (bare scientific name
strings), and its awaited deferred decoder wraps each into a
`SimilarSpeciesEntry` with `nil` enrichment fields.
`InferenceEngine.load(from:)` delegates synchronous projection publication and
registered follow-up scheduling to `InferenceHistoricalLoadCoordinator`.
Deferred values publish only while that replaceable historical operation remains
current:

```swift
// LocalScanRecord.similarSpecies = ["Procyon cancrivorus", "Bassariscus astutus"]
// → SimilarSpecies(entries: [
//     SimilarSpeciesEntry(scientificName: "Procyon cancrivorus", commonName: nil, ...),
//     SimilarSpeciesEntry(scientificName: "Bassariscus astutus", commonName: nil, ...)
//   ])
```

`SimilarSpeciesGallery` falls back to `SimilarSpeciesImageFetcher` for image
state when `referenceImageUrl == nil`; its injected `SimilarSpeciesImageService`
owns external lookup and bounded bitmap loading.

A historical cached `SimilarSpeciesEntry.referenceImageUrl` is also normalized
during decode. If it matches the exact external-media denylist, it becomes `nil`
and enters the same fallback path; the surrounding lookalike entry and cache
remain intact.

### Exact external reference media

The current regression fixture is iNaturalist media `605615444` from GBIF
occurrence `5938154750`. iOS coverage must prove:

- the original, resized, uppercase-host, query-string, and fragment variants
  below `inaturalist-open-data.s3.amazonaws.com/photos/605615444/` are denied;
- unrelated iNaturalist photos and unrelated URLs containing the same digits
  remain allowed;
- comma-separated normalization preserves the permitted source order;
- a blocked cached lookalike URL decodes as absent without dropping the species;
- `LocalImageLoader` performs no request when every candidate is denied;
- concurrent similar-species download results are restored to candidate order,
  so the first permitted success wins; and
- blocked-only/all-failed dictionary galleries use the leaf placeholder.

These assertions live in `Core/Data/Images/LocalImageLoaderTests.swift`,
`Models/Species/SimilarSpeciesTests.swift`,
`Features/SpeciesDictionary/Detail/SpeciesDictionaryDetailPresentationTests.swift`,
and `Features/SpeciesReference/SimilarSpeciesImageFetcherTests.swift`. Do not
replace them with a brittle assertion that merely skips array index zero.

### Backwards-compat accessor

`SimilarSpecies.lookalikes: [String]` (computed) maps entries to their
scientific names. Any code that previously consumed `[String]` arrays from the
old `SimilarSpeciesData.lookalike_species` DTO uses this accessor — it must
continue returning names in the same order as `entries`.

## Mocking Apple Ecosystem Limits (`DeviceIdentityManager`)

When testing across AI boundaries, tests must not pollute real Ghost Session
tracking identities via PostHog telemetry. Tests avoid calling
`SupabaseManager.shared.initializeGhostSession()` and instead test business
logic models decoupled from live Apple ecosystem HTTP constraints.

## API & Edge Function Testing (Deno)

Merian relies on Supabase Edge Functions. Due to the rapid iteration cycle of
Gemini structures, type safety at the Identify network boundary must come from
the shared executable contract, runtime parsing, and deterministic Swift DTO
generation described below.

Dependency validation must use the same boundary as production bundling.
`sync_function_deno_configs.ts --check` verifies every deployable function has
the generated local config derived from the reviewed root manifest.
`validate_function_dependencies.ts` verifies the shared frozen lock, one exact
Supabase SDK, the explicit one-day minimum dependency age, aliased runtime
imports, and `config.toml` parity, then CI runs
`deno check --frozen --config <function>/deno.json <function>/index.ts` for all
entrypoints. `function_dependency_tools_test.ts` independently requires exact
parity between configured functions and discoverable dependency graphs, proves
explicit type-only edges do not inflate runtime deployments, then locks
deployment selection for route-local, transitive shared, config,
dependency-policy, docs, and test-only changes.
`deploy_function_batches_test.sh` uses a fake Supabase CLI to prove a failed
batch retries only its own members and rejects malformed function names.
`scripts/function_caller_contract_test.ts` scans literal iOS, web, workflow,
Function-to-Function, operator-script, and migration callers; every target must
exist in both `config.toml` and the entrypoint graph. Swift coverage includes
direct `endpointURL(...)` calls and `function:` literals passed to the
authenticated transport bridges. Adding a bridge requires matching extractor
coverage; unrelated `function:` labels do not count as routes. Reviewed
historical retirements require exact later unschedule evidence instead of
silently allowing stale names. `_tests/workflowSecurity.test.ts` independently
locks immutable action SHAs, least-privilege workflow permissions, and
step-scoped secrets across the whole workflow directory. This suite exists
specifically to prevent local checks from passing against a parent config that
the remote function bundler does not discover.

JSON ingress and public error behavior have four complementary Deno checks:

- `_shared/http_test.ts` drives declared-length, chunked, oversized, invalid
  UTF-8, invalid media-type, optional-empty, object-shape, tiny-chunk
  coalescing, and cancellation-race cases through the canonical streaming
  reader.
- `_tests/edgeHandler.test.ts` proves request IDs are server generated and
  propagated through authenticated and custom-auth handlers, only
  `PublicHttpError` or a validated `publicErrorResponse(...)` can expose a
  failure, unexpected exceptions and ordinary returned `5xx` bodies are
  sanitized, and safe retry headers survive.
- `_tests/jsonEndpointSecurityCoverage.test.ts` scans deployable production
  modules and rejects direct request `.json()`/`.text()` reads, missing explicit
  body limits, and unwrapped custom-auth entrypoints. It also locks the shared
  exception boundary so arbitrary thrown messages cannot become public errors.
- `_tests/jsonEndpointSecurityMigrationContract.test.ts` locks the waitlist
  schema constraints, RLS, revocations, privileged routine grant, and
  transactional rate-check order.

`services/supabase/tests/waitlist_security.sql` runs against the disposable
local catalog and verifies direct-table isolation, service-only RPC execution,
new-row field constraints, duplicate behavior, pre-Turnstile 10-minute/daily
limits, and exact verified/global rate boundaries. The web companion tests in
`apps/web/lib/boundedJson.test.ts` and `waitlistSecurity.test.ts` cover the 4
KiB reader, tiny-chunk coalescing, conservative email normalization, trusted
proxy parsing, rotating IP HMAC, bounded Siteverify responses, and fail-closed
Turnstile verification. The suite also proves incomplete Turnstile configuration
fails before any provider fetch. Migration coverage requires both bounded
counter-retention paths to use `FOR UPDATE SKIP LOCKED`, preventing concurrent
request cleanup from becoming a lock convoy.
`apps/web/lib/dependencySecurity.test.ts` also checks every locked PostCSS,
Sharp, and `source-map-js` instance against the reviewed patched floors
(including `source-map-js` 1.2.2), keeps the Next.js transitive overrides
explicit, and verifies that the dependency audit follows the frozen install.
`.github/workflows/web-quality.yml` runs the live registry-backed audit with a
high-severity failure threshold, those tests, TypeScript checking, and a
production Next.js build for affected web changes. High and critical findings,
or an unavailable audit registry, block the job.

Public-web Explore authorization has three additional layers:

- `_tests/publicWebExploreMigrationContract.test.ts` locks empty search paths,
  service-role caller checks, fixed `NULL` viewer identity, bounded feed size,
  forced anonymous engagement/viewer state, explicit browser-role revocations,
  and privileged-routine allowlist entries.
- `_tests/publicWebExploreCoverage.test.ts` locks real public-key negative
  controls and the resolved server-key positive control into the production
  workflow without allowing the credential matrices to be mixed.
- `tests/public_web_explore_security.sql` impersonates `anon`, `authenticated`,
  and `service_role`. It proves browser roles cannot execute either wrapper,
  while the server role receives a visible post with private location redacted
  and no viewer-specific state. Moderation fixture mutation runs only as the
  catalog-test owner; `service_role` observes the resulting exclusion through
  its narrow RPC and receives no direct source-table write privilege.
- The production deploy smoke sends every real anon/publishable project key
  directly to the posts RPC as a negative control, then uses the resolved server
  key as a positive control and validates the narrow response shape.

Function-local tests under `services/supabase/functions/insight-chat/` verify
the expanded text-only prompt context, raw image URL/storage-key/coordinate
exclusion, raw-image-access system instruction, supported action parsing,
message caps, action-intent safety refusals plus educational near-miss
allowance, and the `suggest_prompts` action's safe three-prompt JSON contract.
Shared response-builder tests prove every Insight/Explore thread and action
success echoes its exact subject, while prompt-suggestion tests prove
action-intent filtering does not reject harmless species names or educational
ecology questions. Explore fixtures also cap deterministic common-name labels so
all generated chips remain within 120 characters.
`services/supabase/functions/species-dictionary-chat/` adds route, eligibility,
prompt, and prompt-suggestion coverage for authenticated Pro access, canonical
biological species lookup, bounded current dictionary grounding, untrusted-data
fencing, excluded private/observation/media/attribution sources, stable
`400 invalid_request` for missing or malformed IDs, `404 species_not_available`
for a valid unavailable/nonbiological UUID, deterministic chips, and all action
envelopes. `_shared/fieldChat/reservation_test.ts` verifies the fail-closed RPC
adapter, exact persisted-row binding, replay projection, and stable
database-error mapping. `_tests/fieldChatReservationMigrationContract.test.ts`
pins per-user then per-conversation lock ordering, atomic cross-table limits,
direct-client revocations, and exact stale-quota recovery in
`20260729163616_reserve_field_chat_sends_atomically.sql`. It also pins
cleanup-before-validation, the retained Insight conversation's exact scan owner,
the conversation-optional feature-feedback scan owner, deferred composite
message/feedback identity, exact RLS joins, and feedback Data API revocation in
`20260730180000_bind_field_chat_rows_to_subjects.sql`. The executable
`tests/field_chat_reservation_security.sql` is the PostgreSQL authority for
runtime transaction, 32 admission/binding/ACL assertions, replay/conflict,
capacity, daily-limit, and stale recovery behavior.
`_tests/speciesDictionaryChatMigrationContract.test.ts` and
`tests/species_dictionary_chat_security.sql` pin the Edge-only tables, RLS,
least-privilege grants, composite species/conversation/viewer bindings, account
merge, cascade deletion, feedback ownership, and shared three-family admission.
The Dictionary fixture has 14 assertions. Both bind those assertions to
`20260821030027_add_species_dictionary_field_chat.sql`.
`_tests/fieldChatDurableDailyUsageMigrationContract.test.ts` and
`_shared/fieldChat/dailyUsage_test.ts` pin
`20260824210544_preserve_field_chat_daily_usage.sql`, the private content-free
aggregate, replay-before-consumption ordering, service-only fail-closed read,
conservative Ghost merge, effective handler allowlist, complete registry
assertion, database-clock cutover, explicit post-boundary activation, atomic
conversation creation, six-table cutover locking, historical message-less thread
cleanup, permanent API-role conversation-insert revocation, and bounded
status/activation ACLs. The 36-assertion PostgreSQL fixture proves `pending`
rejects activation, `ready` remains closed, and only an evidence-bound
activation permits novel sends inside its rolled-back transaction. It executes
real Insight, Explore, and Dictionary reserve-delete-fresh-reserve branches plus
the owner-only cleanup against one message-less thread from each family while
preserving admitted threads. Its cap case begins without a conversation and
proves quota denial writes neither a conversation nor a user message.

The shared reservation test pins
`X-Merian-Field-Chat-Contract: atomic-admission-v1` and the route-specific
`X-Merian-Field-Chat-Bundle-SHA256`. The deployment-identity test recomputes all
three digests from transitive runtime graphs, Deno configuration, and lock state
and rejects a stale generated map. `_tests/edgeHandler.test.ts` proves
configured contract headers reach preflight responses without overriding request
or fleet-handler metadata, and the Dictionary handler test proves the marker
survives accepted and refused authentication. The migration contract requires
all three route entrypoints to configure it, and the deployment workflow
contract requires the live marker from all three routes after Function
deployment but before one-way database activation.

`ghostProfileMergeConcurrencyDb.test.ts` derives the admission day from the
database clock, activates cutover only in the disposable catalog, races the
public `reserve_field_chat_send(...)` entrypoint with the complete
`internal.perform_ghost_profile_merge(...)` orchestrator, and asserts the
conservative ledger sum plus conversation/message reparenting. It is release
evidence only when it executes against a fully migrated disposable catalog; a
connection-refused skip is not a pass.

The focused portable Field Chat selection uses the two shared tests, the
migration contract, and the Insight/Explore guard, eligibility, prompt, and
prompt-suggestion tests. The 2026-07-29 baseline passed 30 tests; the 2026-07-30
exact-source rerun passed 32 tests and 0 failed across the same nine files after
adding structural binding and feedback-ACL contracts, with a frozen dependency
graph. The 2026-08-21 Species Dictionary extension selection passed 40 tests
across the shared adapters, the new route, and both migration contracts. This is
deterministic runtime and source-contract evidence; it does not replace
execution of `field_chat_reservation_security.sql` against the exact deployed
PostgreSQL catalog, execution of `species_dictionary_chat_security.sql`, or the
joined physical-device chat smoke.

Some source regressions are executable. Swift network tests simulate a lost
retryable response for `species-dictionary-chat`, require automatic replay with
the same lowercase UUID, and accept one persisted pair. `handler_test.ts`
invokes the post-authenticated handler core with a synthetic user and covers
load/suggestions, delete/feedback ownership, absent feedback, exact
replay/conflict, Dictionary-specific refusal, provider ordering, and stale
completed-quota recovery. It also invokes the actual `withEdgeHandler` boundary
with deterministic accepted/refused authenticators, proving authentication
precedes route binding and refusal never reaches the handler. The source route
contract separately checks wrapper registration; a hosted real-JWT smoke remains
on the full-release checklist and is deferred for the beta backend exception.
The daily-limit and cutover cases prove no provider dispatch and refund any
uncommitted provider lease, while the database fixture proves no conversation or
message write. Route source contracts reject any reintroduction of pre-admission
`getOrCreateConversation` helpers. Swift and Deno execute
`docs/contracts/species-dictionary-prompt-label-policy.json` for ASCII hyphen,
U+2013 EN DASH, curly apostrophe, combining marks, exact 64-Unicode-scalar
acceptance, 65-scalar fallback, emoji fallback, U+0085 normalization, and U+FEFF
rejection. The hosted iOS gate must compile and execute the Swift consumer while
the recursive Edge gate executes the Deno consumer on the same candidate.
`ci-detect-ios-build-source-changes.sh` treats that shared fixture as an iOS
build input, so a policy-only JSON change cannot skip the macOS gate.

Local test results do not themselves authorize release. The owner-authorized
beta backend exception above makes `species_dictionary_chat_production_hold`
inactive; it does not mark the full-release evidence checklist complete.
Candidate Validation must execute the complete disposable PostgreSQL and
recursive Edge suite on the immutable release SHA. Its database cases cover the
Ghost registry, real three-family reservations, post-bundle cutover activation,
and no-write denials. Cutover tests cover a ready-state rerun after the
migration becomes the successful baseline and match each immutable live bundle
digest to the candidate; the compatibility marker alone is insufficient. The
hosted real-token and complete same-SHA iOS evidence remain deferred beta
prerequisites. The source verifier still requires the named hold ID. The
exact-SHA-checked mutation job runs the automatic repository-control gate:
current protected main, the direct-push branch policy, successful same-SHA
Candidate Validation, and protected environment branches without
reviewer/timer/custom gates. It requires no per-commit clearance secret. This
policy does not independently require iOS checks beyond the configured
branch/workflow gates. Optional evidence audits fetch and recompute each
artifact, validate embedded evidence and exact-SHA runs, reject
observations/supporting runs older than 30 days, and prevent artifact reuse
across criteria. The manual evidence workflow passes `${{ inputs.* }}` through
step environment variables before Bash consumes them; direct expression
interpolation in a `run` script is a workflow-security regression. The
historical genuine released-binary V49→V50 baseline, the V50 source-variant
physical install-over to current V53, released-V51/V52→V53 install-over, and the
canonical external consent/App Store/billing/DPA evidence must also pass.
Artifact integrity does not authenticate an off-platform issuer or establish
independent secret administration; follow the
[release-evidence operations guide](../release-evidence/README.md). These remain
full-release checklist items; the beta exception does not certify them or
reinstate the source hold automatically.

Media-ingestion durability has focused Deno coverage as well:
`_shared/scanIngestionJobs_test.ts` locks client-safe job-state projection and
the deterministic manifest checksum; `_shared/scanIngestionIntents_test.ts`
locks sanitized replay-intent construction and inline-media redaction;
`_shared/scanIngestionCompatibility_test.ts` locks the legacy
identify/describe/audio compatibility bridge so staged media and text-only
requests replay through `/identify-multimodal` while inline media stays redacted
and non-resumable. It also verifies one atomic pre-provider setup call,
already-complete/database fail-closed outcomes, no premature finalizing
transition, and durable retryable propagation when finalization fails;
`replay-scan-ingestion/worker_test.ts` covers staged payload reconstruction,
existing complete scan and ownerless-tombstone short-circuiting, incomplete
video rows being left for repair instead of duplicate AI replay, the 120-second
downstream deadline, the 150-second minimum lease invariant, and the 8 KiB
diagnostic-response ceiling; `reconcile-scan-media-assets/worker_test.ts` covers
video repair, abandoned media cleanup, active-job waiting, ownership matching by
user plus scan id, and job completion/failure feedback;
`_tests/scanMediaIngestionContract.test.ts` is the media-type matrix that keeps
image, audio, text-only, and video replay, status, repair, and Explore-share
contracts aligned; `_shared/mediaBudgets_test.ts` and
`generate-upload-urls/storage_test.ts` keep the staged signing limits, allowed
content types, and six-file video batch in sync with the documented contract;
and `_tests/migrationMediaContract.test.ts` checks the scan-media,
reconciliation, scanless staged-row repair, video-audio metadata backfill,
ingestion-job, manifest-checksum, intent-outbox, replay-worker migrations, and
the APNs device-token constraint repair. Run the migration contract test with
`--allow-read=services/supabase/migrations` because it reads SQL files directly.

The July 28 joined scan-reliability repair adds focused coverage at every seam
that previously passed in isolation:

- `_shared/identify/media_test.ts` proves inline image/audio bytes exclude old
  destination hints while genuine staged source keys remain in the manifest.
- `_shared/scanPersistence_test.ts` classifies returned rejection, lost write
  response, delayed owner visibility, unreadable verification, and exact-owner
  scoping. Cleanup is permitted only for proven rejection plus absence.
- `_shared/scanMediaAssets_test.ts` covers lost signing-response reuse,
  retryable reactivation, terminal refusal, compatible signing-subset
  composition, and the six-key union cap.
- `generate-upload-urls/assetRegistration_test.ts` proves mixed multi-scan
  batches cannot leak a flat index or upload session across scans and assigns
  each requested scan's indexes independently.
- `share-scan-to-explore/restoredMediaValidation_test.ts` and `db_test.ts` cover
  traversal/cross-owner refusal, exact durable filename matching,
  reread-confirmed commit, definite rejection, ambiguous update preservation,
  rollback refusal without positive absence evidence, and rejection of
  non-biological, unresolved-placeholder, Human-taxonomy, and Human-override
  owner rows. The Community route imports that same subject validator.
- `repair-scan-image/db_test.ts` and `worker_test.ts` prove a replacement is
  deleted only after exact definite rejection and is preserved for lost,
  unreadable, concurrent, or contradictory persistence outcomes.
- Route tests for `identify-multimodal`, `identify`, `identify-describe`, and
  `audio-spec` prove owner-row durability is awaited, malformed provider JSON is
  retryable HTTP 503, and unknown persistence does not refund committed usage or
  delete promoted media. The fresh multimodal request test requires successful
  finalization before its initial 200. Completed-response tests separately prove
  that a same-UUID marked replay can reconstruct from the exact owner row while
  finalization is still retryable, without provider redispatch. Compatibility
  tests permit their narrow immediate fallback only after exact-owner insertion
  while retaining a retryable ledger.
- `_shared/identify/audioSubjectPolicy_test.ts`, the shared contract tests, and
  both route suites lock the four provider states, non-human-over-Human
  precedence, unresolved-wildlife degradation, malformed Human alias
  canonicalization, non-human common-name fallback, candidate clearing, and
  removal of the private discriminator from public payloads. Fixtures use
  synthetic structured values rather than personal recordings or transcripts.
- `insight-chat/eligibility_test.ts` proves direct Field Chat rejects explicit
  non-biological state, unresolved taxonomy, Human selected taxonomy, and Human
  overrides while accepting a resolved non-Human relation.
- `_tests/inlineScanManifestRecoveryMigrationContract.test.ts`,
  `_tests/stagedScanRegistrationMigrationContract.test.ts`,
  `_tests/scanUserProfileMigrationContract.test.ts`, and
  `_tests/identityMergeScanRecoveryMigrationContract.test.ts` pin migration
  ordering, function signatures, ACLs, exact owner/identity fences, canonical
  finalization, uniqueness, owner advisory locking, and target-only merge
  recovery.
- `tests/inline_scan_manifest_recovery_security.sql`,
  `tests/scan_user_profile_security.sql`, and
  `tests/identity_merge_scan_recovery_security.sql` execute the corresponding
  authorization and topology contracts against a fully migrated disposable
  PostgreSQL catalog. The inline fixture also finalizes the production video
  shape—five promoted sampled-frame captures plus one promoted playback
  capture—and requires one ready playback row with no ready standalone frame
  images.

iOS regression coverage is intentionally joined as well:

- `BackgroundTransferOwnershipTests` owns terminal tracker completion,
  synchronous delegate registration, failure-before-cancellation fences,
  relaunched exact-session lease adoption, and bounded retirement. The
  `BackgroundTransferArchitectureTests` suite freezes the four focused files,
  exact declarations and imports, private tracker and terminal-validation state,
  manager-owned URLSession conformances and extension-owned callbacks,
  tracker/lease, rejected-retirement, and inference-completion consumer
  allowlists, ordering, mirrored test ownership, failed-retirement generation
  preservation, successful-retirement process completion, and 600-line ceilings.
- `BackgroundInferenceLifecycleTests`, `BackgroundInferenceDispatchTests`,
  `BackgroundInferenceCompletionTests`, `BackgroundInferenceWatchdogTests`,
  `BackgroundInferenceRecoveryTests`, `BackgroundInferenceRetryTests`, and
  `BackgroundInferencePolicyTests` own exact generation lifecycle, preparation
  timeout/cancellation plus dispatch fencing, accepted result/failure fencing,
  file cleanup, replacement active and completion-owner preservation,
  compare-before-clear probe replacement, parsed open-task identity,
  post-enumeration probe/generation revalidation,
  recovery/cancellation/retirement/retry ordering, durable result evidence,
  terminal contract mismatch handling, replacement poll-token rejection, durable
  retry-marker recovery, and stateless route/response/status decisions.
  `BackgroundInferenceArchitectureTests` freezes the nine focused production
  owners, including reconciliation, actor-independent policy, imports,
  declaration and consumer allowlists, direct generation-map containment,
  cleanup-registration-before-claim and compare-before-clear completion and
  watchdog ordering, durable-wake-first persistence across retryable-status and
  general inference retries with no intervening suspension before post-save
  poll/generation revalidation, mirrored test ownership, and the 600-line
  production-file ceiling. It also freezes shared response preparation and
  forbids a finalization-to-processing-actor hop under the persistence fence.
- `OfflineQueueManagerTests` retains the remaining integrated background
  URLSession and durable-queue processing, including retry persistence and wake
  restoration, status recovery, and fresh restaging after consumed-key failures.
  Its diagnostics fixture plants private media paths, description, Field notes,
  location/GPS, raw metadata, and arbitrary persisted messages, then proves the
  shared JSON excludes every value while retaining lifecycle/error/status
  evidence and binary-provenance fields. It also plants arbitrary values in
  retained machine-token fields and proves they are omitted. A second fixture
  inserts 510 jobs, scans, and events; it proves all sections cap at 500 while
  zero and `Int.max` event requests serialize exactly one and 500 event rows.
- `OfflineSyncTests` retains lightweight lock-release, free-admission,
  weather-gate, and terminal-file-corruption examples; it does not replace the
  integrated manager, actor, URLSession, or endpoint suites.
  `OfflineQueueRetryPolicyTests` validates retry eligibility, deterministic base
  delay caps, and jitter bounds. `QueuedInferenceMediaPolicyTests`,
  `MediaStagingContractTests`, `MediaStagingBudgetTests`,
  `MediaStagingIdentityTests`, `MediaStagingCompletionStateTests`,
  `InferenceURLSessionTaskContractTests`, and `GenerationTaskRegistryTests`
  mirror the extracted staging, queued-audio policy, owner-identity,
  task-identity, completion, and cancellation owners. Policy coverage rejects
  remote, compressed, and storage/path-incoherent audio, including Documents
  parent traversal and non-local hosted `file://` references; budget coverage
  rejects non-WAV inference audio before upload signing.
- `CaptureAdmissionTests`, `LiveCaptureLifecycleTests`, and
  `InferenceReplayTests` own durable capture insertion, media ordering and
  identity, explicit shared-state restoration, foreground generation fencing,
  and process-single-flight replay coalescing. Hosted result validation follows
  their two relocated protected cases, plus the six maintenance, staging,
  upload, and cloud-deletion cases below, to their exact focused suites.
- `SyncStateManagerTests` retains generation-aware upload, inference,
  finalizing, and forced-idle projection coverage.
- `OfflineSyncFoundationArchitectureTests` freezes the complete relocated
  declaration inventory (including static storage helpers), exact focused-file
  and framework-import inventory, dependency direction, private task/diagnostic
  state, removal of the former aggregate source, exact queued-scan-mapper and
  preferred-goal consumer allowlists, the queued route projection's `@MainActor`
  isolation, mirrored extraction-test ownership, and the 600-line ceiling for
  the foundation owners. `QueuedScanExtractionTests` covers the detached route
  projection, gallery timestamp provenance, persisted/sparse audio identity,
  conservative legacy visual replay, and mixed-media timeline alignment without
  mutating shared manager state. `OfflineQueuePolicyTests` preserves duplicate
  capture-file accounting, Documents-first relative-path resolution (including
  an empty file), queued-media deduplication, and remote-media exclusion.
- `QueueMaintenanceTests` covers failed-state tombstoning, fresh-context
  automatic-work counts, invalid-media quarantine with its stable
  `queued_media_invalid` diagnostic, preservation of higher-authority completed
  result and funding evidence, retention of failures that still need attention,
  purge of non-actionable failures, and queue/goal-hint flushes. Every case
  snapshots and restores both `OfflineQueueManager.modelContext` and the
  published `unsyncedItemsCount`; the shared-process lease does not replace that
  state restoration. The XCResult validator binds the protected
  automatic-work-count case to this suite.
  `OfflineQueueMaintenanceArchitectureTests` freezes the two maintenance service
  owners, shared persistence helper ownership, framework imports, private
  destructive helpers, persistence-lock ordering, database-before-file deletion,
  and the 600-line ceiling.
- `OfflineQueueAdmissionArchitectureTests` freezes the seven focused admission
  and replay production files, exact declarations/imports, private helper
  containment, the `OfflineCaptureFileStore` consumer allowlist,
  durable-before-dispatch and persistence-lock ordering, mirrored test
  type/display identities, serialized/shared-process-state traits, retired queue
  aggregate, and the 600-line ceiling.
- `CloudDeletionSyncTests`, `CollectionSyncTests`, `MediaUploadSyncTests`, and
  `MediaUploadCompletionTests` mirror the focused live sync services without
  dropping the rehomed aggregate test names. The completion suite covers
  unsupported-audio quarantine ordering, whole-generation sibling fencing, exact
  all-key staging commits, callback-token ownership, retry persistence, and
  stale-generation rejection. `OfflineQueueSyncArchitectureTests` freezes their
  exact source/declaration ownership, imports, completion-helper containment,
  responsibility boundaries, collection/cloud claim-before-dispatch and cloud
  job-before-task-removal ordering, retired sync aggregate, mirrored
  completion-test ownership, and 600-line ceiling. The iOS workflow contract
  mirrors that boundary by requiring two live-task reconciliation scans in
  `UploadSync`, one in `UploadDispatch`, and keeping upload request-policy and
  activation-before-resume assertions with the dispatch owner. It also assigns
  the moved automatic-network admission reference to Inference Reconciliation
  while retaining the other eight in Recovery. The shared isolated-store fixture
  only creates a context; every serialized singleton-backed test must explicitly
  install it and restore it. Structured-result validation binds the upload
  starvation case to `MediaUploadSyncTests` and all three durable-erasure cases
  to `CloudDeletionSyncTests`; the staged empty-file case is similarly bound to
  `MediaStagingBudgetTests`.
- `BackgroundDatabaseActorTests` validates immediate non-visual durability, late
  optional context merge, finalization, end-to-end queue persistence, and
  cross-domain paused-state behavior.
- `CapturedMediaPersistenceServiceTests` validates canonical media ordering,
  invalid-item filtering, video companions, and standalone-audio source-index
  preservation through deterministic injected closures.
- `ScanFinalizationArchitectureTests` freezes declaration and dependency
  ownership across live/background persistence, record mapping, media adoption,
  shared response preparation, and both per-scan coordinators. It also keeps all
  focused production owners below their review ceilings and forbids the
  background finalizer from awaiting `InferenceProcessingActor` under lock.
- `CoreDataIntegrationArchitectureTests` scans all Core Data production Swift
  sources for silently discarded SwiftData fetch failures, freezes the exact
  13-file `BackgroundDatabaseActor` surface and imports, bounds direct/logging
  durable-authority consumers, and requires throwing scan-record, goal-hint,
  queue, cloud-deletion, and repository read boundaries.
- `UploadLifecyclePersistenceTests` owns pending-only upload claims, staging
  outcomes, retry-marker preservation, and orphaned scan/job release. Its
  committed, already-advanced, retry-required, and discarded cases prevent an
  HTTP callback from treating a rolled-back local write as inference readiness.
  `UploadLifecycleArchitectureTests` freezes sole declaration and behavior-test
  ownership, exact Media Upload/Inference Replay consumers, throwing job reads,
  actor-isolated shared retry-mirror use, dependency exclusions, 600-line
  focused-file ceilings, and the residual actor's non-growth cap. The
  critical-XCResult validator maps scheduled retry survival and durable orphan
  release to this focused suite.
- `InferenceLifecyclePersistenceTests` owns staged/inferencing claims and
  retreats, durable generation validation, timestamp-fenced orphan release,
  post-wait terminal-state revalidation, missing-job compatibility, and
  cancellation fence release. `InferenceRetryPersistenceTests` owns
  general/server-result retry commits, monotonic mirrored authority,
  cloud-complete veto, media restaging, missing-job compatibility, and
  cancellation fence release. `InferencePersistenceArchitectureTests` freezes
  sole declaration and behavior ownership, exact Offline Sync consumers,
  throwing scan/job reads, orphan-batch preload, private helper containment,
  balanced fences, dependency exclusions, focused source/test ceilings, and the
  residual actor non-growth cap. The critical-XCResult validator maps monotonic
  retry and cloud-complete veto cases to `InferenceRetryPersistenceTests`.
- `BackgroundAccountWorkPersistenceTests` owns the exact upload-owner
  retirement, rejected inference-dispatch requeue, staged callback-race, and
  legacy missing-job activation regressions.
  `BackgroundAccountWorkArchitectureTests` freezes sole declaration and
  behavior-test ownership, exact Background Inference, Background Transfer and
  Media Upload consumers, and the single Debug-only initial-media History
  activation fixture with its compile-time and launch guards. It also freezes
  throwing scan/job reads, balanced per-scan persistence fences, dependency
  exclusions, 400-line focused-file ceilings, and the residual actor's
  non-growth cap.
- `QueueSelectionPersistenceTests` owns pending-state filtering, paging past
  delayed and locally blocked rows, stable funding-tier priority, actor-isolated
  Sendable extraction, and atomic state-bound empty-media quarantine both with
  an existing matching job and with a legacy missing job.
  `QueueSelectionArchitectureTests` scans the complete production and test Swift
  trees for sole declaration and behavior-test ownership, restricts production
  callers to Media Upload's `UploadSync`, requires fail-closed funding/job reads
  through the shared offline-job lookup, and enforces narrow dependencies plus
  600-line focused-file ceilings. The critical-XCResult validator maps the
  protected paging, funding-priority, and quarantine regressions to this focused
  suite rather than the residual actor suite.
- `SpeciesDataTests`, `SpeciesDataEdgeResponseTests`, `InferenceEngineTests`,
  `InsightShellCapabilitiesTests`, `InsightMediaSuppressionTests`,
  `FieldChatViewModelStateTests`, and `ScanRepositoryTests` cover Human
  canonical presentation/safeguards, unresolved-audio confidence and reference
  suppression, historical placeholder reanalysis, direct-chat gating, and
  preservation of cloud `is_biological_subject` during historical sync.

Do not replace the executable SQL fixtures with source inspection. Static
migration contracts are useful when Docker is unavailable, but only a disposable
migrated database proves live function ACLs, triggers, locking, and transaction
behavior. Never run these transactional fixtures with `--linked`.

`_tests/migrationExecutionContract.test.ts` also scans every migration for
schema-qualified `SUBSTRING` calls that incorrectly use PostgreSQL's unqualified
`FROM`, `FOR`, or `SIMILAR` expression forms. Its depth-aware fixtures reject
the three keyword forms—including nested argument expressions—and accept
unqualified expressions plus qualified comma invocation. This catches the
workflow-run-1550 parser regression before Docker startup; it does not replace
fresh-catalog replay.

Workflow run 1551 supplied that fresh-catalog replay evidence: all migrations
applied before the catalog runner reached its fixtures. Two fixtures then failed
during setup because they assumed an `auth.users` insert did not create the
matching public profile, and one also proposed 26-character usernames against
the 24-character limit. The recovery fixture source contracts now pin
policy-valid usernames and a trigger-aware `ON CONFLICT (id) DO UPDATE`. Treat a
setup exception followed by `Bad plan` as one root failure; the aborted pgTAP
block did not execute a second independent assertion failure.

Workflow run 1552 repeated the full replay at
`7e54a1ade9806f40654c937fe9eaf6f7d93439e9`, then supplied a more precise
boundary: inline recovery passed assertions 1–15 and raised in the next
mixed-video recovery call. The finalizer had incorrectly required sampled
inference-frame URLs from the compatibility image array as ready standalone
images, even though the canonical refresher intentionally emits only the
playback row. Forward migration
`20260729012153_fix_video_scan_canonical_finalization.sql` now projects
structured media or the exact legacy standalone-image/video/audio set and
requires owner-matched ready rows for that projection.

`_tests/inlineScanManifestRecoveryMigrationContract.test.ts` statically pins the
projection and guarded rewrite; the existing recovery case and direct six-object
production-shape pgTAP case are the authoritative live regressions. Source
inspection is not PostgreSQL evidence. That revision discovered 26 fixtures
after adding atomic Explore and Community rollback coverage. The present suite
discovers 27 after adding `field_chat_reservation_security.sql`; run all 27 on
the exact remediated SHA.

The same run showed that an outer multi-phase `DO` can still hide the useful
PostgreSQL error: the identity-merge fixture reported `planned 1, ran 0`.
`identity_merge_scan_recovery_security.sql` now catches its outer exception,
emits one bounded warning containing fixture phase, SQLSTATE, message, detail,
and hint, stores context for the TAP description, and emits its one planned
assertion. Never put credentials, raw media, provider payloads, or arbitrary
customer data in this diagnostic.

The next exact-SHA run proved why phase diagnostics matter: it reported `42702`
at `ingestion-intent setup`, where a synthetic PL/pgSQL variable named `scan_id`
appeared beside `jobs.scan_id`. The production merge and recovery routines had
not run. Catalog fixtures must use role-prefixed identities such as
`fixture_scan_id` whenever a statement also references the corresponding column,
and must qualify every table column. The source contract pins that declaration
and rejects the ambiguous variable name. A hosted warning is evidence of the
remaining root failure, not a passing fixture; correct the layer identified by
the phase and rerun until the assertion passes.

The latest hosted replay then discovered all 26 files present on that SHA and
proved the identity fixture correction: identity merge/recovery and inline/video
recovery passed, and 24 files completed. Only the two new atomic fixtures
aborted. Each reached its first real `service_role` body call and raised
SQLSTATE `42501`, `permission denied for table explore_community_requests`;
their later bad-plan reports were secondary to that statement failure. Forward
migration `20260729044500_grant_atomic_explore_service_privileges.sql` now
provides an operation-scoped service allowlist while preserving invoker rights
and no browser-role writes. The revised Explore and Community catalogs plan 22
and 25 assertions and include live privilege checks. Static migration contracts
can pin that correction, but all 27 current catalogs must still pass on a fresh
exact-SHA database before deployment.

Field Chat regression tests separately enforce that transient owned-scan
readiness does not become permanent UI state. HTTP `404 scan_not_ready`, missing
message/conversation actions, and status `not_found` must leave
`unavailableScanId` unset and preserve a retryable toolbar action. Terminal
ownership failure, `unsupported_scan`, and unavailable Explore-post sources
remain deterministic unavailability. Species Dictionary tests classify only the
exact stable `species_not_available` response as permanent for that subject;
`pro_required` routes to the paywall and transport/admission failures remain
retryable.

Send/retry coverage must also force an ambiguous response after the user row is
saved, replay the same `client_message_id` while the provider call is in flight,
and require one persisted user/assistant pair. The 20th-send replay must run
before daily-limit rejection. A failed provider attempt must resume under that
same UUID; allocating a fresh UUID on manual retry is a duplicate-message
regression. Repeat with uppercase request UUID input and lowercase PostgreSQL
projection, reject the same UUID with different normalized text both after a
normal read and when contradictory payloads race before insert/replay
reconciliation, start a new send at 28 persisted rows, reject one at 29, and
allow an incomplete retry at 29 while rejecting one at 30. Race two
deterministic local refusals. Assistant persistence must read-after-write
reconcile an ambiguous insert and expose one deterministic UUIDv8 answer row.
Race different request UUIDs from two devices and require one unanswered request
to win. Repeat at 19 total UTC-day sends split across Insight, Explore, and
Species Dictionary, and at 28 conversation rows, to prove the database
admission—not an earlier Edge count—owns both limits. Terminate after quota
commit, require in-progress behavior before ten minutes, age only the exact
reservation, then require stale recovery to prove the bound user row and missing
assistant before a newly metered retry. Completed, mismatched, and live
reservations must remain closed. Reload a UUID-bound user row without its
assistant—even with a filtered orphan assistant after it—and require the same
UUID/text to return as the failed pending bubble rather than a delivered
message; orphan and duplicate bound assistants must not enter the transcript,
and hidden recovery rows must still count against composer capacity.

Explore composer regression coverage must distinguish “request stopped” from
“publication succeeded.” The create callback returns success only after the post
ID is cached; failure keeps the draft and retry alert mounted. Tests and reviews
must reject dismissal driven solely by an `isSharingToExplore: true → false`
transition.

Explore database integration coverage must also inject a failure after the post
and media writes but before publication returns. The disposable-catalog fixture
`atomic_explore_scan_publication_security.sql` installs a transaction-local
failing hashtag trigger, retries an existing post with replacement metadata and
media, and proves the previous timestamp, metadata, media, and hashtags all
survive with no duplicate or partial rows. Static contracts separately require
the Edge route to retain only the one atomic RPC final-mutation path.

Queue recovery review must also reject clearing durable retry metadata merely
because status returned `found`. Exact-owner hydration, local promotion, and
queue-row deletion are the success boundary. If either targeted or fallback
historical sync fails, the next retry must advance the existing attempt history
instead of beginning from zero.

The normative expected behavior and source inventory are in
[`16-scan-ingestion-reliability-and-recovery.md`](../backend-and-data/16-scan-ingestion-reliability-and-recovery.md#verification-gates).

`_shared/outbound_test.ts` covers combined caller cancellation and hard
deadlines plus streamed text/JSON response ceilings.
`_tests/outboundDeadlineCoverage.test.ts` scans every production TypeScript
module, rejects direct global or injected fetch calls, and locks the complete
set of signed R2 transport adapters. It also requires the only Google GenAI
client to configure the reviewed 90-second SDK timeout.
`send-push-notification/delivery_test.ts` proves APNs requests carry a deadline,
notification collapse identifier, and bounded provider diagnostics, and maps
request exceptions to stable non-sensitive failure reasons.
`_shared/external_test.ts` also proves one oversized provider response cannot
strand a sibling body or discard valid GBIF taxonomy and vernacular names.

`_tests/migrationExecutionContract.test.ts` enumerates the complete migration
directory, strips SQL comments, and rejects executable concurrent index DDL.
This protects both `supabase db start` in CI and clean local rebuilds; a static
allowlist would miss the next migration that introduced the same failure.

Push-device registration has two complementary database checks. The static
contract prevents a PostgreSQL-incompatible bounded regex from returning, while
`services/supabase/tests/push_device_registration.sql` inserts a normal
64-character hexadecimal token and proves that short, oversized, and non-hex
tokens fail. From the repository root, run:

```bash
make validate-supabase-migrations
supabase --workdir services db push --local
supabase --workdir services test db --local \
  services/supabase/tests/push_device_registration.sql
```

The pgTAP command requires a running local Supabase/Postgres stack. Do not run
this fixture test with `--linked`: it intentionally writes test rows inside a
transaction. CI pins Supabase CLI `2.109.1`, which owns migration transaction
and history boundaries. New migrations at or after `20260727183356` must not add
top-level transaction controls, which can split schema state from history.
Top-level timeout guards use session `SET` plus matching `RESET`, not
`SET LOCAL`, so they remain effective during fresh replay. Historical applied
migrations with explicit controls remain immutable compatibility artifacts.
Checked-in migrations also reject direct and dynamic concurrent index DDL; large
production indexes use the supervised preflight. After a hosted deployment, use
migration history plus read-only constraint inspection to verify that both
push-token constraints exist and are validated.

Privileged routine security has three complementary checks:

- `_tests/privilegedRoutineMigrationContract.test.ts` statically locks the
  global/schema default revocations, blanket definer revocation, exact
  allowlist, empty search path, caller guards, and bounds on high-impact
  maintenance routines. It also locks
  `20260727010340_fix_service_role_authorization_guard.sql`: legacy
  `auth.role()` detection, PostgREST's protected standard `role` check,
  migration/repair sessions, and direct helper revocation.
- `tests/privileged_routine_security.sql` runs against a fully migrated
  disposable catalog. It compares effective `has_function_privilege()` results
  with `internal.privileged_routine_grants`, inspects direct `pg_proc.proacl`,
  rejects API-role schema creation and allowlist reads, and creates a temporary
  definer function to prove new functions inherit owner-only execution. A second
  temporary definer probe simulates PostgREST's `authenticator` session: the
  `authenticated` role must fail `internal.require_service_role()`, while
  `service_role` must pass without depending on a JWT claim. The fixture also
  runs `plpgsql_check` against ordinary and trigger definer functions so
  ambiguous identifiers or unresolved names fail the catalog gate. Failures
  report the exact routine signature, source line, SQLSTATE, statement, query,
  detail, and hint; a later pg_prove `Bad plan` is fallout from that exception,
  not a separate test failure. Conditional expressions such as `COALESCE` are
  SQL syntax rather than catalog functions and must not be written as
  `pg_catalog.COALESCE(...)`. For an idempotent insert whose
  `RETURNING TRUE INTO flag` can return no row, prefer `flag IS NOT TRUE` to
  handle the resulting null explicitly.
- `scripts/audit_privileged_routine_acl_test.ts` exercises the fail-closed
  report evaluator. The deployment workflow then runs the read-only audit
  against production before migration in report mode and after migration in
  enforcement mode.

Run the local gates from the repository root:

```bash
make validate-supabase-migrations
make test-supabase-privileged-routines
```

The catalog fixture must run through `supabase test db`; a Deno database test
that reports a connection skip is not evidence for this boundary. Never point
the transactional pgTAP file at production. Use
`MERIAN_DATABASE_URL=... make audit-supabase-privileged-routines` for hosted,
read-only verification instead.

Internal service-key authorization has complementary unit, static, catalog, and
production checks:

- `_tests/serviceRoleAuth.test.ts` exercises explicit, hosted named-secret,
  singular local/manual, and legacy matching; deterministic preference;
  malformed plural fallback; strict Bearer syntax; non-JWT `apikey` transport;
  conflicting-header rejection; missing configuration; and representative
  anon/publishable/authenticated mismatches. It also rejects a publishable key,
  anon/user JWT, short placeholder, incomplete HS256 signature, malformed
  dictionary entry, or opaque key placed only in the legacy variable.
  Cross-source cases prove a malformed scalar or dictionary never vetoes an
  exact key from another valid source, never becomes a candidate itself, and
  still fails configuration when no valid key matches. An exhaustive 243-state
  matrix covers every absent, valid, and malformed combination across the five
  server-key sources. It locks inbound requests to the configured copy of their
  exact match while independently locking standalone environment selection
  precedence. The publishable-key and web-admin resolver suites apply the same
  exhaustive state-combination check to their smaller source sets.
- `_shared/serviceRoleClient_test.ts` executes PostgREST, Storage, Functions,
  and Auth Admin requests through an intercepted transport. It proves
  `sb_secret_...` keys are sent only as `apikey`, legacy service-role JWTs
  retain their required Bearer header, and `fetch(Request)` metadata or
  unrelated user access tokens are not discarded. It also proves the final SDK
  transport attaches a hard request deadline. A rotation-split regression proves
  that an exact current named-key match reaches PostgREST even when a different
  stale deploy-synchronized key remains configured. Function-invocation
  regressions prove non-2xx responses retain only status, bounded failure class,
  and fixed handler-marker presence while the body and credential stay private.
- `scripts/monitor_scan_media_health_test.ts` proves the read-only production
  monitor retries only reviewed transient Function failures, caps attempts at
  six, and uses bounded 2/4/6/8/10-second backoff.
- `_tests/serviceRoleAuthCoverage.test.ts` inventories every production
  authorization boundary, rejects database/network capability probes, permits
  direct Supabase client construction only at the reviewed public/user or
  shared-factory boundaries, and rejects any legacy-key-only admin client. It
  also prevents a caller-supplied credential from being reused for database or
  internal-function work and locks exact server-key discovery in operational
  callers.
- `scripts/resolve_project_api_keys_test.ts` proves Management API lookup always
  requests `reveal=true`, prefers the revealed current `default` secret, rejects
  masked or malformed values and loosely named legacy keys, returns every exact
  public negative-control key, and retains the exact legacy service-role
  fallback. It also proves transport, HTTP 408/425/429, and HTTP 5xx retries are
  attempt/delay bounded; numeric `Retry-After` is capped; response-body disposal
  failure cannot suppress retry; transport details are sanitized; and
  authorization or malformed-response failures remain fail-fast.
- `scripts/verify_edge_secret_digest_test.ts` proves the deploy gate accepts
  exactly one strict named SHA-256 digest, compares it to the exact classified
  local key, and rejects missing, duplicate, malformed, mismatched, or
  malformed-key input without exposing either value.
- `_tests/serviceRoleAuth.test.ts` proves the non-reserved
  `MERIAN_SUPABASE_SERVER_API_KEY` hosted fallback accepts only a complete
  classified server key, remains available during a malformed hosted-dictionary
  incident, and stays below an explicit CI/local override in key preference.
- `_tests/serviceRoleAuthMigrationContract.test.ts` locks the
  `taxonomy_import_runs` blanket revocation and least-privilege service-role
  grant.
- `_tests/serverApiKeyBoundaryMigrationContract.test.ts` locks the private SQL
  header helper, installed-routine and persisted-cron rewrite, mixed
  user/service identity dispatch, and a forward-only ban on new Bearer-only
  `pg_net` server-key construction.
- `scripts/documentation_contract_test.ts` locks the same header matrix,
  hosted-plural versus singular environment shape, migration transaction/history
  ownership, replay-safe timeout guards, default-ACL/RLS behavior, supervised
  user-FK indexes, orphan triage, run-attempt-specific operational evidence, the
  active DwC-A/public-web release-hold navigation, and local links across the
  maintained product, feature, architecture, operator, and service docs. It also
  locks the joined 2026-08-03 remediation record against the canonical
  collection RPC/ACL, exact upload-header, durable funding-reservation,
  fixed-origin redirect, and raw-page taxonomy-checkpoint contracts.
- `tests/privileged_routine_security.sql` verifies the same effective ACL and
  transport policy against a fully migrated disposable catalog under real
  `anon`, `authenticated`, and `service_role` database roles. It scans current
  routine/cron source and executes the mixed media-incident routine through
  simulated PostgREST role impersonation.
- The production deployment smoke retrieves the project's real legacy anon
  and/or current publishable keys and requires `401` from
  `community-taxonomy-status`. The same public keys must receive only
  `401`/`403`/`404` when sent directly to `get_public_web_explore_posts`; a
  `2xx` is an authorization regression. The workflow then prefers a real current
  secret key (falling back to the legacy service-role key) as the positive
  control. Current secret keys are sent only in `apikey`; only legacy JWT keys
  receive Bearer transport. Key retrieval uses the tested Management API
  resolver because the CLI key-list command does not reveal a callable current
  secret. Before deployment, the workflow masks and synchronizes the selected
  value to `MERIAN_SUPABASE_SERVER_API_KEY`, then verifies the stored hash
  before Function rollout; static coverage requires that ordering. Positive
  calls make six bounded retries for transient routing/deployment statuses. A
  separate graph-derived preflight probes every configured Function and requires
  `X-Merian-Handler: 1` before the rollout succeeds; unresolved routes share one
  bounded propagation window. It uses only a validated legacy anon JWT to cross
  any intentional gateway `verify_jwt = true` boundary and fails closed if that
  execution credential is unavailable; a publishable key is never sent in Bearer
  authorization. Fifteen customer-critical scan, signing, share-state, Explore,
  Field Chat, dictionary search, Community, and deletion routes additionally
  return marked fail-closed `401` responses without user Authorization. Final
  Function failures classify only whether the fixed `X-Merian-Handler: 1` marker
  was present; Data API failures use separate PostgREST/RPC guidance and never
  expect a Function marker. Both paths keep the body and request-ID value
  private and never print a variable header value. Do not create a production
  user merely to obtain an authenticated JWT for this smoke: exact-value
  matching is covered deterministically and the disposable catalog exercises the
  authenticated role. Use a dedicated staging user for end-to-end
  authenticated-JWT testing when a credential-transport change is under review.

Run the focused Deno tests from `services`:

```bash
deno test --frozen --config supabase/functions/deno.json \
  --allow-read \
  supabase/scripts/resolve_project_api_keys_test.ts \
  supabase/scripts/verify_edge_secret_digest_test.ts \
  supabase/functions/_shared/serviceRoleClient_test.ts \
  supabase/functions/_tests/serviceRoleAuth.test.ts \
  supabase/functions/_tests/serviceRoleAuthCoverage.test.ts \
  supabase/functions/_tests/serviceRoleAuthMigrationContract.test.ts \
  supabase/functions/_tests/serverApiKeyBoundaryMigrationContract.test.ts
```

Before release, Ghost-profile merge evidence must cover five complementary
layers:

- The native `GhostProfileMergeStoreTests`, `GhostProfileMergePolicyTests`,
  `GhostProfileMergeWorkflowTests`, `GhostProfileMergeCoordinatorTests`,
  `GhostProfileMergeRemoteServiceTests`, `OAuthIdentityTokenPolicyTests`,
  `OAuthSignInWorkflowTests`, `OAuthSignInCoordinatorTests`,
  `OAuthSignInCancellationTests`, `SupabaseManagerTests`, and
  `CoreNetworkIntegrationArchitectureTests` matrix must lock durable proof
  compatibility, fail-closed storage, server-owned expiry, terminal-error
  adaptation, phase/cancellation order, provider-to-transition admission,
  pre/post-request source-session fencing, and live effect assembly without
  exposing proof values. `_tests/ghostProfileMergeClientContract.test.ts` must
  read `SupabaseManager`, the OAuth coordinator, models, token policy,
  replacement workflow, and cancellation suite, the exact Ghost
  coordinator/dependencies, service/live adapter, store, policy, workflow, and
  focused tests, plus the Consent facade, runtime, cloud-session coordinator and
  live adapter, state projection, Realtime, synchronization, restoration,
  repository, retry, merge, and focused authority/coordinator tests. Together
  those inputs pin persistence before session replacement, verified consent
  persistence before local state publication, account-work lease adoption,
  provider-transition mismatch and post-response source-drift rejection,
  cancellation fences, provider/local completion before proof removal,
  terminal-only retirement, complete synchronization-task draining, restoration
  retry retention through exact completion, the combined Auth-transition drain,
  stale-account and canceled-attempt-reuse rejection, and current-context
  consent flush before remote account refetch.
- `_tests/ghostProfileMergeMigrationContract.test.ts` must statically lock the
  source-controlled policy manifest, pre-mutation topology assertion,
  scan-first/derived-ledger order, guarded orchestrator rewrite, private helper
  ACLs, user-before-RevenueCat-queue order, Community collision-only
  update/delete behavior, and absence of an actor insert/upsert path.
- `_tests/mergeGhostProfile.test.ts` exercises the real Edge error mapper. It
  must map both `ghost_merge_species_ledger_mismatch` and
  `user_species_scan_count_underflow` to HTTP 503
  `merge_temporarily_unavailable` with the signed-out-profile-data-unchanged
  message, while retaining terminal versus retryable Keychain semantics.
- `tests/ghost_profile_merge_security.sql` must execute provider authorization,
  replay, topology drift, collision handling, destination-only RevenueCat queue
  repair, exact species-ledger transfer, immutable attribution, and rollback
  behavior against the fully migrated disposable catalog. It must include both
  colliding and non-colliding Community actor groups and a merge-invalidated
  RevenueCat claim that cannot apply stale state.
- Two-session disposable-database probes must run merge versus RevenueCat
  reconciliation and merge versus a normal Community activity append in the
  production workflow. Neither pairing may deadlock, lose counts, apply a
  displaced claim, or leave the destination provider queue absent or
  unclaimable.

Run `bash services/supabase/scripts/require_supabase_cli_version.sh`, then a
clean `supabase --workdir services db reset`, then
`make test-supabase-privileged-routines`. Only Supabase CLI `2.109.1` produces
release-equivalent database evidence. Static/unit checks or a direct focused SQL
file do not clear the deployment hold. The complete disposable-CI matrix is in
the
[Ghost Account Merge Security Rollout](../backend-and-data/06-supabase-deployment-runbook.md#ghost-account-merge-security-rollout).

Durable account deletion has complementary source, catalog, client, and
device-evidence checks:

- `apps/web/lib/scientificRetentionContract.test.ts` keeps the public Terms,
  Privacy Policy, Privacy Choices page, iOS account-deletion confirmation,
  location-onboarding copy, and location usage description aligned on mandatory
  ownerless Scientific Data retention. The web-quality workflow includes those
  three iOS source paths so an iOS-only wording change cannot bypass the test.
- `scripts/documentation_contract_test.ts` requires the canonical retention
  contract, links it from the maintained documentation index, locks the
  mandatory/no-parallel-table and ownerless-not-necessarily-anonymous boundary,
  verifies the current migration is part of the deployment release unit, and
  rejects unresolved local links across the account-deletion documentation.

- `_shared/appleSignIn_test.ts` and
  `register-apple-revocation-token/handler_test.ts` prove form-encoded Apple
  exchange/revocation, presented-versus-returned subject binding, safe terminal
  versus retryable errors, idempotent HTTP `200`, response-body redaction,
  registration lookup before code consumption, exchange before atomic Vault
  storage, and compensating revocation after persistence failure.

- `_tests/safeDelete.test.ts` executes the actual handler/worker modules with
  injected boundaries. It proves intake precedes processing, cleanup failure
  never calls Auth, `storage_pending` releases its claim without calling Auth,
  `auth_pending` recovery repeats idempotent cleanup before Auth, stored Apple
  credentials are revoked and transactionally completed before Auth, provider
  failure preserves Auth and the Vault credential, legacy Apple intake returns a
  manual disposition, Auth failure is deferred after verified storage, and a
  lost completion response remains retryable.
- `safe-delete/protocol_test.ts`, `safe-delete/db_recovery_test.ts`, and
  `recover-account-deletion/handler_test.ts` prove the exact legacy/capability
  request union, 256-bit base64url syntax, SHA-256-only adapter boundary,
  account-free public recover/acknowledge receipts, stable wrong/expired proof
  errors, private no-store responses, and absence of a user Bearer-token
  requirement.
- `_tests/accountDeletionCoverage.test.ts` keeps source ordering, idempotent
  Auth-not-found handling, timing-safe reaper authentication, bounded parsing,
  `config.toml`, both native deletion coordinators and
  `AccountDeletionWorkflow`, the OAuth coordinator/workflow's Apple registration
  order and retry, pre-mutation provider/transition and registration validation,
  iOS authorization-code capture and deletion receipt, hosted secret validation,
  the independent monitor's separation from the database reaper, and the
  executable fixture's cleanup-before-storage-before-provider-before-Auth phase
  order present.
- `_tests/accountDeletionMigrationContract.test.ts` locks the private state
  machine, claim token, `SKIP LOCKED`, outbox-before-tombstone order, cleanup
  verification, required `storage_pending` phase, five-prefix keyset cursor,
  25-hour delayed verification, media/private-context clearing, unchanged
  scientific-field retention, upload-signing fence, profile-recreation guard,
  terminal UUID minimization, service-only ACLs, five-minute cron, the
  failed-version no-op bridge, ownerless-tombstone constraint, the Auth/profile
  foreign key, and the absence of synthetic user creation. It also requires the
  storage-claim SQL to join a matching cleaned-up `storage_pending` private job
  and to veto live profiles and owned scans, plus indexed identity-free
  aggregate health with a service-only caller check. The health contract must
  select Vault before the NULL-only app-setting fallback, so a blank Vault value
  remains unhealthy instead of being masked. The Apple migration contract
  additionally locks private credential/receipt tables, Vault and Auth
  restrictive foreign keys, provider state coherence, service-only allowlisting,
  secret destruction before provider completion, and terminal provider fencing.
  The recovery migration extension locks the private hash-only table, maximum
  active-proof cardinality, atomic intake wrapper, issue/recover advisory lock,
  stable expired-match behavior, permanent acknowledged replay, total per-job
  receipt bounds, identity-free health aggregation, service allowlist, and
  denial to public API roles.
- `_tests/accountDeletionRecoveryConcurrencyDb.test.ts` runs the reciprocal
  disposable-database schedules for deletion-first and pruner-first ownership.
  It proves pruning skips a locked Auth account, a pruned proof remains a
  noncommitted tombstone after later deletion, no expired proof becomes a
  capability, and `p_limit = 1` skips a locked lower UUID to retire one
  available candidate without waiting.
- `tests/account_deletion_security.sql` executes the live catalog transitions:
  durable intake leaves Auth/data intact, the restrictive profile FK rejects an
  Auth-first delete, premature Auth completion is denied, all five sweep and all
  five delayed verification prefixes advance in order, cleanup commits while
  Auth still exists, retained scans are ownerless tombstones with media and
  personal fields cleared and exact scientific coordinates retained, a
  pre-existing scan-generation fence permits only that one detachment, stale
  post-detachment coordinate rewrites are rejected, a delayed individual-scan
  completion remains idempotent without deleting the retained observation, no
  all-zero profile exists, active deletion blocks profile resurrection, a stored
  Apple credential is claim-readable only in the provider phase and is destroyed
  before provider completion, a legacy Apple fixture records the manual
  disposition, Auth completion is rejected before provider completion, retries
  preserve `auth_pending`, the service role sees that retry through aggregate
  health while public roles cannot execute the health RPC, final completion
  erases the direct UUID, and duplicate completion is idempotent. Before
  deletion begins, the same fixture inserts a stale storage outbox row for its
  live owner and proves the claim RPC cannot return it. Recovery cases issue an
  exact hash with intake, recover and acknowledge idempotently, reject another
  proof, retain and distinguish an expired unacknowledged proof, expose only
  aggregate health, and prove all recovery RPC ACLs.
- `safe-delete/storageWorker_test.ts` proves one bounded page per claim, delete
  concurrency behavior, empty-prefix advancement, delayed verification,
  idempotent 404 deletion, retry persistence, and claim-token propagation.
- The ghost-merge catalog fixture above also proves the restrictive profile/Auth
  identity key is skipped only for the source profile row. This is the shared
  identity-lifecycle boundary needed by account deletion; its broader merge
  assertions remain part of the separate Ghost release gate.
- `AccountDeletionEndpointTests` returns `202 Accepted` from its isolated mock
  route, preserves the legacy nil body, strictly requires the manual-provider
  disposition, and rejects a missing field.
  `AccountDeletionRecoveryEndpointTests` owns the rehomed public recovery
  regressions; `AccountDeletionRecoveryTransportTests` covers exact legacy/v2
  proof keys, no user Auth, one bounded replay, response-size ordering, and
  cancellation. `AccountDeletionAPIModelsTests`,
  `AccountDeletionRecoveryValidationTests`, and
  `AccountDeletionResponseDecoderTests` own exact payload/receipt decoding and
  fixed-clock phase/status/expiry rules. Decoder coverage requires explicit
  public-recovery acknowledgement state, admits `not_committed` only for v2
  recovery, and rejects it for legacy recovery and both acknowledgement routes.
  `AccountDeletionBoundaryTests` protects private transport, owner forwarding,
  validation order, and rehomes. Its exact-session result and acknowledgement
  checks follow the fresh-deletion and recovery coordinators, including their
  shared acknowledgement helper and the cached-session restoration sequence. The
  existing protected shared-auth selector stays in `MerianNetworkClientTests`.
  Run the
  [account-deletion matrix](../../apps/ios/Merian/Core/Network/README.md#account-deletion-and-recovery-verification).
  V2 accepted-owner endpoint success is not simulated by weakening Auth: exact
  payload/decoder tests and stale-owner rejection complement the injected
  `AccountDeletionTransitionPolicyTests`, `AccountDeletionIntakeWorkflowTests`,
  `AccountDeletionCleanupWorkflowTests`, `AccountDeletionCoordinatorTests`, and
  `AccountDeletionRecoveryCoordinatorTests` coverage; `SupabaseManagerTests`
  retains SDK/Auth effect assembly, with real-session integration still required
  separately. `OAuthSignInWorkflowTests` proves the registration retry is
  bounded while reusing one durable request and never retries cancellation;
  `AppleOAuthCredentialRegistrationServiceTests` proves exact request-value
  forwarding, strict registered-receipt acceptance, and transport-error
  propagation. The Core Network and cross-language source guards require exactly
  one authenticated Function invocation per service call and reject retry
  policy, asynchronous task, facade, or alternate transport ownership in the
  registration adapter. `OAuthSignInCancellationTests` fences every post-install
  completion phase; `OAuthProviderSignInCoordinatorTests` freezes callback
  admission and retained Apple completion-task recovery; and
  `AppleOAuthAuthorizationLiveProviderTests` freezes the one-use code plus
  registration-value mapping. `AuthenticationCallbackCoordinatorTests` freezes
  fallback-URL transition admission, anonymous and different-account refusal,
  installed/failed/cancelled reconciliation, exact-account refresh, purchase/
  entitlement ordering, final-session drift, and completion-owned cleanup after
  cancellation or mutation. `AppleCredentialRevocationCoordinatorTests` and
  `AppleCredentialRevocationLiveProviderTests` lock the credential-state matrix:
  `.authorized` preserves the session, revoked/not-found/transferred states
  clear it, and a lookup failure fails closed. Static source coverage requires
  the provider-specific subject lookup and stale-identity fence.
  Account-deletion transition tests separately prove
  `capability_preparation_pending` precedes atomic creation/read-back
  verification of the two-proof Keychain envelope and the first network
  suspension; a valid non-destructive server prepare then precedes
  `capability_prepared_pending`, which precedes destructive commit. Both
  preparation markers admit only the deletion-owned recovery transition after
  relaunch. Persistence failure makes no request; ambiguous/lost-response
  failures and legacy unknown recovery retain both authority and barrier; v2
  `not_committed`/unknown recovery retires only unused intent; explicit legacy
  `409 purchase_continuity_pending` and definitive v2 noncommit evidence advance
  an unaccepted intent through the durable non-destructive
  `capability_rejection_retirement_pending` phase, a receipt is owner-verified
  before `capability_cleanup_pending`, and unsuccessful, prepared, or
  `not_committed` receipts cannot invoke any cleanup effect. Local sign-out
  precedes purge, acknowledgement precedes capability retirement, verified
  Keychain deletion precedes marker removal, accepted-retirement relaunch
  repeats local cleanup, rejection-retirement relaunch removes the unused proof,
  restores only the exact cached source session, and then clears the marker
  without destructive local cleanup, while matched-expired recovery takes only
  the conservative cleanup-then-acknowledge path.
  `AccountDeletionLocalCleanupStoreTests` proves legacy Boolean and
  pre-capability markers remain compatible, unknown future states fail closed
  before local erasure, and every exact installed phase remains readable.
  `ManualAppleRevocationNoticeStoreTests` proves the notice persists before its
  synchronous event and survives until explicit resolution.
  `AccountDeletionCapabilityStoreTests` covers randomness, existing-proof reuse,
  locked/unreadable Keychain, write verification, read-after-delete
  verification, raw-v1 creation for installed pre-capability intake, and refusal
  to reinterpret a v2 envelope as legacy. The recovery coordinator suite
  additionally proves that this v1 proof survives an ambiguous request and that
  a proofless prepared-v2 marker cancels without destructive replay. It also
  proves that an installed mixed v2 envelope checks the legacy recovery domain
  before restoration. `AccountDeletionSecurityArchitectureTests`,
  `KeychainKeysTests`, and `UserDefaultsKeysTests` freeze the Security and
  Preferences ownership plus every exact persisted key string.
  `AppDIContainerTests` remains scoped to container identity and preview-graph
  isolation; `AppRootPresentationTests` owns launch/root-presentation policy.
- The final fail-closed audit ran a freshly built combined
  account-deletion/Auth/Core Network and Explore media regression matrix on an
  iPhone 17 Pro iOS 26.4 Simulator. It passed 50 XCTest cases and 29 Swift
  Testing cases with zero failures or skips. The paired
  `safe-delete/db_recovery_test.ts` and
  `recover-account-deletion/handler_test.ts` run passed 12 Deno tests. This
  narrow final run supplements rather than replaces the preceding complete
  `merianTests` result and the authorized real-session checklist.
- The identity-free
  `services/supabase/functions/_tests/fixtures/account-deletion-preparation-v2-success.json`
  fixture is consumed by the Deno handler test and native
  `AccountDeletionAPIModelsTests`/`AccountDeletionResponseDecoderTests`. It
  proves the exact four-field preparation response decodes through
  `AccountDeletionPreparationReceipt` and cannot decode through the stricter
  accepted-deletion receipt. `AccountDeletionIntakeWorkflowTests` separately
  proves prepare, exact transition-context verification, prepared-marker
  persistence, intake-marker persistence, commit, and accepted-result context
  verification in that order. It verifies that stale preparation context or
  either marker failure short-circuits before commit with the persistence error,
  stale commit context retains `signOutSessionChanged`, and a stale definitive
  legacy or prepared-v2 failure cannot clear the intent or enter recovery
  classification. See the
  [preparation contract and integration checklist](../../apps/ios/Merian/Core/Network/README.md#preparation-receipt-contract).
  These source and simulator regressions do not replace authorized real-session
  testing.
- Release evidence must separately exercise the chosen older-binary control.
  Either an old client follows a clear enforced-update path back to in-app
  deletion, or an independent server fallback durably delivers Apple's manual
  instructions despite that client ignoring the new response field. App Store
  availability of the supporting build is not evidence for this gate.
- `scripts/monitor_account_deletion_health_test.ts` proves strict aggregate
  parsing/invariants, threshold ordering, cron/configuration and orphan
  criticals, retry/expired-lease warnings, fail policy, and identity-free
  operator recovery guidance, including critical severity when configuration is
  false. It also proves strict recovery-health parsing, the exact named
  `PGRST202`-only additive compatibility boundary with explicit
  `not_deployed`/null evidence, expired-unacknowledged criticals, eight-per-job
  warning, cardinality-invariant failure, and combined summary status. The
  migration contract statically locks the Vault-first, NULL-only selection
  order. `resolve_deployed_health_monitor_modes_test.ts` separately proves that
  both recovery migrations and both hosted smokes are required at one ancestor
  SHA with a successful `main` production deploy job. A sole `completed/skipped`
  deploy job is conclusive nondeployment regardless of why it was skipped, so
  the resolver ignores that green run and continues to older workflow history.
  Missing, duplicate, incomplete, cancelled, and failed deploy-job states remain
  fail-closed; malformed API/history evidence does too. The 2026-09-19 UTC
  deadline selects `required` without retained Actions evidence. Workflow
  security checks keep actions immutable, permissions minimal, mode resolution
  ahead of Supabase credential loading, and secrets step-scoped.
- `_tests/publicSchemaSecurityMigrationContract.test.ts` and
  `tests/public_schema_security.sql` lock every migration-created public table's
  effective RLS, deny-by-default global/schema ACLs, PostgreSQL 17 privilege
  coverage, future transaction-control rules, replay-safe timeout setup/reset,
  reaction-table grants, valid schema-qualified string-function syntax, and the
  complete valid/ready leading-index inventory for user foreign keys.

Run the pgTAP fixture only against the disposable local stack. It inserts and
deletes Auth fixtures inside a transaction and rolls everything back. Source and
catalog success do not replace the physical-device kill matrix: terminate before
intake, after server commit with the response dropped, after Auth sign-out,
after the SwiftData commit but before preferences cleanup, after verified
preferences/runtime reset, after acknowledgement, and after Keychain removal.
Repeat with no cached Auth session and confirm public capability recovery
converges without restoring an account or exposing an identity.

Owned scan-image recovery has five complementary boundaries:

- `repair-scan-image/validation_test.ts` accepts one canonical durable source
  and one owner staging key, then rejects an unrelated host, avatar/nested/query
  source variants, traversal/nested/non-image staging keys, and a key outside
  the exact authenticated owner prefix.
- `repair-scan-image/{db,worker}_test.ts` proves inspection never touches R2 for
  an unreferenced URL, identifies a referenced 404 as missing, checks the old
  and restored objects before promotion, returns atomic update counts,
  reconstructs committed success after a lost response, and preserves a promoted
  object on ambiguous persistence. Cleanup requires a returned rejection plus
  fresh proof that the source remains referenced and the replacement does not.
- `_tests/migrationMediaContract.test.ts` statically requires exact recursive
  replacement across scan arrays, captured-media JSON, normalized assets, and
  owner Explore snapshots plus the service-only grant/allowlist boundary.
- `tests/scan_image_repair_security.sql` executes one transaction against the
  disposable catalog and proves media order preservation, exact JSON string
  replacement without substring damage, normalized storage-key repair, and
  atomic Explore snapshot repair plus health-state reset.
- iOS `Core/Data/Images/LocalImageLoaderTests` covers safe local filename
  compatibility, configured-root-first rescue-store lookup and scan-ID mapping,
  constrained timestamp grouping, and unsafe/unrelated URL rejection. Its
  recovery-evidence extension adds cross-page direct-filename reservation and
  cached/in-flight invalidation. `LocalScanMediaRecoveryRevisionTests` covers
  targeted change streams, aliases, group eviction, and monotonic reset.
  `CloudScanImageRepairActorTests` owns the exact injected client workflow,
  canonical in-flight duplicate fence, and evidence-loss/verified-retry cases.
  `ImageLoadingArchitectureTests` owns declaration relocation, live-effect
  containment, downsampler test ownership, retired Utilities paths, and the
  production line ceiling. `ScanImageCloudEndpointTests` owns authenticated
  inspection/repair payloads and response projection;
  `MediaStorageAPIModelsTests` owns wire decoding. The
  [media storage matrix](../../apps/ios/Merian/Core/Network/README.md#media-storage-and-upload-verification)
  adds signing, signed PUT, transport, and workflow integration coverage.

Do not replace the timestamp tests with a nearest-file assertion. Test fixtures
must cover exact media-count matching, the 60-second one-way window, a
three-second candidate margin, contiguous `_additional_N` roles, direct/rescue
precedence, and one-to-one file use. A local render is not enough: production
acceptance separately verifies the durable object and both Scan Library and
Explore metadata after repair.

Explore media quarantine has four complementary boundaries:

- `reconcile-explore-media-health/worker_test.ts` proves direct primary `404`,
  retryable `5xx`, distinct auxiliary poster checking without hiding a healthy
  video, and one recorded result per live lease.
- `ExploreMediaIncidentEndpointTests.testExploreMediaIncidentsAcceptsLegacyEmptyArrayAtNetworkBoundary`
  proves the actual iOS network method maps the older deployed direct `[]`
  response to a valid empty incident list. The hosted critical-result validator
  requires this exact case in addition to typed canonical/legacy decoding and
  malformed-success rejection.
- `_tests/exploreMediaQuarantineMigrationContract.test.ts` locks independent
  author/system state, canonical projection gates, two spaced confirmations,
  service/owner ACLs, notification lifecycle, in-app-only restoration, repair
  reset, and snapshot health continuity.
- `tests/explore_media_quarantine_security.sql` runs the complete healthy →
  degraded → quarantined → degraded → healthy state path against disposable
  Postgres. It proves partial omission, all-surface canonical hiding,
  preservation of publication intent, continuity across media snapshot refresh,
  automatic republish after repair, notification replacement, and
  private/service authorization.
- The iOS target build plus notification/library tests must cover decoding both
  new notification types, owner incident DTOs, missing navigation to Scan
  Library, restored navigation to post detail, persistent banner copy, refresh
  after repair, and explicit scan-deletion cascade warning.

Never make a test pass by updating health directly to healthy in production.
Fixtures may drive direct states transactionally, but staging acceptance must
create/delete controlled R2 objects and observe the two leased origin checks.
The release matrix is in
[Explore Media Health and Quarantine](../backend-and-data/12-explore-media-health-and-quarantine.md).

Incremental species-count maintenance has two complementary checks:

- `_tests/speciesCountTriggerMigrationContract.test.ts` statically requires the
  explicit whole-cutover transaction around `LOCK TABLE`, private composite
  ledger, its reverse foreign-key index, RLS/revocations, empty-search-path
  definer routines, ordered user locks, and four statement-level
  transition-table triggers. It rejects any new `COUNT(DISTINCT ...)`,
  `FOR EACH ROW`, or early-commit path in the replacement migration.
- `tests/species_count_trigger_security.sql` runs on the migrated catalog. It
  checks trigger shape and transition aliases, legacy-routine removal, private
  ACLs, and exact ledger/projection behavior across bulk insert, no-op unrelated
  update, simultaneous OLD/NEW changes, last-duplicate removal, and bulk delete.
  It rejects a live-owner ledger underflow and forces the deferred dictionary
  constraint by its schema-qualified `internal` name after an
  `ON DELETE SET NULL` transition. The intentionally corrupted projection before
  the unrelated update is a regression sentinel: the value must remain
  untouched, proving that routine updates do not hide a full-history recount.

Both are wired into `make validate-supabase-migrations`,
`make test-supabase-privileged-routines`, and the deploy workflow. Run the
database file only against the disposable local stack; it writes fixtures inside
a transaction and rolls them back.

Provider-flexibility characterization uses `_shared/gemini_test.ts` for the
installed SDK transport and `_shared/biology_test.ts` for the three actual
species-content helpers. Both intercept HTTP with synthetic fixtures; the
focused tests run without runtime network permission. The helper suite covers
task/model/configuration forwarding, lookalike normalization, optional usage,
null-user service attribution, and failure propagation without retries. It does
not replace handler lifecycle, service-claim, or disposable-database tests. The
[Slice 1 baseline](../rfcs/identification-foundation-baseline.md#4-test-coverage-and-extraction-gaps)
distinguishes executable coverage from source-string assertions and assigns the
remaining request/lifecycle checks to their extraction slices.

Slice 2 adds `_shared/ai/ai_test.ts`, which exercises the real description
request builder, fixed registry, and Gemini adapter through intercepted SDK
HTTP. It verifies exact Flash/Pro settings/schema, unsupported binding
rejection, attempt snapshots, response/usage decoding, timeout behavior, and no
second invocation. `identify-describe/provider.test.ts` runs the real handler
with a test-only adapter and database doubles through quota,
compatibility-ledger, and owner-persistence helpers. It covers saved replay,
consent denial, unused-quota refund, charged failure, refusal, invalid output,
successful saving with usage, and ambiguous persistence. Both run without
network permission; database concurrency/catalog and hosted qualification remain
separate gates.

Slice 3 extends the same SDK interception suite with ten primary input cases on
both tiers: main description, single/multiple stills, audio-only, combined
media, five snapshots, accepted partial snapshots, companion audio, and
positional/unknown lineage. Assertions compare actual native prompt, schema,
generation settings, media parts/order, safety projection, and invocation timing
facts. `identify-multimodal/provider.test.ts` runs the actual primary handler
and preprocessing with database doubles. It covers admission and setup/commit
failure, charged/refused/invalid output, metered service replay, usage and
timing, uncertain persistence, and foreground cancellation followed by durable
completion and replay without another provider call. These tests also run
without network permission; they do not establish database concurrency, hosted
recovery, real model quality, or full-flow performance.

Primary invocation accounting adds `_shared/ai/identificationUsage_test.ts`,
`_tests/identificationInvocationAccountingMigrationContract.test.ts`, and
`tests/identification_invocation_accounting.sql`. These cover atomic quota and
witness admission, duplicate dispatch fencing, all provider outcomes, missing
reports, immutable completion, native pricing eligibility and tariff boundaries,
scan-writer deduplication, and account deletion.
`_tests/identificationInvocationConcurrencyDb.test.ts` also races duplicate
commitments and completion against account deletion. Provider bodies and errors
never enter the durable usage projection. These checks use synthetic inputs and
a disposable local database; they do not rerun or replace the existing model
benchmark.

Slice 4 adds sixteen intercepted SDK request cases for legacy image/audio
profiles across both models and tiers, including independent model/tier
selection, explicit image safety settings, and first-part text fallback.
`_shared/ai/compatibility_test.ts` exercises the real `identify` and
`audio-spec` handlers with synthetic adapters, database doubles, and intercepted
storage. It covers consent, setup/commit failures, charged provider failures,
refusals, media promotion, unsafe-image moderation, owner persistence, usage,
stored replay, inline redaction, staged replay-payload reconstruction, uncertain
writes, and the existing success after proven insertion when finalization fails.
It also verifies that optional compatibility telemetry reports native provider
duration for image, audio, and description routes. No live provider or database
is involved; candidate database/catalog/concurrency and hosted checks remain
separate.

Slice 5 extends `_shared/biology_test.ts` to all content tasks on Flash and Pro,
including the exact generation options, locale/taxonomy grounding, legacy
non-STOP JSON behavior, absence of first-part fallback, normalization, and
optional usage. `_shared/ai/content_test.ts` exercises actual `enrich-scan`,
group-tag quota, and public-worker lifecycles with deterministic adapter and DB
dependencies. It verifies cache exits, task/permission/model agreement,
setup/commit refunds, charged failures, user/service usage and bounded metadata,
public response exclusion, preview and claim bounds, and worker concurrency of
two. Coalescing tests cover both a waiter blocked on a cache write and failed
leaders whose waiters must pass fresh admission before a retry. Single-caller
failures also prove rejected in-flight promises remain handled without waiters.
The deployment-graph assertion now includes both content callers as transitive
consumers of the shared adapter's Identify contract. These checks make no live
provider calls and do not establish database claim/catalog/concurrency behavior.

Slice 6 removes the unused direct content wrapper and expands the SDK/dispatch
allowlist to Functions and tooling, including the evaluator's live-call guard
and the local benchmark's denied-network guard. A held primary-handler test
retires the identity after commitment, then checks that the existing
post-provider profile fence prevents scan insertion/completion while retaining
charged failure handling. `services/supabase/scripts/benchmark_ai_boundary.ts`
compares cached native SDK requests with shared preparation/invocation using
synthetic inputs, warm-up, alternating paired order, exact body/draft
comparison, and one intercepted call. Run it with `--deny-net` using the command
in the
[Slice 6 evidence record](../rfcs/identification-foundation-verification.md),
which also records full disposable catalog/concurrency validation and the
exact-SHA, hosted/device, and product-timing gates remaining at that checkpoint.
The later
[deployment record](../release-evidence/provider-flexibility-deployment-2026-09-21.md)
records the successful candidate/deployment and owner-reported manual
acceptance, with the remaining CI observation stated separately. The benchmark
is tooling-only and is discovered by the existing recursive tooling type/lint
gate.

The [app measurement slice](./21-identification-app-measurement.md) adds
`IdentificationBenchmarkRecordTests` and executor failure-path coverage for
bounded headers, old/missing metadata, replays, null usage, content exclusion
and the final test host's embedded source provenance. The project-resource gate
requires the processed Info.plist input that orders provenance stamping after
plist generation. Root-discovered `identification_app_observation_test.ts`
checks the backend-to-observer projection, unknown/replay costs, reviewed-price
requirements, overlapping timing semantics and bounded log-line decoding.
`generate_identification_deployment_identity_test.ts` enforces the generated
runtime dependency fingerprint. These local checks make no live provider calls;
the first two-photo benchmark retains its original unmeasured metadata.

The disabled audio-comparison backend adds
`identify-multimodal/comparison/assignment_test.ts` and comparison cases in the
existing `provider.test.ts`. Candidate validation explicitly checks and runs
both. They exercise fixed-table/config/owner/expiry/body validation, reserved-ID
and service-replay rejection before side effects, exact media/settings binding,
reopened-attempt and non-Pro refunds before ingestion, fresh durable receipts,
and exclusion of failed/replayed results. Media and provider/database responses
are synthetic. `generate_audio_comparison_plan_test.ts` keeps the server and
native tables identical to their immutable preparation and checks all twelve
reserved native scan identities against the server derivation;
`identification_audio_comparison_test.ts` continues to test DSP bounds and
equivalence. See the
[assignment record](../rfcs/identification-audio-comparison-assignment-2026-09-23.md)
for the backend checkpoint.

The separate offline audio uncertainty slice adds the root-discovered
`identification_audio_uncertainty_test.ts`: actual V2 request parity, the exact
instruction delta, design drift rejection, current DSP format validation, all 36
prospective assignments and repeated request hashes. The existing isolated
evaluator suite registers
`identification_evaluation/testing/audioPromptPacketTests.ts` for frozen
source/review/reference bindings, retention, tampering, unsafe permissions,
symlinks/hardlinks, added context, reused outputs and CLI network/environment
denial. These checks are synthetic mechanics only. The
[evaluation tooling guide](../../services/supabase/scripts/identification_evaluation/README.md#offline-audio-uncertainty-prompt-preparation)
owns the offline command. Slice 2 adds the default-off server/native prompt
lane: `promptAssignment_test.ts` and handler tests exercise owner/block/window,
reserved IDs, exact media/request/policy hashes, Pro first-attempt admission,
refunds and ordinary-route parity. The candidate workflow explicitly includes
the new assignment test. `generate_audio_prompt_comparison_plan_test.ts`
compares all 36 backend/native bindings to immutable preparation. Native
capture, pipeline and Debug replay tests run against both lane types; prompt
finalization additionally checks all four subject states, confidence and private
name hashes. `identification_audio_prompt_observation_test.ts` and the isolated
runner test exercise complete 120-second admission, malformed/mixed proof,
provisional agreement, private exclusive output and historical DSP
compatibility. Tests use synthetic media/results and provide no acoustic quality
evidence. No prompt-comparison lane is active. Slice 3 adds
`control_audio_prompt_comparison_test.ts` and its fake-CLI shell test for the
separate private configuration, all 36 slots across three selected blocks,
replacement refusal and independently verified cleanup. The isolated evaluator
suite registers `testing/audioPromptExecutionTests.ts` for clean-source/pricing
freeze, all 36 ordered observations, asset tampering and link rejection, fresh
boolean-only operator preflight, unknown claims, terminal exclusions, immutable
results and cleanup ordering between blocks. These use synthetic metadata and
zero provider requests. Actual clean app/backend bindings, exact-SHA candidate
validation, named deployment/activation and paid observations remain separate
execution requirements.

The isolated evaluator also registers `testing/audioPromptContinuationTests.ts`
for the explicit expired-between-trials amendment. Synthetic receipts exercise
preservation of a closed original prefix, separate tooling/app identities, exact
remaining-slot order, original evidence drift and future-slot artifacts,
review/window/owner-witness rejection, exclusive claim races, terminal uncertain
or invalid observations, block cleanup, and read-only locking of the original.
The v2 review pins current deployment provenance independently of the original
deployment SHA while retaining the same runtime bundle. Tests reject wrong or
missing v2 revisions and preserve strict v1 packet shapes and deployment
binding. These tests make no provider requests. A combined evidence report keeps
segments distinct and requires all 36 admitted first attempts, known required
measurements and cleanup before screening; it does not authorize promotion. The
[continuation contract](../../services/supabase/scripts/identification_evaluation/README.md#explicit-continuation-after-an-expired-between-trial-pause)
and canonical runbook govern separately approved live amendments.

`testing/audioPromptSuccessorTests.ts` covers the separately versioned
successor: the closed 17+2 prefix and remaining 20–36 order, legacy terminal
behavior, predecessor/report bindings, incorrect
approval/deployment/window/witness, unknown measurements, missing or premature
cleanup, future artifacts, hard links and symlinks, exclusive preparation/claim
races, read-only parent locks, terminal excluded attempts, recovery after
predecessor drift and create-only external reports. The same isolated evaluator
suite discovers these synthetic cases; they grant no network or environment
access and make no provider requests. The
[successor procedure](../backend-and-data/06-supabase-deployment-runbook.md#continue-after-a-second-between-trial-expiry)
requires separately authorized live windows.

The subsequent
[app integration](../rfcs/identification-audio-comparison-app-integration-2026-09-23.md)
adds `IdentificationComparisonCaptureTests` and
`InferenceAudioComparisonPipelineTests` for exact receipt adoption, live-owner
revalidation, duplicate queue/saved IDs, typed persistence outcomes, fenced
publication, queue finalization, cancellation and first-render proof. The root
`identification_audio_comparison_observation_test.ts` covers complete-window
admission, exact logged JSON hashing, malformed/duplicate/missing boundaries and
privacy projection. The existing isolated evaluator test covers bounded private
file reads and exclusive output creation with network/environment access denied.
These checks use synthetic inputs and make no provider calls. Hosted deployment,
activation and paid observations remain separate release operations.

`control_audio_comparison_test.ts` covers the reusable workflow's bounded
configuration lifecycle, malformed inventories, owner/runtime compatibility,
expiry, idempotency, mismatched replacements, ambiguous activation cleanup and
redacted failure evidence. `control_audio_comparison_cli_test.sh` runs the
actual controller with a local fake CLI to verify the isolated template's
set-only subprocess environment transport, child environment isolation, private
evidence permissions, activation/deactivation and suppression of upstream
output. Both are discovered by the complete Supabase tooling gate and make no
network or provider requests. Workflow guards preserve current-main, Production,
the shared deployment lock, candidate validation and actual deployed-source
evidence. These tests cannot prove atomic list/delete against an out-of-workflow
operator or cleanup after runner loss; the
[operator recovery procedure](../backend-and-data/06-supabase-deployment-runbook.md#audio-comparison-activation-hold)
and runtime expiry own those boundaries.

Identification evaluation Slice 1 is tooling-only. The root-discovered
`identification_evaluation_contract_test.ts` and
`identification_evaluation_scoring_test.ts` import the complete
`scripts/identification_evaluation/` module graph. They execute with network and
environment access denied in the focused command from the
[evaluation tooling guide](../../services/supabase/scripts/identification_evaluation/README.md).
Coverage includes six input groups, ordered frames and included WAV audio,
reference/permission assertions, split and duplicate rejection, ground-truth
isolation, corpus/evidence fingerprints, unsupported specificity, confident
false biological answers, failure-inclusive denominators, and zero-denominator
handling. The tests use twelve synthetic records with hand-worked scores; they
do not verify real asset bytes, biological labels, live Gemini quality, cost, or
app latency.

Evaluation Slice 2 adds `_shared/identify/normalizeIdentification_test.ts` and
the root-discovered `identification_evaluation_normalization_test.ts`. They
exercise the actual shared normalizer with all runtime permissions denied, cover
both tiers and all six input forms, and preserve strict draft rejection,
pet/name normalization, processed-material demotion, acoustic precedence,
location availability, and the diagnostic candidate boundary. Domain candidates
and absent life stage remain distinct from the client projection. The actual
multimodal handler suite also checks cached dictionary hydration, both tiers at
0.98/0.99, and invalid hydrated output failing before persistence. Existing
admission, retry, refusal, and replay tests remain in that suite. These
synthetic checks prove code behavior; the live baseline remains a later slice in
the [evaluation SRD](../rfcs/identification-evaluation-srd.md).

Evaluation Slice 3 adds `identification_evaluation_run_contract_test.ts` and the
isolated `identification_evaluation_runner_test.ts`. The tooling gate explicitly
denies network/environment for standard tests and gives the filesystem suite
writes only in a disposable private directory. Repository reads and a `git`
child support the actual CLI's source fingerprint; `deno`/`ln` children exercise
locking and link rejection. Coverage includes all-input preflight,
metadata/hash/symlink rejection, complete frame/WAV lineage,
credential/readiness/pricing binding, conservative call/spend guards, missing
usage, durable-claim crash boundaries, cross-process locking, immutable resume,
bounded artifacts, report regeneration and comparison compatibility. Paired
bootstrap and Wilson intervals have synthetic hand-checked examples; repeats are
not pooled. The shared pure native-parameter extraction retains the existing SDK
interception, single-invocation and handler suites. Import and request
preparation run with every permission denied. The tooling README owns CLI
permissions and the external corpus/run directory contract.

Exploratory automation adds `identification_evaluation_exploratory_test.ts` for
separate real/synthetic schema admission, single-reviewer eligibility,
provisional and null reference isolation, strict stage/call limits and existing
live key/pricing/readiness/retention binding. The isolated filesystem suite
exercises the actual `demo-exploratory`, `preflight`, `report` and rejected
`compare` CLI paths, then proves no-cost preparation creates no claims, replay
adds no calls, and saved reports regenerate without media. Both suites deny
network and environment; their evidence establishes mechanics, not biological
accuracy.

`run_openai_evaluation_cli_test.sh` exercises the local OpenAI launcher with a
pseudo-terminal and a local fake executable. It verifies hidden input, private
exclusive fingerprint creation, refusal without a terminal, preflight before key
entry, narrow child permissions, removal of unrelated credentials/overrides, and
suppression of private child output on failure. The single-session cases verify
one hidden prompt across both ordered OpenAI profiles, real Deno admission,
rejection of mixed providers and invalid run IDs, and stopping after a nonzero
exit, exit-zero controller stop, missing completion/state, plan mutation or
interruption. No key is persisted and no failed invocation is retried. The
tooling gate discovers this shell test; it makes no provider calls.

Alternative-provider evaluation adds `_shared/ai/openai_test.ts` to the
candidate workflow with network/environment denied, plus the root-discovered
`identification_evaluation_openai_test.ts` and a provider demo in the isolated
runner suite. These cover fixed-origin single-call transport, ordered photo/text
projection, whole-observation rejection, strict common schema decoding,
refusals, partial/oversized output, usage accounting, provider-specific approval
and unqualified confidence. The existing Gemini and handler suites preserve
production parity. The
[provider guide](./22-alternative-identification-provider.md) separates these
synthetic checks from an authorized live comparison and later production
rollout.

Provider optimization Slice 1 adds the root-discovered
`identification_evaluation_measurement_test.ts` and isolated
`identification_evaluation/testing/measurementRunnerTests.ts`. They cover v1
compatibility, canonical/synonym ambiguity, unmapped subject assessment,
unsupported specificity, cache-read/write and reasoning accounting, fixed-case
cost totals, arithmetic medians, missing measurements, versioned crash recovery,
immutable taxonomy and the actual `demo-measurement` / `compare-exploratory`
commands. Native OpenAI tests cover absent/invalid cache-write counters. These
checks use synthetic records and denied network/environment access; they do not
establish biological accuracy, explanation quality, cache isolation or a
production qualification verdict.

Provider optimization Slice 2 adds isolated
`identification_evaluation/testing/experimentRunnerTests.ts`. It verifies frozen
profile fingerprints and native request parity, complete-input rejection,
standalone/forged-control rejection, allocation bounds, all reservation/claim/
result/settlement crash points, settlement idempotence, sticky stops across
runs/restarts, configuration drift, journal tampering, deadline settlement and
parallel-controller exclusion. Controlled reports are exercised with synthetic
live-shaped records under denied network/environment access, including
regeneration without media and distinct-provider cost eligibility. The actual
`demo-experiment` / `experiment-preflight` / `experiment-report` commands are
covered. The local OpenAI launcher suite additionally checks controlled-run
selection, pre-key provider rejection and real Deno permission admission with a
fake transport. These checks perform no paid provider requests.

The retained concise-candidate implementation adds
`identification_evaluation_explanation_test.ts` and isolated
`identification_evaluation/testing/candidateRunnerTests.ts`. These verify
baseline/control/candidate native parity, distinct prompt versions,
complete-input rejection, bounded ratings and calibration, local capability and
origin checks, escaped text and no cached response, v1/v2 rejection of new
identities, cache/read/write stops, missing/failed review, durable settlement
before review interruption and report regeneration without private content. The
v3 delegated-review checks additionally prove null human calibration, explicit
delegation and assistant provenance, rejection of owner/synthetic substitution,
unchanged stop rules, and AI-specific reports that never claim independent human
validation. The actual `demo-candidate` workflow and per-run reports are
exercised. Screening tests require complete assessments, latency/cost thresholds
and no new quality fault even when the baseline already has a different fault.
Launcher tests verify candidate-only loopback/opener grants with synthetic keys
and no provider requests. Actual loopback lifecycle checks cover saving,
cancellation, opener failure and timeout without aborting an already closed
server. These tests do not establish AI assessor accuracy, actual owner
calibration, live account cache behavior or production qualification.

These remain regression tests for the closed concise experiment. The
[current optimization plan](../rfcs/identification-optimization-preserving-results-2026-09-27.md)
preserves current explanations and begins with an offline bottleneck audit.
Keeping these tests does not schedule another paid comparison or owner practice
exercise. Future changes use the relevant affected-surface gates and a bounded,
separately specified comparison only when new model evidence is needed.

Authoritative AI quota and entitlement security has four complementary base
checks:

- `_shared/entitlement_test.ts` proves paid, complimentary, pre-cutover trial,
  expired, and free resolution; dual-mode protocol 2–3 enforcement/internal
  replay bypass; database errors and missing rows failing closed; and absence of
  isolate-local reuse.
- `_shared/aiQuota_test.ts` locks UUID request-key validation, trusted proxy
  address selection, daily-rotating/domain-separated HMAC behavior, optional
  server-key fallback, weak explicit-secret failure, fail-closed commit, and
  per-attempt fencing-token propagation. `_shared/audioModeration_test.ts`
  additionally proves cache hits refund while provider attempts commit the
  database-selected model before dispatch.
- `_tests/aiQuotaCoverage.test.ts` inventories every direct provider-dispatch
  file and every public paid-model route, including transitive Explore/Community
  audio-publication callers, their exact operation, model-policy propagation,
  settlement ordering, removal of the public dictionary model fallback,
  quota-guarded group-tag calls, attempt-specific server replay keys, and
  absence of webhook cache invalidation.
- `_tests/aiQuotaMigrationContract.test.ts` statically locks the private schema,
  API-role revocations, atomic conditional UPSERT, idempotency/refund semantics,
  lease fencing and stale cleanup, service-only grants, and complete 30-row
  policy matrix. It also locks the exact schema-qualified
  `hashtextextended(text, bigint)` advisory-lock call so migration replay cannot
  hide a misspelled routine or incorrectly typed seed.
  `tests/ai_quota_security.sql` then exercises the migrated catalog and actual
  reservation/replay/limit/refund/failed-retry/stale-lease/fencing/version
  transitions.

The complimentary extension adds three required layers:

- `_tests/complimentaryProScansMigrationContract.test.ts` locks the private
  fixed-grant ledger, derived balances, protocol/mode atomicity, user-first lock
  order, completion and terminal trigger fences, quota-versus-credit
  independence, paid preservation, Ghost merge cap, functional database gates,
  admin aggregates, recovery callers, and privileged routine catalog.
- `_tests/complimentaryScansConcurrencyDb.test.ts` overlaps three real
  reservation transactions behind one user lock and proves that the fourth
  compatible scan resolves to the separate Flash fallback without a fourth hold.
  A missing local database is an explicit skip and cannot count as acceptance.
- `tests/complimentary_pro_scans_security.sql` exercises ACLs, three holds,
  replay linkage, fourth-scan Flash and daily separation, Pro-only rejection,
  durable and valid non-biological consumption, terminal release, ambiguous
  retention, purchase-before-completion, paid-credit preservation, direct
  completion/terminal bypass rejection, merge deduplication/cap, and monotonic
  versions against the migrated catalog.

On iOS, `EntitlementManagerTests.swift` covers launch verification, account and
snapshot validation, active-hold-versus-startable capacity, failed-verification
locking, paid-offline preservation, stale-version rejection, and the critical
cold-launch rule: stored scan metadata is buffered until `get_my_entitlement()`
establishes the current baseline, then cannot restore a newer exhausted balance.
Network, UsageManager, AI persistence, Capture, Results, Settings, paywall,
Profile, and Explore suites cover protocol headers, Flash reconciliation,
optional historical envelopes, third-result persistence, countdowns/exhaustion,
Pro-only modes, and paid-only badges. See the normative
[`complimentary scan contract`](../backend-and-data/18-complimentary-pro-scans.md#verification-map).

The reusable candidate gate applies all migrations to a disposable database and
runs `bash services/supabase/scripts/test_database_catalogs.sh`. That gate
discovers every `services/supabase/tests/*.sql` fixture, rejects an empty suite,
and prevents a new catalog contract from being omitted by a selected CI list.
When the aggregate run fails, it reruns only pg_prove's failed repository
fixtures to surface isolated PostgreSQL diagnostics, then still exits nonzero;
an isolated pass is ordering/shared-state evidence, not a recovered candidate.
Do not replace executable catalog coverage with source inspection alone.

Focused source-inspection lanes have a separate Deno permission contract. Every
repository root read through an explicit filesystem API must appear in that
lane's narrow `--allow-read` list, even when the test module itself loads
successfully. The focused DwC-A lane therefore includes `supabase/functions`,
`supabase/migrations`, `supabase/scripts`, `supabase/tests`, `../apps/ios`, and
`../.github/workflows` from the workflow's `services` working directory.
`services/supabase/scripts/tooling_gate_test.ts` fails earlier if the
scan-finalization/DwC-A contract remains selected while its catalog-fixture or
iOS source root is removed. A permission failure after some tests pass is still
a failed lane and must not be reported as exact-SHA release evidence.

Public species-observation stats have layered resource-abuse coverage:

- `_shared/clientAddress_test.ts` locks right-most trusted proxy selection,
  daily rotation, purpose separation, and strong server-key failure behavior.
- `_shared/mediaBudgets_test.ts` proves declared and chunked request/provider
  bodies are rejected before crossing their byte budgets.
- `species-observation-stats/db.test.ts` proves canonical RFC UUID versions
  1...8 and UUID/name binding are accepted before provider work, exact taxon
  misses are negatively cached, non-owners dispatch no provider calls, every
  fetch receives an abort signal, provider bodies are stream-bounded, failed
  empty populations resolve `unavailable` instead of `partial`, and failed
  database finalization is not retried with downgraded cache state.
- `species-observation-stats/security.test.ts` locks the pre-auth IP budget,
  stable HTTP mapping for database rate/identity denials, cache-race claim
  responses, and finalization token forwarding.
- `_tests/speciesObservationStatsCoverage.test.ts` prevents deletion of
  dictionary binding, rate/lease RPCs, request/response body caps, deadlines, or
  the public route's replacement security boundary. It also prevents successful
  identity-independent responses from regaining per-Authorization cache
  fragmentation.
- `_tests/speciesObservationStatsMigrationContract.test.ts` statically locks
  private counters, user/IP/global limits, service-only ACLs, negative TTLs,
  lease duration, cache-race closure, token fencing, and stale-positive
  preservation on an unavailable refresh.
- `tests/species_observation_stats_security.sql` executes pre-auth IP and
  verified-user accounting/denial, canonical denial with retained rate usage,
  concurrent claim suppression, expired-generation replacement, stale-token
  rejection, atomic cache/taxon finalization, exact 24-hour negative caching,
  failed-refresh stale-positive retention, and effective API-role ACLs against
  the fully migrated catalog.

`SpeciesObservationStatsEndpointTests`, `SpeciesDictionaryNetworkEndpointTests`,
and `SpeciesDictionaryResponseValidatorTests` additionally prove the iOS request
rejects malformed UUIDs, empty/overlong names, legacy schemas, and response
identity mismatches before dispatch or memoization, as appropriate. The separate
`SpeciesDictionaryResponseCacheTests` owns clock-injected expiry,
alias-capacity, and reset behavior.

Owner-level pgTAP fixtures must first create a matching transactional
`auth.users` fixture. That insert fires `handle_new_user()` and may already
create `public.users`, so customization uses a trigger-aware
`ON CONFLICT (id) DO UPDATE` or updates the exact profile instead of issuing a
second plain insert. Supply a deterministic, unique `public_username` accepted
by `public.is_valid_public_username(...)`, a non-empty `public_author_name`, and
a CHECK-valid `public_identity_source`, in addition to the fields relevant to
the behavior under test. Usernames are currently 3–24 lowercase characters,
start with a letter, end with an alphanumeric character, contain no `__`, and
cannot be reserved. Keep fixtures transactional; never drop or weaken the Auth
FK or another production constraint to accommodate stale test data.

Public-username reservation has explicit cross-layer coverage:

- `update-public-username/validation_test.ts` and
  `_tests/updatePublicUsername.test.ts` cover normalized Edge decisions,
  protected roles, exact product-role combinations in both directions, and
  allowed non-prefix community handles.
- `_tests/publicUsernamePolicyMigrationContract.test.ts` parses the PostgreSQL,
  Edge, and iOS policy groups, requires sorted duplicate-free parity, locks the
  deterministic existing-profile repair, and forbids rewriting historical
  mention tokens.
- `_tests/exploreIdentityDb.test.ts` exercises current validator behavior and
  the historical mention-token/current-profile split on disposable PostgreSQL.
- `tests/public_username_policy_security.sql` verifies the immutable catalog
  function, both validated CHECK constraints, representative allowed/denied
  values, and an actual rejected profile update.

Run the static migration suite and the complete discovered pgTAP catalog; a
passing TypeScript contract alone does not prove the PostgreSQL migration or
backfill. Mention snapshots enforce structural username shape but intentionally
do not inherit later reservation lists, because their token must continue to
match immutable comment text.

Identification latency has focused contract coverage at each boundary:

- `identify-multimodal/index.test.ts` source-locks the Free/Pro model mapping,
  generation configuration, one `generateContent` call, exact Gemini timer stop,
  privacy-safe latency event, awaited durability boundary, customer-safe
  `400 observation_rejected`, retryable `503 scan_persistence_failed`, and
  optional-only `EdgeRuntime.waitUntil` placement. It also locks the tentative
  focus-region prompt text assembled for a hinted still image.
- `_shared/identify/schema_test.ts` locks the image-only whole-frame
  primary-subject clauses, including the incidental-background biology example
  and non-authoritative focus-region rule. These prompt tests prove checked-in
  instruction composition and route wiring; they do not call Gemini or prove how
  the provider classifies a concrete photograph. The mixed image+audio branch
  continues to use its separate blended instruction and is not covered by the
  complete image-only policy.
- `_shared/identify/db_test.ts` locks duplicate-safe insertion followed by
  owner-scoped read-back. `_shared/scanRecovery_test.ts` locks the bounded
  non-media payload, derived privacy fields, cross-owner/UUID rejection, direct
  media-URL rejection, and delegation to the atomic recovery RPC.
  `dwcaDownloadAndScanFinalizationMigrationContract.test.ts` locks the shared
  current/rolling-compatibility claim and recovery generation lock, exact
  `replay_exhausted` allowlist, composite dead-letter/quota/media-lifecycle
  proof for `media_reconciliation_abandoned`, retention of exact failed and
  committed recovery authority across quota pruning, completion-last media
  finalization, strict compatibility audio deletion ordering, worker
  compare-before-complete behavior, strict atomic-setup RPC decoding, the
  parent-first DwC-A generation lock, and the revocable grant/cleanup protocol.
  `share-scan-to-explore/db_test.ts` locks repair-and-reload before media
  restoration and publication.
- `_tests/auth.test.ts` covers valid anonymous claims plus expired,
  malformed-issuer/audience/subject, and public service-role rejection. Internal
  replay continues to use its separate service-role/replay-user tests; never
  weaken that path to make public claims tests pass.
- `_tests/migrationMediaContract.test.ts` verifies that `begin_scan_ingestion`,
  `hydrate_identification_dictionary`, and `apply_or_stage_scan_context` are
  service-role-only and that deferred context is RLS-protected and merged at
  scan insert. `_shared/identify/latencyDb_test.ts` exercises the canonical
  `_shared/scanIngestionJobs.ts` setup client and verifies that it consumes the
  RPC's server-canonicalized upload-session ids, checksums, stage, and
  already-complete state. `dwca_download_and_scan_finalization_security.sql`
  exercises the same invariants against a fresh PostgreSQL catalog with pgTAP.
- `InferenceEndpointTransportTests` verifies pinned-session `OPTIONS`
  prewarming, idempotent inline request-body completion, and queue-owned
  15-second versus direct-caller 90-second Identify deadlines. It also locks the
  prewarm request's absent Auth/entitlement/content-type/body state and
  pre-dispatch owner cancellation; `DetachedWorkTests` proves cancellation
  reaches the detached preparation handle. `InferencePayloadBuilderTests`,
  `InferenceMediaPolicyTests`, and `InferenceRequestPolicyTests` lock the
  request-body, byte/WAV, account, object-owner, and conflict policies;
  `ScanEnrichmentEndpointTests` owns `/update-scan-context` construction.
  `ScanPublicationEndpointTests`, `ScanPublicationEndpointTransportTests`,
  `OwnedScanRecoveryPolicyTests`, and `ScanPublicationMediaRestorePolicyTests`
  own the publication, status-recovery, Ask/Field Chat, and restore-policy
  seams. Publication transport coverage also cancels a replayable request after
  its first dispatch and proves no second request is issued or noncanonical
  `URLError.cancelled` escapes the task-owned transport boundary. A second case
  enters owned-scan recovery through a handler-owned `404`, observes one
  `processing` status response, cancels before the 250 ms retry window expires,
  and requires canonical `CancellationError` with no second status request. The
  recovery architecture guard separately requires cancellation to be rechecked
  immediately after each successful status response, before its value is
  interpreted. Establish each first dispatch through a bounded `ContinuousClock`
  wait for the observable mock request, not a fixed number of `Task.yield()`
  calls: URLSession protocol scheduling is not coupled to executor-yield count
  on a loaded hosted simulator. Each case must assert its exact request count
  both immediately before cancellation and after the retry delay exits.
  `ExploreErrorFormatterTests` locks customer-facing Explore error translation;
  `ExploreSharedArchitectureTests` locks feature ownership; and
  `FieldChatViewModelStateTests` locks retryable still-syncing feedback.

Before production percentage increases, run a device/simulator lifecycle matrix
for slow WeatherKit, reverse geocoding, awards, Field trips, Wikipedia, and
GBIF. Primary cache-miss Wikipedia/GBIF resolution and scan persistence may
extend the server `post_gemini`/end-to-end interval because they are now part of
durable success; they must stay within the Edge/client timeout and be
rebaselined separately from response-to-first-render. Analytics, group tags,
candidate enrichment, awards, and Field trips must not delay the result.
Exercise queue durability rejection, inline request failure, connectivity loss,
app background during upload, termination/relaunch, duplicate live/background
completion, and the two-second upload fail-safe. Verify specifically that
releasing the body-upload hold does not release foreground inference ownership:
staged recovery media must wait until live success, failure, cancellation, or
app backgrounding resolves that ownership. After replacement B is registered, a
delayed body-sent callback carrying A must also leave B's recovery-upload hold
intact. Cancelling the current owner must release its hold synchronously before
its now-invalidated task exits. Run the same-scan overlap case with foreground
generation A replaced by B: `BackgroundDatabaseActorTests` must reject A's
fenced save, and `OfflineQueueManagerTests` must prove A can neither release B's
durable claim nor cancel B's retry slot or delete B's queued row.
`InferenceSessionLifecycleRecoveryTests` must prove that the lifecycle owner
atomically detaches and cancels task A and invalidates A's presentation UUID
before publishing the recovered result; `InferenceEngineTests` retains the
stable-facade integration proof that A cannot later commit over that recovered
UI state. Offline Sync must not re-read and cancel `engine.inferenceTask` after
the facade returns: a synchronous presentation observer could already have
installed replacement B. Exercise visual and nonvisual replacement at task
entry, after an awaited preflight operation, and immediately before provider
dispatch. Once A has been retired or B has replaced it, A must not issue a
provider request, emit failure telemetry, record a circuit-breaker failure,
trigger an error haptic, or publish an error placeholder. The terminal-error
cases in `InferenceLiveFailureCoordinatorTests` must also prove that a valid
current invocation can snapshot full ownership, perform synchronous queue
handoff, recheck ownership after re-entrant callbacks, and return its own error
action without reopening the stale-task window.

**Live-to-queue transport handoff regression matrix:** A test that throws
`URLError` from consent preflight, request construction, or another pre-dispatch
hook does not cover this boundary. At least one visual and one nonvisual case
must dispatch through `MockURLProtocol` or an equivalent URLSession-level seam,
then perform this ordering deliberately:

1. create and persist the exact queued row, job generation, and deferred-upload
   hold;
2. observe the first request at the transport boundary through a bounded
   rendezvous;
3. for path-loss cases, simulate `releaseAllForegroundInferenceClaims` while the
   request is still pending; for the black-hole timeout case, prove the path and
   exact durable owner remain active instead;
4. release the matching transient transport failure to the engine; and
5. allow durable retirement/replay work to settle without directly deleting
   process-local registries in test cleanup.

The assertions must prove the exact queued presentation ID, retained durable
row, released upload hold, eventually cleared foreground generation, `.queued`
Insight mode, no `SpeciesData`, no error haptic/circuit failure, and exactly one
live transport request. The `.timedOut` branch must begin with generation
metadata still present and retire it through the handoff itself. Only after
those preconditions are asserted does the test close background upload dispatch;
the transport-only fixture has no media and must not race an independent
empty-media quarantine. Request-policy and timing assertions must prove
queue-backed Identify carries the 15-second foreground bound, does not enter the
generic two-second replay or a 90-second deadline, and completes the post-error
queued handoff within 1.5 seconds. Separate controls must preserve the 90-second
window and **Network timeout** for a queue-less direct request and classify
**Analysis delayed / Scan saved** as an inference error placeholder for an
exhausted queue-backed server failure.
`testInferenceErrorPresentationRoleDoesNotDependOnDisplayCopy` separately proves
that this classification comes from `SpeciesData.presentationRole`, not the
localized title: arbitrary error copy remains an error, while result-role data
cannot become an error merely by sharing legacy fallback text. Finally, a
same-ID background/status completion must replace queued content, while a newer
scan fences the delayed error.

The current source implements this matrix with the gated
`queueBackedConnectivityFailuresUseQueuedPresentationForVisualAndNonVisual`,
`queueBackedAttemptRequiresForegroundGenerationForAllMedia`, which rejects a
durable scan ID without its exact queue-generation token before either pipeline
can start, the `InferenceEndpointTransportTests` request-count controls
`queueBackedIdentifyReturnsFirstTransportFailureWithoutInlineReplay` and
`queueLessIdentifyRetainsOneReviewedInlineTransportReplay`, the queue-less
engine presentation control, the server-failure separation test,
`retiredQueueOwnerStillPublishesQueuedAfterTransportSuccess`, and existing
background/replacement identity fences. The first engine case now retains the
owner for `.timedOut`, while the two network cases assert 15- and 90-second
request bounds respectively. All are exact protected cases in
`validate-ios-critical-test-results.sh`. The complete matrix remains a release
closure gate, not merely a compiled test; see the
[live scan connectivity handoff incident](../incidents/2026-08-live-scan-connectivity-handoff-gap.md).

The preceding pre-queue boundary has separate deterministic coverage.
`ScanAdmissionSessionReadinessTests` suspends first-launch bootstrap while an
import is waiting, then publishes the session and verifies admission readiness.
It also covers retry after setup failure, existing-session fast paths, prior
identity recovery fences, all non-bootstrap Auth transitions, SDK publication
ordering, cancellation, and account replacement. These tests also exercise
`requestImageImportEntryAdmission` to prove the picker is admitted only after
readiness and cancellation clears the busy state without an error toast. A
non-cooperative bootstrap cannot prevent caller cancellation or the five-second
readiness deadline from returning. The network integration architecture guard
requires readiness before lease acquisition so bootstrap cannot wait on its
caller's own account-work lease. These tests use synthetic identities and
injected effects; they do not contact hosted Auth or reproduce the
physical-device Photos permission dialog.

`testScanAdmissionPreviewUsesBoundedFailFastTransportPolicy` locks the exact
two-second policy and shared transport's disabled connectivity wait/absent
cache. `boundedDispatchUsesThePinnedSessionWithoutCaching` exercises the
caller-bound request deadline and no-cache override through the one injected
pinned session, while `boundedDispatchCancelsANonCompletingRequestAtItsDeadline`
proves the wall-clock deadline cancels a request that never produces a response.
`testScanAdmissionBridgeAllowsOnlyItsExactPinnedRPC` rejects a different raw RPC
route plus empty bearer and blank anon-key credentials without dispatch, and the
integration architecture guard requires the fixed bridge and disabled PostgREST
retry. `connectivityFailuresSelectQueueOnlyAdmission` locks every reviewed
offline/data-path URL code and the bounded underlying-error traversal;
`authenticationAndTrustFailuresRemainFailClosed` locks TLS/auth exclusions,
certificate-policy veto precedence over broad outer transport errors, and
fail-closed over-depth handling; and
`secureTransportFailuresUseOnlyDurableRecovery` locks the broader
post-durability secure-connection recovery boundary. Together the Core Data
Offline Sync cases cover the pure route policy without mutating process-wide
connectivity state. `automaticSingleCaptureFencesTheIdentifyTray` independently
locks the adjacent Shell presentation boundary: automatic single-capture
ownership hides `ActiveScanToolbar` before asynchronous admission begins,
admission recovery can reveal the retained staged media, and staged-review
capture continues to present **Identify** normally.
`requiredCropStateFencesCaptureChromeBeforePresentation` locks the distinct
pre-crop boundary: a required crop suppresses capture chrome even before
`imageToCrop` mounts the full-screen cover. The workflow source guard requires
`ImageCropperView` to keep Close and Delete in native `.topBarLeading` and
`.topBarTrailing` toolbar placements, with deterministic accessibility IDs, and
forbids manual top positioning from `GeometryProxy.safeAreaInsets.top` or
`.safeAreaPadding(.top, ...)`. It also forbids a workspace-owned black crop
shield or persistent transition flag and locks an accent-tinted, white-label
confirmation action. `exhaustedImageImportAdmissionBlocksBeforePickerAndCrop`
locks the import entry boundary: a valid exhausted preview receives the
prospective one-image Flash shape, opens the paywall, and leaves staging, crop
state, and the admission in-flight flag empty before `PhotosPicker` can be
presented. The external-import integration additionally requires the durable
inbox receipt to survive the same server denial without staging or crop.
`testConnectivityUnavailableAdmissionQueuesVisualAndNonVisualCaptureWithoutForegroundInference`
then drives an actual path-satisfied `.timedOut` preview through staged visual
and direct nonvisual submission and requires both durable rows, no foreground
generation, no analyzing Insight, no live engine processing, cleared staged
input, and a still-online path.
`testMalformedScanAdmissionPreviewRemainsFailClosed` proves an invalid server
shape preserves the fail-closed retry path. The pure connectivity policy and
pre-import boundary cases are in the exact protected inventory; the workflow
source contract also requires their integration declarations to remain present.

The compiled hosted UI gate adds
`testAnalyzingPillProgressesWithoutEscapingAccessibilityWindow`. Its Debug-only
fixture opens the normal analyzing Insight with generic copy and advances to a
Vision category and a validated image-derived visible-trait cue only after
explicit badge taps. The smoke requires the exact three labels in order and
rechecks that the native badge accessibility frame stays inside the app window
after each opacity-only label transition. Label transitions have a bounded
30-second accessibility synchronization budget and report the observed label on
failure. The September 21 hosted failure spent roughly 18 seconds in its final
accessibility lookup despite a four-second waiter; the unchanged smoke passed
locally on iOS 27. This budget accommodates snapshot latency without changing
the manual fixture, retrying taps, or relaxing exact label and frame assertions.
The hosted rerun remains necessary to confirm that diagnosis. Every configured
UI-test launch also includes `-seedLocationPermissionPromptSuppressed`; the
Debug seed coordinator accepts it only with the `UITesting` environment
contract, and the `EnvironmentContextManager` facade forwards suppression to
`EnvironmentLocationController`, which applies the shared prompt policy at both
authorization entry points. The portable workflow contract checks suppression
forwarding for permission validation, authorization requests, and
current-location requests, both controller policy guards, and the policy's
suppression condition. The fixture does not invent an authorized state or
location. It only prevents a fresh simulator's Core Location alert from
consuming the first deterministic interaction. A location-permission UI test
must launch without that argument. The Release archive marker denylist prevents
this Debug contract from reaching the shipped executable.
`LocalVisualAnalysisTests` exercise the contained local-analysis coordinator
through the stable engine adapters and lock Vision threshold and margin
qualification, every broad-category mapping, directly observable phrase decks,
deterministic pixel inputs producing distinct palette cues; concrete saturation,
lighting, contrast, and surface wording; rejection of vague midpoint bucket
language; the injected clock and monotonic generic → category → local-trait →
Foundation source handoff; and full-deck exhaustion before a phrase cycle wraps.
One-, three-, and six-observation Foundation decks each include five general
visual phrases before repetition. Late streamed cues interrupt and resume the
general tail without restarting it, including unseen-observation handoff
priority; overflow and model-generated generic copy are rejected. They also
cover natural verb-led rendering without `Kind: detail` labels, handoff ordering
that consumes unseen entries before any prior phrase repeats, focus-region crop
math, partial snapshot buffering, duplicate and unsafe cue rejection, runtime
power/thermal/lifecycle eligibility, explicit producer cancellation on an early
consumer exit or the sixth accepted cue, power/thermal notifications cancelling
a silent stream without restarting the attempt, provider errors, replacement
fences, idempotent consecutive inactive/background handling, app-deactivation
cancellation without visible-copy regression, phrase rotation and Foundation
streams, and cancellation of a permanently hung stream at simulated Gemini
response arrival. The architecture suite separately locks the coordinator's
private task/image/phrase ownership, aggregate removal, and 600-line split.
`InsightQueuedHandoffTests` and `InsightMediaSuppressionTests` separately prove
that an exact active-visual live-to-queue handoff carries contextual phrases and
in-memory carousel media, that save plus offline/online changes preserve its
cursor, and that the carousel overlay remains active for the exact handoff in
pending, uploading, staged, and inferencing. The same matrix rejects mismatched
IDs, failed/external-import/attention states, and ordinary queued states before
inferencing. Core Media's `ImageFocusRegionResolverTests` retains Vision
candidate and geometry resolution coverage; `ImageFocusEngineTests` covers
worker cancellation and termination. `InsightMediaFocusPresentationTests` lock
the carousel focus geometry, time-derived sweep, Reduce Motion midpoint,
same-scan animation-session continuity, and resets for a different scan or a
later analysis after completion. Engine tests cover prepared generic handoff,
stale-ID rejection, audio/Describe isolation, dismissal with a late producer
completion, visual-only reactivation, and atomic Auth cleanup of both phrase and
media state. Separate non-cooperative trait-extractor cases prove Gemini
completion returns immediately, replacement clears task ownership, and either
boundary rejects the eventual stale cue.

Retry presentation tests cover every safe reason category, live countdown,
elapsed-deadline silence, offline behavior, action eligibility, and a sentinel
raw error that must never render. The matrix includes offline scheduled and
needs-attention rows, proving neither can expose **Retry now**, plus both direct
and inference-prefixed HTTP `402` entitlement codes routing to **View plans**.
Policy tests lock the five-second scan minimum, 30-second ordinary scan maximum,
ten-attempt limit, unchanged 15-minute maintenance maximum, jitter bounds, and
server-directed delays above 30 seconds through HTTP and status-poll paths. Deno
coverage proves all four scan ingestion producers use the shared deterministic
30-second ordinary retry default.

The Debug-only `-seedQueuedRetryPresentationFlow` fixture creates one scheduled
connection retry with a raw sentinel error and one missing-media attention row.
UI automation proves the scheduled row renders safe reason copy plus **Retry
now**, the missing-media row suppresses that misleading action, the raw sentinel
never appears, and the removed due-retry helper stays absent. Release builds do
not include this behavior.

The compiled hosted UI gate also includes
`testLiveInsightConnectivityFailureTransitionsToDurableQueue`. Its Debug-only
fixture commits an exact image-backed queue row and opens the standard live
Insight with the same scan ID and real `fieldtrip-park-flowering-plant` bytes in
its in-memory carousel. It waits for an explicit `ScanningStatusBadge` tap
before invoking the production queue-presentation boundary.

Before the tap, the smoke records the Debug-only `AnalyzingMediaCarousel` value,
which combines the animation-session continuity token and selected page ID, and
requires queued deletion to remain inaccessible. After the pending row binds,
the exact value, overlay, selected page identity, and analyzing badge must
remain present. `InsightQueuedDeleteButton` must fade into the stable trailing
slot, become hittable, and open a confirmation containing **Cancel upload &
delete**; the smoke cancels that alert before continuing. It also requires the
exact `QueuedPresentation_<scan-id>` state marker, continued normal AI analysis
copy, absence of the removed saved/continuing explanation and **Network
timeout**, successful sheet dismissal, and the same `QueuedScanTile_<scan-id>`
in Scans.

The state and continuity markers exist only under the UI-test seed and
contribute no visible layout or Release accessibility element. This complements
rather than replaces the URLSession regression: unit coverage proves transport,
ownership, state-matrix, and clock behavior; the UI smoke proves the open sheet
consumes the exact-ID handoff without remounting its visible presentation. Sheet
dismissal must resolve the native `InsightSheetCloseButton` accessibility
identifier through the current `InsightSheetView`. A global `Close` label query
is not a valid test contract because layered SwiftUI presentations can expose
both the active Insight control and an underlying close control.

`foregroundGenerationCannotBeStartedTwiceOrDuringRetirement` covers both
single-use boundaries: a duplicate active UUID is an idempotent no-op, and the
same UUID cannot restart between synchronous cancellation and the asynchronous
durable handoff. It also forces the first handoff to run without a model
context, proving a transient local-database failure retains the exact owner and
retries successfully after the context returns. The duplicate claim assertion
targets the manager-owned registry, so the guarantee is process-wide rather than
scoped to one `InferenceEngine` instance. The same test verifies that registry
retirement alone rejects a delayed UI result before raw durable ownership is
cleared; `staleLiveGenerationCannotPersistOverReplacementAttempt` locks the
equivalent database-persistence fence.
`confidenceZeroResponseIsTerminalWithoutPersistence` preserves the valid
no-record terminal contract without issuing a redundant provider retry, while
`confidenceZeroResponseWithWrongScanIdRemainsRecoverable` and
`generatedBackgroundResultRejectsWrongScanId` prove that no-record and
background paths still fail closed on callback identity.
`loadingPersistedScanRelinquishesExactLiveOwner` verifies navigation to a
historical record cancels the live provider task, releases only its exact
foreground owner and upload hold, and preserves the queued capture for recovery.
Queue scenarios must keep a description-only zero-byte job in `.staged`; the
user-facing submission path must create that row before online Describe provider
dispatch so its persistence is covered by the same durable fence. When recovery
takes ownership, verify its pre-dispatch status check polls a
processing/finalizing server job and accepts fractional PostgreSQL `retry_after`
timestamps. Inspect `Server-Timing` and the one-shot first-draw marker rather
than treating a successful build or state assignment as latency proof. Run one
Free and one Pro scan and verify the expected model/configuration and exactly
one primary identification model call.

Retryable status recovery must also exercise deliberate drift between
`OfflineQueuedScan` and its scan-ingestion `OfflineJobRecord`.
`BackgroundInferenceRetryTests/scheduledServerFailureMarkerIsReadFromDurableStore`
erases the queue-row marker/count while the job survives and proves a transient
re-stage failure advances to attempt two.
`UploadLifecyclePersistenceTests/testMarkScanAsStagedPreservesScheduledServerFailureRetry`
passes the same topology through upload claim and staging.
`InferenceRetryPersistenceTests` method
`testScheduleInferenceRetryUsesMonotonicMirroredAttempt` proves the writer uses
the maximum copy, while
`testInferenceRetryCannotOverrideCompletedCloudOwnership` proves a job-only
cloud-complete marker vetoes a late retry. All four are required named Release
results, not merely compiled tests.

Fixtures that persist a future queue or job retry deadline must not immediately
expect upload or inference claim success: that would contradict the production
backoff contract. Claim-success fixtures must either omit the deadline or
advance both mirrored deadlines to the scheduled wake before claiming.
`BackgroundDatabaseActorTests/pausedScansCannotBeClaimedOrReconciled` owns
future-deadline rejection, while
`InferenceLifecyclePersistenceTests/testTryClaimForInferenceSucceedsOnStagedScan`
verifies that an elapsed deadline is accepted and cleared atomically from both
durable rows.

Field trip capture guidance has focused coverage on both sides of the Edge
boundary. `_tests/fieldTripsMigrationContract.test.ts` source-locks the private
RPC grants, verified-user Edge call, filtering/order clauses, preservation of a
standard field trip after a Seasonal Challenge join, exclusion of
challenge-specific progress, the non-destructive retirement of placeholder
templates, and the evidence-free capture projection. It also locks the private
catalog/detail `completed_scan_id` projection, detail-only publication status,
owner/non-deleted join, service-role-only grants, and credited-level/count
fields in both scan-progress RPCs. The persistent-contribution contract
additionally locks the migration abort guard, private preference table,
one-credit uniqueness and scan-first indexes, preferred-goal validation/ranking,
correction invalidation, service-role-only contribution RPC, and
evidence-minimal projection. The atomic-hardening contract locks the
receipt/trigger/transactional entry point, publication-ID repair, empty
security-definer search paths, and global Field trip/Event ACL revocation. The
confidence-policy contract locks the tier-specific Possible-match boundaries,
explicit-review overrides, receipt revision/preference carryover, the
evidence-update trigger, private downgrade-reconciliation helpers, prior-credit
repair, and preservation of pending selected-goal preferences. The starter-level
and enrollment contracts lock the 2/4/4 catalog, exact Dog criterion,
active-template preflight, insert-only existing-account backfill, `public.users`
trigger, initial activity period, no-resume conflict path, empty search path,
and denied execution for every API role.
`_tests/fieldTripCaptureContextDb.test.ts` exercises those rules against local
Postgres, including trigger-driven enrollment, exactly one open starter period,
and empty results after Reset; it reports a skip when the local stack is not
available, and that skip must not be counted as database validation.
`_tests/fieldTripProgressDb.test.ts` exercises standard and challenge
credited-level responses across Backyard enrollment, explicit starts for other
outings, challenge joins, one credit per experience, several active experiences,
delayed upload after an outing/Event ends, preferred-goal priority,
deterministic fallback, advancement, unfinished correction removal/move after
deactivation, normal correction freeze after completion, ownership isolation,
concurrency, exact confidence boundaries, weak-match confirmation,
pending-preference retention, evidence-downgrade removal/reopening after
completion, and idempotent reapplication under the same local-stack requirement.
Its active-catalog matrix also locks the narrow goal boundaries introduced by
`20260722211636_tighten_field_trip_goal_matching.sql`: butterfly versus moth,
spider versus tick/scorpion, bee/wasp versus ant/sawfly, animal versus plant for
ecology goals, flowering/fruiting plant kingdom gates, and meadow plant versus
meadow animal. Every narrowed rule has representative positive and negative
coverage; additions or label changes must update both that matrix and the
canonical criteria table in `docs/features-and-hardware/25-field-trips.md`.
`_tests/fieldTripAtomicProgressDb.test.ts` executes ingestion-triggered standard
and Event progress, preference and first-achievement evaluation, receipt replay,
and an injected Event failure that must roll everything back.
`_tests/fieldTripSecurityDb.test.ts` enumerates every matching
`SECURITY DEFINER` function, denies `anon` and `authenticated`, verifies an
empty search path, and requires effective `service_role` execution to match the
central reviewed allowlist exactly. Internal trigger/helpers therefore remain
non-executable rather than receiving a blanket service grant.
`_tests/fieldTripPublicationDb.test.ts` publishes a completed outing and proves
its snapshot items use the created publication ID.
`_tests/fieldTripActions.test.ts` compares the complete Edge allowlist with a
manually maintained snapshot of the actions emitted by iOS and verifies that
missing and unknown actions are rejected. It does not parse Swift source, so
review the client call sites and update both arrays whenever an action is added,
renamed, or retired. `FieldTripCaptureContextModelsTests` covers capture-context
decoding, while `FieldTripAPIModelsTests` is limited to wire behavior: the
optional completing scan ID used by catalog/detail thumbnails, ordered
reference-species media, published status, optional removed-item metadata, and
standard/Event contribution decoding. A separate legacy-payload test ensures
absent publication fields decode as Private during rollout.
`FieldTripPresentationTests` and the suites in
`FieldTripProfilePresentationTests.swift` own feature display, filtering,
lifecycle, profile, patch, and artwork policies.
`FieldTripModelPresentationTests` specifically owns lifecycle/guide/community,
publication-author, and profile-summary accessors relocated out of the Core wire
suite. `FirstFieldTripProgressStoreTests` owns normalized account-qualified
cache round trips and invalid-value rejection. `FieldTripsViewModelTests`,
`FieldTripTemplateDetailViewModelTests`,
`FieldTripChallengeDetailViewModelTests`,
`ActiveFieldTripsProfileViewModelTests`, and
`FieldTripPublishedContentViewModelTests` cover injected loading and mutation
state, independent catalog errors, outing lifecycle mutations, Event join and
pagination, active-profile loading, normalized outing/Event mapping, both
published-content endpoint adapters, optimistic-like rollback, 500-character
comment validation, trimming, and failed-draft restoration. These suites live
under `MerianTests/Features/Explore/FieldTrips` and share deterministic builders
through `FieldTripTestFixtures.swift`; feature presentation behavior must not
move back into the Core network suite. The progress-response tests cover both
the legacy shape and an extended level-advancement shape where current counts
are `0/N` but credited counts are the completed full level. The milestone
feedback suites cover delayed strict ordering, multiple standard/challenge
destinations, common-name fallback, progress failure, empty matches,
completed-level rings, foreground/background scan-ID deduplication, bounded
overflow, typed payload coalescing, session fencing, foreground-host
lifetime/effect ownership, pure receipt mapping, and injected live-effect
routing. The Field Trips Deno `referenceMedia_test.ts` suite locks all 20
current goal-to-illustrative-species mappings, target extraction, one-per-source
Naturebook/Wikipedia/GBIF ordering, and item-scoped payload attachment;
`db_test.ts` also executes the bounded species/reference hydration projection.
`InsightFieldTripContributionTests` covers contribution loading, scan-change
race rejection, silent error/empty states, queued/unauthenticated/non-biological
gates, public Event rows, invalidation reload, and root/embedded routing in
addition to the dictionary eligibility policy. `FieldTripFeaturedMediaTests`
covers the standard outing hero progression: default illustrative references;
exact completed photo, video-poster, and legacy-cover replacement; fallback for
missing, archived, incomplete, nonvisual, posterless-video, reference-only, and
repeated-scan records; strict Naturebook → Wikipedia → GBIF failure advancement;
stable goal identity across reference-to-user replacement; active-level-only
checklist ordering and its six-item cap; same-level source-exhaustion reserve
refill; and mixed reference/photo/video full-screen order with muted video. It
also locks provider/user VoiceOver copy and top-edge underlap whenever at least
one featured item exists, plus the bottom-leading Naturebook contributor and
bottom-trailing provider attribution policy, preventing empty-media detail from
moving beneath transparent navigation chrome. `ActiveCaptureGoalStoreTests` also
locks the inline-tip policy so completed, locked, guide-free, or fully completed
outing states do not expose guidance. The focused Insight suite remains paired
with this suite when the shared native pager, pagination, attribution, or top
scroll-edge treatment changes, so reuse cannot regress Insight's mixed-media
handoff behavior. `OfflineQueuedScanDeletionTests` verifies normal cancellation
removes a goal hint while successful scan finalization preserves it until
explicit progress acknowledgement. `MerianNetworkClientTests` locks the nested
snake-case `preferred_goal` ingestion payload; ingestion
intent/compatibility/replay Deno tests prove the preference survives server-side
background reconstruction. `ActiveCaptureGoalStoreTests` covers the Field
trip-to-`CaptureGoal` provider mapping, server-order preservation, typed
destinations, bidirectional wraparound, completion advancement, account-isolated
versioned caching, refresh-failure retention, single-fetch coalescing for
overlapping startup freshness checks, indicator presentation/gesture policy,
compact/expanded state and reset policy, accessibility copy, exact-art fallback,
user-visibility gating, and focused Explore route compatibility. The exact-art
test includes the renamed Park **Spider**, **Bird**, and **Meadow plant**
prompts while retaining aliases for historical publication snapshots. Capture
preference tests cover visible selected-goal priority across automatic,
crop-confirmed, and manual camera-still submission.
`CaptureSubmissionPolicyTests` locks the camera-only media gate so gallery,
mixed camera/gallery, audio, video, Describe, Record, refinement, and missing
selections cannot persist a hint.

The Capture Record organization matrix is split by owner. Run
`AudioRecordingPresentationTests`, `AudioRecordingViewModelTests`, and
`CaptureRecordArchitectureTests` for deterministic display/layout policy,
artwork and scrub interaction, Services-only concrete-manager resolution, shared
component placement, and the 600-line production-file guard. Run
`AudioCaptureArchitectureTests` for the recording and playback ownership
boundaries, dependency exclusions, teardown ordering, and focused 600/550/250
line ceilings. Run `AudioRecordingEngineControllerTests` for completed-WAV
retention, failure deletion, engine-start cleanup, bounded route recovery,
late-activation rejection, controller-level duplicate-resume coalescing, and
resume retry after activation failure. The same file's
`AudioRecordingWAVFormatPolicyTests` freezes signed Int16 interleaved PCM and
invalid-format rejection. Run `AudioReviewPlaybackControllerTests` for
stop-before-activation lease rejection, off-main live-player construction,
stop/replacement during a suspended player start, asynchronous file-preparation
failure, failed-player-start and completion-wait cleanup, stale-completion
fencing, scrubbed resume, unconditional manager-reset cleanup, and natural
manager-state finalization. The actor adapter keeps hardware play/stop off the
main actor; physical-device review playback must still be checked with Xcode
Thread Performance Checker, including rapid Play/Stop, scrubbing, boost source
switches, and recording-to-playback session handoff. Run
`AudioCaptureManagerTests` for facade state, startup cleanup, injected
maximum-duration feedback, direct staging handoff, recovery routing, and
duplicate-resume coalescing; its activation gate also proves lifecycle
cancellation fences a late result. Run `SpectrogramActorTests` for bounded
FFT/noise-floor behavior and reset semantics. Run
`AudioCaptureTransitionStateTests` for generation replacement/invalidation,
`AudioSessionCoordinatorTests` for successful replacement, failed-activation
configuration restoration, first-activation cleanup, and rollback-failure
invalidation plus cancellation before session mutation. Run the Core Media-owned
`AudioPlaybackSessionControllerTests` for idle-mount isolation, lazy activation
coalescing and retry, stale-token reacquisition, immediate teardown,
cancellation before coordinator mutation, cancellation-ignoring late
acquisition, teardown during lease validation, and replacement-safe cleanup, and
session release after player stop. `AudioPlaybackFilePlayerTests` covers
off-main construction/control/disposal, silent loading, stop during an
uncancellable play, stale time sampling after seek, ordered pause/seek/resume,
and completion after a stopped sample while ignoring teardown callbacks. Run
`AudioSpectrogramRendererTests` for reusable palette, raster orientation,
live-horizon, and fit-to-data behavior. The playback-session architecture check
also requires reusable Core UI and Explore audio to await exact-token validation
before every audible start and keeps generic media dependencies free of direct
AVAudioSession mutation. These suites live under mirrored
`Features/Capture/Record`, `Core/Hardware`, and `Core/Media` test paths; do not
move playback, hardware, or reusable renderer assertions back into an aggregate
manager suite. Keep `merianUITests.testAudioFirstLaunchSelectsRecordMode` in the
focused matrix for the real pager selection and mounted Audio presentation.

Capture startup diagnostics must also exercise the user-configurable first-mode
matrix. For each of Camera, Audio, and Description, persist that mode first,
cold-launch with `AG_PRINT_CYCLES=3`, leave the default page idle long enough
for initial tasks and sheets to settle, and require no `AttributeGraph: cycle`
output. Description-first QA must also confirm the question content scrolls, the
keyboard dismisses on drag, the table-of-contents sheet opens, and dictation
stops when leaving the mode. Preserve the lazy horizontal pager, the UIKit
Describe vertical-scroll boundary, workspace-owned lifecycle/sheet state, and
the fixed capture-bar layout reservation when extending these surfaces.
`merianUITests.testAudioFirstLaunchSelectsRecordMode` locks the reordered Audio
launch selection. `testDescribeFirstLaunchRendersAndOpensPrompts` locks the
Description-first selection, render path, and workspace-owned prompt-sheet
interaction. It also compares rendered frames: all three Describe controls must
share a centerline, and the rounded editor must end 8...32 pt above the row. The
upper bound ensures the flexible editor fills the available page height instead
of leaving a blank band above the controls. The question navigation must also
begin 8...32 pt below the mode selector; this upper bound catches a duplicated
top-safe-area reservation. Strict cycle tracing remains a separate diagnostic
requirement. `testDescribeTextAreaFocusesFromLowerRegion` uses the stable input
identifier independent of its runtime accessibility role, taps below the
multiline control's intrinsic frame, and proves the rounded editor still
forwards focus.

`MediaModeToggleTests` locks the selector's exact Scan/Record/Describe titles,
the `viewfinder`/`waveform`/`text.bubble` mapping, SF Symbol resolution and
uniqueness, the 200 pt bounded width, 56 pt compact tab-style height, 24 pt
symbol size, 82 pt Describe content clearance, minimum 21 pt approximate
horizontal symbol padding, minimum 44 pt segment width, installed selected-index
image mapping, selected and inactive light/dark symbol palette,
original-rendering images, adaptive thumb tint, all six stored order
permutations, missing/unknown-value healing, mounted hit testing, both native
selection-event routes, and one callback when UIKit emits both routes.
`HapticManagerTests.testCaptureModeSelectionFeedbackUsesSelectionPulseAndGlobalGates`
locks the distinct selector and pager sources plus the Haptics and Expedition
mode gates. The focused
`merianUITests.testCaptureModeSelectorExposesAccessibleIconsAndTracksPagerSelection`
must find the native `CaptureModeToggle`, discover all three segments by their
spoken names, require a 196...204 pt rendered width and at least 24 pt side
margins around its frame, require a 52...60 pt rendered height, retain at least
a 44 pt Scan touch width, verify the configured first selection and accessible
control value, tap through modes, and prove that a settled pager swipe updates
both. Run it on iOS 18 to catch attempts to mutate the immutable `UIAction`
snapshots returned by `UISegmentedControl`, as well as on iOS 26 to cover the
current native presentation. Keep the Audio-first and Description-first tests in
the focused matrix so a reordered sequence is exercised through the real UIKit
accessibility hierarchy.

Simulator coverage must include the oldest supported iOS runtime and iOS 26 or
later. Device QA on iOS 26 must inspect the full-track regular interactive glass
plus the native thumb's drag/stretch and refraction over both bright and dark
camera content, then repeat in light and dark appearance with VoiceOver, Reduced
Motion, Reduced Transparency, and Increased Contrast. Confirm exactly one
tactile selection cue for a successful selector change and a settled pager
swipe, no cue for programmatic synchronization or reselecting the active
segment, and suppression when Haptics is disabled or Expedition mode is active.
Simulator execution cannot accept the tactile or live-camera optical checks.

`testQueuedRetryPresentationUsesSafeActionableCopy` keeps its scheduled fixture
deadline one hour beyond seeding, longer than the critical UI test step's
25-minute limit. This smoke verifies scheduled retry copy and action
eligibility; it must not race launch or accessibility work against a 30-second
deadline. The explicit-clock `InsightQueuedRetryPresentationTests` suite owns
deadline expiry and suppression of elapsed retry actions.

`testQueuedAudioScanRetainsAudioAcrossCompletionHandoff` launches the seeded
queued-audio flow, opens Scans, and taps the staged tile. It requires the queued
Insight to expose native **Back** in the Scans navigation stack plus
`ScanningStatusBadge` and **Did you know?**, locking parity with foreground
scanning rather than a nested-sheet variant. It then verifies the same audio
carousel page exists before and after the seeded **Northern Cardinal** completed
record replaces queued content in place. Its seed writes a valid PCM WAV to
Documents, and the test requires the decoded filename-scoped playback control
before and after replacement; a page backed only by a missing filename cannot
pass. The fixture does not use elapsed wall-clock time to initiate replacement.
Only after native navigation, shared scanning content, audio-page, and decoded
playback assertions pass does the smoke tap `ScanningStatusBadge`, which asks
the exact Debug-only seed to perform the handoff. That transaction writes
through the same environment `ModelContext` already bound to the open sheet and
immediately calls the production queue-promotion method with that context. The
open child promotion completes before the synchronous library-update
notification refreshes the parent Scans surface, so a retained queued route
snapshot cannot win a re-entrant rebuild. On every later bind, a persisted
same-ID completed record remains authoritative over that route snapshot. If that
exact completion is already bound, the stale route rebind must be an idempotent
no-op that preserves presentation generation and visible result actions.
Production sessions and the Release coordinator remain no-ops for the request.
The badge must not contain translated SwiftUI child geometry: completed-state
glare is painted inside a fixed Canvas, label changes use an opacity-only
content transition, and the native Button receives an explicit label without
being re-composed with `.accessibilityElement(children: .ignore)` before the
composed control is fixed to intrinsic size. Hosted Run 104 proved that visually
clipping translated descendants was not sufficient to constrain the semantic
frame. Hosted Run 105 passed all 1,243 units and its exact-SHA Release archive
but proved that synthetic recomposition also prevents the caller's
`ScanningStatusBadge` identifier from being found as a Button. The portable
contract therefore rejects both animation patterns and that accessibility
modifier. The three badge-based critical scan smokes share one
`scanningStatusBadgeElement(in:)` helper containing the repository's single
`app.buttons["ScanningStatusBadge"]` query, so neither test can retain dead
native-query text while silently falling back to weaker element-class semantics.
The queued-completion smoke requires the native Button's accessibility frame to
be fully contained by the application frame before tapping and prints both
rectangles on failure. This prevents XCTest from silently substituting an
edge-of-window activation point for an invalid off-window rectangle and
reporting the resulting no-op as a promotion failure. The completed state must
also expose the identifier-scoped Field Chat and Share toolbar buttons. Their
delayed reveal and Field Notes synchronization are keyed to the monotonic
presentation generation, not the unchanged scan ID, ensuring both tasks restart
after promotion. Keep all navigation, shared-scanning, playable-media,
downstream-toolbar, and handoff assertions when extending this regression. The
exact-SHA hosted `Critical scan UI smokes` job executes this case independently
of the complete unit target; compilation alone is not acceptance evidence. The
native-control correction is committed at
`c7eac9c8f3124437712ee72eeff49d09e6ea55b1`; a local exact-SHA generic-Simulator
`build-for-testing` compiled and linked the app, unit bundle, and UI bundle for
arm64 and x86_64, but a hosted XCUI result is still required.

The queued-audio smoke also retains a screenshot before Boost, asserts the real
control is tappable, then requires prepared boosted playback before completion
and a working return to original audio afterward. The page uses a containing
accessibility group so its identity cannot mask child controls.

After installing the intended Debug build on a disposable booted simulator, run
each mode as a separate cold launch. Launch arguments override the stored order
for that process without changing the simulator's persistent preference:

```bash
SIMCTL_CHILD_AG_PRINT_CYCLES=3 xcrun simctl launch --terminate-running-process --console booted app.merian.Merian -captureModeOrder visual,audio,describe
SIMCTL_CHILD_AG_PRINT_CYCLES=3 xcrun simctl launch --terminate-running-process --console booted app.merian.Merian -captureModeOrder audio,visual,describe
SIMCTL_CHILD_AG_PRINT_CYCLES=3 xcrun simctl launch --terminate-running-process --console booted app.merian.Merian -captureModeOrder describe,visual,audio
```

For each run, require the selected segmented mode to match the first argument,
leave the workspace idle for startup work to settle, and fail the check on any
`AttributeGraph: cycle detected` line. Audio-first must not start camera
hardware. Description-first must render the input, open **Prompts** through
`DescribePrompts`, scroll vertically, dismiss the keyboard on drag, and stop
dictation when changing modes. It must also keep the editor clear of the prompt,
submit, and dictation row rather than letting those controls straddle its bottom
edge. `AppSettingsTests` verifies the presentation preference defaults on and
persists an explicit opt-out. `AppTelemetryTests` locks the coarse
action/source-only event shape and prevents goal content or identifiers from
entering analytics. Debug-only `UITestSeedCoordinator` snapshots drive focused
active-goal and introduction UI tests without authentication, live Field Trip
requests, or camera shortcuts. Those tests require a 50-point compact control
with 42-point artwork, vertically centered to the right of the screen-centered
media selector, an adaptive minimum 8-point gap on narrow phones, artwork-driven
movement and expansion into the full-width row beneath the selector, swiping in
either active-goal size, reset after leaving visual Scan, non-selectable
introduction behavior, and tap-through to Explore. UI/device QA must also
confirm Dynamic Type, VoiceOver adjustable actions, Reduce Motion, light/dark
appearance, idle visual-only visibility, and that target swipes do not page
capture modes. The architectural test obligations for future sources are
recorded in `docs/rfcs/active-capture-goal-context.md`.

Explore identity database coverage lives in `_tests/exploreIdentityDb.test.ts`.
It verifies safe identity derivation, custom-avatar precedence, ownership
repair, a stable row version after a converged refresh, and execute privileges
limited to `service_role`. The shared DB helper may skip only when it is using
the absent default local stack. Set `SUPABASE_DB_TEST_URL` for CI or release
checks; an unreachable explicitly configured URL is a test failure, so a
successful run proves the test actually connected.

The public Field trips release has explicit regression coverage.
`FeatureFlagsTests` locks the parent Field trips surface on for every account,
the complete app-wide registry and production defaults, all installed DEBUG
override keys and reset behavior, and the absence of an Events gate.
`FieldTripSharingAvailabilityTests` separately locks the deferred
standard-outing sharing policy with Field Trips rather than treating it as an
app-wide gate. `FeatureFlagsArchitectureTests` enforces those two owners and the
retired Utilities paths. `FieldTripAPIModelsTests`,
`FieldTripNetworkModelArchitectureTests`, `FieldTripPresentationTests`, the
profile presentation suites in `FieldTripProfilePresentationTests.swift`, the
Field Trips view-model suites, `ActiveCaptureGoalStoreTests`, the milestone
feedback suites, and `InsightFieldTripContributionTests` verify that Event
sections, badges, progress, typed routes, publications, profiles, and scan
contributions are part of the normal client path. Manually test a physical
signed-in account, a physical ghost account, and a simulator build; all must see
the Events segment and be able to exercise the server-authorized flow.

Manual refactor-parity QA must also switch Outings/Events while their catalog
requests load, fail, retry, and refresh independently; combine difficulty and
status filters; and exercise Start, Resume, Stop, Reset, Join, Publish outing,
and Publish Entry. Open both published-content wrappers and verify optimistic
likes, rollback feedback, comments/replies, the 500-character limit, failed
draft restoration, pagination, and author routing. Regress active and public
profile cards, patch paging, cover/media fallbacks, goal focus/tips, featured
media, VoiceOver, large Dynamic Type, Reduce Motion, compact/large devices, and
light/dark appearance.

Progress-toast device QA must use the DEBUG Settings preview at compact and
large widths with long species/trip names, VoiceOver, and Reduced Motion. A live
scan matrix must confirm standard outing toasts precede Seasonal Challenge
toasts, achievements, and **New to Naturebook**; standard taps focus the first
credited goal, challenge taps open challenge detail, and progress refresh events
do not create a duplicate plain banner. Re-identify an older scan after level
advancement and confirm only rows inserted by that attempt supply destinations,
newly completed items, and credited rings.

Presentation-handoff QA must also exercise interactive and programmatic
dismissal for Candidate review, Confidence explanation, Insight Chat, and the
Explore activity sheet. Select a candidate, ask the community, start reanalysis,
trigger a Pro paywall, and open a reply-thread notification while rapidly
changing or dismissing the source sheet. The destination must mount only after
the source's real `onDismiss`; a stale scan/generation must produce no mutation,
route, toast, or sibling sheet. Replace an ordinary toast during its
three-second lifetime and mount/unmount a nested milestone host; the replacement
must survive the old timer, and the milestone must not repeat haptics or
VoiceOver or reset its remaining lifetime. While dismissing every Explore-owned
comments, activity, Insight, profile, filter, editor, reply-thread, Field Notes,
Field Chat, and paywall sheet, verify video remains paused until the presented
content disappears. Nested sheets must not increment `resumeGeneration` until
the final overlay token is released.

Manual completion-evidence QA must use a non-leading checklist item to catch
count-based slot inference, cover photo and video-poster thumbnails, verify the
neutral border/no blue completion outline, and open the completed scan from both
catalog and detail into the embedded Insight route. Back must return to the
outing, and a locally unavailable scan must preserve the placeholder without
opening a blank Insight.

Publication-status QA must cover unstarted, in-progress,
completed-but-unpublished, published, and deleted-publication outings. Only the
published case shows the green globe badge; VoiceOver must distinguish a public
snapshot from a private outing, and long titles must wrap without compressing
the fixed-size badge.

Field Notes coverage mirrors the source owners under
`MerianTests/Features/Insights/FieldNotes/`. `FieldNotesEditPolicyTests` locks
unchanged public/private drafts as no-ops, distinguishes content edits from
effective visibility transitions, covers clearing public notes, and keeps
content-only feedback separate from public/private transition feedback.
`FieldNotesEditorViewModelTests` locks commit/autosave/error behavior and
stable-baseline dictation composition, ownership-safe stop, serialized
replacement, and late-result rejection after automatic termination;
`InsightFieldNotesStateTests` locks queued/completed identity and injected
persistence forwarding; and `FieldNotesArchitectureTests` locks the ownership
boundary. Storage reconciliation lives in
`MerianTests/Core/Data/FieldNotes/FieldNotesRepositoryTests.swift`, while the
rehomed Share-cache refresh behavior lives in
`MerianTests/Features/Insights/Sharing/InsightSharingCacheRefreshTests.swift`.
Run the focused matrix after changing `FieldNotesSheet`, the editor state owner,
Insight/Explore field-note saves, or shared field-note feedback:

```bash
xcodebuild -quiet -scheme Merian -project merian.xcodeproj \
  -destination 'id=<BOOTED_SIMULATOR_ID>' \
  -only-testing:merianTests/FieldNotesEditPolicyTests \
  -only-testing:merianTests/FieldNotesEditorViewModelTests \
  -only-testing:merianTests/InsightFieldNotesStateTests \
  -only-testing:merianTests/FieldNotesArchitectureTests \
  -only-testing:merianTests/FieldNotesRepositoryTests \
  -only-testing:merianTests/InsightSharingCacheRefreshTests test
```

Manual QA must cover owned Explore posts with both Published and Private notes.
Open the editor and close it unchanged with X and with a swipe; neither path may
show a toast, invoke the public update, clear/reload detail content, or move the
detail scroll position. Editing text without changing visibility must autosave
and show `Field notes updated`; changing visibility must show only the matching
public/private transition message. Clearing notes and a failed public save must
retain their existing confirmation and inline-error behavior. Start dictation,
stop during permission/startup, and immediately restart; only the replacement
transcript may update the draft, no control may remain falsely active, and
leaving the sheet must not stop unrelated speech work. Let recognition terminate
automatically and confirm that the dictation control returns to idle. Repeat
with VoiceOver and large Dynamic Type.

Explore audio poster coverage is split by contract seam:
`_shared/audioSpectrogram_test.ts` validates PCM WAV decoding, iOS-compatible
FFT raster dimensions, PNG decompression, deterministic R2 keys, cache reuse,
and unsupported-codec fallback; `share-scan-to-explore/db_test.ts` verifies the
generated URL is copied into the public snapshot and normalized asset;
`backfill-explore-audio-spectrograms/worker_test.ts` locks bounded historical
repair; `update-explore-field-notes/db_test.ts` verifies edit media is approved
before thumbnail attachment; and `_shared/scanMediaDeletion_test.ts` verifies
derived thumbnails are included in coordinated R2 cleanup.

Explore media tests mirror the final production owners.
`MerianTests/Features/Explore/Shared/Media/ExploreMediaPlaybackPolicyTests.swift`
locks overlay reduction, center play/pause hit policy, system resume intent,
contained player/task/observer state, and nested coordinator-token behavior.
`MerianTests/Features/Explore/Feed/ExploreMediaLayoutTests.swift` locks stable
square rendering for Feed-owned feed/detail hosts. Its helper uses
`ImageRenderer.render(rasterizationScale:renderer:)` to draw the actual SwiftUI
hierarchy into a synchronous Core Graphics bitmap. The September 21 hosted
detail-image failure followed an image-provider timeout during cold rendering
pipeline compilation; a non-nil `ImageRenderer.uiImage` contained a transparent
sample. The bitmap path retains the original dimension, color, and opacity
assertions, with an additional orientation/transparent-padding calibration. It
requires no key window, fixed sleep, repeated snapshots, or relaxed pixel
tolerance. `ExplorePostCardAuthorPresentationTests.swift` locks prepared avatar
and Pro presentation without live identity or entitlement services. Run these
focused XCTest suites after changing card/media extraction, playback recovery,
overlay ownership, or square-host layout:

```bash
xcodebuild -scheme Merian -project Merian.xcodeproj \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro Max' \
  -only-testing:merianTests/ExploreVideoPlaybackOverlayStateTests \
  -only-testing:merianTests/ExploreVideoPlaybackResumeIntentStateTests \
  -only-testing:merianTests/ExplorePublicMediaPlaybackStateTests \
  -only-testing:merianTests/ExploreVideoPlaybackCoordinatorTests \
  -only-testing:merianTests/ExploreMediaLayoutTests \
  -only-testing:merianTests/ExplorePostCardAuthorPresentationTests test
```

The rest of the Feed suite now mirrors its production owner under
`MerianTests/Features/Explore/Feed/`. `ExploreFeedViewModelTests` locks initial
load and refresh error separation, refresh/pagination generation safety,
optimistic-like rollback, 500-character comment trimming/draft restoration, and
cross-session submission fencing. `ExploreHashtagPostsViewModelTests` locks
refresh-over-pagination invalidation and transient pagination errors.
`ExplorePostDetailViewModelTests` locks detail generation fencing, editor-media
preparation, and typed mutation forwarding. `ExploreReplyLoadingStateTests` uses
injected closures to cover success/cancellation/failure and cursor pagination
without replacing the shared network client's session. Presentation, formatting,
route, location-privacy, post-store merge, hashtag, Field Chat, and share-copy
policies remain in focused Feed files rather than the legacy monolithic test
source.

Run the state/presentation matrix after changing Feed models, services, view
models, comment flows, hashtag browsing, composer editing, or post detail:

```bash
xcodebuild -scheme Merian -project Merian.xcodeproj \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro Max' \
  -only-testing:merianTests/ExploreFeedViewModelTests \
  -only-testing:merianTests/ExploreHashtagPostsViewModelTests \
  -only-testing:merianTests/ExplorePostDetailViewModelTests \
  -only-testing:merianTests/ExploreReplyLoadingStateTests \
  -only-testing:merianTests/ExploreCommentAuthorPresentationTests \
  -only-testing:merianTests/ExploreCommentMentionTextTests \
  -only-testing:merianTests/ExploreHashtagSuggestionTests \
  -only-testing:merianTests/ExplorePostFieldChatPolicyTests test
```

Explore Notifications tests mirror the feature owner under
`MerianTests/Features/Explore/Notifications/`.
`ExploreNotificationsViewModelTests` locks initial fetch/read ordering, read
failure, transient pagination errors, Field-trip availability filtering, refresh
supersession of in-flight pagination, failed-refresh cursor preservation, and
stale mark-all completion. `ExploreReplyThreadViewModelTests` locks bounded
parent/target cursor traversal, sanitized fallback insertion and authoritative
replacement, refresh-over-pagination invalidation, route-generation fencing,
optimistic reaction forwarding, and error mapping.
`ExploreNotificationRowPresentationTests` locks visible aggregated, reaction,
informational, and Field-trip copy plus symbols, accents, and disclosure policy.
Secure avatar fallback shared by Feed and Notifications lives in
`MerianTests/Features/Explore/Shared/ExploreCommentAuthorPresentationTests.swift`;
wire decoding and endpoint contract tests remain under Core Network.

Run the focused suites after changing Notifications models, services, view
models, views, components, reply routing, or presentation:

```bash
xcodebuild -quiet -scheme Merian -project Merian.xcodeproj \
  -destination 'id=<BOOTED_SIMULATOR_ID>' \
  -only-testing:merianTests/ExploreNotificationsViewModelTests \
  -only-testing:merianTests/ExploreReplyThreadViewModelTests \
  -only-testing:merianTests/ExploreNotificationRowPresentationTests \
  -only-testing:merianTests/ExploreCommentAuthorPresentationTests test
```

Manual Notifications parity covers loading/error/empty and read-highlight
states; pull-to-refresh during pagination; mark all as read; settings;
informational follows; post/comment/mention/reaction, Community, media-recovery,
and Field-trip destinations; unavailable reply fallback; reply
pagination/reactions; rapid tap/dismiss replacement; VoiceOver; large Dynamic
Type; Reduce Motion; light/dark appearance; and video remaining paused until the
final overlay disappears.

Explore Shell tests mirror the root owner under
`MerianTests/Features/Explore/Shell/`. `ExploreShellNavigationPolicyTests` locks
the exact three-item root, species and Community initial modes,
initial-destination precedence, focused standard Outing conversion, Event
section selection, embedded-Insight destination conversion, and post comment
targets. These root-policy assertions no longer live in the Species Dictionary
suite. `ExploreNotificationNavigationCoordinatorTests` locks immediate typed
destinations, Field-trip gating, reply fallback mapping, latest-selection
supersession, outcome-commit fencing, dismissal invalidation, one-time pending
destination consumption, and current-error delivery without replacing the Feed
network adapter.

Run the Shell matrix after changing root models, dependencies, navigation,
sheet/lifecycle modifiers, initial routes, or notification handoffs:

```bash
xcodebuild -quiet -scheme Merian -project Merian.xcodeproj \
  -destination 'id=<BOOTED_SIMULATOR_ID>' \
  -only-testing:merianTests/ExploreShellNavigationPolicyTests \
  -only-testing:merianTests/ExploreNotificationNavigationCoordinatorTests \
  -only-testing:merianTests/ActiveCaptureGoalStoreTests test
```

Manual Shell parity covers all three root tabs and segmented modes; initial
post/species/Community/Capture-goal entry; Feed/Map switching; typed author,
hashtag, Identify, Field-trip, and completed-scan destinations; notification
tap/dismiss overlap; Insight-to-Community and owned-post handoffs; missing local
scan feedback; root overlay playback lifetime; VoiceOver; large Dynamic Type;
Reduce Motion; and light/dark appearance.

Explore Author Profile tests mirror the feature owner.
`ExploreAuthorProfilePresentationTests` locks navigation depth, current-viewer
and possessive titles, Pro presentation, and stable post deduplication.
`ExploreAuthorProfileViewModelTests` locks profile loading/error recovery,
latest-author fencing, preview prefetch projection, server-cursor
pagination/fallback, refresh supersession of in-flight pagination, authoritative
follow success, and optimistic rollback. `ExploreReportUserViewModelTests` locks
the 1,000-character details bound and success/error form preservation. Core
Network continues to own payload and decoding tests. Run the focused suites
after changing Author Profile models, services, view models, views, components,
or their dependency adapters:

```bash
xcodebuild -quiet -scheme Merian -project Merian.xcodeproj \
  -destination 'id=<BOOTED_SIMULATOR_ID>' \
  -only-testing:merianTests/ExploreAuthorProfilePresentationTests \
  -only-testing:merianTests/ExploreAuthorProfileViewModelTests \
  -only-testing:merianTests/ExploreReportUserViewModelTests test
```

Manual Author Profile parity covers opening from Feed, comments, Field trips,
and standalone detail; self versus non-self identity and Pro presentation;
follow state and counts; profile-to-library animation, refresh, pagination, and
back behavior; image/video/audio thumbnail fallback; report validation,
dismissal, success, and recoverable error; account-identity reload/close
handoff; VoiceOver; large Dynamic Type; and light/dark appearance.

After changing Shared `ExplorePublicMediaView`, media indicators, hero-image
loading, coordinator/mute policy, Core Pro-badge presentation, or their folder
ownership, manually regress:

- Feed and detail image/audio/video presentation, autoplay, Low Power behavior,
  interruption recovery, boost cancellation, seeking, and zoom.
- Identify request-card play indicators and request-detail media.
- Map markers/previews and Shell-routed post previews.
- Author Profile and Profile thumbnails, media indicators, and Pro badges.
- Species Dictionary community-sighting thumbnails and media indicators.
- VoiceOver, large Dynamic Type, Reduce Motion, and light/dark appearance on
  each affected surface.

Ownership-only moves are code parity work: keep focused tests with their
production owner, update XcodeGen source grouping, and do not change visible
copy, accessibility, image-loading, playback, or navigation behavior.

### Core UI integration audit

`CoreUIArchitectureTests` keeps cross-feature presentation in `Core/UI`, moves
feature- and domain-specific declarations to their narrowest owners, forbids
live process-service resolution outside Core UI service adapters, pins each
current lookup to its explicit adapter owner, and enforces the 600-line
production-file ceiling. The suite also pins the cross-feature glow skeleton to
`Core/UI/Components/Loading`, pins the UIKit activity-controller bridge to
`Core/UI/Services`, rejects the retired Utilities paths and unused shimmer API,
and freezes the presenter's main-actor presentation and dismissal callback,
completion, topmost-controller, and iPad popover contract. The audio-carousel
assertion additionally keeps its mutable player, observer, and task state
file-private. The surrounding feature architecture suites freeze the relocated
Capture navigation, Explore wrapping layout, Profile stats/plan presentation,
Insight entrance and confirmation controls, and Core Notifications permission
sheet. Dependency tests lock injected milestone, Capture, notification, and
Insight feedback or hardware actions.

Run the focused matrix after changing these owners or their composition seams:

```bash
xcodebuild -quiet -scheme Merian -project merian.xcodeproj \
  -destination 'id=<BOOTED_SIMULATOR_ID>' \
  -only-testing:merianTests/CoreUIArchitectureTests \
  -only-testing:merianTests/MilestoneFeedbackArchitectureTests \
  -only-testing:merianTests/MilestoneToastFeedbackDependenciesTests \
  -only-testing:merianTests/CaptureShellArchitectureTests \
  -only-testing:merianTests/CaptureWorkspaceDependenciesTests \
  -only-testing:merianTests/NotificationArchitectureTests \
  -only-testing:merianTests/NotificationSettingsViewModelTests \
  -only-testing:merianTests/SettingsArchitectureTests \
  -only-testing:merianTests/InsightContentArchitectureTests \
  -only-testing:merianTests/InsightContentActionsTests \
  -only-testing:merianTests/IdentificationReviewArchitectureTests \
  -only-testing:merianTests/InsightsIntegrationArchitectureTests \
  -only-testing:merianTests/ExploreShareMessageFormatterTests \
  -only-testing:merianTests/AppShareContentTests \
  -only-testing:merianTests/InsightMediaExportLifecycleTests \
  -only-testing:merianTests/ScansLibraryActionsTests test
```

Manual parity covers Capture navigation and badges; Explore wrapping layout;
Profile plan allowance and stats heatmap scrolling; Insight card entrance with
Reduce Motion and candidate-drag haptics; both notification-permission entry
points; standard and raised-grid skeletons with Reduce Motion; Explore, Insight,
Profile, and Scans share sheets including iPad anchoring and dismissal-owned
playback restoration; milestone feedback; VoiceOver; large Dynamic Type; and
light/dark appearance. These checks verify presentation and interaction parity;
they do not replace physical-device haptic or notification authorization
testing.

iOS audio playback policy coverage is split by production owner.
`MerianTests/Core/Media/AudioPlaybackPresentationTests.swift` owns shared pill,
presentation, source-handoff, recovery, seeking, accessibility, feedback
namespace, and injected side-effect routing coverage.
`MerianTests/Core/Media/AudioBoostRequestStateTests.swift` locks
stale-completion rejection for overlapping on/off/on requests.
`MerianTests/Features/Insights/Media/InsightAudioBoostPolicyTests.swift` owns
the Insight-only preference and persisted-media eligibility rules.
`MerianTests/Features/Explore/ExploreAudioBoostTests.swift` owns Explore
preferences, pill presentation, video-mute reset, and the shared processor
integration exercised by Explore.
`MerianTests/Core/UI/AsyncLocalImageDependenciesTests.swift` locks the injected
loader handoff for the cross-feature image renderer, while the Carousel
architecture suite prevents that renderer or its live singleton lookup from
returning to Insights. The same architecture suite requires the native pager,
page/gallery values, zoom host, pagination dots, fullscreen gallery, audio page,
and reusable video chrome to remain in `Core/UI/Components/MediaCarousel`
without feature-owned duplicate files. The `InsightMediaGalleryTests` suite
proves the Core page defaults to ID-only reuse, Insight projects its existing
image-origin/source-index/focus identity, and a changed reuse key resets the
native data-source cache rather than retaining a stale neighbor.
`InsightMediaAvailabilityTests` keeps selection fallback behind the
platform-neutral `CarouselSelectionCandidate` contract. The
`playheadUsesLivePlayerTimeOnlyDuringPlayback` and
`exploreAudioPlayheadUsesLivePlayerTimeOnlyDuringPlayback` tests require live
player time only when UI intent and the concrete player are both playing, and
require stored progress while paused, waiting, or seeking. The same suite passes
`NaN`, infinity, non-positive dimensions, and out-of-range progress through
`AudioSpectrogramSeekingPolicy` and `ExploreDetailZoomLayoutPolicy`; every
returned frame/offset must be finite, clamped, or absent.
`boostedAudioIsFullyReadableBeforePublication` verifies every rendered frame can
be reopened and decoded; the source-handoff and failure-recovery tests lock idle
replacement and last-confirmed-position fallback.

Run the focused regression suite after changing the Explore/Insight playhead,
audio boost rendering, or source handoff:

```bash
xcodebuild -scheme Merian -project Merian.xcodeproj \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro Max' \
  -only-testing:merianTests/ExploreAudioBoostTests \
  -only-testing:merianTests/FieldTripFeaturedMediaTests \
  -only-testing:merianTests/AsyncLocalImageDependenciesTests \
  -only-testing:merianTests/AudioPlaybackPresentationTests \
  -only-testing:merianTests/AudioBoostRequestStateTests \
  -only-testing:merianTests/InsightAudioBoostPolicyTests \
  -only-testing:merianTests/InsightMediaAvailabilityTests \
  -only-testing:merianTests/InsightMediaGalleryTests \
  -only-testing:merianTests/InsightMediaFocusPresentationTests \
  -only-testing:merianTests/InsightMediaExportLifecycleTests \
  -only-testing:merianTests/MediaExportServiceTests \
  -only-testing:merianTests/InsightMediaCarouselArchitectureTests \
  -only-testing:merianTests/InsightsIntegrationArchitectureTests test
```

Device QA must cold-open an audio-backed Insight with boost enabled and play the
clip through its midpoint on the first attempt, then replay it. Neither pass may
stall, lose the line, jump to the end, or remain falsely playing. In Explore,
play the same short and 15-second post in both feed and detail and confirm the
line moves continuously with audible playback, remains parked during buffering
and pause, does not snap backward on pause, and reaches the end with the audio.
Also confirm the elapsed/total badge still advances at its lower cadence, the
spectrogram does not visibly rerender, feed navigation gestures are unchanged,
and detail seeking still behaves as documented.

### Generated Edge DTO Contracts

- **Canonical executable source**:
  `services/supabase/functions/_shared/identify/contract.ts` is a
  dependency-free typed descriptor for the provider output and complete final
  `{ success, data }` response. Provider schemas, deployed TypeScript payload
  types, recursive runtime parsers, and generated Swift DTOs all consume this
  descriptor. There is no source-text inference, global identifier map,
  TypeScript symbol lookup, or Swift declaration parser to silently bind to the
  wrong declaration.
- **Typed provider seam**: `_shared/identify/googleSchema.ts` recursively adapts
  the provider-neutral projection to the pinned `@google/genai` `Schema`. Every
  SDK schema field is structurally checked at compile time; only the SDK's
  string-enum `type` representation crosses one narrow cast. The SDK import is
  type-only, so schema validation does not gain environment permissions or
  provider startup side effects.
- **Runtime assurance**: The provider result is parsed against the model
  contract immediately after JSON extraction. After name normalization, cache
  hydration, candidate enrichment, and server-added fields, the full response
  envelope is parsed again before persistence or delivery. Parsing recursively
  checks nested objects, arrays, requiredness, nullability, enums, unknown-key
  policy, string and array limits, safe integer semantics, and finite numeric
  bounds. Describe additionally enforces `is_live_capture=false` and zero image
  quality, while every successful final envelope enforces `success=true` and its
  always-emitted core fields. A final contract failure logs internal detail but
  returns only HTTP `502` with `code: "identify_response_invalid"`.
- **Generated Swift boundary**: `validate_edge_dtos.ts` deterministically
  generates the marked Identify DTO block in `InferenceEdgeDTOs.swift`.
  Generated structs own their types, nested structure, explicit `CodingKeys`,
  and explicit `init(from:)`; the gate compares that block byte-for-byte with
  the contract output. Because decoding is declared in the generated type, an
  extension cannot silently replace it. The ownership scan also gives an early,
  focused error for direct or aliased extensions and top-level generated DTO
  redeclarations anywhere under `apps/ios`. Keep wire DTOs, including
  `PetIdentificationDTO`, in the generated block and map them into domain models
  after decoding.
- **Captured Media boundary**: `_shared/capturedMediaContract.ts` is the
  dependency-free source for the durable `scans.captured_media` outer-key/`_0`
  union. `validate_captured_media_dtos.ts` deterministically owns
  `CapturedMediaWireDTOs.swift` independently of the Gemini provider schema.
  Tests cover strict image/audio/video/description V1 fixtures, exact wrapper
  preservation, bounds and unknown/multiple-variant rejection, plus compatible
  numeric/ISO/missing description timestamps, key aliases, nested video audio,
  `localFile`, and empty manifests. Swift coverage must decode a complete
  historical row with the production PostgREST decoder, map device-local
  references away, and prove durable URL fallbacks still hydrate the scan.
- **Compatibility and numbers**: The final server contract is strict. Root Swift
  response properties are intentionally generated as optional so older cached
  responses and staggered client/server rollouts continue to decode. Every
  numeric node declares bounds that are enforced in the Edge runtime; integer
  values must be safe JavaScript integers and generate signed Swift `Int`, while
  JSON numbers generate Swift `Double`. Narrow integer and floating-point DTOs
  are not inferred from spelling or nominal range. `ai_reasoning` and
  `extracted_visual_traits` are intentional server-only fields: iOS receives
  reasoning under `insight_data` and does not decode retained visual traits.
- **CI gates**: `deploy.yml` invokes the complete discovery-based
  `test_supabase_tooling.sh` suite before any migration or Edge deployment,
  while `ios-project-guardrails.yml` invokes the isolated
  `validate_edge_dto_contract.sh` lane for every iOS source change. Both run the
  adversarial regression tests for both generators, both exact checked-in
  comparisons, and deployed runtime-contract tests. The read allowlist includes
  the complete `apps/ios` tree and asserts every current production source root
  is present. Shared-contract/tooling changes trigger both lanes; arbitrary app
  Swift changes trigger the lightweight iOS guardrail without initiating a
  backend deployment. The validator uses a separate frozen, third-party-free
  Deno config and lock.
- **Route integration coverage**: `_tests/identifyContractCoverage.test.ts`
  proves every Identify entrypoint parses the provider's unknown JSON, performs
  the final envelope parse before persistence/finalization, settles a charged
  invalid response as failed, and returns only the parsed envelope with the
  stable public error code.
- **Intentional changes**: For Identify, edit `contract.ts` and run
  `make generate-edge-dto-contract`. For Captured Media, edit
  `capturedMediaContract.ts` and run
  `make generate-captured-media-dto-contract`. Review the generated Swift diff,
  then run `make validate-edge-dto-contract`; do not hand-edit either generated
  block/file. Tests must accompany any new server-only field, compatibility
  rule, or source-root policy change.
- **Enrich response coverage**: `EnrichData.similar_species` and
  `SimilarSpeciesEntry` are a separate hand-written endpoint contract below the
  generated Identify block. Their additive metadata and legacy decoding behavior
  are covered by `InferenceEngineTests`, `ScanEnrichmentEndpointTests`, and the
  focused `enrich-scan` Deno tests rather than this Identify schema validator.
  The shared `EnrichmentExportFeedbackTransportTests` covers the endpoint's
  authenticated request, error, replay, and cancellation behavior; run the
  [enrichment/export/feedback matrix](../../apps/ios/Merian/Core/Network/README.md#enrichment-export-and-feedback-verification)
  for these moved endpoint tests and their feature callers.
- **Lookalike relation metadata**: Swift and Deno tests cover the additive
  `reason`, `visual_traits`, `confidence`, source/review, direction, and order
  fields. Older payloads and cached `lookalikesData` blobs without those keys
  must still decode successfully with empty/default metadata.
- **Public species projection privacy contract**:
  `_shared/publicSpeciesProjection_test.ts` builds a dictionary payload from a
  row fixture that includes scan/user/private fields and asserts those fields
  are not projected. It also verifies
  `publicSpeciesProjectionForbiddenKeys(...)` catches explicit leaks such as
  `scan_id`, `field_notes`, coordinates, and per-scan AI reasoning. This
  protects `/species-dictionary`, Explore detail similar species, and the
  shipped web species endpoint from mixing species-level dictionary data with
  scan-specific content.
- **Public species content quality**: `_shared/publicSpeciesProjection_test.ts`
  classifies dictionary rows as `complete`, `sparse`, or `needs_enrichment` from
  public reference-image, overview, habitat/distribution, and taxonomy signals.
  This keeps sparse-page UI behavior deterministic across iOS and the web
  frontend.
- **Exact external reference-media policy**:
  `_shared/externalImagePolicy_test.ts` covers original/resized/query variants
  and unrelated media; `_shared/external_test.ts` verifies live Wikipedia/GBIF
  enrichment omits the denied URL and keeps the next result;
  `_shared/publicSpeciesProjection_test.ts` covers normalized, legacy, and
  first-image promotion; and `refresh-species-content/db.test.ts` verifies
  neither cache nor normalized RPC writes receive the denied media.
- **Current-scan reference-image exclusion**: `InsightMediaGalleryTests`
  verifies Naturebook host/object-path matching, strict external URL identity,
  corrected page counts, shared inline/fullscreen ordering, preservation of
  other-scan and Wikipedia references, and `.loaded`-to-`.empty` normalization
  for all-duplicate sets. `MerianNetworkClientTests` verifies Explore reference
  attribution survives client-side filtering. On the backend,
  `_tests/migrationMediaContract.test.ts` locks the helper and unchanged RPC
  projection contract, while `_tests/explorePostDetailDb.test.ts` covers exact
  current-scan exclusion, other-scan preservation, ordered external references,
  and legacy fallback against Postgres.
- **Public web media attribution audit**:
  `_shared/publicSpeciesProjection_test.ts` covers
  `publicWebReferenceImageAttributionIssues(...)`, which the web species mapper
  runs before rendering or selecting metadata images. The audit flags every
  public image missing `license` or `attribution`.
- **Public species URL compatibility**: `apps/web/lib/species.test.ts` verifies
  lowercase ASCII slug generation, common/scientific/generic fallbacks, the
  80-character bound, canonical UUID-plus-slug paths, UUID-only and stale-slug
  redirect decisions, UUID validation, native UUID URLs, metadata, and the exact
  AASA path list. `SpeciesDictionaryDetailPresentationTests` locks the same
  canonical iOS share URL and slug rules, while `MessageScanShareCacheTests`
  verifies canonical, UUID-only, stale-slug, legacy-host, and custom-scheme
  parsing all produce only the normalized UUID.
- **Species content provenance contract**:
  `_shared/speciesContentProvenance_test.ts` verifies source assignment and
  refresh windows for dictionary fields, group tags, and lookalikes. It should
  be updated whenever `species_content_provenance.content_key`, source defaults,
  or refresh scheduling rules change.
- **Scheduled species content refresh worker**:
  `refresh-species-content/db.test.ts` verifies request validation, queue
  grouping/skipping, selective GBIF/Wikipedia field updates, reference-image RPC
  payload mapping, and provenance writes with a mocked Supabase client. It
  should be updated whenever the worker supports a new `content_key` or changes
  refresh safety rules.
- **Scheduled species model-content worker**:
  `refresh-species-model-content/db.test.ts` verifies request validation,
  service-role job claiming, outage recovery, partial-resolution retry,
  persistence accounting, and job completion with a mocked Supabase client.
  `lookalikeCandidates.test.ts` covers the shared `_shared/verifiedSpecies.ts`
  helper's exact GBIF/synonym identity, response bounds, taxonomy compatibility,
  deduplication, and provider-failure classification.
  `_tests/speciesLookalikeRecoveryMigrationContract.test.ts` locks service-only
  RPCs, read-only preview, versioned repair, and trigger suppression.
  `tests/species_lookalike_recovery.sql` is the transactional fresh-catalog
  evidence for queue ordering/backoff, one-time recovery, curation/provenance
  preservation, identity conflicts, bounded fan-out, and settled-empty behavior.
  It must execute through the database catalog runner; a connection-refused skip
  is not passing evidence.
- **Authenticated dictionary resolution**:
  `resolve-species-dictionary/handler_test.ts` owns authentication-before-work,
  normalized input, admission, existing-record reuse, provider failures, and
  cancellation before persistence. `db.test.ts` owns nonpublic lookup denial,
  strict saved-key/UUID verification, and nondisclosing identity-policy errors.
  `_tests/speciesDictionaryResolutionMigrationContract.test.ts` locks the
  service-only RPCs, independent admission, index, advisory lock, and
  missing-key fill. `tests/species_dictionary_resolution.sql` verifies the real
  catalog, denied roles, UUID reuse, legacy key persistence, conflicts, rate
  limits, and curation/trigger boundaries. Both loopback-only cases in
  `_tests/speciesDictionaryResolutionDb.test.ts` must execute against a
  disposable fully migrated database to prove concurrent accepted-name variants
  reuse a new or legacy canonical record; ignored cases are not concurrency
  evidence. Native service/state/merge regressions and manual navigation checks
  are listed in the
  [canonical Dictionary matrix](../features-and-hardware/16-species-dictionary.md#testing).
- **Native similar-species identity**: `SimilarSpeciesTests` covers canonical
  self/duplicate IDs, normalized scientific names, missing or malformed IDs, and
  distinct species sharing one common name. `FieldChatPresentationTests`
  verifies the matching comparison prompt uses the scientific name when the
  common label repeats.
- **Species dictionary enrichment migration contract**:
  `_tests/speciesContentMigrationContract.test.ts` reads
  `20260707153931_species_dictionary_enrichment_queue_backfill.sql` directly and
  asserts that sparse rows and every future insert path enqueue only the missing
  `gbif_wikipedia_reference`, `habitat`, `lookalikes`, and `group_tags` jobs.
  Run it with `--allow-read=services/supabase/migrations`.
- **Exact-media migration contract and database behavior**:
  `_tests/speciesContentMigrationContract.test.ts` locks the cleanup, filtered
  projection, and trigger definitions in
  `20260719023147_suppress_european_wildcat_roadkill_image.sql`.
  `_tests/merianReferenceImagesDb.test.ts` verifies the migration removes
  normalized and legacy variants, rejects reinsertion through the write
  backstop, and promotes the next permitted SQL result. The database test needs
  a running local Supabase/Postgres instance.
- **Scheduled Merian reference-image worker**:
  `refresh-merian-reference-images/db.test.ts` verifies request validation and
  RPC invocation; `_tests/merianReferenceImagesDb.test.ts` verifies threshold
  filtering for both image quality and species confidence, all-photo candidate
  expansion, per-species caps, confirmed-species resolution, Merian-first
  ordering, source visibility removal, and preservation across external
  GBIF/Wikipedia refreshes.
- **Public dictionary cache headers**: `_shared/http_test.ts` verifies
  `jsonResponse(...)` can merge endpoint-specific cache headers without dropping
  standard JSON/CORS headers. `/species-dictionary` uses this path for cacheable
  `200 OK` public dictionary responses; error responses stay uncached.

### `export-dwca/index_test.ts`

- **Global Anonymization**: Proves global rows use deterministic, versioned HMAC
  pseudonyms while personal rows retain the owner's UUID.
- **Precision Preservation**: Validates that personal, non-protected rows honor
  the canonical precision flag.
- **Protected Species Truncation**: Validates that matching protected statuses
  (`endangered`, `vulnerable`) explicitly drops exact map coordinates down to
  single-digit resolution metrics (`Math.round(lat * 10) / 10`) regardless of
  the original `gps_lat_exact` fields, completely shielding sensitive flora and
  fauna.
- **Null `species_dictionary` handling**:
  `generateDwcARow handles null species_dictionary without throwing` and
  `produces an empty scientific_name field` — guards against the pre-fix `|| {}`
  pattern that caused `deno check` failures when `scan.species_dictionary` was
  null. Verifies the optional-chaining fix (`species?.scientific_name`) produces
  a valid CSV row (not a JS runtime error string) for scans ingested before the
  species enrichment pipeline ran.

The surrounding export suite is intentionally split by boundary:

- `_shared/dwcaReleaseState_test.ts` proves only an explicit database Boolean is
  accepted and an unavailable/malformed service-only state fails closed.
- `request-export-dwca/db_test.ts` proves the route calls only the atomic
  request RPC and strictly maps `disabled`, `rate_limited`, `already_pending`,
  and UUID-bearing `queued` responses.
- `_tests/dwcaLaunchGateCoverage.test.ts` locks the private default-off
  singleton, first BEFORE INSERT trigger, per-user advisory request lock,
  constraint-specific duplicate handling, queue terminalization, grant
  revocation, continuation removal, cleanup retention, Edge boundary checks, and
  Release iOS presentation flag.
- `tests/dwca_export_launch_gate_security.sql` executes default-off state,
  table/routine ACL, static PL/pgSQL, transactional request denial,
  direct-insert denial, continuation absence, and archive-cleanup schedule
  presence against a disposable catalog.
- `archive_test.ts` proves occurrence and multimedia rows are appended
  incrementally, each bounded output includes its exact CRC, and encoding fails
  while appending beyond the fixed output buffer.
- `crc32_test.ts` locks the standard CRC check vector, proves ordered chunk
  composition equals a direct concatenated checksum (including empty
  boundaries), verifies cached byte operators through the maximum safe
  byte-count range, and rejects unsafe durable checksum metadata.
- `db_test.ts` proves the worker uses the claim-bound source-page RPC, accepts
  only consistent row/byte metadata, recognizes the empty completion sentinel,
  recognizes a changed-revision sentinel, and rejects oversized source rows,
  arrays, or multibyte elements measured in UTF-8 bytes. It also validates
  bounded due-job discovery and fail-closed queue-health parsing.
- `drain_test.ts` proves targeted intake fan-out is limited to one job,
  sequential scheduled oldest-due waves, soft-deadline exit, bounded discovery
  responses, failed-job suppression, and age/depth/expired-claim health
  classification with deterministic clocks.
- `pseudonym_test.ts` proves HMAC determinism, domain/key-version rotation, and
  fail-closed missing/short Base64 keys.
- `zip_test.ts` opens the lazy ZIP with an independent reader, checks
  deterministic output using precomputed entry CRCs, and proves assembly fails
  closed when streamed bytes do not match the durable manifest length.
- `storage_test.ts` proves fixed-size multipart buffering, bounded provider XML,
  completion, 30-second read-only archive signing, strict archive-key deletion,
  rejection of an embedded HTTP-200 `<Error>`, and best-effort abort after a
  failed part or completion. Work-chunk reads prove exact manifest bytes both
  with a valid declared length and with no `Content-Length`; absent length is
  never coerced to zero, and the streamed byte ceiling remains authoritative.
- `_shared/aws_test.ts` and `_shared/identify/moderation_test.ts` prove
  completion-sensitive R2 deletion accepts only 2xx or idempotent 404, rejects
  provider failure, and rolls back already-promoted public objects when staging
  deletion cannot be confirmed.
- `scripts/monitor_dwca_export_queue_test.ts` proves production monitor
  thresholds, continuation and archive-cleanup aggregate-response consistency,
  independent expired-lease/stuck-delete severity, failure policy, stable
  catalog/read/shape failure classification, always-fail acquisition behavior,
  unavailable queue values, raw-detail suppression, and operator-summary
  rendering.
- `tests/dwca_export_queue_security.sql` executes the service-only health RPC
  across due, live-claim, and expired-claim states and verifies its ACL,
  privilege allowlist, and outstanding-job partial index.
- `_shared/aws_test.ts` loads `docs/r2-lifecycle.json` and requires the global
  seven-day incomplete-multipart abort rule while continuing to reject any
  expiration rule for durable avatars. Deployment smoke checks separately
  require no expiration rule for durable free uploads or Pro uploads.
- `mail_test.ts` locks the job-scoped Resend idempotency key, bounded reply
  parsing, deterministic 4xx terminality, and ambiguous/transient retry
  classification.
- `worker_test.ts` proves duplicate deliveries do no work, the database claim is
  canonical, exactly one durable phase executes per call, row/byte overflows are
  terminal, source-snapshot changes are terminal before encoding/assembly/email,
  delivery revalidates after recipient lookup, an in-flight provider acceptance
  cannot make a newly invalid export complete, invalidated objects enter durable
  cleanup, permanent delivery rejection cannot retry forever, temporary chunk
  and final archive keys include the claim token, staged archives are reused
  privately, and only the winning lease can advance/finalize.
- `_tests/exportDwcaSecurityCoverage.test.ts` rejects webhook authority creep,
  public global-export access, OFFSET/full-buffer regressions, unbounded
  invocation work, JWT-secret reuse, and fallback salts.
- `_tests/exportDwcaMigrationContract.test.ts` locks the claim/RPC/index/grant
  migration shape, immutable canonical budgets, durable phase/cursor/manifest,
  lock-safe install/validation ordering, validated source
  cardinality/element-byte constraints, claim-bound 100-row/256 KiB source
  pages, version-2 creation-time immutable occurrence/multimedia DTOs,
  authoritative confirmed identity, row-at-a-time aggregate source-byte
  enforcement, page and full-member privacy fences, durable invalidation,
  private processing capabilities, failed DTO purge, 512 KiB chunks, claim-token
  key validation, minute resume cron, sorted canonical-job fencing before chunk
  DDL, and replacement CRC-bearing advance/manifest signatures and ACLs.
- `tests/export_dwca_security.sql` executes the ACL, live-lease, stale-token,
  immutable-row/result, finite rollout cohort, old-worker overwrite rejection,
  legacy-error sanitization, post-deadline claim, validated source constraints,
  aggregate page-byte cutoff, immutable DTOs, confirmed-identity projection,
  exact-GPS omission for non-precise jobs, ordinary-edit stability, live privacy
  revocation, private delivery URL constraints, phased cursor/manifest
  transition, terminal private-capability cleanup, budget overflow, and
  idempotent-completion contract against local Postgres.
- `tests/export_dwca_snapshot_security.sql` independently proves job insertion
  freezes both phase DTOs, later scans stay excluded, live taxonomy/media edits
  cannot change stored payloads, personal geoprivacy is scope-irrelevant, a
  protected-species coordinate-policy escalation or tombstone revocation returns
  no payload, an early paged row fails the full pre-assembly fence, oversized
  aggregate projection stops without retaining partial rows, snapshot routines
  pass static PL/pgSQL validation, and a terminal failed job purges the DTOs.
  `privileged_routine_security.sql` independently runs static
  PL/pgSQL/search-path/grant validation over the new definer RPCs.
- `downloadGrant_test.ts` and `download-dwca/*_test.ts` prove 256-bit opaque
  capability generation, hash lookup, exact query shape, stable fail-closed
  states, distributed retry windows, and no-store 30-second read redirects.
- `reconcile-dwca-archive-cleanup/*_test.ts` proves bounded oldest-due claim
  waves, delete concurrency, idempotent completion, durable release, runtime
  deadline exit, malformed-row rejection, and aggregate health thresholds.
- `delete-scan/db_test.ts` distinguishes true absence from database failure and
  locks the request-before-storage/completion-after-storage RPC boundary.
- `ScanDeletionEndpointTests.testDeleteScanRejectsUnconfirmedSuccessResponse`
  rejects empty, false, missing-key, and non-object 2xx bodies.
  `CloudDeletionSyncTests.cloudDeletionRequiresExplicitNetworkConfirmation`
  proves `invalidResponse`, HTTP, and transport errors all retain durable cloud
  erasure work; only a validated nil dispatch error may remove the pending task.
  The exact history-upgrade refusal is now a durable hold rather than a retry;
  the history preparation matrix above owns those persistence/paging cases.
  `cloudDeletionRetriesNeverEnterAnUnrecoverableState` proves exhausted legacy
  and contradictory terminal job statuses are repairable, while retry delay
  progression remains numerically capped without expiring an ordinary erasure
  retry. Explicit history holds are excluded before generic status recovery.
  `cloudDeletionDrainIsProcessSingleFlight` proves a competing foreground wake
  cannot claim, dispatch, or mutate the same pending erasure task while one
  process-local drain owns it. The persisted `.running` state intentionally
  remains runnable after process loss, so the in-memory latch cannot strand
  privacy work across relaunch.
- `auto-purge-nonbio/db_test.ts` proves the retention intake accepts only
  bounded integer RPC results and fails closed on database errors, malformed
  values, and local/remote limit violations.
- `reconcile-scan-deletions/*_test.ts` proves strict claim/health parsing,
  owner-fence validation, bounded multi-wave draining, compare-before-release,
  runtime-deadline exit, and warning/critical erasure-SLA thresholds.
- `scan-media-health/health_test.ts` plus `monitor_scan_media_health_test.ts`
  prove independent aggregate deletion backlog/expired-lease alerting and
  actionable privacy-erasure ownership.
- `_tests/dwcaDownloadAndScanFinalizationMigrationContract.test.ts` locks the
  private grant/rate/outbox schema, per-click full-member fence, legacy URL
  scrub, cleanup cron/ACL ledger, shared scan-generation lock, parent-row then
  advisory lock order for mixed DwC-A transitions, complete claimed-key
  disposition, completion-last canonical media invariant, and the bounded
  generation-locked non-biological retention selector with service-only ACLs. It
  also fails closed if disposable-catalog fixtures regress to a reserved
  PL/pgSQL identifier, reuse a tombstoned scan generation, omit explicit
  wire-string-to-enum casts, or validate the retired source-state-first DwC-A
  trigger routines. It also requires deletion coverage to establish eligible
  same-generation ingestion evidence before expecting owner recovery, and
  rejects completion routines embedded in composite Boolean post-state
  assertions. Its static-analysis contract requires every trigger routine to
  declare the relation OID that supplies its trigger context; ordinary routines
  alone use relation OID zero.
- `tests/dwca_download_and_scan_finalization_security.sql` executes those ACL,
  static-validation, ordering, rate-limit, capability-state, cleanup-lease, and
  health contracts against a disposable catalog. It also proves cleanup for an
  older archive generation cannot revoke the replacement grant or purge its
  source snapshot, while exact-current terminal cleanup can, and proves
  retention fences only expired non-biological controls while recent,
  biological, and account-tombstoned controls remain unfenced. Its scan ACL
  check single-sources the exact five-column rolling-client update allowlist:
  table-level API mutation and every anonymous column mutation remain denied,
  authenticated insert/reference or non-allowlisted updates remain denied, and
  every allowlisted update must exist. The matching forward migration contract
  verifies table and historical column grants are cleared before RLS-governed
  API reads, exact `service_role` CRUD, and the compatibility allowlist are
  reinstalled.

Public-web migration/DB/source-boundary coverage proves direct detail owns the
canonical anonymous card predicate and page reads use one combined statement.
Focused tests cover revocation after preparation, during staging, before
delivery, after recipient lookup, and while provider delivery is in flight.
Fresh-catalog replay remains mandatory exact-SHA base-production evidence even
while exports are disabled. Hosted maximum-shape PostgreSQL/Edge, provider,
queue-throughput, and positive capability-delivery measurements move to the
later feature-enable gate. The regression matrix and release verdict are
maintained in
[`14-dwca-and-public-web-release-hold-2026-07-27.md`](../backend-and-data/14-dwca-and-public-web-release-hold-2026-07-27.md).

The CRC tests deliberately assert correctness and bounded algorithm shape rather
than wall-clock timing, which is unstable on shared CI runners. The development
microbenchmark comparing cached versus per-part matrix construction is audit
evidence only. Production performance assurance before feature enable comes from
the maximum-shape hosted export and Metrics/546-log gate in the Supabase
deployment runbook; it is not inferred from the launch-disabled posture.

### `revenuecat-webhook/*_test.ts`

- **`signature_test.ts`**: Proves HMAC-SHA256 is calculated over the exact
  timestamp-prefixed raw body, supports multiple `v1` values, compares the
  digest safely, and rejects tampering plus timestamps outside the five-minute
  past/future window.
- **`index_test.ts`**: Validates the durable event ID and safe-integer event
  timestamp contract. It also locks current/original/alias UUID ordering,
  deduplication, anonymous handling, tombstone exclusion, and the separate
  `transferred_from` / `transferred_to` subject contract.
- **`subscriber_test.ts`**: Covers active and expired standard entitlements,
  recurring/grace-period expiry persistence, explicit lifetime null expiry,
  exact seven-day pass expiry, pass-refund exclusion with a later purchase,
  signed pass-policy purchase/revocation decisions, stable-source-only transfer
  inheritance, destination-history rejection, provider-lag retry, transfer-side
  promotion preservation/audit, server API authentication/URL encoding, and
  fail-closed CustomerInfo errors.
- **`handler_test.ts`**: Uses mocked RevenueCat and database boundaries to prove
  the order is signature verification → payload validation → durable duplicate
  lookup → authoritative lookup → one mutation transaction. A committed
  duplicate makes no provider request; replay rejection and oversized bodies
  make no external calls; a future event cannot poison the database watermark;
  subscriber-API failure makes no mutation call; purely anonymous events skip
  the provider but receive a durable ignored receipt; and both sides of a
  transfer are reconciled before one mutation call. Stable-principal cases also
  prove a refund persists a false pass-policy update and an unrelated later
  event cannot resurrect retained transaction history.
- **`_tests/revenueCatWebhookCoverage.test.ts`**: Source contract that keeps the
  processing order, deadline-driven reconciliation route/configuration,
  independent backlog monitor, and all three GitHub/Supabase secret bindings
  present.
- **`_tests/revenueCatWebhookMigrationContract.test.ts`**: Static SQL contract
  for the unique event ledger, per-event subject table, ordering watermark,
  snapshot-primary ordering, deterministic multi-user row locks, durable
  reconciliation queue/leases/backoff, expired-claim partial index, oldest-due
  health RPC, 15-minute cron timeout, service-only
  duplicate/mutation/reconciliation RPCs, RLS, and explicit revocations.
- **`reconcile-revenuecat-subscribers/db_test.ts`**: Validates each bounded
  claim wave and rejects malformed or inconsistent queue-health responses.
- **`reconcile-revenuecat-subscribers/worker_test.ts`**: Proves repeated waves
  drain beyond the former ten-record ceiling, stop at the monotonic cutoff,
  retain the three-fetch concurrency bound, apply newer snapshots, release
  durable failures, and prevent a background sweep from newly granting
  historical non-renewing pass history in both legacy and stable-principal
  queues. Worker-health tests keep unbound legacy prepared-proof age
  informational below the 100-proof warning threshold, warn/critical at 100/500
  proofs, and retain the combined 30/60-minute age policy once any legacy proof
  is bound.
- **`scripts/monitor_revenuecat_reconciliation_test.ts`**: Proves the 30/60
  minute age thresholds, expired-lease warning, fail policy, response schema,
  CLI safety, and operator summary. The tests lock parity with worker health:
  prepared-only legacy age is informational below the 100-proof warning count,
  legacy prepared-proof volume warns at 100 and becomes critical at 500, and a
  mixed prepared-plus-bound aggregate uses its combined oldest age
  conservatively. They also lock the protocol-3 rotation-health contract: the
  service RPC atomically terminalizes overdue `prepared` rows,
  `expired_prepared_count` is the number newly terminalized by that invocation,
  the returned prepared count/oldest age includes only still-live rows, any
  newly expired row warns, and live volume warns at 100 or becomes critical at
  500 by default. The production schedule makes the already-deployed principal
  aggregate unconditionally required, with no compatibility CLI flag. The
  additive rotation aggregate's scheduled mode comes from
  `resolve_deployed_health_monitor_modes.ts`: an ancestor SHA with a successful
  `main` production `deploy` job, the controlling migration, and the exact
  hosted smoke selects `required`; absent proof may select `expand-compatible`
  only before the 2026-09-19 UTC deadline. Resolver tests prove malformed API
  payloads, pagination drift, and Git-history ambiguity fail closed. A sole
  source-qualified `completed/skipped` deploy job is instead conclusive
  nondeployment regardless of why it was skipped: the resolver ignores that
  green run and continues to older workflow history. Missing, duplicate,
  incomplete, cancelled, and failed deploy-job states remain fail-closed, while
  the hard deadline removes any dependency on retained Actions history. Monitor
  tests prove that only the exact named rotation `PGRST202` becomes
  `not_deployed`/null in compatibility mode, while a missing established
  principal RPC, malformed response, authorization failure, and every unrelated
  RPC error fail closed. Both aggregates must be required before stable canary
  activation.
- **`scripts/revenuecat_customer_operations_test.ts`**: Covers delimiter-safe
  offline exports, conservative customer classification, canonical UUID
  formatting, exact explicit-cohort selection independent of current
  free/timed/permanent projection, permanent Auth evidence, duplicate/malformed
  and Ghost rejection, cohort hashing, finite grant expiration, zero-request
  dry-run, no-non-cohort request proof, already-active skip, successful
  get-or-create GET `201` followed by one POST `201`, rejected POST `200`,
  bounded retry, and secret-free per-customer failures.
- **`tests/revenuecat_webhook_security.sql`**: Executable pgTAP coverage for
  ACLs, direct-table isolation, duplicate delivery, a delayed expiration after
  renewal, a delayed purchase after refund, snapshot-primary ordering,
  reconciliation claim/application fencing, indexed expired-lease reclamation,
  backlog-health telemetry, event-ID/payload conflict, atomic transfer of source
  and destination, a deleted transfer source with a live destination,
  ambiguous-alias rejection, missing-user failure, and entitlement-version
  advancement. The no-webhook fixture applies two newer free snapshots to a
  never-subscribed account and verifies one ignored seed, no purchase subjects,
  cleared retry state, and the next 24-hour schedule. Keep this test in the
  disposable-database deployment gate alongside
  `privileged_routine_security.sql` and `ai_quota_security.sql`.

The identity test matrix now has two explicit lanes:

- **Serialized client authentication**: `AuthTransitionFoundationTests.swift`
  exercises the value-only generation-bound coordinator for competing Apple,
  Google, Sign out, and deletion operations, stale source/destination sessions,
  the nil expected-session sign-out path, exact-session account-work lease
  ownership, and sign-out single-flight. An unexpected still-signed-in SDK event
  cannot advance the generation expected by a signed-out transition.
  `AuthRuntimeStateTests.swift` exercises the observable owner that composes
  those values, including transition analytics completion, exact-session lease
  drain, event-generation fencing, and local sign-out invalidation.
  `AuthTransitionPolicyTests.swift` exercises wrong-controller Apple callbacks,
  exact transition/recovery admission, listener and authenticated-request
  fencing, cold-start adoption, OAuth rollback/metadata guards, exact
  anonymous-to-permanent provider-link admission, and purchase-handoff
  restoration. Its boundary matrix includes nil-session adoption and rollback,
  missing transition ownership, ordinary ownerless-request admission,
  stale-owner rejection, pre-update metadata admission, and rejection of
  anonymous or different-UUID direct-link results.
  `OAuthIdentityTokenPolicyTests.swift` owns provider-subject parsing and unsafe
  claim rejection. `OAuthSignInModelsTests.swift` owns normalized optional
  metadata and the replacement disposition. `OAuthSignInWorkflowTests.swift`
  owns analytics-suppressed session replacement, cancellation before and after
  installation, disposition-aware reconciliation, and bounded cancellation-aware
  Apple registration retry. `OAuthSignInCoordinatorTests.swift` owns
  existing-account replacement, anonymous same-UUID linking, provider-bound
  Ghost fallback, credential-before-metadata/purchase ordering, pending-handoff
  admission, fail-closed provider/transition agreement and Apple-required/
  Google-forbidden registration wiring, credential-registration failure,
  nonfatal metadata failure, provider-readiness failure, and pre-link
  cancellation. `OAuthSignInCancellationTests.swift` adds deterministic
  suspension gates for replacement, Apple registration, metadata, telemetry,
  entitlement, and public-author refresh; each cancellation must stop the next
  phase and any installed session must enter completion-owned cleanup. The
  replacement case cancels before the simulated SDK returns, then resumes
  through SDK mutation and an immediate cancellation check; it proves the
  mutation marker and exact transition expectation are recorded before the
  boundary throws and that neither completion nor publication follows. The Core
  Network architecture suite separately requires `isolated deinit` for
  main-actor cleanup and freezes the reviewed facade teardown list, including
  the two extracted task owners, and the exact residual generic Supabase Auth
  operation inventory. `OAuthProviderSignInCoordinatorTests.swift` owns
  transition admission, Google verification/recovery, Apple callback acceptance,
  retained completion-task lifetime, stale callback rejection, and
  mutation-aware rollback. `AuthenticationCallbackCoordinatorTests.swift` owns
  sixteen deterministic fallback-URL cases covering success order, pending
  purchase continuity, overlapping transitions and sign-out, anonymous-source
  rejection, exact linked-account refresh, different-account cleanup,
  installation failure before and after SDK mutation, zero publication after
  rejected adoption even when cleanup refuses ownership, pre-install
  cancellation, cancellation during installation, exact installed-target
  transition adoption, purchase readiness, and entitlement loading, unready
  purchase identity, and final-session drift. The coordinator creates no task
  and receives URL conversion, captured SDK-session capabilities, persistence,
  purchase, entitlement, cleanup, and diagnostics through injected boundaries.
  `GoogleOAuthAuthorizationLiveProviderTests.swift` owns presentation-context
  failure, value mapping, missing-token classification, and cancellation before
  the SDK call and after provider return.
  `AppleOAuthAuthorizationLiveProviderTests.swift` owns request scopes, exact
  controller retention, overlapping-request rejection, callback matching,
  cancellation, credential/registration mapping, malformed credential data,
  nonce generation, and SHA-256 compatibility.
  `AppleOAuthCredentialRegistrationServiceTests.swift` owns exact operation
  forwarding, rejection of every non-registered receipt, and unchanged
  transport-error propagation; its runtime selector is
  `AppleOAuthRegistrationServiceTests`. The consolidated
  `SupabaseAuthSessionServiceTests.swift` suite owns the OAuth cases alongside
  recovery projection and local sign-out forwarding. Run it with the OAuth
  coordinator/workflow suites and `CoreNetworkIntegrationArchitectureTests`. The
  Ghost merge client contract complements those tests by requiring manager
  delegation for both direct-link and replacement-session paths, requiring the
  live adapter to own both SDK operations, and rejecting either call's
  reacquisition by the facade. `AccountDeletionTransitionPolicyTests.swift`,
  `AccountDeletionIntakeWorkflowTests.swift`, and
  `AccountDeletionCleanupWorkflowTests.swift` exercise exact deletion
  classification plus durable intake, cleanup, restoration, and proof-retirement
  sequencing through injected effects. Intake coverage cancels before
  persistence, after the legacy marker, after v2 preparation, and after both v2
  markers to prove destructive dispatch never starts from a cancelled task.
  `AccountDeletionCoordinatorTests.swift` and
  `AccountDeletionRecoveryCoordinatorTests.swift` exercise the extracted live
  closure boundary: fresh v2 ordering, both state preflight gates, cancelled
  caller admission before transition creation, no-op recovery, marker routing,
  v1 replay, v2 accepted/noncommitted outcomes, acknowledgement retention,
  proof-only restoration, retirement, and stale-session refusal.
  `PurchaseIdentitySignOutWorkflowTests.swift` exercises ordinary and
  purchase-safe sign-out sequencing through injected effects, including
  preflight cancellation, cancellation between every identity phase, and proof
  retention around every legacy completion boundary.
  `PurchaseIdentitySignOutCoordinatorTests.swift` exercises stable/legacy
  selection, installed-proof routing, unrelated-source refusal, source
  restoration, initial and post-retirement unreadable-journal handling, ordinary
  anonymous replacement, account-work quiescence before exact-session retry,
  cancelled transition admission, and recovery-only reset admission.
  `PurchaseIdentityHandoffCoordinatorTests.swift` exercises cancelled-caller
  preflight, stable and compatibility completion order, same-context
  single-flight, transition-owner and stale-generation replacement,
  exact-session proof retention, terminal-only retirement, unreadable selection,
  and restored-source abandonment;
  `LegacyPurchaseHandoffRemoteServiceTests.swift` freezes typed compatibility
  operations and terminal classification; and
  `PurchaseIdentityHandoffStoreTests.swift` independently proves journal
  compatibility, validation, accessibility, write verification, and removal.
  `GhostProfileMergePolicyTests.swift`, `GhostProfileMergeWorkflowTests.swift`,
  and `GhostProfileMergeCoordinatorTests.swift` prove stable queue replacement,
  durable preparation, provider-transition mismatch and post-response source-
  session rejection, keyed task replacement, queue retry, terminal-only
  retirement, exact completion order, proof retention, and cancellation/session
  fences; `GhostProfileMergeRemoteServiceTests.swift` proves typed forwarding
  and provider/terminal classifications; `GhostProfileMergeStoreTests.swift`
  independently proves queue/legacy compatibility, fail-closed validation,
  device-only verified persistence, server-owned expiry, and exact removal.
  `AuthSessionBootstrapCoordinatorTests.swift` owns reusable-session admission,
  preflight and sign-out-wait cancellation, sign-out/quiescence order,
  exact-token single-flight, replaced-transition and different-owner isolation,
  true-missing anonymous creation and failure, network-error identity
  preservation, cancellation and transition drift, compare-before-clear
  replacement, and caller-owned final purchase/session fences. Ownerless
  restored/new-session tests prove Auth admission opens before purchase
  readiness; forced lifecycle replay and its newer-transition rejection belong
  to `AuthSessionLifecycleLiveProviderTests.swift`.
  `AuthSessionBootstrapLiveServiceTests.swift` owns cached/loaded identity and
  expiry projection, newly anonymous fresh-session projection, exact SDK and
  compatibility missing-session classification, unrelated-error rejection, and
  SDK failure forwarding. `SupabaseAuthSessionServiceTests.swift` owns the
  consolidated OAuth, recovery, and local-sign-out SDK boundary.
  `AuthLocalSignOutCoordinatorTests.swift` owns phase order, overlap, failure,
  transition, pre-SDK cancellation, canceled-task cleanup, and post-SDK external
  cleanup. Its separate colocated `AuthLocalSignOutFacadeTests` suite owns
  facade request-gate timing. `AuthSessionRecoveryCoordinatorTests.swift` owns
  ordinary and transition-owned exact-session refresh, cancellation/session
  drift around suspended operations, anonymous
  purchase/entitlement/final-readback admission, pending-handoff preservation,
  SDK sign-out failure, cancellation after SDK sign-out begins, caller-owned
  transition lifetime, and cleanup entry for a cancelled OAuth transition only
  after its SDK mutation, plus rejection of a replacement session installed
  during account-work quiescence. `AuthSessionLifecycleCoordinatorTests.swift`
  owns provider-neutral listener orchestration, state order, durable fail
  closure, accepted-deletion local entitlement projection reset,
  replay-owner-driven deferred sign-out cleanup, signed-out postflight, and
  post-suspension fences. `AuthLifecycleReplayCoordinatorTests.swift` owns
  replacement cancellation, transition carry-forward, stable-event obligation
  clearing, owner release during suspension, and no-op behavior when no listener
  event was deferred and replay was not forced.
  `AppleCredentialRevocationCoordinatorTests.swift` owns transition deferral,
  overlap, generation/identity drift, exact terminal-clear admission and
  stable-context replay, recovery deferral without immediate retry, explicit
  stable resume, context-change replay without a lost wakeup, cancellation,
  owner release during a suspended lookup, and fail-closed local clear;
  `AppleCredentialRevocationLiveProviderTests.swift` owns the SDK-state mapping
  and exact observer lifecycle. `SupabaseManagerTests.swift` retains
  account-work drain, consent-sync cancellation/await, deterministic Auth-header
  behavior, and facade-level state projection. The colocated
  `AuthLocalSignOutFacadeTests` suite owns sign-out request-gate ordering. The
  focused Apple/Google provider suites, not the manager suite, own provider SDK
  presentation, mapping, cancellation, and observer behavior. The Core Network
  integration architecture suite additionally pins exact-generation
  listener/bootstrap publication, replacement-session invalidation of the
  purchase principal, RevenueCat readiness, and server entitlement before Auth
  publication, transition-aware stable and legacy proof retirement, Google
  provider cancellation, the direct provider-link pre-mutation fence,
  disposition-aware OAuth replacement, post-suspension OAuth cancellation,
  conditional lifecycle replay, weak facade capture across replay dependencies,
  post-readiness bootstrap cancellation, stale Apple callback token retirement,
  exact-identity Apple clear admission, typed recovery outcomes, post-quiescence
  expected/current-session fencing, aggregate handoff-fence replay, and task-ID
  compare-before-clear cleanup. `EntitlementManagerTests.swift` rejects a
  response unless account context, user, request generation, and the single-row
  result all match. Authenticated-request tests must prove an A-bound body
  cannot dispatch as B, including foreground and background inference request
  bodies, and that a 401 releases its lease before recovery. Background
  inference dispatch must prove its typed request remains bound to the same Auth
  UUID as the lease held through the terminal URLSession callback—not merely
  `resume()`. Offline staging tests must reject a canonical but different-owner
  R2 manifest, carry the captured Auth UUID into URL signing and `upload_v2`,
  and hold that same account lease through upload completion. Parser tests
  retain legacy task compatibility but classify unprovable ownership as
  fail-closed. `BackgroundAccountWorkPersistenceTests.swift` must prove
  upload/inference retirement commits pending state and clears source-owned
  staging keys before task cancellation, while a legacy scan without an
  ingestion job receives one before background transport can resume.
  `OfflineQueueManagerTests.swift` must prove terminal callback registration
  happens before the actor hop and that `urlSessionDidFinishEvents` cannot
  invoke the system completion handler until every asynchronous queue/result
  write is finished. Failed inference dispatch must durably return
  `.inferencing` work to pending before cancellation or return.
  `SpeciesMetadataPersistenceTests.swift` must prove stale species metadata
  cannot overwrite a replacement identification. `InferenceEngineTests.swift`
  retains the engine-level Auth integration proof, while
  `InferenceWriteCoordinatorTests.swift` directly uses a cancellation-ignoring
  active write to prove the fence remains blocked until that task terminates and
  rejects newly submitted writes while closed. UI tests require the competing
  buttons to disable and forbid both “Ghost” and “guest session” presentation.
  `CollectionSyncTests.swift` proves collection sync neither invokes Edge when
  an Auth transition owns the session nor removes a tombstone when a transition
  begins during an in-flight request. It also proves a local reactivation cannot
  be deleted by the stale acknowledged snapshot, while the endpoint suite proves
  a classified `401` cannot start the Auth transition that would wait on its own
  collection task. RevenueCat tests admit only `verified` or `verifiedOnDevice`
  CustomerInfo and prove stable mode rejects promotional and missing/unknown
  store provenance for the annual alias while the explicitly approved
  legacy/account lane may admit its account grant. Shared authenticated-request
  tests also prove every recursive retry remains pinned to the initiating
  account and cannot adopt a replacement session. SDK/provider log bodies are
  discarded. Physical-device evidence remains mandatory for double taps, delayed
  provider sheets, kill/relaunch at each persistence boundary, first-unlock
  Keychain failure, 401 recovery, deletion, and account switch.

- **Legacy compatibility**: iOS seams prove prepare and verified Keychain
  persistence precede local sign-out, then bind → uppercase UUID RevenueCat link
  → `syncPurchases()` → server completion → entitlement refresh → same-session
  verification → proof removal. Edge tests prove StoreKit-only snapshotting,
  `store: app_store` admission, promo/missing-store exclusion, pass-history
  fencing, destination coverage, natural expiry, source renewal, immutable
  completed replay, cancellation, and foreground reconciliation. The static
  migration contract and `signout_purchase_handoff_security.sql` cover caller-
  derived identities, one-destination replay, bound completion after pre-bind
  expiry, deletion/cleanup/merge interlocks, lock order, and no profile
  movement.
- **Account deletion recovery v2**: protocol and handler tests prove strict
  two-proof prepare/commit/recover/acknowledge request shapes and that prepare
  never invokes destructive work. The migration contract and
  `account_deletion_security.sql` prove private/RLS tables, service-only ACLs,
  lexical proof locks, non-destructive `not_committed`, normal idempotent
  commit, proof-role separation, bounded pruning/health, and the two-device
  rule: a deletion-job insert converts only still-live preparations and
  permanently tombstones expired hashes without promoting them to 180-day
  capabilities. The fixture proves expiry before commit returns `not_committed`,
  while expiry retired during another device's commit returns the distinct
  non-authorizing preparation-expired state. iOS tests prove the atomic Keychain
  envelope, phase ordering, and exact cached-session re-adoption after
  definitive cancellation. Physical-device evidence must kill the app after
  envelope write, server preparation, commit, local sign-out, purge,
  acknowledgement, and proof removal, plus exercise a second-device commit.
- **Stable purchase principal**: The mirrored `Core/Security/PurchaseIdentity/`
  tests separate responsibilities. `PurchasePrincipalResolverTests.swift` proves
  strict legacy/stable DTO and policy behavior plus verified capability storage;
  `PurchasePrincipalSecureStateStoreTests.swift` freezes activation-fingerprint
  and monotonic-intent persistence, rejects any non-64-character lowercase
  hexadecimal activation input before a secure write, and freezes fail-closed
  malformed/unverifiable reads;
  `PurchasePrincipalResolverInteractionTests.swift` proves typed
  resolve/prepare/claim/cancel forwarding, response mapping, stable activation,
  route-missing-only fallback, and acceptance of the fractional PostgreSQL
  expiry shape returned by the live route. The deterministic policy suite also
  retains whole-second installed evidence while rejecting malformed or oversized
  timestamps. `PurchasePrincipalArchitectureTests.swift` freezes the exact owner
  inventory, declaration uniqueness, dependency confinement, private live
  payloads, the sole four-call Supabase adapter, and production file-size
  ceilings. Cross-surface source contracts prove the client generates and
  verifies a 256-bit `WhenUnlockedThisDeviceOnly` capability, serializes
  RevenueCat identity mutations, advances a persisted monotonic binding intent,
  clears legacy account attributes before stable readiness, writes no new
  account PII in stable mode, and makes no receipt-sync call for ordinary Auth
  rotation. `PurchaseIdentityHandoffStoreTests.swift` separately freezes both
  installed journal formats, exact keys, device-only accessibility, read-back
  verification, legacy decoding, protocol-3 state validation, and verified
  removal. `PurchaseIdentitySignOutWorkflowTests.swift` freezes the
  preparation-before-sign-out and proof-removal-last phase contract without
  resolving live Auth, endpoint, provider, entitlement, or logging effects. Its
  cancellation cases cover preflight plus each preparation/sign-out/anonymous-
  initialization boundary. `PurchaseIdentitySignOutCoordinatorTests.swift`
  separately freezes route and recovery policy across the injected SDK-session,
  journal, provider-readiness, restoration, and diagnostic boundaries, including
  fail-closed initial and post-retirement journal failures, recovery quiescence
  refusal, cancelled transition admission, and recovery-only reset admission.
  `PurchaseIdentitySourceHandoffCoordinatorTests.swift` separately freezes
  exact-source preparation, cancellation during compatibility preparation's
  final SDK-session read, proof retirement, aggregate fail closure, and failed-
  sign-out restoration; `PurchaseIdentityHandoffAuthJournalTests.swift` freezes
  Auth error adaptation; and
  `PurchaseIdentityHandoffPreparationCoordinatorTests.swift` freezes proof
  construction plus both stable durability checkpoints.
  `PurchaseIdentityHandoffCoordinatorTests.swift` separately freezes stable and
  compatibility completion across injected session, journal, provider,
  entitlement, remote-operation, and diagnostics boundaries, including
  destination, generation, and transition-owner replacement before proof
  removal. `LegacyPurchaseHandoffRemoteServiceTests.swift` freezes typed
  operation forwarding and terminal classification while architecture/source
  contracts pin the exact live Supabase DTO and invocation owner. Resolver
  protocol/DB/handler tests cover exact body shape, hash-only database input,
  route-missing-only fallback, provider fetch, StoreKit/promo separation,
  rollout changes, and public error mapping. Protocol-3 cases additionally prove
  exact prepare/claim/cancel request and response shapes, no client-supplied
  Auth or principal IDs, raw-secret exclusion from database input and logs,
  claims restricted to fresh anonymous sessions, exact completed replay,
  source-only cancellation, and fail-closed expiry/terminal conflicts. iOS
  source and unit coverage must keep the `preparing` proof journal durable
  before prepare, the `prepared` receipt durable before local sign-out,
  unrelated permanent sessions off ordinary resolution and RevenueCat linking,
  and the journal present until claim, RevenueCat readiness, a `true`
  entitlement-session result, and current Auth generation are all verified.
  Tests also require exact current-projection evidence before first pass
  adoption, locked completion revalidation, and reuse of an active principal's
  durable pass policy. Webhook/reconciliation tests cover stable-first identity
  resolution, separate stable and UUID queues, claim fencing, authoritative
  promo exclusion, and the previous bundle's mutation/scheduler adapters. The
  adapters share the cutover advisory lock and principal-before-user row-lock
  order with activation; the disposable
  `purchasePrincipalCompatibilityConcurrencyDb.test.ts` test rebinds an active
  principal to a previously unrelated Auth UUID, forces completion to win that
  race, and requires the delayed legacy mutation to leave no state, queue, or a
  legacy queue, then proves binding removes that evidence-free queue and a later
  identity update cannot recreate it. Static contracts keep durable
  legacy-provider state eligible for its separate compatibility queue rather
  than treating every stable relationship as grounds for deletion. A second
  schedule holds a pre-binding claimed queue, forces stable completion to own
  the user lock before cleanup, and requires the delayed reconciliation apply to
  lose its claim without state or synthetic-event writes.
  `purchasePrincipalSignoutRotationConcurrencyDb.test.ts` holds preparation
  against an unrelated permanent resolver, runs both claim-versus-source-cancel
  lock orders, expires a live preparation before claim, and pauses an ordinary
  resolver after begin so claim, cancellation, and expiry each prove the
  terminal `binding_intent_generation_fence` rejects its delayed completion. A
  later begin must advance above that fence before normal resolution can resume.
  These are disposable-database tests: a connection-refused self-skip is
  reported as unexecuted and cannot satisfy release evidence.
  `purchasePrincipalMigrationContract.test.ts` plus
  `purchase_principal_security.sql` cover RLS/grants, capability replay, same-
  install Auth rotation, fixed grant ownership, stable-before-UUID delivery,
  authoritative cutover, direct rotation-RPC denial, permanent/old-anonymous/
  wrong-proof rejection, deletion and Ghost-merge interlocks, exact claim
  replay, terminal intent fencing, deletion-time Auth-reference scrubbing, and
  rollback-only catalog execution. The client source contract requires handoff
  readiness to reread both durable local proof types and fail closed when either
  read is unavailable; it does not trust a cached presentation Boolean. Source
  review also requires a failed local sign-out to cancel only from the exact
  restored source and restore the exact linked provider/entitlement session
  rather than waiting for a later Auth event. Lifecycle coverage proves
  foreground activation invokes exact-identity recovery even while the current
  consent gate is closed; device testing must still prove the live retry.

Neither lane's unit/static coverage proves a live RevenueCat/StoreKit identity
transition or either OAuth provider. The rollout remains release-evidence-
blocked until one exact revision also supplies all of the following:

1. A complete disposable PostgreSQL replay under the pinned Supabase CLI,
   including both purchase-identity fixtures and all privilege, webhook, merge,
   deletion, and concurrency suites. Static contracts do not replace catalog
   execution.
2. While `mode: legacy`, the existing staged purchase, generic-401, healthy paid
   **Sign out**, promo-only, forced-failure/relaunch, and separate **Continue
   with Apple**/**Continue with Google** conflict cycles. Require one exact
   anonymous/custom-UUID pair, no `$RCAnonymousID`, the configured RevenueCat
   restore/transfer behavior, and no account-grant clone.
3. While `mode: stable`, a clean physical-device matrix for linked account →
   **Sign out** → cold relaunch → anonymous session → each provider, account
   switch, deletion, offline retry, first-unlock Keychain unavailability,
   reinstall/new capability, refund, renewal, pass, lifetime, promo-only, and
   mixed StoreKit/promo state. Kill once after the local `preparing` journal,
   once after server preparation, and once after a successful claim response;
   relaunch must reuse the same rotation proof and permit exactly one fresh-
   anonymous destination. Restore the source and prove exact cancellation;
   separately prove expiry stays closed, an older anonymous user is rejected,
   and an unrelated permanent session cannot call ordinary resolution or link
   RevenueCat while the journal exists. Inject an entitlement-session failure
   after a valid claim and require the journal and paid-operation fence to
   remain until the same destination completes RevenueCat and entitlement
   verification. One installation must retain the same server-issued provider ID
   through ordinary Auth changes, perform zero receipt syncs or provider
   transfers, and leave beta/promotion/support access on the owning account. A
   new installation must require explicit store restore rather than recovering a
   principal from account sign-in.
4. Old-client compatibility, adopted-customer PII scrub, dual-read projection
   comparison, account-grant migration/issuance, aggregate health, canary,
   rollback, and explicit production authorization evidence from the stable
   rollout runbook.

Record these artifacts with
`docs/release-evidence/purchase-identity-rollout-template.json` schema
version 2. Its rotation-specific database concurrency, iOS recovery,
unrelated-session rejection, entitlement-gate retention, live-rotation rollback
support, required rotation health, and expiry/count-threshold fields must each
be `passed`; broad `concurrency`, `kill_relaunch`, or
`required_principal_health` values do not subsume them.

The purchase identity rollout is separately covered by
`control_purchase_identity_rollout_test.ts`,
`purchaseIdentityRolloutControlMigrationContract.test.ts`, and
`purchase_identity_rollout_control_security.sql`. They prove dry-run-first
exact-SHA planning, strict evidence shape, approved-plan binding, owner-only
ACLs, exact checkout/project/database binding, freshness, idempotent exact
replay, concurrent one-receipt serialization, one-axis transitions, single-use
rollback references, and the absence of rollout mutation from candidate/deploy
workflows. These controls do not replace the external matrix or authorize an
apply.

The complete production hold and customer-path smoke matrix are in the
[RevenueCat customer identity incident](../incidents/2026-08-revenuecat-customer-identity-drift.md).

### `sync-collections/db_test.ts`

- **Atomic collection admission**: Verifies RPC errors throw and cannot trigger
  membership hydration or writes; accepted IDs continue while rejected foreign
  IDs remain skippable; duplicate input IDs use the database result rather than
  a client-side ownership guess.
- **Owner-joined membership writes**: Verifies additions call
  `insert_owned_collection_scans` with the authenticated owner, count skipped
  missing/foreign parents without failing unrelated work, and throw on RPC or
  membership-delete errors. The empty-accepted-ID path makes no membership DB
  calls.
- **Composite membership cursor**: Verifies the existing-membership reader
  advances from the final `(collection_id, scan_id)` key of a full page and
  never falls back to range/OFFSET pagination before calculating the delta.
- **Fresh-catalog security**:
  `functions/_tests/collectionOwnershipMigrationContract.test.ts` locks the
  migration shape, invoker/empty-search-path routines, ACLs, column update
  grant, owner-match trigger, cleanup, and split RLS. Executable
  `tests/collection_ownership_security.sql` proves foreign collisions, direct
  service owner-update denial, RPC/direct/RLS membership rejection, and Ghost
  merge compatibility against PostgreSQL.

### `_shared/entitlement_test.ts` and `_shared/aiQuota_test.ts`

These replace the former worker-cache tests. Entitlement tests must prove every
call observes durable database state and never upgrades a query error or missing
profile. They also lock current complimentary resolution, global protocol
cutover, and the narrowly authenticated internal replay bypass. Quota helper
tests must keep request IDs bounded to UUIDs, preserve original-analysis and
complimentary linkage, accept only route-derived fallback eligibility, protect
raw network addresses with a strong rotating HMAC, and fail closed when
configuration is missing. Database atomicity and ACL behavior belong in
`tests/ai_quota_security.sql` and `tests/complimentary_pro_scans_security.sql`,
not a mocked TypeScript client.

Reproduce the candidate workflow's **Validate authoritative AI quota coverage**
step with its exact permissions from `services/`. Its environment allowlist
covers `AI_QUOTA_IP_HASH_SECRET` and the five supported Supabase server-key
variables read by `serverApiKeyOptionsFromEnvironment`. The admission tests
install and restore a synthetic HMAC value and mock the database calls. The
source-read allowlist includes both `deploy.yml` and
`supabase-candidate-validation.yml` because the coverage tests inspect those
workflow contracts. No production secret or network access is needed. A broad
local `--allow-env` or `--allow-read` run cannot verify these CI permissions.

## Explore emoji-reaction verification

The
[canonical Explore contract](../rfcs/explore-page.md#emoji-reactions-update-2026-09-18)
owns the interaction rules; the
[reaction API](../backend-and-data/05-api-contracts.md#explore-emoji-reactions-2026-09-18)
owns Unicode identity, desired-state mutations, pagination, notification
capabilities, and backend-before-app rollout. These checks cover observation
posts and comments/replies; they do not introduce public-web reaction controls
or change Field Trip interactions.

### Automated coverage

| Boundary                     | Test owners and required assertions                                                                                                                                                                                                                                                                                                                                                                      |
| ---------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Catalog and validation       | `scripts/generate-explore-emoji-catalog.py --check`; `_shared/exploreReactions_test.ts` covers ordinary emoji, flags, modifiers, joined sequences, presentation aliases, text/multiple-emoji/oversized rejection, and capability validation.                                                                                                                                                             |
| Database and authorization   | `_tests/exploreReactionsDb.test.ts` and `tests/explore_emoji_reaction_security.sql` cover catalog parity, idempotent/retried sets, concurrent actors, multiple selections, removals, post ❤️ mapping, pagination, denied callers, visibility/moderation/blocking, and notification aggregation/capabilities.                                                                                             |
| Native state                 | `ExploreReactionStateTests`, `ExplorePostDetailViewModelTests`, `ExploreReplyLoadingStateTests`, and `ExploreReplyThreadViewModelTests` cover optimistic selection/removal, authoritative merge, rollback, stale refresh/page/account/route responses, shared post state, and notification reply copies.                                                                                                 |
| Native transport and routing | `ExploreInteractionEndpointTests`, `NotificationEndpointTests`, `NotificationAndPublicProfileEndpointTransportTests`, `AuthenticatedRequestRetryPolicyTests`, `ExploreNotificationNavigationCoordinatorTests`, and `ExploreNotificationRowPresentationTests` cover request/response compatibility, desired-state payloads, conservative write retry, capability flags, and post navigation/presentation. |
| Push                         | `send-push-notification/db.test.ts` plus the database reaction suite cover device capability, independent opt-ins, unread badge filtering, self-suppression, additions, and push-silent removals.                                                                                                                                                                                                        |

Use the checkout-local iOS build wrapper. Substitute an available simulator's
UDID; retain result bundles outside `.build` as described in the local storage
procedure above. A focused state run is:

```bash
make ios-local-build ARGS='simulator -- test -configuration Debug -destination "platform=iOS Simulator,id=SIMULATOR_UDID" -only-testing:merianTests/ExploreReactionStateTests -only-testing:merianTests/ExplorePostDetailViewModelTests -only-testing:merianTests/ExploreReplyLoadingStateTests -only-testing:merianTests/ExploreReplyThreadViewModelTests'
python3 scripts/generate-explore-emoji-catalog.py --check
```

Include the transport, notification, and playback suites for changes to those
boundaries. New source/resource changes also require `make xcodegen`,
`make validate-ios-project`, and the appropriate `make ios-local-build` build.
Do not hand-edit the generated project or create another retained DerivedData
cache for this feature.

Focused backend verification from the repository root:

```bash
deno test --config services/supabase/functions/deno.json --allow-env --allow-net --allow-read services/supabase/functions/_shared/exploreReactions_test.ts services/supabase/functions/_tests/exploreReactionsDb.test.ts services/supabase/functions/send-push-notification/db.test.ts
```

Database assertions require the disposable migrated database and an explicit
`SUPABASE_DB_TEST_URL`; an unavailable explicitly configured test database must
fail. A run that skips local DB cases is not database validation. Follow the
Supabase gate procedure above for migration replay, all catalog/security tests,
recursive Function type checks, complete Edge and tooling suites, database lint,
DTO drift, and formatting. Candidate and deployment workflows discover the
reaction Deno tests through `deno task test` and the pgTAP fixture through
`test_database_catalogs.sh`; the focused command is not a replacement for those
complete gates.

### Native interaction matrix

Reaction haptics also require physical-device verification: picker opening uses
sheet feedback; emoji/chip/More taps use one immediate selection pulse; network
success does not add a second pulse and failed mutations retain error feedback.
Check both haptics-off and expedition-mode suppression, no pulses while
typing/scrolling, and post ❤️ picker versus direct Heart behavior.
`ExploreReactionStateTests` guards response deduplication and failure feedback;
`HapticFeedbackPolicyTests` guards shared preference admission. Simulator tests
cannot establish the physical feel of these interactions.

The reaction state suite also exercises queued selections of different emojis,
independent removal, and unavailable-route rollback across queued requests while
preserving existing reactions and likes. The unavailable-route regression also
verifies action-specific add/remove error copy and restoration after a failed
removal; notification reply rollback uses the same contextual copy. A passing
mocked transport/state test does not prove that the app's configured backend has
the new reaction routes; see the
[reaction rollout diagnostics](../backend-and-data/05-api-contracts.md#reaction-rollout-order)
when gateway failures undo optimistic selections.

| Surface or state                                         | Manual verification                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
| -------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Feed, hashtag cards, Map preview, post detail            | Comment → Heart → Add reaction → emoji chips, with no Share in any action row. Feed and hashtag chips reach the right edge with a scrollable end inset; Map discovery cards match the Map preview controls. Feed comments open their sheet; detail comments focus the inline thread. Share remains in the detail toolbar before Options and retains content and destinations. Author/grid navigation opens the same shared post state.                                  |
| Picker on posts, comments, replies, notification replies | Starts at medium, expands to large and on search; Search names/keywords and category metadata. Verify a dense emoji-only grid, no category filter row or Done button, default skin tones only (also in search), flags and joined sequences, and VoiceOver names. Existing toned reaction chips remain usable. Swipe down dismisses without selecting. Selecting adds once and dismisses; reselecting does not remove. Post ❤️ uses Like; comment ❤️ remains a reaction. |
| Counts and overflow                                      | Multiple different reactions per viewer; chip taps toggle, highlight viewer selection, remove zero-count chips. Load more groups, retry failures, and reveal a newly selected out-of-page group. Existing count changes and pagination do not jump the strip.                                                                                                                                                                                                           |
| Layout and accessibility                                 | Narrow screens, light/dark mode, VoiceOver names/selected state/counts, and Dynamic Type through accessibility sizes. At `xxxLarge` and accessibility sizes, chips occupy a second scrolling row. Fixed controls remain usable; reaction scrolling fills the remaining row width and fades only toward hidden content.                                                                                                                                                  |
| Lifecycle and failures                                   | Video suspends while the picker is presented and resumes according to existing playback intent. Exercise dismissals, navigation, refresh, account changes, blocked/unavailable targets, network failure, visible errors, and rollback across feed/detail and notification reply copies.                                                                                                                                                                                 |
| Activity and compatibility                               | Another actor's addition groups by post/emoji, updates unread state, and routes to post detail; self-actions are suppressed. Removal recomputes without a push. List/count/read and registered devices with omitted/false capability exclude post reactions; true capability includes only eligible activity. Verify push opt-ins and badges only in an explicitly authorized test environment.                                                                         |

Realtime is an opaque invalidation signal: the underlying own-row change stream
is not capability-filtered. Older clients refresh through filtered notification
endpoints rather than decoding the new row type from that event.

Passing automated tests does not establish device gesture, VoiceOver, visual,
media-lifecycle, APNs, or deployed-environment verification. Record those
results separately in candidate evidence; do not mark an unperformed manual
check passed.

The tooling documentation-link gate also allows read-only access to `resources`
so links to the versioned emoji catalog maintenance guide are verified.

### Post reaction people verification

`ExplorePostReactorsViewModelTests` covers unique-person summary grammar,
identity-based page merging, complete emoji arrays, refresh/page races,
invalidation, account changes, and explicit failure retry.
`ExploreInteractionEndpointTests` locks the initial/cursor request and typed
response, including the reactor's public username. Reactor decoding covers
username preference and a neutral label for missing/blank usernames without
falling back to first/last names. `ExploreAuthorProfilePresentationTests` covers
reactor user ID and public metadata mapping to a profile route. Include existing
reaction, detail presentation, and shared architecture suites when running the
local iOS wrapper.

Backend `get-explore-post-reactors/types.test.ts` covers UUID and
optional-cursor validation. `exploreReactionsDb.test.ts` covers likes plus
multiple emoji counted once, inclusion of self/owner, blocked and shadowbanned
actor removal from every projection, stable UUID continuation after cursor-actor
removal, and denied callers/hidden/unshared/deleted posts. The migration
contract and `explore_post_reactors_security.sql` pin grants and caller guards.
The username migration contract and populated database test verify projection
from `users.public_username` without replacing display or preview names. Full
candidate Deno and pgTAP discovery includes these tests.

Manual device checks: summary appears only below detail actions; zero actors
hides it; loading and failed summary reads show no spinner, retry message, or
reserved space; a successful nonempty read reveals the line. One/two/many copy
matches distinct people; tapping opens medium/large sheet with feedback and
pauses video; all emojis remain readable via horizontal overflow; More and retry
work; dismiss restores the existing media intent. Confirm sheet rows use
`@username` in both sheet rows and the aggregate summary. Tap a reactor avatar,
username, and row background: the sheet must dismiss before the public profile
opens in the parent stack or standalone host. Verify profile depth restrictions,
horizontal emoji scrolling, and no stale navigation after leaving the detail.
With an older payload, the sheet must show "Username unavailable" rather than a
first/last name; applying the username migration is required for real handles.
Aggregate tests cover one/two/many username grammar, count-only fallback for
missing/blank usernames, retention of initial actors across later pages, and
replacement on refresh. Check long usernames, large Dynamic Type, VoiceOver
names, dark mode, and removal or account switching while requests are pending.
Automated passes do not establish these manual or deployed checks.

## Species discovery search verification

The
[Species Dictionary search contract](../features-and-hardware/16-species-dictionary.md#conversational-discovery-search)
owns the user experience and session rules. The
[endpoint README](../../services/supabase/functions/species-discovery-search/README.md)
owns wire bounds, AI accounting, public eligibility, and pagination. This search
is separate from single-species Field Chat and category-list name filtering.

| Boundary                              | Executable coverage                                                                                                                                                                                                                                                                                                                                                                                         |
| ------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Session and concurrency               | `SpeciesSearchViewModelTests`: follow-up context, automatic species-then-sightings reads with one question, per-section cursors/deduplication, reset during either read, obsolete-result rejection, failed species replacement preserving draft/results, partial sightings failure/retry, cancellation recovery, clarification across pagination, and rapid filter edits composing against pending context. |
| Local visibility                      | The same suite covers removed-post revisions and a blocked author's previously unseen post arriving after the block, while preserving another author's result. `SpeciesSearchSightings` gates both shared-store registration and rendered cards.                                                                                                                                                            |
| Wire validation                       | `SpeciesSearchResponseTests`: version, request identity, result kind, context, clarification message/context, cursor key decoding, and cursor-to-page binding. `SpeciesDiscoverySearchEndpointTests` locks the typed authenticated POST, absence of caller-supplied viewer identity, and rejection of another request's response.                                                                           |
| Layout artifacts                      | `testSearchVisualFixtures` attaches introduction and result renderings in light/dark appearance, including single/paired sightings and welcome/results at `accessibility3`, and checks that no text field becomes first responder on entry. These are synthetic UI fixtures, not real database records or live-provider evidence, and require visual inspection.                                            |
| Edge interpretation and orchestration | `species-discovery-search/contract_test.ts` validates bounded requests, enums, cursors, nonempty model messages, and prompt boundaries. `handler_test.ts` covers consent/quota commit before provider dispatch, direct name lookup without AI, context-only reads, unsupported requests, and provider-failure accounting.                                                                                   |
| Visibility-safe enrichment            | `species-discovery-search/db_test.ts` preserves the RPC's health-filtered media array and rejects an unexpected raw-media table read.                                                                                                                                                                                                                                                                       |
| Database security and retrieval       | `_tests/speciesDiscoverySearchMigrationContract.test.ts` and `tests/species_discovery_search.sql` cover service-only invoker privileges, caller denial, public biological eligibility, names and descriptive matching, cursor continuation, and viewer-aware public-sighting removal/block/quarantine rules on a fresh migration replay.                                                                    |
| Operational inventory                 | `_tests/aiQuotaCoverage.test.ts` includes the dedicated provider operation. `tooling_gate_test.ts` requires the route in deployment's critical user-route denial smoke; `documentation_contract_test.ts` keeps the current runbook and historical incident scope aligned.                                                                                                                                   |

`SpeciesSearchViewModelTests` also verifies nonrepeating prompt/illustration
rotation and that loading/reusing the starter catalog never invokes AI search.
Existing `SpeciesDictionaryCatalogViewModelTests` owns the reused loader's
cancellation, retry, and stale-response contracts.

The native search suites are selectors in
`scripts/config/ios-runtime-audit.json`. Run focused tests through
`make ios-local-build`, using its shared checkout cache; then run the complete
affected native and Supabase candidate gates. Use a freshly replayed disposable
database for the SQL and Edge integration suites. The Supabase tooling gate also
checks documentation links and source contracts.

Manual acceptance remains separate from automated passes:

- Open search while the overview is loaded, loading, and unavailable. Check
  entry spacing and the keyboard staying closed until composer interaction.
  Verify the 3D illustration changes when the welcome screen reappears or New
  search is tapped, without changing during typing. Check the centered heading,
  three stable prompts, a different prompt set after New search, explicit
  submission, and reset during a request. Confirm the six-item recent-species
  grid opens real detail routes, uses two columns (one at accessibility text
  sizes), and retains successful rows on return. Exercise grid loading, empty,
  failed-image, and retry states without blocking the composer.
- Retrieve a known common/scientific name, then a descriptive query with
  dictionary-supported excerpts. Refine “Orange and black insects” with “Only
  butterflies”; check both sections use the updated criteria and media scope is
  visibly Sightings-only. Exercise clarification and unsupported geography/date
  requests against the live provider in an authorized test environment.
- Distinguish no species from no public sightings. Exercise pagination, offline
  submission, recovery, retry, rapid filters, and account changes while requests
  are suspended. A failed species replacement keeps the draft and last results;
  a failed automatic sightings read keeps the newly loaded species and retries
  only sightings without another AI interpretation.
- Open each detail type and return: both sections, results, draft, and scroll
  anchor must remain. Closing Explore and reopening must start a fresh session.
- Block an author or remove a visible post while a result request is pending.
  Check cards do not reappear, quarantined media stays absent, and publication
  dates say **Shared**. Hidden/private records must not enter model
  explanations.
- Inspect VoiceOver labels, section order, focus order and keyboard interaction;
  large Dynamic Type, narrow screens, and light/dark appearance. At all text
  sizes New search is icon-only visually but retains its spoken label. Confirm
  the composer text is vertically centered and prompt arrows point right.
  Confirm one sighting matches the species card width and two sightings share
  the full row, with Species above Community sightings.

Local test passes and inspected fixture attachments establish only local source
validation. Live-provider behavior, manual VoiceOver/device navigation, and
hosted deployment verification remain separate evidence; do not infer them from
simulator fixtures or the existing Field Chat beta authorization.

## Shared map navigation verification

The
[map navigation contract](../features-and-hardware/24-explore-bottom-menu.md#shared-map-navigation)
is exercised by `merianTests/MapPreferencesTests` and
`merianTests/MapNavigationTests`, plus `ExploreMapViewModelTests` and
`PrivateScanMapTests`. Coverage includes style restoration and cleanup
retention, account-isolated bounded label history, payload minimization,
cancelled search, account purge during lookup, ambiguous recent results, offline
errors, and location requests invalidated by newer navigation.

The existing
`merianUITests/testPrivateScanMapCollectionNavigationFiltersAndInsight` flow
also toggles map style, opens search without a keyboard, types a query, and
selects a synthetic result. Its existing Debug seed injects search dependencies
and isolated history defaults; it never calls the live place-search provider. It
does not prove real search quality, live permission handling, or satellite tile
availability. Those remain manual checks alongside narrow-screen, light/dark,
Dynamic Type, VoiceOver, Reduce Motion, and offline behavior on both maps.

Use `make ios-local-build` for focused and complete-target simulator runs. Run
XcodeGen/project validation and SwiftLint as part of the affected iOS gate.

## Audio confidence V2 verification

The shared audio schema and both audio-only prompt bindings use one confidence
definition. `_shared/ai/ai_test.ts` and the evaluator/comparison tests bind the
V2 references while retaining model settings and numeric thresholds. The
normalizer matrix tests both sides of the candidate cutoff and all four result
states; `SpeciesDataEdgeResponseTests` exercises the decoded score and actual
badge presentation for Flash and Pro, including high-confidence unresolved and
Human cases.

`fieldTripAtomicProgressDb.test.ts` proves that high presence confidence, Human
taxonomy and Human overrides cannot earn standard/Event credit. It also
exercises completed-credit withdrawal, receipt invalidation, preference
retention and the forward migration against simulated historical invalid credit.
The static migration contract and `field_trip_subject_eligibility.sql` cover
private helper ACLs and the atomic trigger boundary. Run these against a
disposable database replayed from the complete migration history. Fixture
success does not establish acoustic accuracy or calibration; a new live
comparison must have its own frozen V2 input/settings plan.

## Independent OpenAI consent infrastructure

Beta OpenAI access and the dormant strict consent machinery use the existing
consent lifecycle and local simulator gate; no provider key or paid inference is
required. `AIProcessingConsentCoordinatorTests` covers access for absent,
granted, revoked and older-version histories, suppressed collection, unchanged
receipts and current-account fences. Strict-mode tests retain explicit receipt,
independent parent, stale dialog, cancellation and persistence-failure coverage.
`InsightQueuedRetryPresentationTests` checks generic beta pause copy and
explicit online retry, plus dormant permission presentation.
`InferenceFailurePresentationTests` verifies that beta legacy denial has no
permission prompt or automatic retry.

`OfflineQueueOpenAIPermissionTests` checks retained media and history through an
explicit retry, including previously revoked OpenAI consent, and rejects missing
or released funding, wrong owners/scan IDs and account transitions. The runtime
audit includes `testBetaOpenAIResumePreservesPausedScanWithoutConsentUI`: the
Debug-only legacy receipt fixture verifies normal retry and saved-scan
navigation without a provider call. `ConsentRemoteOpenAITests.swift` retains
fixed-recipient append, cross-provider replay and owner-head mapping tests. Run
the complete `merianTests` target through `make ios-local-build`, plus the
source/project gates; CI retains the full unit, critical UI smoke and Release
archive requirements.

`openAIConsentMigrationContract.test.ts` is discovered by the migration gate.
The disposable `openai_consent_security.sql` catalog covers role ACLs,
provider/version/adult/Terms proof, immutable replay, stale grant rejection,
independent withdrawal, merge preconditions/reparenting and account deletion.
`openai_photo_routing.sql` and `identification_recipient_preflight.sql`
additionally verify beta admission across historical OpenAI choices without
editing evidence, while preserving ordinary consent, protocol, assignment and
quota failures. `legalConsentConcurrencyDb.test.ts` includes overlapping OpenAI
grants and revocations and same-ID Gemini/OpenAI collisions in both arrival
orders. Set `SUPABASE_DB_TEST_URL` to the task-owned disposable database; never
use production for these fixtures. The complete Supabase candidate gate runs
these tests.

These checks prove consent mechanics, not public legal approval, model quality,
production OpenAI authorization or a live provider rollout. Retain source and
validation status in the
[implementation record](../rfcs/identification-provider-openai-consent-2026-09-26.md).

## Identification Result Provenance Compatibility

`IdentificationResultProvenanceTests` covers required nullable configuration
keys, known Gemini profiles, unknown/malformed present metadata, legacy absence,
confidence/review presentation, live persistence and historical reconciliation.
The generated DTO and executable contract gates verify optional non-null
Identify metadata separately from model-output schemas. The four producer/replay
suites verify that the client receives the same immutable snapshot saved with
the scan.

For V52,
`MigrationPlanTests.v51StoreMigratesWithAllSavedStateAndLegacyProvenance`
creates a complete frozen V51 store, checks the production metadata decision,
uses the immediate-predecessor plan, preserves all entity types and
relationships, and reopens saved provenance. Run migration/startup suites on
installed supported runtimes and record unavailable runtimes. Physical
released-binary install-over remains a release gate in the startup recovery
runbook, not evidence implied by these synthetic fixtures.

## Staged review and shared Describe validation

The
[current capture contract](../features-and-hardware/29-staged-capture-review.md)
owns behavior. The
[dated implementation record](../rfcs/staged-review-shared-describe-2026-09-26.md)
retains the exact provider/provenance dependency, implementation SHAs, completed
local results, and outstanding distribution evidence.

| Boundary                                                                                                                                       | Executable coverage                                                                                                     |
| ---------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------- |
| Draft generation, automatic attempts, readiness, shared text, copy ownership, preferences, paywall copy                                        | `CaptureDraftSessionTests`                                                                                              |
| Both photo/audio and note input orders; exhausted-Pro/remaining-Free funding; enqueue and same-scan retry                                      | `CaptureAdmissionTests`, including `CaptureAdmissionNoteTests.swift`                                                    |
| Gallery minimum-one entry vs actual selection, pending-text picker limit, stale admission after discard, refinement/historical text and replay | `CaptureWorkspaceViewModelRefinementTests`, including the submission, staging, refinement-description, and replay files |
| Recipient evidence shape and video-derived classification                                                                                      | `IdentificationPreflightTests`, plus existing preflight transport, consent, provenance, and replay suites               |
| Expedition preference persistence without entitlement, thermal restoration, background sync, haptic suppression                                | `HardwareOrchestratorTests`, `HapticManagerTests`, existing Settings preference tests                                   |
| Toolbar/media capacity and action availability                                                                                                 | `CaptureStagingToolbarPresentationTests`, `CaptureControlBarPresentationTests`, `StagedCaptureTests`                    |

Run focused selectors while iterating, then the complete native gate with the
repository wrapper and checkout-local caches. Use an installed simulator UUID:

```bash
make ios-local-build ARGS='simulator test -configuration Debug -destination "platform=iOS Simulator,id=<SIMULATOR_UUID>" -only-testing:merianTests -parallel-testing-enabled NO -collect-test-diagnostics never'
```

The mounted UI selectors are:

- `merianUITests/merianUITests/testFinishedRecordingJoinsTrayWithoutIntermediateReview`

- `merianUITests/merianUITests/testDescribeFirstLaunchRendersAndOpensPrompts`
- `merianUITests/merianUITests/testDescribeTextAreaFocusesFromLowerRegion`
- `merianUITests/merianUITests/testSharedDescribeReviewAndConfirmedDiscard`
- `merianUITests/merianUITests/testNoteAtMediaCapacityWithLargerText`
- `merianUITests/merianUITests/testStagedAudioBadgeOpensPlaybackReview`
- `merianUITests/merianUITests/testWrappedReanalysisTrayKeepsEveryNodeAndActionVisible`

Run them with `make ios-local-build ARGS='simulator test ...'`, passing one
`-only-testing:<selector>` for each and the same destination/diagnostics
options. The lower-area test explicitly waits for keyboard readiness before
typing. The capacity test verifies the fixed actions and note access at
accessibility XXXL without horizontal scrolling. The audio-review test covers
the compact row and 52 pt circular submission action at the largest standard
text size; the capacity test checks the same diameter at accessibility XXXL; the
reanalysis test seeds historical evidence that wraps to multiple media rows and
checks every node plus both actions remain reachable. It switches to Record and
Scan with a remaining physical slot and requires a visible capture control with
at least 16 pt clearance above the media container (allowing 1 pt for rendered
geometry rounding). The shared-text test verifies initial staging, retained
edits, Keep editing, and confirmed discard. Run the wrapped cases on a
small-screen earlier-iOS simulator as well as iOS 26 to check material and
Liquid Glass rendering. Captured screenshots supplement the assertions; they do
not establish physical-device VoiceOver or thermal behavior.

The
[September 27 adaptive-toolbar validation record](../rfcs/adaptive-staged-toolbar-2026-09-27.md)
records the tested source state, retained local results, review fixes, and
outstanding device/exact-SHA checks. It is local working-tree evidence, not
release approval.

Full native validation must retain admission, recipient-preflight, consent,
provenance, migration, and durable same-scan recovery suites. Backend evidence
requires the existing Supabase candidate gate, media/Edge DTO checks, and
`complimentaryScans_test.ts`; do not substitute local native checks for the six
database-dependent checks or exact-SHA hosted CI. Run project membership, event
routing, privacy, transport, migration guards, SwiftLint, and Markdown
formatting as applicable; regenerate the project if source membership changes.

Manual acceptance still includes setting changes during photo/audio/video/import
preparation and required crop, a second media item in progress,
historical-editor isolation, permission/recipient/version recovery,
Free/expired/unverified/offline Expedition access, and restoring normal upload
eligibility without bypassing funding or consent. Check Light/Dark, Reduce
Transparency, effect reduction, VoiceOver, narrow-screen overflow, and the
four-slide paywall after removal of the Expedition slide. Actual released-V51
install-over and second launch remain a separate distribution gate.

**Local evidence (27 September 2026):** The final production-code run passed
1,372 XCTest cases and 3,008 Swift Testing cases. After the UI
keyboard-readiness fix, all four UI selectors passed three consecutive
iterations (12 executions). Exact commits and retained result bundles are in the
dated implementation record. These results do not imply server deployment, app
distribution, or completion of the remaining physical-device and database
checks.

### Reported content visibility regression coverage

Run `reportedPostVisibilityDb.test.ts`, `reported_post_visibility.sql`, the
`species-dictionary-for-viewer/handler_test.ts` and dictionary viewer-media
tests, then the complete database catalogs and Deno suite. Native
visibility/store and dictionary cache tests accompany the iOS gates. Manual
acceptance covers immediate removal, presentation/media dismissal, stale
requests, cached map regions, widget writes, account switches and cross-device
next reads, as specified in
[the visibility contract](../features-and-hardware/30-reported-content-visibility.md).

### Direct audio staging validation

`AudioCaptureManagerTests` covers early/paused/maximum completion without normal
review, duplicate completion, and acknowledged versus unclaimed file cleanup.
`CaptureDraftSessionTests` covers exactly-once audio staging, original-byte and
boost-default preservation, stale-generation cleanup without clearing a newer
operation, failed completion with existing text, and capacity-loss manual retry.
Existing draft tests retain attempt-bound Auto-submit and preference revocation.
Recovery playback/boost controller tests explicitly enter the exceptional path.
The audio completion matrix exercises early and maximum-duration completion with
Auto-submit enabled initially, enabled mid-recording, disabled then re-enabled,
new or existing text, and reanalysis.

`testFinishedRecordingJoinsTrayWithoutIntermediateReview` seeds a bounded WAV
and active recording identity, then taps the production Finish recording control
from recording and paused states. It checks direct staging, enabled submission,
absence of intermediate retry, staged boost selection, preview removal, and
restored recording capacity. The fixture never requests microphone hardware or
provider inference. Real microphone routes, duration-limit timing, and
background/interruption behavior still require physical-device verification.

The [direct-audio validation record](../rfcs/direct-audio-staging-2026-09-27.md)
records the source base, retained simulator results and screenshots, and
remaining device checks.

## Dormant primary identity native checkpoint

V53 is exercised by
`MigrationPlanTests.v52StoreMigratesWithPrimaryIdentityAndPreservesLegacyState`:
all saved entity types, relationships, provenance, nil new fields, source-plan
selection and current-store reopening. All supported plans must retain their
source-specific stages and end with lightweight V52→V53. The V52 snapshots
compiled before active fields changed and are pinned by the source guard.

`PrimaryIdentificationTests` covers five resolutions, required nullable labels,
UTF-16 bounds, invalid-present preservation and immutable merge.
`PrimaryIdentificationNativeTests` covers preparation/history/reopening,
zero-score durable results, conflicting duplicate completion, original labels
through typed review, stale taxonomy removal, species statistics/rewards and
hydration exclusion, and missing-required snapshot recovery failure. The
complete unit target and source/tooling gates remain required. Native requests
now advertise protocol 5 after the consumer checkpoint; these synthetic tests do
not admit a producer, calibrate confidence or authorize deployment. The separate
review suites below validate confirmation authority.

### Verified review and shared-consumer coverage

`VerifiedSpeciesReviewTests` exercises independent verified selection,
revisioned history and acknowledgements, pending-intent separation, competing
contexts, disk reopening and the separate Insight dictionary entry. The original
AI identity, alternatives, explanation and confidence remain unchanged.
`ProfileDatabaseActorTests` checks cached totals after confirmation,
replacement, reconfirmation and clear from another database actor. Native
taxonomy-based achievement inputs continue to use qualified original evidence.

`ExploreIdentificationTests`, `ExploreMapViewModelTests` and web
`exploreIdentification.test.ts` cover optional legacy decoding,
malformed-present rejection, map conversion and copy preservation, rank/source
labels, and guarded preferred-name/reference-media fallback.

The disposable-database `primaryIdentityConsumersDb.test.ts` compares SQL and
Edge saved-row policies, exercises actual service/authenticated roles,
authenticated cross-owner denial, anonymous insufficient-privilege denial,
Human/placeholders, community matching/mismatching species and genus labels,
blocking/unsharing, selection and clear. `primary_identity_consumers.sql` checks
private helper ACLs, invoker mode, fixed search paths, validated identity CHECKs
and the Field Trip authority trigger. The completed regular/Event credit
regression lives in `fieldTripAtomicProgressDb.test.ts`. Run every catalog and
the complete Edge suite sequentially against the same disposable database to
avoid fixture lock collisions.

DwC-A tests cover explicit broader/selected snapshots and resumed historical
20-column chunks. No archive column is added and no existing frozen source row
is rewritten. These synthetic tests use protocol-5 headers when reading explicit
fixtures; native dispatch and SDK history now advertise that same capability.
They do not qualify a new producer, change model or confidence policy, activate
exports, or replace the signed install-over release gate.

### Capability-5 compatibility coverage

`IdentificationPreflightTests` accepts current OpenAI minimum 4 and future
minimum 5, rejects unknown or recipient-incompatible ready minima, preserves
permission/update errors and keeps entitlement protocol 3 separate.
`IdentificationPreflightTransportTests` exercises prepared/live requests for
Gemini, both recognized OpenAI minima and recovery-only. Dispatcher, request
executor and historical SDK tests assert capability 5 survives request building,
auth/transport retries and page/single-record reads.

The `openai_photo_routing.sql` disposable catalog verifies unchanged OpenAI
minimum 4 with accepted capability 5, plus Gemini minimum 0 under both readers
for text, audio, mixed photo/audio and sampled-video profiles. Headerless
internal Gemini retries retain the original accepted 5. Existing reader tests
continue to reject unknown versions and capability 4 for explicit rows, preserve
visibility before compatibility errors, and reject a worker's attempt to upgrade
original capability. Run these with the full catalog and Edge suites, then the
complete native unit target and six required scan UI smokes. Current production
provider profiles remain unchanged throughout this reader preparation.

### Identification rejection checks

The retained rejection infrastructure uses `AIIdentificationReviewTests` for
durable offline intent, evidence preservation, ordered Undo revisions,
malformed-envelope handling, replacement staging, unreadable-outbox retention,
revision-aware historical rejection merging, and presentation without clearing
stored rejection. `InferenceLiveCompletionCoordinatorTests` verifies that
durable replacement review state is projected before discovery credit, and that
an unreadable review withholds discovery and completion follow-up effects. The
rejection UI and its feature-specific UI tests are removed. `MigrationPlanTests`
includes a disk-backed V53→V54 fixture; the independently frozen V53 graph must
continue to compile. The focused native suite also includes
`InferenceScanReplacementTests`, `IdentificationPreflightTests`, and
`HistoricalSyncCloudClientTests`.

The new route's Deno contract/handler tests exercise exact payloads, owner
binding, revision conflicts and idempotent retries without duplicate quota or
GBIF calls. `services/supabase/tests/identification_rejection.sql` exercises
actual database roles, owner-only history, unresolved species eligibility,
reanalysis proposals, reader capability, and tombstone cleanup. Run it with the
complete catalog suite against a disposable database rebuilt from checked-in
migrations. Source verification does not establish production availability.

### Current-baseline primary development screen — October 2026

`openaiPhotoPrimary_test.ts` and `openaiPhotoPrimaryAdapter_test.ts` verify
request parity, private identity, exact-model decoding, malformed ranks,
moderation and single-call transport. They run in the offline candidate
workflow. `identification_evaluation_development_test.ts` verifies content-free
projection and rank-conflict rejection. The isolated runner suite registers
`photoPrimaryScreenTests.ts` for the full synthetic 40-slot sequence, approval
rejection, paired abstention scoring, source/scope binding, interruption and
uncertain-accounting retention. `run_photo_primary_screen_cli_test.sh` checks
credential isolation and no-retry launcher behavior with synthetic credentials
and no network. The discovery-based tooling gate includes these suites.

These checks qualify evaluator software, not accuracy or confidence thresholds.
The [screen protocol](../rfcs/identification-photo-primary-screen-2026-10-01.md)
owns the exposed case selection and separate paid-execution boundary.

## Identification research catalog checks

`make validate-identification-research` validates the structured
[research catalog](../research/identification/catalog.json), source links,
dataset references, coverage of identification RFCs and generated register
freshness, including the generated task-to-model capability matrix. It tests
rejection of ambiguous IDs, invalid/unknown measurements, private source paths,
cross-modality qualification and qualification without completed validation or
matching public task-contract/configuration/benchmark commitments. Those
commitments do not authenticate the private corpus or scientific decision.
`make validate-agent-assets` includes this offline gate; Agent Quality
deterministic CI therefore enforces it. The docs suite also includes research
skill routing and evidence-boundary scenarios. These checks validate record
organization; they do not establish biological accuracy or exposure from private
ledgers.

### V55 native history storage verification

Run the complete `MigrationPlanTests`, `LocalAnalysisRecordTests`,
`ModelsIntegrationArchitectureTests`, `CapturedMediaArchitectureTests`,
`ScanRepositoryPurgeTests`, and Store Recovery suites, then the complete native
unit target. The V54 disk fixture verifies every outgoing scalar, opaque review
bytes, an existing correction, mixed media, collections and pending work through
migration and a plan-free reopen. History starts empty, owner/revision/selection
remain nil, and initialized selection prevents future completion from treating
the preserved projection as a new observation. Child tests cover the exact 1 MiB
bound, malformed/unsupported snapshots, exact-byte reopen, and cascade deletion.
The full historical rescue-eligibility fixture also guards against introducing a
child backlink that crashes historical relationship resolution. Account purge
includes the new private entity. The Models architecture gate permits child
construction only in the reviewed account-bound admission owner and still
restricts selection/enrollment writes to their prepared admission owners and
rejects normal history scheduling. `ObservationHistorySyncTests` covers the
prepared admission transaction; the backend reader gate remains false.
Identical-byte duplicate UUID insertion verifies the uniqueness constraint; it
does not claim conflicting upserts are safe.

`make validate-ios-migration-guardrails` pins both outgoing V54 snapshots and
requires every recent plan to end at V57, including the dedicated V56 startup
route and preserved V55/V54 lanes. `make test-ios-ci-tooling` exercises
missing-tail/plan mutations and the startup-safety source scope. Regenerate
Xcode sources and run the repository's project and native validation gates. Use
the supported simulator matrix; record unavailable runtimes separately. Physical
released-binary V54 install-over and second-launch evidence remain an explicit
distribution gate under
[Startup Store Recovery](../backend-and-data/08-startup-store-recovery.md#v54v55-analysis-storage-acceptance).

### Prepared history execution recovery verification

`analysisHistory/execution_test.ts` and the two analysis worker handler suites
cover pre-admission limits, one-shot dispatch, output-before-taxonomy ordering,
saved-result/draft recovery, safe status projections and bounded batches.
`evidence_test.ts` verifies trusted private GET hashes, body bounds and erasure
markers. `observation_analysis_recovery.sql` checks closed/partial gates, work
claims, late output, immutable draft binding, proven cancellation versus crash
ambiguity, shared settlement and deletion. Separate-session
`observationAnalysisRecoveryConcurrencyDb.test.ts` covers competing claims,
outcome/deletion in both orders and account deletion. Candidate CI explicitly
selects the new pure/handler suites. All use synthetic data; they do not prove
hosted R2 behavior, a recovery schedule or provider retrieval semantics.

## Guest library transition validation

The [transition contract](../backend-and-data/21-guest-library-transitions.md)
defines the operation inventory and recovery matrix. The focused native owners
are listed below; use their selectors through `make ios-local-build`, then run
the complete affected native gate. Test counts in a dated candidate record do
not replace current execution.

| Suite                                                                | Acceptance boundary                                                                                                                                                                                   |
| -------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `LibrarySignOutRecoveryTests`                                        | Durable phase recovery, unreadable journals, lost local saves, exact replacement destination, purchase retry and anonymous-create response loss                                                       |
| `LibraryMutationInventoryTests`                                      | Failed/unknown work, source ownership, legacy-note acknowledgment, stale projection repair, edits arriving during drain, same-operation retry, cancelled late responses and partial/stale restoration |
| `OfflineJobSchedulerTests`                                           | Actual timer-driven detail retry after acknowledgment save failure, earlier queue deadline preservation and retry retention while admission is fenced                                                 |
| `FieldNotesRepositoryTests`                                          | Remote clear cannot resurrect a stale bridge; pending or completed tag-only work cannot erase an unmigrated note                                                                                      |
| `HistoricalScanReconciliationTests`                                  | Paged and targeted legacy preparation before a valid empty cloud baseline; pending local details win; remote Favorites collisions preserve membership without inventing private favorites             |
| `OAuthSignInCoordinatorTests`, `GhostProfileMergeCoordinatorTests`   | Authentication versus transfer result, provider/source/destination fences and retained merge evidence                                                                                                 |
| `CaptureIdentityAdmissionTests` and existing library producer suites | New local writes cannot cross the final identity-transition fence                                                                                                                                     |

Disposable SQL coverage includes `private_library_details.sql`,
`ghost_profile_merge_security.sql` and historical
`identity_merge_scan_recovery_security.sql`. The new
`libraryIdentityRetirementConcurrencyDb.test.ts` observes the actual profile
lock between merge and stale ingestion admission. Run it through the complete
Deno task with the disposable database URL. Client/migration source contracts
are `ghostProfileMergeClientContract.test.ts` and
`libraryTransitionMigrationContract.test.ts`; they supplement native/SQL runtime
coverage rather than replacing it.

The interrupted-ingestion test first proves that new merges reject nonterminal
source work. Its later repair schedule uses an explicitly historical receipt; it
does not prove that current ingestion can continue across source retirement.
Prepared analysis-history ownership also remains a merge blocker.

Physical Apple/Google linking and existing-account merge, two-device restoration
of notes/tags/Favorites/collections/deletions, purchase continuity, process
termination at durable boundaries, accessibility of recovery screens, and actual
issued-media expiry/revocation remain separate device/hosted acceptance.
Cross-account private reads, writes and fresh media signing must be denied;
intentionally public content retains its existing visibility. Do not label the
original plan complete while destination-account editing during unresolved
transfer remains blocked by the shared local projection. Guest-only transfer and
backup-based guest recovery are not promised.

#### Saved-identification enrollment verification

`tests/observation_saved_enrollment.sql` tests default denial, actual-role
access, locked baseline copying, exact seven-field review preservation,
corrected/ rejected/community/withdrawn/non-biological projections, unchanged
scan fields and eligibility, explicit unknown execution metadata, whole-history
old-reader refusal, idempotent enrollment after later selection, cross-owner
denial, deleted-parent replay and imported child identity fencing. Imported
legacy candidate JSON is retained as opaque saved data rather than coerced to
today's provider contract. `reader_test.ts` checks V3 byte preservation and
strict origin, metadata, version and identity decoding; V1/V2 fixtures remain
readable unchanged.

`observationSavedEnrollmentConcurrencyDb.test.ts` uses separate local database
sessions and observes actual lock blocking for duplicate import, deletion first,
account deletion first, and import-before-deletion ordering. It restores rollout
flags during cleanup. Full database catalogs and the complete history
concurrency suite must pass on the candidate. These are not native
store-migration, live review-selection race, deployment or feature-activation
evidence.

### V56 imported-history native verification

`MigrationPlanTests` exercises the frozen V55 disk-store upgrade to V56,
preserves existing dates/bytes/selection/correction, persists a V3 result with
unknown completion and reopens the current store. `LocalAnalysisRecordTests`
requires nil only for V3 and finite dates for V1/V2.
`ObservationHistorySavedIdentificationTests` shares `page-v3.json` with Deno and
checks import-time separation, exact-byte replay, malformed metadata, unchanged
current identification and account switching. Existing history/photo suites
retain V1/V2 and private resolution coverage. Reader 9 is scoped to history;
photo resolution and Identify protocols do not advance.

Run these selectors under the actual `merianTests` target through
`make ios-local-build`, followed by the complete native unit/recovery gate.
`make test-ios-ci-tooling` verifies the V55 frozen graph hashes, V56 forward
stages and startup source scope. These tests do not establish live enrollment,
review hydration, history UI or hosted feature activation.

### Atomic observation state-read verification

`observation_state_reader.sql` covers dual gates, actual-role grants, selected
and explicit-preview reads, exact immutable bytes, unsupported readers, owner
and child isolation, inactive review revision advancement and deletion.
`observationStateReadConcurrencyDb.test.ts` observes real blocking between reads
and review updates in both orders, observation deletion, and account deletion.
The reader never awards credit or mutates selection. Deno `state_test.ts` and
native `ObservationHistoryStateTests` use `state-v1.json` for
owner/result/review binding, unknown completion, explicit preview and malformed
state denial. Native admission and restore are subsequent acceptance boundaries,
not established by these decoder tests.

### Prepared selected-history authority admission

`ObservationHistoryStateSyncTests` covers an atomic result/review/revision
refresh for the unchanged selected analysis: identical replay, stale/equal
conflict, nested review regression, revisioned identity clear, immutable replay
conflict, pending/unknown outbox status, malformed or optimistic local review,
legacy correction/verified intent, ambiguous default-tuple offline Undo,
unrepresentable legacy revision denial, account/deletion races and final-lease
rollback. `ObservationHistorySyncTests` continues to cover the extracted shared
immutable insertion helper. Run both with the state decoder, V3 and private
photo suites through `make ios-local-build`.

This boundary now includes a V57 per-analysis authority cache. It deliberately
defers changed selection without complete prior/target display and acknowledged
representable authority. It does not prove selection mutation, Restore/Undo,
enrollment, normal scheduling or history-sheet acceptance. Those remain separate
prerequisites before activation.

### V57 per-analysis state verification

Run the complete `MigrationPlanTests`, `LocalAnalysisRecordTests`,
`LocalAnalysisStateRecordTests`, `ObservationHistoryStateSyncTests`,
`ObservationHistoryStateCacheTests`, account purge and startup recovery suites.
The outgoing V56 snapshot compiled before active-model mutation. Disk migration
must preserve selection/corrections, result bytes and unknown completion, create
no cache automatically, persist the new cache across reopen and cascade it on
parent deletion. Cache tests cover stale/out-of-order revisions, conflicting
replays and immutable display bytes; the cache integration suite covers
equal-review conflict rollback, foreign cache-owner rollback and V1/V2 display
privacy. Display replacement must clear stale fields while preserving
observation-wide private details and review authority. Admission failure must
roll back all cache and native projection changes. V3 display stays absent
unless an eligible device-local saved baseline is captured by selected-state
synchronization.

Run XcodeGen, project validation, migration guardrails and all iOS CI tooling.
The startup scope includes V56 frozen files, V57 and the state entity/tests.
Released-binary install-over and device second-launch evidence remain required
before activation. No storage test authorizes enabling the backend gates.

### Prepared history preview and saved local display verification

`ObservationHistoryPreviewTests` covers explicit V1/V3 previews, unchanged
parent selection/display and pending review jobs, replay/cascade deletion,
stale/future/conflicting revisions, account changes, cancellation, deletion and
selection races, and refusal before owner acknowledgement. Future state requires
selected-state refresh; preview cannot advance parent revision.

`SavedIdentificationDisplayBaselineTests` covers source-labelled selected V3
capture, unknown completion, private-note exclusion, first-baseline immutability
under later enrichment, preview origin, evidence/review mismatch, display
changes during suspension, strict codec keys/identity, and a valid one-MiB
display whose enclosing optional baseline exceeds its bound. That last case must
still admit result and authority without display. Run both suites with state
sync/cache, immutable-page admission, saved-import and model-ownership tests. No
ordinary app caller, schema/wire change or activation is implied.

### Prepared server-selected projection admission

`ObservationHistorySelectionSyncTests` covers acknowledged A → B → A for V3
saved display and V1/V2 results, lower B review revisions independent of A,
per-result confirmation/rejection, immutable outgoing display retention, private
notes/media/tags/capture-date preservation, absent enrichment clearing, and
delayed B replay after returning to A. Target cache equivocation and nested
review regression, missing imported display, unrepresentable target authority,
pending or unacknowledged prior intent, corrupted retained display binding,
final-lease rollback and deletion/local edit races must leave selection and all
staged target writes unchanged.

Run this suite with selected-state/cache, saved-display, preview, history page
and model-ownership suites. Ordinary callers and selection mutations remain
held; these tests admit a server selection and do not exercise Restore requests,
offline selection outbox settlement, credit reconciliation or UI acceptance.

### Prepared native enrollment admission

`ObservationHistoryEnrollmentTests` shares `enrollment-v1.json` with the Deno
reader suite. It rejects malformed/oversized/wrong-owner receipts; preserves
saved display, private details and per-result confirmation/rejection; admits
result/cache/owner/selection/revision atomically; retries lost enrollment or
state-read responses; refuses replay after a different remote selection; defers
mismatched evidence/review and oversized local display; and protects deletion,
local edits, pending ingestion/review and every account fence. Run alongside
selected-state, selection projection and model architecture suites.

`ObservationHistoryEnrollmentIntentTests` and
`ObservationHistoryEnrollmentProtectionTests` now cover store reopen after lost
responses, staging and final-save rollback, owner/nonce conflicts, malformed and
terminal intents, scheduler exclusion, delayed replacement through stale
contexts, explicit erasure, persistent deletion fences after cloud receipt
cleanup, pending legacy deletion hydration, automatic expiry paging and deferred
point/historical hydration. Account-purge coverage includes active and terminal
enrollment rows. Run these with enrollment admission, Scan Repository,
retention, metadata, scheduler and model-ownership suites. Ordinary scheduling,
divergent-state reconciliation and Restore/Undo remain separately held.

### Prepared native selection and Undo acceptance

`ObservationHistorySelectionIntentTests` covers strict shared request/receipt
fixtures; durable staging without changing the display; exact retry after lost
responses; A → B → A with each result's own review; stale Undo after selection
or authority advances; a delayed receipt followed by newer current state; atomic
save rollback; pending-intent exclusion of ordinary state sync; malformed and
changed operation identity; account/review changes; explicit deletion; disk
reopen and scheduler exclusion. Run it with
`ObservationHistorySelectionSyncTests`, `ObservationHistoryStateSyncTests`,
`ObservationHistoryEnrollmentProtectionTests` and
`ModelsIntegrationArchitectureTests`. The shared Deno fixture test produces the
same receipt and proves that replay preserves a newer server state. These tests
use injected mutation transport. Shared rejection cases additionally cover exact
identity, malformed cancellation, version-1 compatibility, atomic conflict/state
admission, failed state reads/saves, stale state, fresh-preview retry and
disabled Undo after rejection. They do not establish credit/public
reconciliation or UI readiness.

`observation_owned_selection.sql` verifies authenticated-only grants, owner and
protocol validation, closed gates, exact success/rejection replay, changed retry
identity, missing targets, immutable outcomes, unchanged state/reconciliation on
conflict, and deletion precedence/cascade. Replay remains available when all
admission gates close. `observationOwnedSelectionConcurrencyDb.test.ts` uses
independent local database sessions and observed blocking barriers for duplicate
and competing operations, review-before-selection, selection-before-review, scan
deletion and account deletion. Run it with a disposable localhost
`SUPABASE_DB_TEST_URL`; the complete candidate Edge suite includes it. No test
may target a hosted database. Require full migration replay, catalog tests,
lint, recursive Deno checks and native suites before extending presentation.

### Prepared history sheet verification

`ObservationHistoryListingTests` covers server-order retention,
zero/one/multiple availability, the 20-row bound, newer-page evidence without
selection changes, and per-result authority. Its injected Auth runtime case also
checks that an idle history session holds no work lease, permits account-work
draining, and rejects transitions or a changed session generation.
`IdentificationHistoryViewModelTests` covers read-only preview, explicit
restore/Undo, pending exact retry, conflict recovery, bounded page replacement,
expiry, account/close cancellation, late photo ordering and parent refresh only
when acknowledged selection or authority changes. Regression cases also cover
invalidation of authority-bearing rows/previews, delayed stale page/preview
responses, busy Back ownership, receipt retention when post-acknowledgment page
refresh fails, and observed Auth-transition invalidation before the user
changes. The listing suite verifies that opaque legacy candidates do not block a
valid saved-identification preview. `ModelsIntegrationArchitectureTests` keeps
normal access and scheduling closed.

`IdentificationHistoryUITests/testHistoryPreviewRestoreAndUndoKeepBothEntries`
uses `-seedPrivateScanMapFlow -seedIdentificationHistory` with the existing
Debug UI-test runtime. It opens the real menu/sheet, previews, restores, checks
Current, undoes, checks both retained entries, and saves a screenshot. It is
registered in `scripts/config/ios-runtime-audit.json`. The test accepts the
seed's Scans route when already presented and otherwise enters through the
visible root tab. It waits for the saved identification to bind before opening
its actions. This fixture does not exercise a live backend, protected storage or
real account transition. Run the complete native target and focused UI flow
through `make ios-local-build`, plus project/event routing and audit-tooling
gates. Device photo-memory profiling, actual cross-device recovery and the
remaining activation matrix are not established by this fixture.

The Release binary audit in `.github/workflows/ios-build-and-test.yml` must
exclude `-seedIdentificationHistory`, alongside every existing Debug fixture
marker. `make test-ios-ci-tooling` verifies that the denylist remains exact.

## Prepared observation confirmation verification

`confirm-observation-analysis/handler_test.ts` verifies immutable admission
before lookup, owner/proof binding, completed recovery before rate admission,
definitive negative outcomes, cancellation and sanitized errors. The actual-role
`tests/observation_analysis_confirmation.sql` covers private intent grants,
operation rebinding (including Reject/Undo), stale authority, canonical synonym
proof, inactive-child isolation, unsupported legacy/non-biological evidence and
deleted replay. Separate sessions in
`_tests/observationAnalysisConfirmationConcurrencyDb.test.ts` exercise duplicate
and competing completion, selection in both orders, rejection, deletion/account
erasure and unfinished intent rebinding. These enter the existing complete
Supabase gates; no separate workflow or rollout exception is introduced.
Deployment's critical user-route denial smoke also includes the new endpoint.
Its default-false gate and missing ordinary native caller remain governed by the
[canonical contract](../backend-and-data/05-api-contracts.md#prepared-analysis-bound-confirmation).

## Private community authority verification

`tests/observation_community_authority.sql` covers private grants, fresh-request
proof, exact binding/rebinding, genus/species authority, hold closure, explicit
owner acceptance, request deletion and account erasure.
`_tests/observationCommunityAuthorityConcurrencyDb.test.ts` uses separate local
database sessions for duplicate workers, consensus/worker ordering, withdrawal,
selection of another result, request deletion, account deletion and committed
request refusal. NOWAIT contention must yield pending work without losing it.
Static migration contracts preserve the no-API/no-scheduler boundary and ensure
revocation does not depend on the new-binding gate. These checks enter the
existing complete backend and disposable-database gates. The
[community foundation contract](../backend-and-data/05-api-contracts.md#private-analysis-bound-community-authority-preparation)
lists the public/native integrations still required before activation.

## Publication snapshot verification

`tests/observation_publication_snapshots.sql` owns private registration, public
allowlisting, actual-role reads, card/detail/community/search/notification
revocation, legacy-empty scan independence, approved media immutability,
reference retirement, privacy and erasure assertions.
`_tests/observationPublicationConcurrencyDb.test.ts` exercises review/consensus
ordering, pending workers, duplicate registration, deletion replay, account
deletion contention and reference-refresh admission contention with separate
sessions. Static migration contracts preserve default-off/no-API admission,
private/public column separation and NOWAIT guards. These enter the existing
complete backend and disposable-database gates. See the
[publication contract](../backend-and-data/05-api-contracts.md#prepared-analysis-publication-snapshots-and-public-reads)
for the integration boundaries these tests do not activate.

## Community admission verification

`tests/observation_community_admission.sql` covers the closed gate and private
grants, lost-response replay, changed intent, private-detail suppression, frozen
media and request evidence, direct insertion denial, stale revisions, existing
post refusal, request removal and account erasure.
`_tests/observationCommunityAdmissionConcurrencyDb.test.ts` uses independent
local database sessions for duplicate admissions, review before admission and
account deletion in both orders. The static migration contract checks the
private writer, transaction fence and sanitized public marker. These run through
the existing complete backend and disposable catalog gates. They do not prove
live moderation, protected-to-public media copying, an Edge route or native
operation recovery; those remain explicit
[activation requirements](../backend-and-data/05-api-contracts.md#prepared-atomic-community-request-admission).

## Protected publication intent verification

`tests/observation_publication_intents.sql` exercises the default-off private
boundary using a completed funded V2 analysis and ready evidence. Cases cover
exact retries, changed intent, source substitution, unsupported snapshots,
receipt corruption/unreadiness, stale revisions, historical replay after gate
closure or review, actual service-role denial, and deletion before replay.
`_tests/observationPublicationIntentConcurrencyDb.test.ts` uses separate
sessions for duplicate preparations, cross-owner operation collisions, review
before revalidation, and account deletion in both orders. These run in the
existing full backend and disposable database gates. They do not validate
moderation, public copying or native publishing, which remain unimplemented
boundaries.

## Photo moderation lifecycle verification

`tests/observation_photo_moderation.sql` covers closed gates/policies, provider
quota without scan credits, source-bound decisions, one-time dispatch, lost
responses, immutable terminal outcomes, explicit retries, stale ambiguity,
generic quota expiry, and deletion with reserved/dispatched attempts.
`_tests/observationPhotoModerationConcurrencyDb.test.ts` exercises duplicate
admission/dispatch, review before dispatch, account deletion, and cancellation
versus dispatch in both orders with separate sessions. Synthetic SQL decisions
validate persistence and accounting, not a live classifier: provider byte and
response validation, public-copy cleanup and native publishing need their own
checks before activation. The shared quota operation changes runtime bundle
digests; regenerate and review both Identify and Field Chat identity files.

### Prepared protected-photo classifier verification

`analysisHistory/photoClassifier_test.ts` verifies source size/digest/container
signatures, primitive UUIDs, immutable bytes/proofs, deterministic policy and
transport-bound request digests, privacy of inline requests, approval
thresholds, strict response/usage parsing, response byte limits, malformed
UTF-8, HTTP errors, parallel invocation and refusal to retry. All transports are
synthetic; no live provider classification is performed. Existing evidence tests
cover private object metadata/hash checks and erased-marker rejection. These
tests do not prove durable proof persistence, SQL dispatch binding, output
recovery, public copying or end-to-end publication. Those remain acceptance
gates for the next execution owner and publisher slices.

### Prepared durable photo execution verification

`photoExecution_test.ts` verifies frozen owner/attempt scope across suspension,
proof-before-dispatch ordering, exact final-write retry, no provider
retry/refund after an uncertain dispatch, conservative expiry recovery, and the
classifier policy digest pinned by SQL. The moderation SQL catalog rejects
missing/altered proofs, bare completion, changed output replay, invalid
classifier semantics and usage, and verifies immutable/cascaded private records.
Separate-session moderation tests add duplicate completion, completion versus
account deletion in both orders, and review-before-completion with no partial
result. No live provider, API repository adapter or scheduled recovery worker is
exercised; public-copy/endpoint/native acceptance remains separate.

### Prepared public-photo storage verification

`publicPhotoContainer_test.ts` checks bounded JPEG/PNG structures, metadata and
unknown-chunk rejection, CRCs, lengths, ordering, trailing bytes and held HEIC.
Synthetic fixtures do not establish pixel-decoder safety or live model quality.
`publicPhotoStorage_test.ts` checks exact conditional writes, duplicate HEAD
validation, both upload/erasure orderings, permanent markers, pre-I/O content
rejection, dedicated credential configuration and sanitized transport errors.
All object storage is simulated. SQL allocation/cleanup, final publication, real
R2 behavior and edge-cache revocation remain separate acceptance gates.

### Prepared public-photo staging verification

`publication_photo_copy_ledger.sql` covers default-off/API-denied boundaries,
permanent registry ownership, approval-before-allocation, exact replay, lease
checks, immutable deadlines, abandonment, cleanup retries and account erasure.
`observationPhotoCopyConcurrencyDb.test.ts` uses independent sessions to test
allocation/completion serialization, deletion in both orders, abandonment racing
completion, ready-copy expiry, SKIP LOCKED cleanup and stale claim fencing.
These local tests do not prove real marker writes, CDN cache revocation, live
cleanup scheduling or live publisher integration; those remain activation gates.

### Atomic approved-photo publication checks

`publication_photo_binding.sql` covers partial-cohort rollback, requested photo
ordering, immutable receipts, replay after authority advancement, expiry, bound
lifetime, unshare/moderation removal, reversible health quarantine and account
cascade safety. `observationPhotoCopyConcurrencyDb.test.ts` also coordinates
separate sessions for duplicate bind, bind versus abandonment/deletion/review,
and cleanup versus binding. These tests use synthetic evidence and simulated
storage acknowledgements; they do not prove external copying or CDN erasure.

### Public-photo erasure worker checks

`publication_photo_erasure_worker.sql` exercises actual service/authenticated
roles, targeted and global claims, live-publication protection, failed-write
retry and token fencing without private owner rows. The endpoint's handler and
repository tests cover one-item bounds, frozen identities, malformed/misdirected
claims, failed markers and lost acknowledgements. Service-auth coverage includes
the new route, and candidate CI explicitly runs both worker test files. These
checks use synthetic storage and do not validate hosted cache policy.

### Prepared public-photo copy execution checks

`photoCopyExecution_test.ts` exercises durable reservation before I/O, ready
replay, lost reservation/completion replies, exact source/lease/scope
validation, account and receipt mutation across suspension, metadata/digest
rejection, fixed-deadline expiry before/during I/O and completion, deletion
before cleanup, concurrent valid publication protection and failed cleanup
recovery. The erasure endpoint tests continue to exercise the extracted shared
claim/marker owner. These injected tests do not prove a live repository,
authenticated publisher, hosted storage or CDN policy; those remain separate
activation gates.

### Durable publication intake verification

`publication_operation_admission.sql` exercises service/client ACLs, closed
activation, immutable acceptance, changed-network replay, no premature quota or
public copying, bounded intake, request conflicts and observation-fence erasure.
`observationPublicationOperationConcurrencyDb.test.ts` verifies duplicate
intake, review-before-intake, account deletion in both orders and the last
owner-wide intake slot raced by two observations with independent sessions.
Endpoint/parser/repository tests cover exact ordered consent, owner scope,
payload limits, response privacy, frozen requests and no implicit retry. These
tests prove intake only; no scheduled publisher or native delivery exists.

### Publication operation worker ownership

`publication_operation_worker.sql` covers actual-role denial, gate defaults,
atomic intake seeding, exact lease/release, expiry and successor protection,
sanitized status, historical binding and deletion fences.
`observationPublicationOperationConcurrencyDb.test.ts` also runs independent
sessions for competing claims and both account-deletion orders. These checks do
not qualify live provider dispatch, public copying, optional-note moderation,
cache revocation or a scheduled worker; those remain separately held.

### Scoped publication moderation recovery

`publication_moderation_operations.sql` checks actual service/client roles,
original IP quota scope, no complimentary-credit linkage, exact operation/lease
membership, stale-work denial, late completion, immutable replay and charged
unknown-execution retirement through the new facade. Repository tests verify
frozen scope, strict ordered receipts, safe terminal recovery and no implicit
transport retry. Whole-cohort preflight tests verify later-photo metadata
rejection before admission, digest/container mismatch, MIME/size/alias
rejection, cancellation, immutable bytes and one-shot provider closures. No live
provider or storage call is performed by these tests.

## Photo moderation outcome verification

`publication_moderation_outcomes.sql` covers actual service/client denial,
ordered multi-photo settlement, partial approval, missing proof/result,
reserved/dispatched holds, deterministic terminal outcomes, unchanged unknown
charges, replay after gate closure, private-successor fencing,
quota-pruning/causal-successor recovery and deletion.
`observationPublicationModerationOutcomeConcurrencyDb.test.ts` runs separate
sessions for completion/finalization in both orders, duplicate settlement, and
account deletion in both orders. The ordinary full backend gate discovers it.

See the
[outcome contract](../backend-and-data/05-api-contracts.md#prepared-durable-photo-moderation-outcomes).

## October 4: prepared bounded photo moderation worker

`moderate-publication-photos` now connects service authentication, durable
claims, recovery, finalization and one verified provider execution. Gates stay
false and no scheduler is added. Shared request/provider deadlines preserve
completion time and never turn uncertainty into a retry or refund. Copy/binding,
exact-note moderation and native operations remain separate. Worker
handler/repository and classifier deadline tests cover recovery-first ordering,
preflight before quota, lost dispatch/completion, stalled response cancellation
and scoped denial.

## Publication copy recovery ownership checks

`publication_moderation_outcomes.sql` covers approved-only stage seeding, actual
service/client grants, ordered cohort recovery, swapped outcome denial,
moderation/copy token separation, backoff, stale/expired tokens, binding
retirement and deletion of live copy work. The moderation outcome concurrency
suite also exercises simultaneous copy claims and account deletion in both
orders. These checks do not qualify storage writes or note moderation; those
remain separate activation requirements.

## Atomic publication copy reservation checks

The photo-outcome catalog now forces a second-member allocation failure to prove
full rollback, then verifies stable replay, common immutable expiry, independent
activation, scoped readiness, stale authority, no-note restriction, whole-cohort
abandonment, lost-binding recovery and deletion cleanup survival. The
separate-session outcome suite also covers concurrent reservation and completion
racing abandonment or account deletion. These are synthetic database checks;
strict byte/container and shared transport-deadline integration still require
the pending copy execution adapter.

Run the catalog suite on a fresh migration replay before database runtime tests.
Concurrency tests deliberately leave permanent detached erasure obligations;
those synthetic registry rows survive account cleanup and invalidate catalog
fixtures that assert whole-table counts. Reset the disposable database before
rerunning catalogs after concurrency tests; do not delete or weaken the durable
registry to make those counts pass.

## Scoped publication copy adapter checks

`publicationCopyRepository_test.ts` tests scope/source freezing, bounds and
ordered receipt validation, recovery versus execution authority, mismatched
leases/expiry, historical publication before cleanup, exact cohort erasure IDs,
noncooperative transport abort and caller completion deadlines. Integration
coverage proves that one failed member targets every original sibling, including
private deletion, and rejects foreign cleanup hints or a committed publication.
A direct generic-executor regression verifies that an invalid adapter cannot
expand its single-object cleanup by returning a foreign UUID. Both explicit
candidate CI test lists include it. Existing `photoCopyExecution_test.ts`
remains the transport/deletion/conditional-write regression suite; no live
storage or provider calls are needed for these tests.

## Reserved-cohort publication binding checks

`publication_moderation_outcomes.sql` covers the separate closed binding gate,
incomplete readiness, current revision and revoked-object denial, expired work,
exact ordered success, work retirement, replay after gate/authority changes,
missing reservation, and rollback of a mismatched writer's admission, bindings
and registry state. Actual anonymous/authenticated callers are denied. The
moderation-outcome concurrency suite adds duplicate binding and both orderings
of binding versus deletion and abandonment. These tests use synthetic local
fixtures and no external storage or provider calls.

## Bounded copy operation checks

`publicationCopyOperation_test.ts` covers six-photo verification before writes,
corrupt final evidence, shared work deadlines, ready-member recovery, lost or
invalid binding replies, denied binding with cohort cleanup, account/source
mutation, and noncooperative read, write and registry transports. Both candidate
CI test lists include it. Fixtures use synthetic bytes and mocked transports;
these checks do not establish hosted CPU, memory or CDN cache behavior.

## Durable copy outcome checks

`publication_moderation_outcomes.sql` verifies default-off settlement, no
outcome for valid staging or transient authority loss, immutable note/expiry
reasons, original ordered cleanup IDs, erasure claim preservation, replay after
work and gate retirement, no further claims, and sanitized owner status. Legacy
noted copies remain pending; validated legacy publications are protected. Actual
caller roles, immutability and deletion are covered. The concurrency suite adds
duplicate settlement, deletion in both orders, and binding/settlement in both
orders. Provider approval and quota stay unchanged.

### Reanalysis execution status boundary

The default-off execution-status reader has a separate read-only contract. Run
`observation_analysis_execution_status.sql` on the freshly replayed disposable
database before the execution-status concurrency suite. Catalogs prove exact
scope, grants, gate closure, all execution states, unchanged funding/intent
records and deletion denial. Independent-session races exercise read-first,
dispatch-first, observation deletion and account deletion.

Native `ObservationExecutionStatusTransportTests`,
`ReanalysisRecoveryTransportTests` and `ObservationReanalysisRequestTests` cover
the exact seven-field status response, null original source, malformed
responses, owner/claim fences and no hidden transport retry. These tests do not
establish retirement or new-execution authority: absent and dispatched states
remain observations only. Unknown original execution never permits an analyze
replay. Full action-owner integration and retirement-versus-dispatch acceptance
are subsequent slice-4 checkpoints, with media journeys still separately held.

### Admitted analysis retirement proof

`observation_analysis_retirement.sql` exercises protected evidence cleanup and
its erasure outbox, claimed-admitted retirement, quota/credit settlement,
receipt-save rollback, exact replay after gate closure, immutable receipts,
owner/reader/identity denials, contradictory durable evidence, and account-merge
and deletion fences. `observationAnalysisRetirementConcurrencyDb.test.ts` uses
independent sessions for retirement-versus-dispatch in both orders, duplicate
receipt replay, retirement-versus-deletion in both orders and account deletion.

This proves the admitted-only SQL boundary. It does not establish absent-request
sealing, native restart/UI settlement or hosted erasure liveness. Those remain
separate acceptance checkpoints; a status label never supplies retirement
permission.

### Retirement HTTP boundary

`retire-observation-analysis/handler_test.ts` and `route_test.ts` exercise the
actual authenticated wrapper, exact RPC parameters, owner injection rejection,
strict receipt association, private/no-store responses, cancellation and a
stalled transport. The response-cap test omits Content-Length and sends more
than 4 KiB; the timeout test verifies the five-second budget without sleeping.
Upstream 401/503 and malformed replies make one attempt and return no proof.
These synthetic boundaries complement the SQL race catalogs; they do not prove
native durable retirement admission or deployed behavior.

### Native retirement wire qualification

`AnalysisRetirementTransportTests` exercises canonical saved request identity,
nullable original source, exact terminal proof, one-attempt HTTP failures,
after-Auth dispatch validation, separate response settlement and account change.
Chunked overflow without Content-Length proves the 4-KiB collector boundary;
cancellation after a known response retains the proof for same-scope settlement.
`ProtectedInsightChatTransportTests` and `PinnedNetworkTransportTests` cover the
shared collector's existing chat limits, claim budget, TLS/redirect, deadline
and cancellation behavior. This is inert transport evidence, not durable
retirement or UI acceptance. The alternatives card remains unchanged.

### Native retirement staging qualification

`ReanalysisRetirementStagingTests` covers closed version-eight metadata,
owner/request-qualified admitted status, rejection of absent/dispatched/draft or
terminal status, legacy held normalization, full-snapshot claim races and
normal-execution exclusion. Save-before-commit failure retains the prior claim;
commit-then-throw retains the same retirement UUID. Disk reopen preserves that
identity. Account loss, pending deletion and completed results deny staging.
Selection and evidence remain unchanged; no HTTP request or cleanup is performed
by this foundation. Dedicated retirement ownership and terminal receipt
settlement require their own subsequent coverage.

`ReanalysisRetirementSettlementTests` checks distinct claims, timer-free holds,
explicit same-UUID recovery, stale responses, atomic proof/save ambiguity,
known-answer cancellation with account loss, deletion and exact terminal replay.
It verifies strict bounded version-two proof decoding, unchanged selection,
cleanup-proof retention, no downgrade by parent deletion and separation from
normal result completion and version-one cleanup. This is persistence evidence;
dedicated retirement delivery and dispatch-winning result reconciliation remain
separate integration checkpoints.

The same settlement suite also verifies dispatch-winning original-result
recovery: exact request/result binding, unchanged selection, atomic append and
queue removal, distinct version-three metadata, stale-claim denial and
commit-then-throw replay. V1 cleanup, V2 retirement proof and V3
recovered-result receipts cannot substitute for each other. These persistence
tests do not yet qualify the dedicated runtime or action UI.

`ReanalysisRetirementRuntimeTests` exercises the actual bounded execution
service: result-before-request recovery, retirement proof, dispatch-winning
result recovery, unknown-outcome hold, no normal/provider executor calls,
account lease release, and network-cancelled proof settlement versus Auth
invalidation. `ObservationReanalysisSchedulingTests` separately checks retained
slots and dispatch/settlement scope invalidation. Include
`OfflineQueueAdmissionArchitectureTests`,
`OfflineSyncFoundationArchitectureTests` and `CoreIntegrationArchitectureTests`
when validating these ownership changes. Record shared-worktree guard failures
separately from exact-candidate source evidence; do not weaken guard ceilings.

The retirement-runtime checkpoint ran 5,481 shared-worktree unit tests: 5,475
passed and six failed. Four failures came from unrelated local network/Auth
facade-size changes; two identified stale test contracts. The fixed status
fixture now consumes its dispatch marker before reporting server dispatch, and
the exact unauthorized-refresh opt-out inventory includes the fixed reanalysis
status reader. The corrected focused run passed all 28 tests in six suites,
including both corrected tests and the runtime/owner/status coverage. This does
not turn the earlier full run green or establish clean-candidate qualification.
Retain both result bundles and use current-candidate CI separately.

The prepared retirement-status controls passed an initial 35-test run, then an
expanded 52-test run across eight suites with no failures or skips. Coverage
includes admitted-only staging, absent/dispatched/terminal denial, stale claims
and accounts, committed-save ambiguity and reopening with the same operation,
pre-commit save failure, held same-operation rearm without another status read,
Auth cancellation waiting for lease release, retained final-tap UUID and late
presentation dismissal. Qualified actual-pass-exit refresh exposes the held
recovery action without a library event, polling or mutation; wrong owner or
context cannot advance its epoch. These focused results do not replace the
separately recorded shared-worktree full result or device/hosted qualification.

### Explicit held reanalysis outcome verification

`ReanalysisHeldOutcomeTests` exercises exact consumed/legacy-unknown recovery,
absence/error/malformed replies without durable mutation, owner/deletion/full
snapshot changes, retained Auth drain, atomic completion, save-before and
save-after errors, disk reopening and exact receipt replay. No new provider,
claim, attempt or timer is created. `ReanalysisOperationStatusTests`
distinguishes admission/preparation exhaustion from consumed execution
exhaustion; `ReanalysisStatusViewModelTests` verifies explicit-only reads,
same-row admission, late UI withholding and queued library refresh after a
committed save throws. These focused tests do not replace final integrated
media/device qualification.

No existing-V2 no-admission proof is claimed: independent review rejected an
unpublished draft because pruned quota/invocation records cannot prove
historical non-execution. The failed local migration-anchor evidence and
rejected draft are retained outside the candidate; no new backend migration
ships with this native lookup checkpoint. Current unknown work remains held by
contract.

### Prepared audio contract verification

`analysisHistory/audioManifest_test.ts` verifies the manifest-3 metadata limits,
exact order, detached immutable values, Unicode boundary and rejection by legacy
photo routes. `audioContainer_test.ts` covers compact and zero-padded Core Audio
RIFF containers, full byte consumption, PCM-field consistency,
private/unknown/trailing chunk rejection and raw bounds. The whole-tree backend
test task discovers both suites. Neither module grants upload, readiness,
inference or reader compatibility; no native/device or audio end-to-end
acceptance is implied by these pure tests.

`observation_audio_evidence_upload.sql` covers service privileges, default-off
admission, immutable tuple/object/expiry, exact replay, changed bytes/digest,
foreign owner, photo/primitive exclusion, unsupported intent/result admission,
expired and prematurely erased receipts, retained identity and deletion erasure.
`observationAudioEvidenceConcurrencyDb.test.ts` observes actual database
blocking for duplicate reservation, both photo/audio race orders, deletion,
expiry replay and cross-owner child collision.
`observationAudioEvidenceMigrationContract.test.ts` keeps the separate cohort,
gate, privilege and cleanup boundary explicit. Run the fresh full catalog before
concurrency tests. These tests do not establish a binary audio upload endpoint,
native audio execution or video support.

### Prepared private audio upload boundary

`upload-observation-audio/handler_test.ts` proves whole-WAV validation and exact
server hashing before I/O, strict receipt scope/tuple/readiness, fixed expiry,
owned bytes across awaits, cancellation, no retry on uncertain outcomes and no
private storage data in responses. `route_test.ts` covers authentication,
bounded streaming, exact fixed RPC parameters and stalled-body cancellation.
Both tests run in the two candidate-validation focused lists. Existing
photo-upload tests run alongside them to preserve its unchanged wire and
accepted evidence types. These synthetic checks do not qualify a device WAV
producer, real R2/CDN or provider execution.

### Prepared audio request compatibility

`audioAdmission_test.ts` tests strict input-3 capability/processor claims, exact
immutable evidence metadata order and text, source/media identity isolation,
closed metadata and bounds, canonical draft taxonomy and removal of mutable
review/funding authority. It proves existing V2 serialization remains exact and
audio cannot masquerade as imported result 3 in readers 7–9.

### Gated audio runtime verification

`audioMaterialization_test.ts` covers exact receipt scope/readiness, extra or
missing objects, changed digest/length/container, owned bytes, ordered evidence
and mixed reader-10 page/state decoding. `execution_test.ts` recovers saved V2
photo and input-3 audio outcomes without another provider call or rewriting
persisted input. `observation_audio_analysis_admission.sql` exercises the full
funding/dispatch/interrupted-outcome/draft/completion flow, no automatic
selection, unreviewed child authority, pre-admission expiry denial, bound replay
after expiry, old-reader whole-history refusal and deletion/erasure ownership.
`observationAudioAdmissionConcurrencyDb.test.ts` observes real lock blocking for
duplicate admission, deletion before admission and materialization before
deletion. Run fresh catalogs before database concurrency tests.

These tests qualify the gated backend checkpoint, not native audio production,
device capture, hosted provider/storage or video support. Those remain separate
acceptance work; all rollout gates remain false.

### Prepared native audio result verification

`ObservationHistorySyncTests` exercises exact result-V4/manifest-3 decoding,
malformed/aliased evidence, ECMAScript whitespace parity, scalar and UTF-16 text
bounds, exact replay, preserved parent selection/correction and actual sync →
disk reopen → listing. Audio cannot enter the photo resolver or become an empty
legacy reanalysis source. `ObservationAnalysisReviewTicketTests` admits strict
V4 review tickets while preserving explicit photo-publication and candidate
format denials. The audio sync suite allows explicit Restore for a validated V4
preview while still denying selected-chat tickets. The selection-intent matrix
below qualifies V4 target/outgoing selection and receipt-bound Undo.
`LocalAnalysisRecordTests` runs disk reopen and parent cascade for both V1 and
V4 and requires finite audio completion. The opaque-storage constructor change
does not alter the V58 schema; migration guardrails and `MigrationPlanTests`
remain part of affected native validation. These decoder checks alone do not
prove network review delivery, activated native runtime or audio input
execution.

### Audio history action reader verification

`observation_audio_analysis_admission.sql` verifies reader-9 whole-observation
refusal before old selection/review/confirmation receipt replay, reader-10
recovery before closed fresh gates, both Undo lookups, and exact pending input-3
status/retirement independently of completed audio results.
`observationAudioAdmissionConcurrencyDb.test.ts` additionally blocks readers 9
and 10 behind real admission locks and verifies their post-wait decisions.
Existing retirement-versus-dispatch/deletion concurrency remains required.

`ObservationAnalysisReviewEndpointTests`, both Undo lookup suites,
`ReanalysisRecoveryTransportTests` and
`ObservationExecutionStatusTransportTests` assert fixed reader-10 bodies,
unchanged identities and no automatic retries. Photo recovery retains its strict
V2 matcher: a valid V4 response is a result conflict, never absence or
permission to execute. V4 publication/chat holds, native review/selection
admission and saved-photo replay remain separate coverage. Run these with the
complete backend catalogs/concurrency/security and affected native gates; this
does not qualify native audio production, device or hosted rollout.

### Audio preparation persistence regression gate

`ObservationAudioPreparationTests` covers the inert V58 audio preparation
primitive: original held-v1 byte compatibility, explicit submitted-v2 intent
before private writes, closed action/phase decoding, scanner exclusion and
immutable identity. Exercise both actions across promotion failure, committed
save followed by an error, disk reopen, exact-file recovery, parent erasure and
account loss. A promotion error retains the verified WAV because the database
save may have committed. Initial-save uncertainty must precede any private
write.

The preparation suite also covers source occupancy before a fresh child is
inserted: intact audio, damaged metadata, missing jobs, owner/parent/kind
damage, uppercase/mixed-case/extra source text, and same-source photo drafts
block a new audio UUID. A different source does not block, and exact original
replay remains available. These checks do not prove absence of rowless jobs,
missing source links or remote work, and do not qualify fresh audio UI
admission.

`ObservationAudioExecutionStoreTests` covers exact-byte one-time binding, replay
before fresh consent, initial and explicitly resumed unconsumed claims,
consumed-save uncertainty, stale claim/permit denial, malformed generic queue
residue, scanner exclusion and disk-backed outcome-only recovery. Recovery
claims cannot become dispatch permits. Binding and consumption saves that commit
then throw retain the original request and consumed authority.

Run these suites with `ObservationReanalysisFileStoreTests`,
`ObservationReanalysisSubmissionTests`, `ObservationReanalysisOwnershipTests`
and `OfflineSyncFoundationArchitectureTests` through `make ios-local-build`.
These suites also run under the general native unit target; they are not a
separate CI UI selector. This gate proves local persistence, not audio UI,
provider execution or device/hosted qualification.

### Native audio transport and completion gate

Run `ObservationAudioAnalysisTransportTests`, `ObservationAudioResultTests`,
`ObservationAudioCompletionTests` and `ObservationAudioExecutionStoreTests`
alongside photo result/file-store and protected-chat transport regressions.
Verify exact persisted request bytes, fixed headers, one attempt on every
HTTP/transport failure, post-Auth consent/claim denial, stale permit/account
withholding, actual/declared receipt bounds and status/MIME validation. Ordinary
90-second session limits and protected-chat budgets must remain unchanged.

File reads prove root/child locks across both callbacks, exact WAV bytes and
withholding on stale scope, cancellation or changed/incomplete cohorts. Result
matching proves V4 provenance and ordered manifest equality without weakening
photo V2 checks. Completion tests prove unconsumed/stale claim denial,
selection/source preservation, cancellation-safe known-answer settlement, atomic
rollback and save-commits-then-throws replay. These are inert boundaries; they
do not qualify retained delivery, restart adoption, device or hosted use.

### Native audio outcome recovery gate

`ObservationAudioOutcomeTransportTests` proves exact reader-10 targeting of an
unselected child, raw V4 preservation, no inference-consent dependency, and no
automatic transport/Auth/route retry. It checks narrow missing-target semantics,
malformed owner/source/digest/child authority, declared and streamed bounds,
unconsumed/stale claim denial and account changes during I/O. Recovery
generation reads cannot consume another dispatch permission. Known replies
survive task cancellation into atomic completion, while replaced claims cannot
settle and selection stays unchanged. Run it with the existing audio
submit/completion, photo recovery, protected-chat and transport-owner
architecture tests. This is prepared-boundary coverage, not retained-executor or
hosted-runtime acceptance.

### Prepared audio retained-owner gate

`ObservationAudioExecutionOwnerTests` covers exact coalescing, changed request,
claim, session, generation and container denial, one-slot resource bounds, lease
release before actual-exit notification, and connectivity cancellation
preserving known-answer scope. Auth invalidation closes settlement immediately;
overlapping drains and the invalidate-before-await gap deny replacement work.
Failed lease admission and stale account scope never invoke the operation. Both
Auth teardown seams and offline/constrained cancellation are checked; the
generic scheduler remains unconnected. Run the focused suite with audio
store/outcome tests and both Offline Sync and Core integration architecture
suites. These tests establish retained ownership, not executor or provider
qualification.

### Audio interruption transaction gate

`ObservationAudioInterruptionTests` exercises actual retained-task cancellation
before/after consumed dispatch, exact held replay, consumption and hold saves
that fail before commit or commit then throw, original request/marker retention,
expired owner scope, later-generation rejection, account invalidation, changed
container/source, parent deletion, erasure and malformed metadata. Recovered
consumed work cannot obtain another dispatch permit; unconsumed holds cannot
resume without fresh consent. Run with audio execution store/owner, exact
outcome and completion suites and Offline Sync architecture checks. This is
local transaction acceptance; executor orchestration and disk restart journeys
remain separate integration checks.

### Explicit audio executor gate

`ObservationAudioExecutionServiceTests` verifies initial, held and interrupted
entry ordering, consumed recovery without files/upload/consent/analyze, exact
append with unchanged selection, consumption save failure before/after commit,
boundary failures, missing/malformed outcomes and cancellation/account/deletion
settlement. Run with interruption, execution-store, retained-owner, outcome and
completion suites and Offline Sync/Core architecture checks. These injected
service tests do not qualify a live factory, UI entry, provider or disk restart.

### Private audio transport assembly checkpoint

`NetworkTransportAssemblyTests` verifies late and replaced DEBUG session/account
injection through the actual client factories, exact audio/outcome timeouts,
account-mismatch denial and no 401 replay. `AccountDeletionBoundaryTests` and
`AccountDeletionRecoveryTransportTests` preserve the extracted fixed public
recovery route's configuration-before-body ordering, no-Auth policy, response
bound, cancellation and existing retry behavior. The private assembly remains in
`MerianNetworkClient.swift`; module callers cannot use its generic executor.

The shared-worktree full run executed 5,588 tests: 5,585 passed, three failed,
none skipped. One failure was the previously recorded overlapping Auth-facade
size violation. Two Media Storage architecture assertions still named direct
transport members; they were corrected without changing production behavior. The
final focused run executed 87 tests in 12 exact suites: 86 passed, only that
Auth-size test failed, none skipped. The critical full-result validator
correctly rejected the full run; neither run is represented as wholly green.
Independent re-review was clear. Evidence remains under
`/private/tmp/audio-assembly-*` and `.artifacts/local-ios`; shared-worktree
execution is separate from the scoped candidate export and its seven-target
project validation. No backend wire, schema or deployment behavior changed. Live
audio delivery remains unconnected.

### Explicit audio live composition gate

`ObservationAudioLiveDependenciesTests` exercises the actual injected client
outcome transport for consumed recovery, with no file upload or inference
consent. `ObservationAudioQueueExecutionTests` covers exact coalescing,
connectivity versus account/container/generation invalidation, receipt-bound
cleanup, completion notification before lease exit, and Auth drain awaiting a
blocked completion callback. Run both with execution-service/owner,
interruption, erasure and Offline Sync/Core integration architecture suites.

This is explicit injected queue-entry coverage. There is no App/UI invocation,
automatic audio scheduler, hosted provider or device acceptance claim. Known
answers can settle after connectivity cancellation; failed cleanup retains the
durable receipt and cannot turn a completed analysis back into a hold.

This checkpoint's focused run passed 41 tests in eight exact suites with no
failures or skips. Full shared-worktree validation executed 5,593 tests: 5,592
passed, one failed, none skipped. The sole failure is the previously recorded
`authFoundationHasFocusedOwnersAndRehomedTests` Auth size guard in overlapping
workspace edits (3,800 versus 3,792 lines; aggregate 13,703 versus 13,695). The
critical validator correctly rejects full green. No clean-candidate full-unit
pass is claimed. Focused XCResult: `0c771d6492954b94aee2b673a2c5099a`; full:
`a68e9f5a8cfe48138177f7c21188d6ee`. Failed compile logs remain retained under
`/private/tmp/audio-live-*`; callback escaping, a source-inventory typo and
nested Testing macros were corrected before final execution. Source review,
strict lint, affected guards, DTO and documentation checks passed.

### Audio submission binding recovery gate

`ObservationAudioSubmissionBindingTests` covers exact absent/pending/submitted/
bound classification, damaged or incomplete queue/job pairs, unknown and
malformed execution envelopes, and stale account denial. Save-before-commit and
save-commits-then-throws cases retain the original request; only the latter
skips consent on a later explicit retry. Bound consumed-state recovery preserves
its marker and returns no dispatch permit. The authorization test waits for an
explicit cancellation signal and proves that Auth drain retains the slot and
lease until actual exit, while account/cancellation changes cannot bind.

Run with audio preparation, execution-store/service, queue integration and both
Offline Sync/Core architecture suites. These are prerequisite binding checks;
they do not establish Capture UI installation, restart discovery, provider or
physical-device qualification.

The focused binding checkpoint passed 50 tests across seven exact suites, with
zero failures or skips (XCResult `0fd84b7404cf4bec80f1d8f3c4950f7c`). Strict
lint, affected source guards, DTO21, docs26 and seven-target membership passed.
Independent source and documentation re-review was clear after clarifying the
two preparation phases. The most recent full native milestone is the preceding
`afd186919` composition run recorded above; it is not represented as a full run
of this narrower checkpoint. Shared-worktree execution and scoped candidate
validation remain distinct; no activation or external qualification is claimed.

### Frozen Capture audio session gate

`CaptureAudioReanalysisSessionTests` covers synchronous tap identity, exact WAV
and description order, changed input/generation denial and invalid media without
queue writes. Real producer/binder tests cover save-before-commit and
save-commits-then-throws, no queue start on failure, bound retry despite removed
local bytes, and unavailable queue admission retaining the same request.
Account, source and presentation changes during authorization withhold queue
handoff; presentation loss alone does not invalidate durable common-scope
binding.

Run with photo Capture session, audio binding/preparation/queue, frozen source
and Offline Sync/Core architecture suites. These tests exercise prepared owners;
ordinary Capture installation, complete restart journeys, device and hosted
qualification remain separate. The later audio-only V4 source qualification
below covers its exact source and resume boundary.

The session checkpoint passed 48 tests across those eight exact suites, with
zero failures or skips (XCResult `028c167c137e44738e4356e800fa5b48`). The
initial compile failure was confined to a test attempting an immutable payload
setter; the corrected fixture deletes the source through `ModelContext`. Failed
XCResult `fd90fb8c2b1b4f7a86ac89ec6d80ed02` remains retained. Strict lint,
affected source guards, DTO21, docs26 and scoped seven-target membership passed;
independent source/documentation re-review was clear. This is focused
shared-worktree verification, not a clean-candidate full run. The prior full
milestone and its unrelated Auth-size failure remain recorded above.

### Prepared audio access gate

`CaptureAudioReanalysisAccessTests` exercises the inert bundle with real
preparation/binding and injected authorization/queue boundaries. It checks the
short opening lease, exact source/key/proof and generation, same-request retry
after queue unavailability, and owner/session/generation/container/presentation
invalidation before submission. Construction causes no authorization or work;
ordinary App installation remains nil. Run alongside composition, frozen audio
session, queue/owner and Offline Sync/Core architecture suites. These checks do
not establish live UI or exact saved-child reopening/restart recovery.

This access checkpoint passed 36 tests across all seven exact suites, with zero
failures or skips (XCResult `9a70ddbefb474942932f8d150fe1258e`). Strict lint,
source guards, DTO21, docs26, Markdown28 and scoped seven-target membership
passed; independent source and documentation review was clear. The initial
verification command used a nonexistent DTO Make target after the source guards
passed; the correct `validate-edge-dto-contract` then passed. No native test
failure occurred. This is focused shared-worktree verification, not a new full
native milestone or clean-candidate full pass. Existing failed evidence and the
prior full-run Auth-size limitation remain preserved.

### Exact audio resume proof gate

`ObservationAudioResumeStoreTests` covers original `files_pending` and
`admission_pending` recovery without reading files or changing phase; exact
idle/running/consumed/held binding recovery with absent local WAV; and wrong
owner/parent/source/child, damaged metadata, partial pairs, old held drafts,
account denial and damaged row state. The reader returns no provider capability
and creates no replacement. Run with audio binding/preparation/execution-store,
source and Offline Sync/Core architecture suites. Actual user reopening and
retained resume delivery are not established by this read-only checkpoint.

The reader checkpoint passed 46 tests across all seven exact suites, with zero
failures or skips (XCResult `46125de1a0104080948a861b4df016a2`). Strict lint,
affected source guards, DTO21, docs26, Markdown28 and scoped seven-target
membership passed. Independent source/test/documentation review was clear. These
are shared-worktree focused results; no new full-native or clean-candidate full
pass is claimed. Prior failures and the overlapping Auth-size limitation remain
recorded above. No wire, persistence schema or hosted behavior changed.

### Retained audio resume submission gate

`ObservationAudioResumeSubmissionTests` verifies binding save failures before
and after commit, exact reopening retry, lease release while the preparation
owner still retains the child, original consumed binding recovery without WAV or
fresh consent, pending complete-cohort verification, and missing/changed files
remaining pending. It removes or binds a child between proof read and recovery
to prove existing-only recovery cannot recreate or overwrite work. An explicitly
signaled Auth-drain test holds authorization and requires lease exit before
drain completion with no stale binding.

Run with resume-reader, preparation, binding, Capture session,
`ObservationReanalysisOwnershipTests` and Offline Sync/Core architecture suites.
Use exact selectors: there is no `ObservationReanalysisPreparationOwnerTests`
suite. A concurrent bind rejected by file recovery is safely retried only by an
explicit call retaining the same identity; no automatic retry is implied.

Checkpoint validation: 47 tests across the eight exact suites above passed with
zero failures/skips (XCResult `877893bb9375416caf6754716c4873a1`). The initial
42-test/seven-suite run failed the two account-loss preparation cases after
lease ownership moved; the final post-file account fence was restored inside
retained work before the successful rerun. Failed evidence remains at
`ccc717476e2f43b8b33cbeca409b64db`. The initial nonexistent ownership selector
was corrected in the final run. Independent re-review also verified lock-owning
source validation at all external proof checks. Strict lint, affected source
guards, DTO21 and documentation26 passed. Native tests used the shared worktree;
this does not establish a clean-candidate full-suite pass or clear the
previously recorded overlapping Auth architecture-size failure.

### Explicit audio resume access gate

`CaptureAudioReanalysisAccessTests` covers short opening leases, exact consumed
request handoff without WAV or fresh consent, retry after queue unavailability,
owner/generation/session/container changes during authorization, preclosed
presentation, and presentation loss after durable binding followed by explicit
reopening. The request/child and consumed marker remain exact; no queue start
occurs from stale scope. Lower resume-store tests retain malformed/cross-scope
identity coverage.

The focused access checkpoint passed 37 tests across seven exact suites with
zero failures/skips: access, `ObservationAudioResumeSubmissionTests`,
`CaptureAudioReanalysisSessionTests`, `ObservationAudioQueueExecutionTests`,
`ObservationAudioExecutionOwnerTests`, `OfflineSyncFoundationArchitectureTests`
and `CoreIntegrationArchitectureTests`. Evidence:
`ce07e0d389cc4b9a8cb6b24a5fe03518.xcresult`. Source guards and DTO21 passed.
Independent source review found no safety blocker; its comment correction
distinguishes source-freezing fresh entry from scope-only resume opening. Tests
ran in the shared worktree; no clean-candidate full-suite pass or resolution of
the prior overlapping Auth size failure is claimed. No media/UI activation or
external qualification follows from this adapter.

### Saved audio status paging gate

`ObservationAudioSavedStatusTests` covers all seven preparation/bound phases,
unchanged job metadata/files/selection, 21-link pagination across 20 malformed
records, scoped owner/parent cursors, invalid raw linkage, missing jobs, held
drafts and missing sources. Injected read failures prove storage errors,
cancellation, account loss and parent deletion do not become successful empty
pages. Reading produces no action or execution capability.

The corrected checkpoint passed 34 tests across six verified suites: saved
status, `ObservationAudioResumeStoreTests`,
`ObservationAudioResumeSubmissionTests`, `ReanalysisOperationStatusTests`,
`OfflineSyncFoundationArchitectureTests` and `CoreIntegrationArchitectureTests`;
zero failures/skips, XCResult `2dea45b0fa654c95973fb9045a3e20a0`. The initial
paging fixture reused IDs belonging to its existing observation/source and
failed with an identity conflict. Moving only synthetic child IDs to a separate
range fixed setup; failed evidence `9e2bb4fc1ae24b1490e4a48e98c39125` is
retained. Independent source and fixture re-review was clear; source
guards/DTO21 and strict lint passed. Native tests used the shared worktree, not
a clean-candidate full gate. Prior overlapping Auth architecture-size failure
and external qualification remain separate.

### Retained audio status owner gate

`ObservationAudioStatusOwnerTests` proves exact-page coalescing, four-read
capacity, cancellation of one joined waiter without cancelling shared work,
lease release before slot removal, invalid account/session/environment denial,
overlapping drains, and a later invalidation surviving an earlier drain. Both
actual queue Auth quiescence seams are exercised with a read deliberately
retained until released. Source checks keep the owner out of generic scheduling.
No UI, polling or provider execution is installed by this checkpoint.

The final focused run passed 52 tests across nine verified suites, with zero
failures/skips: status owner, saved status, audio execution owner, publication
recovery owner, background transfer architecture/ownership, Offline Sync
Foundation, Core-wide Integration and Models Integration architecture. XCResult:
`5ca2578b49cd4fc290d42bf18e50c458`. The initial run failed compilation before
any tests because a default argument constructed a MainActor-isolated reader;
the owner now requires explicit injection and the test helper constructs its
default inside MainActor. Failed evidence `fc162b0076974c99925731b05f2169f6` is
retained. Strict lint and affected source and DTO guards passed. Independent
ownership review was clear.

These tests ran in the shared worktree, not a clean-candidate full suite. The
previous full-native milestone's unrelated Auth architecture-size failure is not
resolved or relabelled by this focused pass. Device, runtime, external
storage/erasure and activation acceptance remain separate.

### Inert audio status access gate

`CaptureAudioStatusAccessTests` covers inert composition, opening without an
idle lease, original child identity, owner/generation/session/container and
presentation loss after opening, account/presentation/deletion during reads, and
wrong-owner or missing-parent opening. Actual pages reuse the retained owner;
opening reuses the reader's shared-lock parent validator. Existing owner tests
cover joined-waiter cancellation and both Auth drains. No UI or execution action
is installed.

The checkpoint passed 32 focused tests across six verified suites (access, audio
reanalysis access, saved status, status owner, Core-wide Integration and Offline
Sync Foundation), then 20 tests across History Reanalysis Composition, App Root
Architecture and Models Integration. Both runs had zero failures or skips.
XCResults: `1b001ed4061b465cb8f598ca6d83060c` and
`d8b7d99726b147e19a4de05bf35b6efa`. Strict lint passed without cache after the
first invocation encountered a sandbox cache-write permission error; no source
or test failure occurred. Affected source guards and DTO21 passed. Independent
source review was clear.

Native evidence is from the shared worktree, not a full clean-candidate run. The
previously documented overlapping Auth architecture-size failure remains
separate. This inert access does not establish audio UI, runtime/device,
external storage/erasure or activation acceptance.

### Saved audio chooser model gate

`CaptureAudioSavedRequestsModelTests` verifies no automatic selection/resume,
exact current-row membership, synchronous final-tap opening before its Task,
same identity after unavailable handoff, failed refresh clearing old actions,
stale account/presentation/close callbacks, and late resume not reopening a
closed presentation. Real 21-link paging exercises the opaque cursor and
omission handling. A production inert-factory test resumes the exact consumed
snapshot after removing local WAV bytes, without fresh authorization. Existing
execution service tests prove consumed recovery never redispatches a provider.

The checkpoint passed 55 tests across nine verified suites with zero failures or
skips: chooser model, status access, audio reanalysis access, execution service,
History Reanalysis Composition, App Root, Models Integration, Core-wide
Integration and Offline Sync Foundation architecture. XCResult:
`3496088a0b3d47f5b45b68984233a575`. Strict lint passed after a test import-order
correction; source guards and DTO21 passed. Independent source review was clear.
There was no native failure. This validates a presentation model and inert
factory, not a rendered sheet or ordinary route.

Native evidence is shared-worktree focused, not a full clean-candidate gate. The
previous overlapping Auth architecture-size failure remains explicit. Rendered
chooser UI evidence, full audio/restart journeys, video, device/runtime and
external storage/erasure qualification remain separate requirements.

### Rendered saved audio chooser gate

`SavedAudioChooserUITests/testExplicitSelectionStatusAndRefreshNeverAutoContinue`
is the runtime-manifest rendering smoke for the real saved-audio sheet and
model. Its Debug-only domain fixture performs no persistence, account or
provider work. It proves explicit selection, consumed-result action copy,
unavailable feedback, refresh clearing selection and dismissal. Native
integration coverage separately owns durable identity, consumed recovery and
account cancellation.

The 2026-10-08 checkpoint passed 30 focused native tests and this UI smoke. The
final shared-worktree full run recorded 5,637 tests: 5,636 passed, one failed
and none skipped; the exact chooser UI smoke passed. The failing Auth
architecture size test reflects overlapping local `SupabaseManager` edits (3,800
lines against 3,792; aggregate 13,703 against 13,695). Critical-result
validation correctly failed; this is not a full-green milestone. The shared
tooling run additionally found that an unrelated local edit removed the required
`testLifecycleInterruptionCancelsVideoWaitingOnAdmission` declaration. Preserve
those edits and compare scoped-candidate tooling separately. Retained evidence:
`61d08bcbe96541298c3e4b3383f4ff41.xcresult` (full) and
`3546ddabd6674691a756b9408e02e159.xcresult` (focused). The fixture does not
qualify ordinary route activation, durable restart, device audio, video or
hosted work.

The eleven-file scoped export then passed full `make test-ios-ci-tooling`, all
seven targets' generated source membership and 26 documentation contracts. It
retains HEAD's required lifecycle regression and excludes the overlapping local
Auth/test/generated/documentation edits. This isolates tooling evidence; it is
not a clean-candidate full native execution. Strict lint, source guards, DTO21
and changed-Markdown formatting also passed. Independent source and final
contract/documentation review found no remaining blocker in this checkpoint.

### Audio-only V4 source qualification

`ObservationReanalysisSourceTests` proves explicit audio capture retains V4
bytes/reference while ordinary photo capture, photo selection and preparation
deny it. Selection/review advancement does not replace the source; owner,
deletion, enrollment and byte changes invalidate it. The plan requires an
explicit new WAV, accepts optional caller-supplied descriptions and rejects the
source media ID. A disk-reopened pending proof retains its original source and
child identity without loading media. `ObservationAudioResumeStoreTests` covers
V3/V4 pending, ready, bound, running, consumed and held states;
`CaptureAudioReanalysisAccessTests` proves exact V4 opening, no idle lease,
final input freeze and repeated binding handoff.

The 2026-10-08 source checkpoint passed 64 tests across eight verified suites,
zero failures/skips (XCResult `784c72e98b884048abdc45e935e780d7`). Existing
history sync, photo producer/ownership and audio execution-store suites are
included. The first test build failed on an optional revision increment in a new
fixture; it was corrected before this pass. The initially requested nonexistent
plan suite was replaced by its actual producer/ownership suites. These are
focused shared-worktree results, not a new full-native green milestone. This
change adds no schema, wire or server operation and does not activate ordinary
audio routes, V4 review/selection/publication, original-audio loading or video
support.

### V4 audio review admission qualification

Strict audio tickets reuse reader-10 review and both receipt-bound Undo paths.
`ObservationAnalysisReviewAdmissionTests` covers exact staging/replay, unchanged
selection and owner/deletion/revision/legacy-review fences for photo/imported
and V4 fixtures. `ConfirmationUndoEligibilityTests` covers recovered primary and
named confirmation Undo without a local original receipt;
`RejectionUndoEligibilityTests` covers the same V4 reinstall path and exact
persisted replay after authority advances.

`ObservationAnalysisReviewReconciliationTests` applies selected C before the
nonselected V4 target A in the same transaction. Ticket tests retain community
authority denial, and publication preparation rejects V4 before any account
lease or network fetch. History and selected-host publication controls also
check the explicit format permission. At that review checkpoint, selection was
still held; the following selection qualification supersedes that hold.
Candidate selection, photo publication and selected chat remain unavailable for
V4.

The focused shared-worktree run passed 83 tests in nine verified suites,
retained in `47cc6b72d4834ae9828205d9bdd8bbeb.xcresult`. Earlier nested-macro,
fixture semantic and helper-name failures are retained separately; the final
rerun passed without weakening strict decoding. This is focused evidence, not a
new full-native green result. The earlier unrelated Auth architecture-size
failure remains recorded. No gates or ordinary routes were enabled; no hosted,
device or end-to-end audio selection qualification is claimed.

### V4 explicit selection qualification

`ObservationHistorySelectionIntentTests` runs V4 and existing-result matrices
for explicit staging, exact-request replay after ambiguous replies,
receipt-bound selection Undo, atomic rollback, account/legacy-review changes,
deletion and invalid/older responses. Selecting unreviewed B uses B's authority;
selection Undo returns to A's rejected presentation without changing either
immutable snapshot. Both outgoing and target results pass the existing strict
retained evidence/display checks at staging and before dispatch.

`ObservationHistorySyncTests.audioPreviewAllowsExplicitSelectionButNotChat`
checks Restore eligibility for the exact admitted V4 preview and preserves the
selected-chat denial. The focused shared-worktree run passed 91 tests across six
verified suites (`be3c6567eb694cc5a1d639741dcda781.xcresult`), with no failures
or skips. This is local selection/reconciliation evidence, not a new full-native
green gate or a complete audio capture/reanalysis/restart journey. The previous
unrelated Auth architecture failure remains recorded. No ordinary route or
activation gate changed; video, device and hosted qualification remain separate.

### V4 backend selection qualification

`services/supabase/tests/observation_audio_analysis_admission.sql` now rejects
current A before completing unreviewed V4 B, explicitly selects B with reader
10, and selects back to A. It checks exact receipt revisions and projections,
preserves A's rejected authority and B's unreviewed authority, and compares all
immutable result/evidence fields before and after selection. Reader 9 still
refuses the entire mixed history, including fresh V4 selection.

Lost replies for both selections recover their original receipts with the
selection gate closed. Replaying B after returning to A cannot replace the
current projection or advance its revision. Neither selection nor receipt
recovery adds a provider invocation. This test extends the existing audio
admission catalog; it changes no runtime, wire or schema contract.

This closes the fresh backend select/select-back coverage gap identified at the
native selection checkpoint. Complete audio entry, interruption/restart and A →
B → A → Undo A journey acceptance remain separate, as do video and external
qualification. Gates remain disabled; the earlier full-native failure is not
superseded by backend qualification.

### Audio completion-save restart qualification

`ObservationAudioCompletionTests.diskRestartAfterCompletionSaveAmbiguityRecoversOutcomeOnly`
closes the disk-backed completion-save boundary for both outcomes of an
ambiguous local save. The original container is released before reopening the
same store. A committed completion retains the exact child result and permanent
cleanup receipt, and cannot be reopened as runnable audio work. An uncommitted
completion preserves the original consumed request; the new retained owner runs
only exact outcome recovery and cleanup, with no media read, upload, consent
request or provider invocation. Both paths preserve the original source bytes,
selection and parent revision and retire the queued child.

This uses the production resume store, execution service and completion
transaction with synthetic network boundaries. It complements the preparation
and consumed-request disk tests; it does not establish actual app relaunch, full
capture/review/selection/Undo orchestration, device audio or hosted
qualification. No runtime, persistence schema, ordinary route, activation gate
or alternatives-card change is included. The previous unrelated full-native Auth
architecture failure remains separate from this focused qualification.

### Integrated native audio history journey

`ObservationAudioHistoryJourneyTests.rejectedOriginalAudioRecoverySelectionAndUndoRemainIndependent`
composes actual review admission/reconciliation, WAV preparation, consumed-work
persistence, disk-store reopening, retained outcome recovery, history preview,
selection and receipt-bound review Undo. It rejects selected A before preparing
B, preserves the exact consumed request through reopening, and permits only
outcome recovery and cleanup. Completion leaves B without a local authority
cache; the test obtains that authority through the real preview service before
explicitly selecting B. Selection Undo returns to rejected A, then review Undo
clears only A's original rejection. B remains unreviewed and both immutable
result snapshots and the original rejection receipt remain unchanged.

Injected server responses preserve owner identity, exact operation associations,
outer review revisions and separate nested AI/species-review counters. The final
focused run passed 32 tests in four suites, including completion, selection and
review admission. Initial synthetic-owner, digest-shape and
unacknowledged-baseline failures were corrected without weakening production
checks; failed evidence remains retained.

This is native domain integration with synthetic network responses and an actual
reopened disk store. It does not establish microphone capture, full app
relaunch, real provider or hosted execution, physical-device behavior, or live
route activation. The cleanup callback is injected; separate erasure tests own
physical file cleanup. Video and remaining integrated capability acceptance
remain open. Alternatives-card layout and all activation gates are unchanged.

### Prepared audio route coverage and remaining assembly

Audio domain completion is not initial Capture-route completion. The current
inert `PreparedHistoryReanalysisComposition` exposes `audioCapture`, but its
`historicalReanalysis` route still enters `CaptureReanalysisAccess` and the
photo editor. No ordinary workspace dependency installs audio access. The
saved-audio chooser resumes an explicitly selected durable child; it is not a
fresh audio editor.

| Boundary                                                | Existing evidence                                                                | Limit                                                                        |
| ------------------------------------------------------- | -------------------------------------------------------------------------------- | ---------------------------------------------------------------------------- |
| Exact source and account scope                          | `CaptureAudioReanalysisAccessTests`                                              | Injected start callback; no initial Capture editor                           |
| Final-tap identity and ambiguous-save retry             | `CaptureAudioReanalysisSessionTests`                                             | Explicit caller-supplied canonical WAV and descriptions                      |
| Queue lease, cancellation, settlement and local cleanup | `ObservationAudioQueueExecutionTests`                                            | Synthetic remote outcome; real local receipt-bound erasure                   |
| Live outcome transport adapter                          | `ObservationAudioLiveDependenciesTests`, `ObservationAudioOutcomeTransportTests` | Injected HTTP response; no hosted request                                    |
| Saved-child chooser                                     | `SavedAudioChooserUITests`                                                       | Debug fixture and explicit resume, not fresh capture                         |
| Rejected A through recovered B, selection and Undo      | `ObservationAudioHistoryJourneyTests`                                            | Disk-container reopen and synthetic network boundaries, not process relaunch |

The remaining native route checkpoint must connect explicit audio evidence to
these existing owners. It must preserve the exact source captured at opening,
freeze ordered input and child identity at the final tap, retain that session
across uncertain submission, and route reopening to the same candidate or
explicit saved-child recovery. Closing a presentation is not proof that no
request was saved. A fresh editor must not silently replace unresolved work.
Account/container scope remains independent of presentation cancellation, and
completion must expose the appended result through History without selecting it.

Qualify the assembled route with tests for initial submission, ambiguous save
followed by dismissal/reopening, account loss, and completion-to-History
handoff. Do not duplicate the already covered lower-level restart tests or
substitute chooser rendering for this route evidence. Physical recording, actual
process relaunch, hosted upload/provider/outcome behavior and storage/CDN
erasure remain separate acceptance requirements. The App installation gate stays
false, ordinary access remains nil, and the alternatives card remains unchanged.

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

### Explicit caller-file audio preparation gate

Run `CaptureAudioInputPreparerTests`, `CaptureAudioReanalysisHostTests`,
`InferenceAudioPreparerTests`, `CoreIntegrationArchitectureTests` and
`OfflineSyncFoundationArchitectureTests` through the managed native wrapper. The
preparer tests use actual local WAV conversion and strict injected failure
boundaries for malformed/oversized output, external output paths, symlinks and
conversion errors. Injected security-scope tests verify start/conversion/stop
ordering, cleanup before release, and no release when access was not acquired,
across success, failure and cancellation. Source bytes remain intact and owned
temporary directories are removed. Host tests check no request identity before
final tap, ordered input freezing, retained retry identity, and cancellation
withholding late bytes until preparation cleanup exits.

This is local caller-file and host evidence. It does not establish file-picker
installation, security-scoped third-party file-provider behavior on a device,
fresh admission after missing local work, or hosted inference qualification.

### Audio sheet presentation fences

`CaptureAudioReanalysisHostTests` covers picker completion/cancellation and old
sheet dismissal after close/reopen, repeated presentation without changing its
ticket, active-picker submission denial, and frozen-request replacement denial.
Run it with `CaptureAudioInputPreparerTests`,
`CaptureAudioReanalysisAccessTests` and both Core/OfflineSync architecture
suites. The compiled `CaptureAudioReanalysisSheet` consumes those exact scopes
and contains no asynchronous task or ordinary route installation. It captures
descriptions only at the explicit submit action and continues frozen requests
through `retry`.

These host tests establish lifecycle behavior and compile the view. The rendered
sheet fixture below adds UI coverage; native file-picker automation and the full
affected native gate remain separate requirements.

### Prepared audio sheet UI acceptance

Run
`merianUITests/AudioReanalysisSheetUITests/testPreparedInputAndDurableRequestSurviveReopening`
with the managed wrapper. Its `-seedAudioReanalysisSheet` fixture persists real
V2 enrollment before opening the production access object, then uses real local
WAV conversion, preparation and durable binding. Only account and unavailable
execution-start boundaries are synthetic. The test opens, dismisses and reopens
before submission; it then submits, reopens and explicitly continues the same
request. The fixture rereads the exact saved snapshot and requires one queued
row, while the UI verifies the original UUID survives.

The runtime manifest registers this selector and the Release denylist includes
its seed. Host unit tests continue to own delayed picker callbacks, cancellation
and ambiguous-save cases. This rendered-sheet test does not automate the native
file importer, prove file-provider permissions or process-restart recovery, or
qualify ordinary fresh admission and live provider execution. Full affected
native validation and separate device/hosted qualification remain necessary.

### Durable saved audio chooser UI acceptance

`AudioReanalysisSheetUITests/testConsumedSavedRequestReopensWithoutFilesConsentOrReplacement`
uses the same Debug seed and actual prepared composition. After real durable
binding, an explicit fixture action claims/consumes the request and deletes its
owned local WAV. The rendered chooser must show the persisted child without
starting it, discard selection on reopening, and continue only the explicitly
selected original result. Two reopen/continue cycles must preserve the exact
snapshot, four-ID identity and single queued row without another authorization
or reading the missing audio. Losing synthetic account scope removes the action
without another start. Closing the chooser before continuing must not start
work.

The runtime manifest includes this selector. This is a local consumed-state
simulation with an unavailable-only execution boundary, not evidence of actual
provider execution, hosted outcome recovery or process restart. Existing domain
tests own delayed-await presentation/account cancellation. Ordinary access and
activation remain disabled.

### Photo source-reservation persistence

`ObservationSourceStoreTests` covers exact candidate persistence before I/O, all
source phases staying outside legacy admission/execution/discard, strict
version-9 decoding and byte bounds, source/owner/container/deletion fences,
commit-then-throw staging recovery, unchanged request bytes across disk restart,
explicit generation replacement and stale-claim denial. Known-answer settlement
is tested after cancellation without granting dispatch permission. The separate
audio handoff and retained delivery owner are not established by these tests.

### Saved allocation cancellation admission

`NativeAllocationStatusRecoveryTests.cancellationRetainsOwnerUntilSenderReturns`
waits for an explicit sender-entry event after the request's validation and
settlement checks. Early operation failure finishes that event stream;
cancellation unwinds it into release, operation join and owner drain. The test
still requires both caller cancellation and account shutdown to retain ownership
until the sender returns, reject late success and preserve the saved row. A
three-minute per-row test limit contains the entire durable fixture and cleanup;
it is not a product recovery or sender-entry SLA. Hosted fixture construction
alone exceeded one minute, and the adjacent audit measured almost six seconds to
sender entry, invalidating the former four-second polling watchdog. Focused
event regressions cover admission, early failure and waiter cancellation.

`NativePhotoStatusRecoveryTests.cancellationKeepsOwnerUntilStatusSenderDrains`
uses the same event-based admission boundary for its injected status sender. It
preserves caller-cancellation/account-transition ownership, late-response
rejection, unchanged-row and completed-drain assertions. Operation exit ends the
entry wait, test cancellation unwinds it, and cleanup release is latched even if
the sender has not reached its pause. A three-minute per-row limit contains the
durable fixture, operation and cleanup; no product timeout changes. Focused
helper cases cover sender admission, early operation exit, waiter cancellation
and release before sender entry. This replaces a four-second polling assumption
that expired before the sender entered on hosted runners.

### Fresh PUT signed-expiry lifetime

`NativePhotoUploadLifetimeTests.freshPutTerminationRetainsLeaseAndLocks` keeps
caller cancellation, account shutdown and genuine signed-expiry timeout as
separate rows. The timeout row receives a synthetic delayed ticket with 60
seconds of signed validity, below the unchanged 300-second upload cap. It must
reach actual task creation and upload start, remain uncancelled by the test,
retain lease/coordinator exclusion through paused completion, then throw exactly
`URLError.timedOut`. The original allocation receipt and saved row remain
unchanged. A three-minute per-row limit contains fixture setup and teardown.
Hosted durable handoff took over 14 seconds, so the earlier ten-second fixture
expired before reaching the behavior this test asserts. Production clocks,
expiry validation and the deterministic decoder boundary tests are unchanged;
fresh hosted proof is required.

### Prepared synthetic video inputs

`VideoAudioFixture` loads checked-in inputs from
`apps/ios/TestSupport/VideoFixtures`, verifies the manifest version, supported
configuration, regular-file size and SHA-256 digest, then makes a private UUID
copy for each test. Cancellation is checked before reading and around copying;
failed construction cleans its private directory. Missing, altered or
unsupported inputs fail closed, with no runtime encoder fallback. The bundle
anchor locates the owning test bundle; XcodeGen's existing TestSupport source
globs copy the uniquely prefixed resources into unit and performance test
bundles only.

Fifteen synthetic H.264 clips preserve the combined input matrix: 64×64,
30-frame, identity-transform silent/mono/stereo clips; quiet mono/stereo clips;
and 96×64 rotated-silent or mirrored-stereo clips with 3 or 150 frames. All use
30 fps. Audio sources contain an 880 Hz AAC tone at 48 kHz, with nominal
amplitude 0.2 or 0.01. Source stereo/48 kHz remains distinct from the production
retained producer's required mono/44.1 kHz output. Test inputs contain no
captured media or personal metadata. The six additional Capture inputs cover
96×160 portrait clips with identity or quarter-turn preferred transforms;
portrait and 160×96 landscape coordinate-gradient clips; and a 15-frame portrait
gradient for journal preparation. The version-2 manifest records
`coordinatePattern` explicitly, so a black clip cannot satisfy a gradient
request. The original nine encoded assets remain unchanged.

`PreparedVideoFixtureTests` checks every clip's bytes, tracks, dimensions,
compressed frame count, duration, transform, audio format and decoded signal
level against an independent matrix of all fifteen configurations. Decoded
frames must independently show the red x-gradient, green y-gradient and fixed
blue component for patterned inputs; ordinary inputs must remain black. This
prevents two derivatives of an accidentally uniform fixture from falsely
qualifying crop/orientation tests. The channel probe uses the decoded image's
required color space and nearest-neighbor sampling: converting Composite NTSC to
Device RGB or interpolating the tiny probe can mix independent channel
gradients. Asset bytes and all gradient, cross-axis and blue thresholds remain
unchanged. It checks concurrent copy isolation, cancellation and successful
reuse, plus digest, length, missing file, symlink, duplicate-name,
manifest-version and unsupported-configuration rejection. These replace tests of
the removed fixture encoder's ownership and append-deadline helper. All product
extraction, transcoding, retention, frame and cancellation assertions remain in
their owning suites.

`CaptureVideoSavedModelTests` seeds its real pagination case at the persisted
pending-preparation boundary using the existing rekeyed video request fixture.
It still exercises SwiftData, the production status reader, twenty omitted
invalid children, opaque cursors, selection reset and the pending-files phase.
It does not transcode a video merely to test metadata paging; actual retention,
codec and staged/reservation behavior remain covered by their owning suites.

To author replacement inputs deliberately on a Mac, compile
`scripts/generate-ios-video-fixtures.swift` with
`xcrun swiftc -parse-as-library` and a disposable `-module-cache-path`, then
pass a new, nonexistent output directory to the executable. Review the resulting
fifteen MP4s and manifest, copy them together into TestSupport, regenerate the
Xcode project, and run the fixture and consumer tests. Delete the disposable
executable and module cache afterward. The authoring tool is not part of any
test target or CI setup. Encoded bytes can vary with the authoring OS; committed
hashes identify the reviewed assets rather than promising byte-identical
regeneration.

The earlier live encoder's BGRA candidate passed all 20 selected methods and 65
parameter leaves in diagnostic run
[44794130187](https://github.com/emreerdener/merian/actions/runs/44794130187) on
`ec2dbb7fbfeafea1e1a892320828718e30caba7e`. Subsequent full native validation of
`33804fd14a7af74647cf74ea0cf7d6365a10279f` still observed repeated fixture
append backpressure, including five-second failures before product assertions.
Prepared inputs remove that setup dependency; they do not establish that later
product cohort preparation or independent photo-status timeouts are resolved.
Final exact-SHA native validation remains required, with original failures
retained. `CaptureVideoReanalysisHostTests` continues to cancel and join host
work before fixture teardown, using cancellation-aware short settlement sleeps.

### Explicit source reservation delivery regressions

`ObservationSourceReservationOwnerTests` covers exact coalescing, actual lease
exit, changed owner/session/generation/container/claim, overlapping Auth drains,
both queue teardown seams and absence of scheduler admission.
`ObservationSourceReservationServiceTests` covers claim-save failure before or
after commit without sending, post-Auth dispatch denial, known observation
settlement and exact typed-conflict persistence after dispatch cancellation,
conflict rearm denial, stale claim/account/deletion denial, and explicit
same-candidate recovery after an uncertain reply. Reserved work cannot rearm.
These are synthetic photo-source delivery tests, not proof of hosted admission,
audio V3 persistence, provider execution or activation.

The existing Supabase candidate detector includes all application sources,
including the retained source owner, service, durable store/work, shared
persistence and queue/Auth teardown seams. The detector regression pins these
paths and their service/owner/store tests; this selects candidate validation and
grants no deployment authorization.

### Tagged audio source handoff regressions

`ObservationAudioSourceStoreTests` covers exact ready-only V3 staging, all
source states staying outside legacy execution/preparation, commit-then-throw
recovery, strict variant/evidence decoding, stale
account/source/parent/child/container/claim settlement denial, cancelled
known-answer settlement and durable SQLite restart with the original candidate.
It pins byte-for-byte compatibility of the v9 photo envelope. Existing photo
store and retained owner/service regressions continue to run with tagged proofs.
The explicit reserved-binding regressions additionally cover noncanonical saved
V3 byte preservation, consumed execution replay before consent, rejected
non-reserved states, commit-then-throw versus pre-commit failure, revoked
consent, account/container changes and a source CAS change during consent
validation. These tests do not qualify installed composition, provider
execution, device behavior or activation.

### Retained audio source submission regressions

`ObservationAudioSourceSubmissionTests` covers each durable source state, exact
candidate persistence before reservation, reserved recovery without HTTP,
held/unavailable/uncertain replies, cancelled known-answer settlement without
binding, throwing saves before and after commit, and consent-time account,
deletion and CAS changes. The real queue handoff test asserts source lease exit
before audio lease admission, coalescing, no launch after cancel/save
uncertainty, and network/Auth/container refusal at the owner boundary. Its
successful path uses existing execution settlement and local erasure, verifying
receipt completion and file removal before audio lease exit. Existing
owner/drain and cleanup tests remain applicable. These synthetic tests do not
establish ordinary Capture installation, actual hosted admission or device
qualification.

### Saved audio source reader regressions

`ObservationAudioSourceResumeTests` verifies exact source recovery for every
source state, missing local media, malformed or legacy envelopes, foreign
targets, source deletion and metadata changes during proof verification.
Cancellation keeps the shared preparation slot and account lease until verifier
exit, and a second reader cannot enter that slot. SQLite reopening tests retain
the original V3 candidate and V10 metadata against both V3 and V4 immutable
source results. Legacy audio resume still rejects these envelopes. The reader
never supplies a claim or dispatch capability; these tests do not qualify
installed Capture UI, real-device migration or hosted media execution.

### Source Capture boundary regressions

`CaptureAudioSourceSubmissionTests` covers staged-source recovery without files,
consumed-execution preservation, malformed and partial records, foreign account
leases, and saves failing before or after commit. It verifies that explicit
retry retains the original child, while presentation/account/deletion changes
withhold handoff. `CaptureAudioSourceAccessTests` exercises V3/V4 source
opening, exact source persistence before queue admission, all durable source
states and frozen owner/session/generation/container/presentation checks. These
are prepared boundary tests, not proof of installed host/status flow or provider
execution.

`CaptureAudioSourceHostTests` covers source-stage save failure before/after
commit followed by dismissal/reopening of the same candidate, delayed replies
after closing, cross-route host-occupancy refusal, wrong factory rejection and a
source-only inert composition. Existing legacy host and source-access suites
remain compatibility controls. Host-level tests use the existing sheet model;
source status regressions are described below; end-to-end runtime UI
qualification remains separate.

### Saved source status regressions

`ObservationAudioSourceStatusTests` covers seven source states without local
media, strict legacy separation, unsupported/malformed rows, bounded paging and
route/owner cursor fencing. Read failures propagate rather than becoming empty
success. `ObservationAudioSourceStatusOwnerTests` checks combined source/legacy
capacity, distinct coalescing scopes, cancellation of one joined waiter and
account draining through actual task exit.

`CaptureAudioSourceSavedModelTests` covers exact selection, synchronous
final-tap opening, stale page/continuation callbacks and failed refresh. Its
real inert composition test discovers an unknown source without files and
continues only that source; reading cannot invoke source admission or execution
fallback. The legacy saved-status, owner, access and model suites remain
compatibility controls. These tests do not qualify an installed source sheet,
real provider execution or any separate device/hosted activation requirement.

### Private video provenance groundwork tests

`analysisHistory/videoProvenance_test.ts` validates immutable round trips, exact
frame order, independent requested/actual timing, source links, unique artifact
identities, byte budgets, fixed derivation parameters, closed keys and rejection
by existing photo/audio manifest parsers. This is pure metadata coverage: it
neither proves a real clip-to-output derivation nor exercises a native durable
restart, upload, provider, database or installed UI. Those remain explicit
subsequent video checkpoints; no new public history reader is enabled here.

Candidate CI explicitly includes the video provenance test in both its
type-check and helper-test commands; `workflowSecurity.test.ts` guards that
registration.

### Private video manifest parity

`videoManifest_test.ts` and `ObservationVideoManifestTests` consume the same 40
synthetic manifest vectors: optional/offset audio, exact description ordering,
Unicode and aggregate limits, numeric/Boolean separation, closed fields, source
links, alias rejection and timing. Native tests separately cover bounded byte
decoding and retaining original whitespace without re-encoding. Backend checks
prove existing executable and source-reservation admission rejects V4. Candidate
CI lists the manifest test explicitly for type-check and helper tests; its
registration is guarded by `workflowSecurity.test.ts`.

These shared vectors cover metadata validation only. The separate native
retained-clip, frame, WAV and temporary-cohort checks below cover preprocessing.
Neither establishes persisted queue recovery, database admission, reader support
or hosted/device qualification. Old photo/audio formats are compatibility
controls; no public reader or runtime gate is enabled by accepting this private
manifest.

### Prepared video request compatibility

`videoAdmission_test.ts` and `ObservationVideoReanalysisRequestTests` share
synthetic audio/silent request payloads in `fixtures/video-request-v4.json`.
Native checks compare fresh canonical bytes/digest and exact pretty-printed
reopening, while backend tests compare the admitted metadata shape. The backend
replay identifier remains format-validated, not server JSON hashing proof. Both
reject historical source aliases to every artifact, unknown fields and
unsupported protocol generations. Existing photo/audio request and source
fingerprint tests remain compatibility controls; all executable/source routes
must still reject V4. Candidate CI explicitly registers the prepared request
suite for type-check and helper tests. No runtime, database or device
qualification is implied by this codec coverage.

### Video companion PCM byte binding

`videoAudioContainer_test.ts` verifies compact/padded WAV byte ownership, exact
length/digest, PCM sample-count mismatch despite otherwise plausible metadata,
malformed containers, absent companion rejection and mutation across the digest
await. `audioContainer_test.ts` checks inspection with nonzero view offsets and
padding, preserving existing validation-only return behavior and all closed
profile checks. `audioMaterialization_test.ts` remains a compatibility control.
Candidate CI explicitly checks and runs the companion suite, with registration
guarded by `workflowSecurity.test.ts`. These tests prove byte/metadata binding
only, not source derivation, durable video admission or installed video support.

### Video frame container byte binding

`videoFrameContainer_test.ts` checks exact copied bytes, length/digest, MIME,
index and manifest identifier separation, square dimensions, malformed JPEG
segments, APP0/APP1/APP13 mutation and duplicate metadata, plus WebP bounds,
animation/metadata/duplicate-image rejection and mutation across hashing awaits.
`publicPhotoContainer_test.ts` protects the unchanged public metadata policy
after JPEG structure inspection was extracted. Candidate CI checks and runs the
frame suite; `workflowSecurity.test.ts` guards both registrations.

`ObservationVideoFrameDeriverTests` attaches the first synthetic native frame at
768 and 1024 pixels. Those simulator-produced JPEG bytes are imported unchanged
into `fixtures/video-frame-containers.json` and consumed by the Edge tests.
Separately labeled reference-encoder WebP and synthetic structural vectors do
not establish native ImageIO WebP compatibility or pixel-decodability of every
accepted bitstream. Device, source-derivation and live video admission
qualification remain separate.

### Retained MP4 envelope groundwork

`ObservationRetainedVideoTests` attaches silent/audio synthetic producer
outputs; those bytes are imported unchanged into
`fixtures/retained-video-envelopes.json`. `retainedVideoEnvelope_test.ts` checks
their exact top-level ranges (including extended-size `mdat`), nonzero
input-view offsets, immutable range results, 32/64-bit size failures, truncated
headers/payloads, partial trailing data, box/count/byte bounds and unique
nonempty required boxes. CI checks and runs this suite;
`workflowSecurity.test.ts` guards both registrations. No live endpoint imports
this inspector.

The payload-opacity regression intentionally accepts non-media bytes inside
otherwise valid top-level boxes. Envelope inspection therefore cannot satisfy
nested track/reference/sample/metadata, codec/decode, source-derivation or
device qualification. Those remain required before retained MP4 admission.

### Retained MP4 nested structural profile

`retainedVideoStructure_test.ts` consumes the same unchanged native silent/audio
fixtures and explicitly checks their 2,112-tick AAC priming and legacy
sample-entry channel template. Mutations cover track IDs, transforms,
edits/timescales, external references, descriptions, metadata/unknown placement,
AVC/AAC configuration, timing/sample/chunk tables, overlapping/out-of-range
media, sync/dependency/roll tables and nested size/count bounds. Positive
fixtures and nonzero input views return frozen scalar facts; no input bytes
escape. Candidate CI checks/runs the suite and workflow-security tests guard
both registrations.

This is a constrained structural profile, not compressed-payload decoding or
manifest/source provenance proof. Its exact AAC descriptor template and narrow
container variants are intentionally unqualified beyond the imported synthetic
simulator corpus. More producer variants and device qualification, cryptographic
coordinated admission remain required; the separate source-byte verifier now
covers manifest binding. Do not use a passing envelope inspector as fallback
when this profile rejects a file.

### Prepared retained video encoding

`ObservationRetainedVideoTests` uses the shared synthetic `VideoAudioFixture`
for silent and stereo-audio source clips, then exercises the dedicated retained
producer. It checks source preservation, distinct bounded output, H.264/AAC
tracks, dimensions/duration and bounded top-level MP4 topology. Malformed-input,
pre-cancellation, actual-append cancellation/slot reuse and unaccepted-lease
cleanup tests check no retained output or writer scratch is left, while an
unrelated sibling file survives cancellation. Profile tests check mono 44.1 kHz
AAC, empty asset metadata and supported transforms. This is simulator encoder
evidence, not a complete ISO-BMFF security validator, real-camera qualification
or proof of frame/WAV derivation from the retained clip.

The `nonSquareTransformedDurationBoundaries` test adds four 96×64 outputs:
0.1-second and 5-second rotated silent clips, plus reflected stereo-source clips
at both durations. It checks the retained coded dimensions and transform, source
preservation, output bounds, duration within one movie tick and mono 44.1 kHz
audio normalization. Each output is attached to XCResult for subsequent
byte-level compatibility checks. `VideoAudioFixture` keeps its existing
64×64/one-second/identity defaults and selects the exact reviewed input
configuration from its manifest. The four unchanged attachments are imported
into `fixtures/retained-video-variants.json`; the existing Edge structural suite
checks their digest/length, declared facts and independently read fixed-offset
`tkhd` matrices. They pass the existing profile without a parser-policy change.
Minimum/maximum dimension encoder coverage and real-device/OS qualification
remain separate requirements.

### Prepared retained-source frame tests

`ObservationVideoFrameDeriverTests` creates synthetic silent/audio clips and
trims their duration so requested sample times differ from actual 30fps samples.
It independently queries the retained clip's decoder times and checks five
ordered artifacts, source/frame digests, source preservation, exact square
inference dimensions. Cancellation after a saved frame, interrupted validation,
producer reuse and dropped-generation directory cleanup verify that partial
frames do not escape and the retained source survives. These focused tests do
not qualify measured WAV extraction, durable cohort replay or device resources.

An exclusive source-use token blocks clip transfer during derivation and while
the frame result is retained. Dropping the result synchronously releases that
use; an already-transferred clip cannot begin derivation. No source identity
becomes authoritative for server admission through this temporary token.

### Retained-source companion WAV checks

`merianTests/ObservationVideoAudioDeriverTests` covers retained mono/stereo PCM
conversion, compact WAV count/hash binding, no-track nil, offset/short audio
intervals against an independent reader, cancellation and slot reuse, source
mutation, transfer exclusion and result-directory cleanup.
`merianTests/ObservationAudioContainerTests` additionally asserts exact sample
count/data offset for compact and zero-filled FLLR containers while preserving
existing malformed/trailing-byte bounds. These focused selectors accompany
retained-clip, frame, manifest and request tests. They do not qualify
real-device codec/resource behavior, complete-cohort persistence or hosted byte
admission.

The offset test exercises both a synthetic leased composition and the real
retained-encoder path. Both can decode the leading gap into PCM silence;
independent reader bytes, counts and timestamps are the oracle, with the shorter
audio endpoint required in both cases. Direct `ObservationVideoAudioTimeline`
tests cover nonzero first timestamps, adjoining samples, gaps/overlap, invalid
times, empty buffers, count overflow and endpoint bounds. This same timing value
is used by the production deriver. Raw-composition offsets are not assumed to
survive decoding or retained transcoding.

### Temporary video cohort checks

`merianTests/ObservationVideoCohortPreparerTests` covers silent/audio cohorts,
ordered complete file-to-manifest binding, exact request restoration, scope and
description preflight, interruption/source mutation at every phase, derivative
mutation before handoff, cancellation/slot reuse and whole-root drop cleanup.
`merianTests/ObservationVideoManifestTests` also reconstructs every accepted
shared golden manifest and rejects duplicate/cross-source artifact construction.
Run these alongside retained-clip, frame, WAV, closed audio-container and video
request selectors. This proves temporary composition; durable restart,
account/deletion fencing and live video journeys are later acceptance work.

### Closed video-preparation metadata checks

`merianTests/ObservationVideoPreparationTests` checks exact pretty-printed V4
request replay for silent/audio golden vectors, ordered complete inventory,
closed fields/versions/phases, bounded decoding, owner aliases, traversal and
absolute-path substitution, duplicate/omitted/reordered artifacts, and rejection
by existing audio preparation and photo/audio request decoders. Run with video
manifest/request selectors. These are metadata checks only: no persisted job,
file transfer, current-account proof or restart delivery is established here.

### Video source-proof checks

`merianTests/ObservationVideoSourceBindingTests` covers supported V1–V4 source
capture, historical target stability after selection/revision changes, fresh
owner/deletion/enrollment/snapshot validation, historical-media reuse by every
new artifact and child, and forged digest/owner/parent/source metadata. Run with
`ObservationReanalysisSourceTests` and `ObservationVideoPreparationTests` to
retain photo/audio source and exact envelope regression coverage. These tests
prove source association only; no queue insertion, account lease, durable file
transfer or restart recovery is claimed.

### Held video durability checks

`merianTests/ObservationVideoDurabilityTests` exercises real silent/audio
cohorts, exact file inventory/digests, disk reopening with the same child, nil
legacy inference paths and no photo/ordinary dispatch, failed first save,
uncertain promotion saves before/after commit, missing/changed/extra/symlink
recovery, account fencing, deletion during locked validation and full parent
erasure indexing. Run with audio preparation, generic FileStore, cohort and
source-proof suites. Explicit recovery must retain identity and never rerun
preprocessing. These are local held-durability checks; remote video
profiles/admission, provider execution, device and hosted storage/erasure
qualification remain open.

### Held video discard checks

`ObservationVideoDurabilityTests` also covers explicit pending, ready and
missing-file discard, exact receipt replay after source deletion, promotion and
reinsertion fences, commit-then-throw recovery through a reopened disk store,
precommit rollback, and rejection of missing, attempted, malformed, wrong-owner
or stale-account work. Cleanup must include the entire child namespace without
regenerating media or touching its historical source. Run with
`ObservationReanalysisDiscardTests` and `ObservationReanalysisErasureTests` to
preserve legacy discard and shared receipt/lock behavior. No video server
retirement or rendered Capture action is implied by these local tests.

### Retained video source byte verification tests

`retainedVideoContainer_test.ts` uses all four unchanged native
duration-boundary clips to verify independent output bytes, subarray inputs,
source length/digest, MIME, exact duration and audio-presence matching. It
rejects malformed container structure even with a matching digest, malformed
metadata, oversized declared sources and identity collisions. A synchronous
post-call mutation of bytes and nested metadata proves the verifier captured
both before hashing awaited. Both candidate type-check and helper-test lists
register the suite, guarded by `workflowSecurity.test.ts`. These checks do not
prove authentication, saved analysis association, decoded content or companion
derivation. No live endpoint uses the helper and no activation qualification is
implied.

### Held video source fingerprint vectors

`videoSourceFingerprint_test.ts` checks fixed canonical UTF-8 bytes and SHA-256
vectors for audio, silent and Unicode-description V4 inputs. The fixtures were
encoded independently of the production TypeScript helper. Tests cover JSON
property order, original request preservation, mutation after the hash call,
every semantic leaf being bound or rejected, ordered descriptions, aliases,
unsupported text and schema separation. Existing photo/audio golden bytes remain
unchanged, and the executable input parser continues rejecting V4. Candidate CI
registers both type checks and tests.

`ObservationVideoSourceFingerprintTests` uses the same fixed vectors to compare
exact native canonical bytes and hashes, including numeric spelling/signed-zero
equivalence, every semantic leaf, aliases, unsupported text, ordered
descriptions and unchanged rejection by the old source codec. Native validation
reuses the closed video manifest without treating a fingerprint as saved-request
restoration. `observationVideoFingerprintDb.test.ts` compares SQL against the
same vectors and TypeScript for mutated scalars, Unicode/aggregate bounds,
numeric spellings, frame timing and identity aliases. The static migration
contract and `observation_video_source_fingerprint.sql` catalog fixture enforce
private stable invoker routines and actual denial for API roles. Run on a fresh
disposable database before claiming SQL parity; live reservation/admission
qualification remains separate.

The candidate shared-helper step grants read access to the exact held-video
fingerprint and inventory migration files in addition to its existing
function/web roots. `workflowSecurity.test.ts` guards that permission within the
helper step itself: registering a migration test in its file list does not grant
its filesystem access. Validate this step with its checked-in Deno permissions;
a successful full-suite run with broader permissions does not prove the
candidate step runs.

The same exact-file allowlist includes the nine November 20–21 migrations read
by the private capture staging, audio-stage ownership/erasure and photo geometry
contract tests. Their six tests must execute in the shared-helper step; adding
selectors alone is insufficient. The finalization failure mock declares
`Promise<never>` explicitly so its rejection is compatible with every recovery
dependency in CI's selected TypeScript graph. Validate that exact selection:
isolated-file and broader-graph type-checks did not reproduce the inference
error found by the candidate step.

### Held video inventory coverage

`videoCohort_test.ts` checks fixed audio/silent/Unicode inventory fixtures,
immutable snapshots, whole-array equality and rejection of partial, reordered,
extra-key and cross-input metadata. `observationVideoCohortDb.test.ts` compares
SQL projection with those fixtures and TypeScript and executes actual API-role
denial paths. Its database tests run only with the disposable database URL. The
migration contract and pgTAP catalog test verify the private stable invoker
boundary. All three TypeScript suites appear in both candidate lists; the helper
step grants only the exact additional inventory migration file for its static
test, with step-scoped permission and registration regression guards. Durable
upload/retirement coverage remains separate.

`ObservationVideoCohortInventoryTests` verifies the same audio/silent/Unicode
fixtures in Swift, whole-list count/order/closed keys, scalar type and byte
bounds, full-input validation and unchanged request metadata. These tests prove
pure inventory parity; durable upload/retirement and device qualification remain
separate.

### Held video storage coverage

`observationVideoStorageDb.test.ts` uses trigger-respecting private inserts for
V4 binding, occupancy and whole inventory. It checks malformed/reordered/partial
inventories, identity/fingerprint/occupancy mismatch, API denial, legacy-family
collisions, immutable retention, 65th-row coverage sentinels and parent erasure.
Two-session cases verify actual blocking for cohort versus deletion, legacy
upload and retirement. These tests allocate no upload objects or provider work.

`observation_video_cohort_storage.sql` checks catalog privileges, fixed search
paths, namespace coverage and unchanged V4 rejection in generic lifecycle
helpers. `observationVideoStorageMigrationContract.test.ts` and the candidate
workflow guard protect registration in both early checks and the exact bounded
helper gate. Full disposable replay and the affected backend gates remain
required; this coverage does not qualify hosted storage/CDN, device erasure,
media transport or execution.

### Prepared video source wire coverage

`videoSourceReservation_test.ts` exercises schema-2/reader-12 V4 candidates and
read-only recovery identities against fixed audio/silent/Unicode vectors. It
checks deep snapshots across awaits, original replay digests, full identity on
every reply, owner/source/child mismatch, unsupported states, closed keys,
strict UTF-8 and byte bounds. It also proves the unchanged legacy reservation
and executable-input parsers reject V4. Candidate CI includes this suite in both
shared type checks and the bounded helper test list.

This is codec coverage only. No SQL/native parity, durable reservation/recovery,
retirement, transport, queue, media delivery or provider execution is claimed by
these tests. Existing database storage evidence remains a separate checkpoint.

### Prepared native video reservation parity

`ObservationVideoSourceReservationTests` consumes the shared audio, silent and
Unicode fingerprint/reservation vectors, matching every identity and all seven
reply shapes. It verifies exact saved-input embedding and envelope replay,
unchanged legacy rejection of V4, all-state identity/owner association, closed
states/reasons, strict scalar types, byte bounds and UTF8-only decoding. Run it
with the video fingerprint, reanalysis-request and legacy source-reservation
suites through the managed local iOS build wrapper. This covers pure codecs; it
does not qualify a server reservation, queue consumer, retirement, upload or
provider execution path.

### Prepared video SQL reservation verification

`observationVideoReservationDb.test.ts` checks shared V4 identities, exact
replay, closed requests, reader/role denial, fresh versus recovery gates,
ownership and deletion, and held recovery without occupancy. Independent binding
and video-cohort fixtures prove the 64/65-row coverage boundary. Separate
sessions prove actual canonical-lock blocking for duplicate/competing
reservations, lost-reply lookup and both deletion orderings.
`observation_video_source_reservation.sql` checks catalog privileges, disabled
gates, routine configuration and unchanged legacy boundaries.
`observationVideoReservationMigrationContract.test.ts` freezes bounded coverage
and mutation-free lookup. Candidate CI type-checks both Deno tests and runs the
static contract in its bounded helper gate; database cases require the fresh
disposable database. These checks do not qualify hosted media, provider
execution, devices, storage/CDN, erasure or Field Trip reconciliation.

### Prepared video retirement wire verification

`videoSourceRetirement_test.ts` freezes audio/silent/Unicode request and receipt
vectors, exact operation/owner/candidate association, distinct operation UUIDs,
strict UTF-8 and 2 KiB bounds, snapshots across hashing awaits and closed
states. It proves reservation/recovery and reader-11 retirement decoders remain
narrow. Candidate CI type-checks and runs this test through the shared helper
gate. These pure codec tests do not prove durable retirement or release. The
server preconditions, atomic release fence, concurrency and replay tests
required before installing a writer are specified in the
[retirement contract](../backend-and-data/05-api-contracts.md#prepared-video-pre-execution-retirement-contract).

### Prepared video SQL pre-execution retirement verification

Seventeen independent durable-state fixtures cover every pre-execution
namespace, including both quota identities. A real reader-11 reservation must
reject a retired V4 predecessor.

`observationVideoRetirementDb.test.ts` exercises the separately gated reader-12
retirement authority against the explicit disposable database. Audio-bearing,
silent and Unicode candidates prove exact codec parity, with and without an
existing whole cohort. Verify closed-gate fresh denial and exact permanent
replay, rollback of receipt/cohort/occupancy together, private inventory
retention, operation/owner/child mismatches, forbidden resurrection and parent
erasure. A retained receipt alone must fail final release proof until both live
rows are removed. Corrupt inventory must fail before any durable retirement
write.

Concurrency cases require actual `pg_blocking_pids` evidence: duplicate
retirement, successor reservation, ordinary recovery, cohort insertion in both
orders, deletion in both orders, and admission/execution entry after retirement.
A new connection recovers the exact original retirement UUID after a lost reply.
Catalog tests cover private-table RLS, revoked helpers, service-only grants and
unchanged legacy release authority. Full affected Edge tests must receive the
approved localhost database URL explicitly. Reset separately before the broad
Edge suite and before catalog/security qualification: committed integration
fixtures and altered cutover state are not a fresh catalog baseline. These are
metadata lifecycle checks, not provider execution, hosted storage or native
delivery qualification.

### Native video retirement parity verification

`ObservationVideoSourceRetirementTests` checks shared audio/silent/Unicode
request and receipt vectors, exact saved-byte restoration, every closed field,
owner/operation/candidate association, target UUID alias rejection, scalar
types, legacy states, byte limits and UTF-8-only decoding including BOM-free
alternate encodings. Run it with the video reservation, fingerprint and
saved-request suites through `make ios-local-build`; retain exact scoped
candidate and XCResult identity. This verifies handwritten models, not native
delivery, server receipt provenance, cleanup or device qualification.

### Prepared video upload metadata verification

`videoEvidence_test.ts` freezes reader-12 whole-inventory request, fresh
allocation and readiness snapshot shapes using shared audio/silent/Unicode
vectors. It rejects missing/reordered/cross-candidate artifacts, every identity
mismatch, object aliasing, unsupported fields/states, malformed timestamps and
encodings, oversized JSON, renewed expiry, replacement objects and readiness
regression. Mutation-during-hashing tests prove snapshot ownership. Fresh
allocation rejects both partially and completely ready snapshots. Both Supabase
candidate helper selectors include the suite. These codec tests do not establish
SQL upload permission, byte/source derivation, storage qualification or native
delivery.

### Prepared video evidence SQL coverage

`observationVideoEvidenceDb.test.ts` exercises audio/silent/Unicode whole
allocation with and without an existing raw cohort, strict identity/inventory,
owner/reader/role rejection, fixed object/deadline replay, per-item readiness,
closed-gate recovery, missing-object holds and permanent retirement exclusion.
Explicitly aged disposable fixtures prove legacy expiry cannot split video and
the video routine enqueues every object's erasure while retaining allocation.
Two-connection tests require actual canonical lock blocking for duplicate
allocation, both allocation/retirement orders, deletion, completion and
duplicate expiry; fresh connections recover the same durable receipt after
simulated response loss.

`observation_video_evidence.sql` checks disabled defaults, registered service
privileges, RLS/private helpers and the distinct fresh-retirement versus
post-allocation execution predicates. Candidate workflow selectors include the
runtime and migration-contract suites. Tests establish SQL behavior only;
storage byte verification, source derivation, native delivery and device/hosted
qualification remain separate acceptance requirements.

### Native video upload metadata parity

`ObservationVideoEvidenceUploadTests` loads the shared audio/silent/Unicode
request and allocation/ready vectors. It covers exact saved bytes, closed
shapes, owner association, whole-inventory ordering, object aliases, partial
readiness, monotonic prior snapshots, fresh-allocation restrictions and bounded
UTF-8. Timestamp cases include invalid calendar dates, year zero, leap-century
rules and readiness at expiry. This is codec coverage; it does not qualify
transport, byte verification, queue delivery or device/hosted execution.

### Whole video byte materialization verification

`videoMaterialization_test.ts` exercises saved audio/silent cohorts, exact
ordered read limits, owned output copies, expired ready receipt inspection,
receipt scope/readiness failures before I/O, every-item corruption/length/read
failure, caller metadata mutation and cancellation before/during reads. Both
backend candidate selectors include the suite. Native container fixtures provide
synthetic structural evidence; they do not establish source derivation, hosted
resource limits or live storage qualification.

### Video allocation and readiness RPC verification

`videoEvidenceRepository_test.ts` verifies reader12 allocation/replay, exact
media/object completion, concurrent monotonic readiness, frozen candidate and
prior bytes, malformed association denial before RPC, bounded reply decoding,
uncertain errors without retry, cancellation and the real five-second timeout.
Both candidate selectors include this prepared adapter suite. Injected transport
tests do not establish hosted storage, byte verification or execution authority.

### Video item upload coordinator verification

`videoUpload_test.ts` exercises source/frame/audio byte validation, ordered
allocation/write/completion, whole and partially ready target replay after
expiry without storage, expired pending refusal, caller mutation, malformed
scope, lost writes/completion and cancellation with late reserve, write and
completion replies. A real private-storage adapter with synthetic transport
proves conditional PUT/HEAD and erasure-marker denial before readiness. Shared
`videoByteTestFixtures.ts` retains synthetic native container vectors for this
suite and whole-cohort materialization. Both candidate selectors cover the
upload suite. No hosted storage or device qualification is implied.

### Private video route verification

`upload-observation-video/handler_test.ts` and `route_test.ts` cover binary
framing, closed metadata, reader12, saved source/frame/audio replay,
owner-derived actual RPC arguments, private responses, method/MIME/auth denial,
body budgets and cancellation during authentication/ingress. The coordinator
suite owns write/completion ordering and erasure-marker regressions. Both
candidate test selectors include the endpoint suites. Native transport and
hosted resource, storage/CDN/erasure and device acceptance remain separate.

### Reader12 source admission verification

`videoSourceReservationRepository_test.ts` proves reader12 reserve versus exact
read-only recovery routing, all closed receipt states, immutable snapshots,
malformed/foreign replies, no retry, cancellation/late answers and an actual
five-second timeout. Existing source route tests retain schema1 behavior and add
schema2 V4 owner-derived routing with no legacy fallback. Both candidate helper
selectors include the adapter suite. Native delivery and hosted qualification
remain separate.

### Prepared native video binary wire coverage

`ObservationVideoEvidenceUploadTests` checks source/frame/audio framing from
saved V4 audio and silent candidates, preservation of pretty-printed candidate
bytes, the closed metadata fields and big-endian length, exact repeat output,
unknown media, truncated and digest-corrupted bytes, and cancellation before
construction. These synthetic byte patterns prove framing/digest binding only;
they are not container or live transport qualification. Endpoint container and
authorization validation remain separate. Native transport, durable delivery and
real allocated-route write/HEAD/completion remain later acceptance work.

### Native reader12 reservation transport coverage

`ObservationSourceTransportTests` now exercises the typed video overload for all
seven reserved/unavailable/held states, exact pretty-printed saved input, fixed
route/protocol/timeout, one attempt and no execution headers. Negative cases
cover lost replies,401, typed409 conflict, foreign owner, actual/declared2KiB
overflow, MIME, settlement loss, stale owner/claim and pre-cancellation. Known
reply settlement survives dispatch cancellation only through the supplied
settlement scope. Existing reader11 tests remain unchanged. This proves the
transport seam, not installed durable delivery or hosted/device qualification.

### Native exact video upload transport coverage

`ObservationVideoEvidenceTransportTests` verifies exact body/MIME/timeout and
single attempt, ordinary-session timeout preservation, known-answer settlement
after cancellation, lost replies,401/404/409/503, MIME, actual/declared8KiB
overflow, foreign owner, unready target, readiness rollback, settlement loss,
stale owner/claim, pre-cancellation and prior-owner rejection before dispatch.
Wire tests now compare the complete independently assembled header and body and
exercise12MiB source bytes. Exact maximum-metadata boundary and real allocated
route write/HEAD/completion remain separate integration coverage. These tests
prove the inert native transport, not live durable queue delivery or hosted
qualification.

### Exact saved video cohort read coverage

`ObservationVideoDurabilityTests` exercises audio and silent ordered byte reads,
repeated exact reads, missing frame/audio, changed size, same-size digest
damage, extra files and symlinks. Before-read/return scope failures,
pre-cancellation and cancellation at return yield no cohort and leave bytes
available for exact retry. Root and child locks remain held through both
validators; a held child lock rejects another reader before scope callbacks.
Existing file-store tests cover shared lock and namespace behavior. These reads
verify saved-byte equality only, not provider execution, server readiness or
live durable delivery.

### Durable video reservation staging coverage

`ObservationVideoDurabilityTests` covers exact staged candidate replay and store
reopening for audio and silent cohorts, unchanged held/zero-attempt media rows,
preparation and legacy discard rejection, and continued source occupancy.
Commit-then-throw restores the same candidate; failure before commit leaves the
ready preparation for explicit same-request retry. Missing/pending work, account
loss, changed source snapshot, owner or row linkage, source deletion, erasure,
attempted, malformed or oversized persisted work and cancellation reject without
rearming. Codec checks preserve pretty-printed V4 bytes and reject substitution,
unsupported fields/versions/phases and oversized envelopes. These tests
establish only local staging, not network delivery, server reservation, upload
or execution.

### Durable video reservation lifecycle coverage

`ObservationVideoReservationLifecycleTests` checks one saved claim, exact
original V1 bytes inside V2, restart without rearm, unknown holds, late known
answers after cancellation, all reply states and typed conflict, exact terminal
replay and conflicting outcomes. Claim and reply/conflict settlement saves cover
both commit-then-throw and failure before commit. Negative cases include changed
account, owner, attempt, container, metadata, source deletion, erasure and
result collision. Cancelled claims/unknown holds cannot mutate; mixed
legacy/video settlement evidence cannot enter a transaction body. Codec coverage
checks closed phases/fields, canonical nested base64, attempt/reply invariants
and the expanded maximum envelope. Existing video durability/preparation and
photo/audio source-store suites remain regression selectors for the shared
transaction. These are local persistence checks, not transport delivery or
activation proof.

### Retained video reservation delivery coverage

`ObservationVideoReservationDeliveryTests` exercises a verified saved cohort
followed by one exact candidate dispatch, all reply states, typed conflict,
unknown transport failure and known reply after cancellation. Account changes
and missing files, cancellation or erasure around the cohort-read boundary deny
dispatch or settlement. Claim and settlement save failures cover both sides of
commit. Running, unknown and terminal snapshots never rearm. Owner tests check
exact coalescing, changed generation, cancellation versus settlement authority,
overlapping Auth drains and account-lease release before completion. Wiring
checks cover both Auth barriers and both connectivity cancellation paths while
excluding scheduler admission. Existing lifecycle, source-owner and reader12
transport suites remain regression selectors. These checks establish explicit
native delivery, not hosted runtime, upload progression or activation.

### Reserved video upload handoff coverage

`ObservationVideoUploadStagingTests` covers silent and audio-bearing ordered
inventories, exact pretty-printed reservation bytes and derived upload request
preservation, unchanged saved files, no-save replay, disk reopening, and save
failure before commit or commit-then-throw.
Account/container/source/job/attempt/ erasure/result changes and byte-level
reservation replacement fail safely. Cross-analysis request substitution and
forged owner replies are rejected. Codec checks reject every non-reserved
reservation phase/outcome, extra fields, unsupported versions, noncanonical
base64 and oversized work; a synthetic maximum envelope proves the base64
expansion allowance. Legacy readers and discard reject the new handoff, and
queue attempts remain zero. These tests qualify local staging only; item
dispatch, upload receipts and cleanup remain separate.

### Durable video upload attempt coverage

`ObservationVideoUploadLifecycleTests` exercises ordered silent/audio
inventories, one claim at a time, exact receipt replay, every retained receipt,
disk reopening, whole-cohort completion and held zero-attempt queue state. It
checks unknown-state non-dispatch, known settlement after cancellation, save
failure before/after commit,
account/source/container/job/attempt/erasure/metadata fences, receipt
object/expiry/ readiness regression, missing target readiness and unsupported
codec transitions. Existing handoff, reservation lifecycle and metadata parity
suites remain regression selectors. This qualifies local claims and settlement
only; upload delivery, cleanup, execution and hosted qualification remain
separate.

### Retained video upload delivery coverage

`ObservationVideoUploadDeliveryTests` uses live saved-file verification and
Wire1 preparation with a synthetic upload seam. It covers silent/audio ordered
delivery, previous receipt threading, all-ready admission rejection and
unchanged local files; missing/damaged media; cancellation/account/dispatch
changes after preparation; unknown/late receipt outcomes; erasure; claim and
settlement saves before/after commit; retained owner coalescing/drain/lease
exit; and runtime queue completion across offline/context/account changes.
Source assertions retain both Auth and connectivity barriers. Lifecycle,
reservation delivery and video transport tests remain regression selectors. This
is native prepared delivery acceptance, not hosted storage, provider execution,
cleanup or activation qualification.

### Video upload route composition acceptance

The `upload-observation-video` route suite exercises the real dependency
composition with synthetic fetch: owned reader12 allocation, exact conditional
source/frame/audio PUT, HEAD tuple verification, exact completion arguments and
preserved whole-cohort receipt. Both new-object 200 and existing-object 412
require HEAD. Length mismatch and erased markers prevent completion. A
completion reply lost after simulated durable readiness returns unavailable; an
exact replay performs reservation only, without rewriting storage. The handler
suite accepts metadata padded to the exact 1,048,832-byte ceiling and rejects
one extra byte before dependency calls. These checks close local allocated-route
and metadata-boundary coverage; they do not qualify deployed storage, CDN,
erasure, resource limits or provider execution.

### Video execution evidence prerequisite verification

`observationVideoEvidenceDb.test.ts` exercises the private ready-evidence guard
against all three canonical V4 fixtures: absent binding/allocation, every
partial readiness prefix, complete ready cohort, foreign owner, changed request,
denied API roles, missing evidence and expiry. It verifies that successful
assertions create no intent or quota and do not require opening execution gates.
A stale snapshot isolation level is denied. The catalog fixture
`observation_video_execution_evidence.sql` checks private privileges, bounded
security-definer settings and default-closed existing gates. This is evidence
validation only; protected V4 admission, dispatch, result settlement and their
concurrency acceptance remain separate work.

### Private video initial funding verification

The video database suite exercises all three canonical V4 variants through
source reservation, allocation, readiness and private initial admission. It
checks closed gates, missing eligibility rollback, API-role denial, bound video
profile selection, exactly one intent/quota/complimentary hold, changed-input
and owner denial, original-receipt replay after expiry/gate closure, and held
unknown execution without new claim or funding. Two concurrent admissions block
on the canonical lock and return the same original receipt with one funding
hold. A funded V4 intent cannot pass the existing source dispatch witness. The
private-admission catalog fixture checks default-closed gates, helper
privileges, timeout/search path, V4 storage backstop and absent public begin
integration. These checks cover initial funding; private dispatch verification
follows below. Public execution and result settlement remain uninstalled.

### Private V4 dispatch verification

The video database suite covers all three canonical variants through private
admission, claim and dispatch. It checks closed gates, a single active claim,
expired admitted-claim replacement without new quota, stale work tokens, expired
quota/evidence, changed attempts/profiles, prior outcomes, erased objects and
malformed provenance rollback. Successful dispatch creates one witness and
invocation, commits quota and retains the complimentary hold. Exact replay after
expiry/gate closure returns no dispatch permission; unknown execution cannot
rearm. A two-session test observes canonical blocking and proves one grant plus
one non-dispatching replay. Generic dispatch remains V4-denying. The catalog
checks private privileges, bounded definer settings, default-closed activation
and the unchanged generic lock. These local fixtures make no provider calls and
do not qualify result settlement or a public V4 path.

The shared-helper CI step grants read access to each exact video migration used
by these tests. `workflowSecurity.test.ts` locks the full allowlist, including
ready-evidence, initial admission and private dispatch migrations. Verify the
helper command with those restricted permissions; a broad local `--allow-read`
run cannot establish CI permission coverage.

### Private V4 outcome verification

Video database fixtures cover exact outcome capture/read for all three video
variants, including draft/refusal/invalid_output, unknown execution with no
answer, owner mismatch, wrong original token, malformed and oversized envelopes,
late answers after expiry/gate closure, immutable replay and owner deletion. A
two-session test proves duplicate outcome capture blocks until the first commit.
Invocation deletion denies a first answer but preserves identical saved replay.
Two-session capture-first and deletion-first tests prove this ordering under
real blocking. Direct generic claim and advance remain denied after outcome
capture. They assert committed quota and held complimentary credit remain
unchanged, no new dispatch claim can be acquired, and V4 never enters legacy
recovery discovery. Catalog tests cover every API-role denial and bounded
definer configuration; static contracts forbid grants or settlement calls. The
exact CI migration read allowlist includes this new migration. These are
received-evidence checks, not semantic result or settlement qualification.

### Prepared V4 semantic draft verification

`videoAdmission_test.ts` exercises the pure draft builder with shared silent and
audio video fixtures, complete graph and description preservation, canonical
review/funding-field removal, result scan/taxonomy mismatch, invalid semantics
and malformed/oversized saved input. Existing executable parsing and public
result readers continue rejecting the draft. Draft schema4 is explicitly not
public result snapshot4 (audio). Audio and generic execution suites remain
regression checks; no SQL/result reader, native or provider path is activated.

### Private V4 draft storage verification

The video evidence DB suite passes prepared builder output through outcome and
draft storage for all three graph variants. It tests unknown/refused/invalid
outcome denial, wrong owner/token, altered input/evidence/result, invalid
species and saved primitives, dictionary mismatch, size limits, late first
persistence after invocation pruning, exact replay, deletion denial and
two-session duplicate serialization. Intent fields other than draft remain
byte-equivalent as JSONB; quota stays committed, complimentary credit held,
usage/receipt null and no result appears. Static/catalog checks enforce private
bounded execution and no accounting or activation. CI's restricted migration
allowlist includes the new forward migration.

### Private V4 accounting verification

The video database suite covers all three evidence graphs, exact committed
execution, missing invocation, known-result ledger comparison, existing
unknown/refusal/failure or mismatched usage, atomic rollback on receipt failure,
matching preexisting usage, duplicate two-session accounting, immutable receipts
and replay after invocation pruning and gate/expiry changes. It asserts held
credit, committed quota, unchanged work claim, no completed result/receipt and
denied generic completion after the transition to draft. Deletion still denies
replay. Catalog tests check RLS, API-role denial and bounded definer ownership.

Run the fresh disposable database catalog/ACL and full Edge suites, migration
and restricted CI helper contracts, recursive formatting/lint/type checks and
complete Supabase tooling gate on the isolated candidate. Keep failed evidence
separate. These tests do not qualify external execution or authorize activation.

### Private V4 terminal settlement verification

The video DB suite covers refusal and invalid-output settlement across all three
evidence graphs, complimentary and paid admissions, missing invocation,
unknown/success/different-terminal or mismatched usage events, pre-settled
credit denial and atomic rollback on receipt failure. It checks committed quota
with zero refunds, exact credit-release reason, one ledger event and terminal
proof, cleared work claims, no result/completion receipt and retained source
occupancy. Replay after invocation pruning preserves the entitlement epoch and
original proof. Wrong scope/token, generic outcome/fail RPCs, successful-draft
settlement, receipt mutation and owner deletion are denied. Actual two-session
tests cover duplicate settlement and both settlement-versus-retention lock
orders.

Run fresh disposable catalog/ACL and full Edge suites, migration/static/CI
contracts and full Supabase tooling, recursive type/lint/format, DTO and
Markdown gates. API-role and PUBLIC access stay denied. No provider call, hosted
state, source cleanup or activation is exercised by these synthetic tests.

### Private V4 successful completion verification

The video evidence DB suite covers all three graphs with complimentary, paid and
paid-before-completion funding. It denies missing accounting, altered
draft/usage, wrong scope/token, direct result insertion, unready/erased evidence
and generic completion. A failure after result insertion and settlement rolls
back result, authority, credit and entitlement epoch. Late first completion
after invocation pruning, deadline expiry and gate closure preserves the
original accounting proof; exact replay and later entitlement changes preserve
the saved receipt. Two-session duplicate completion waits for the first commit.

Assertions cover snapshot5, blank initial authority, unchanged initialized
selection/reconciliation, committed quota with zero refunds, one usage event,
cleared work claims and retained occupancy. Public page/state/action tests deny
older readers for mixed video history, including cursor and older-child
requests; current action readers remain denied. Catalog/static checks enforce
private bounded helpers. Run fresh disposable catalog/ACL and full Edge suites
plus migration, restricted CI, full tooling, recursive type/lint/format, DTO and
Markdown gates. These synthetic checks do not qualify a public/native video
execution path or source release.

### Video result reader11 verification

The video evidence DB suite reads mixed video/legacy histories through reader11,
including cursor pages, explicit video previews and existing selected state. It
passes returned bytes through the Deno decoders, denies unknown readers and
keeps action reader11 unavailable. Existing gates, owner/deletion fences,
selection and source occupancy are unchanged.

Shared result5 cases reuse all forty manifest4 acceptance/rejection vectors and
add source-analysis aliases, null source and input/result-version confusion.
Deno and native decoders consume the same cases; audio4 and imported3 retain
prior semantics. Native sync tests persist exact video result bytes, reject
changed replay, reopen a disk store and preserve selection and corrections. Run
ObservationVideoManifestTests, ObservationHistorySyncTests,
LocalAnalysisRecordTests and the adjacent history state/selection/review tests
through the managed local simulator wrapper. This reader checkpoint does not
qualify video execution, source release or devices; full integrated native
capability acceptance remains a separate milestone.

### Video source completion release verification

`observationVideoEvidenceDb.test.ts` covers all three video graphs and paid,
complimentary and paid-before-completion funding. It verifies receipt insertion
and occupancy deletion in the original completion transaction after invocation
retention, expiry and fresh-gate closure. Proof-storage failure rolls back
result/authority/credit/receipt changes; exact replay changes nothing. Closed
release gate retains occupancy permanently for that completion; later replay
cannot backfill. Tests also cover malformed product rejection, immutable proof
rows, occupancy resurrection denial, timezone/current entitlement independence,
new same-source successor reservation and parent erasure.

`observation_video_source_completion.sql` checks private privileges, RLS, fixed
search paths, default-closed release and separate generic proof semantics. Run
focused DB, full fresh catalog/ACL/Edge, migration/tooling, recursive type
checks and lint/format gates on the scoped candidate. No hosted activation,
provider execution, device or integrated native acceptance is implied.

### Prepared video outcome normalization

`_shared/analysisHistory/videoOutcome_test.ts` checks both V4 graphs and funding
tiers, immutable input, exact provenance/usage, draft compatibility, visual and
blended human semantics, diagnostic thresholds, provider safety, malformed and
oversized output, unknown execution, mismatched profile/configuration and early
V4 denial by generic capture/execution. `execution_test.ts` retains V1–V3
recovery regressions. These pure fixtures make no provider calls and do not
qualify public video execution, user devices or external runtime/storage
behavior.

### Prepared video orchestration verification

`observation_video_orchestration.sql` verifies disabled defaults, service-only
grants, fixed security-definer paths and retained private-helper denial.
`observationVideoEvidenceDb.test.ts` exercises public begin, exact replay, ready
cohort materialization, one-shot dispatch, unknown-execution hold, late outcome
capture, replacement recovery claims, successful accounting/completion and both
known-terminal outcomes. It verifies expired/wrong work-token rejection, role
and identity denial, closed generic entry points and no retry/refund. These
local contracts do not qualify an Edge/native video execution consumer or
external/device acceptance.

### Video Edge execution verification

`videoExecution_test.ts` covers both video graph modes, whole-cohort corruption,
source exclusion, one-time dispatch, malformed/uncertain decisions, unknown
execution, cancellation, saved-result recovery, settlement failure and awaited
lease release. The separate analyze route/handler tests cover closed V4 input,
verified owner derivation, bounded bodies, cancellation during begin and closed
status/error projections. Service recovery route tests cover exact service auth,
closed/aborted bodies, the32-identity cap, rejection of initial work and saved
refusal settlement with no provider/storage calls. Generic recovery retains its
10-job tests. Run these plus full Edge/tooling, recursive format/lint/type
checks, DTO and Markdown gates on the scoped candidate. These synthetic checks
do not qualify native video execution, hosted storage/runtime or user devices.

### Native video execution ownership verification

`ObservationVideoExecutionStoreTests` covers exact ready-cohort handoff and disk
reopening, replay before consent, legacy routing denial, one durable attempt,
irreversible consume/hold, save-before/after-commit failures, source/account/
container/job/erasure parity, expired/partial/unknown evidence and strict codec
negatives. Run with the video upload lifecycle/staging/durability suites and
`ObservationHistorySyncTests`, whose existing result5 test rejects ordinary,
audio and video source capture. This is local persisted capability evidence; no
transport, native queue execution, provider, hosted storage or device
qualification is implied. Use the managed local iOS build cache and preserve
failed evidence separately from scoped candidate validation.

### Native video submission transport verification

`ObservationVideoAnalysisTransportTests` uses a real saved/consumed video
execution fixture and mocked HTTP. It covers exact saved bytes and fixed route,
all five status receipts, auth/consent/claim denial, no error retry or refresh,
closed receipt identity/version/state/field validation, MIME/status/size denial,
held/expired/cancelled dispatch and separate known-response settlement fencing.
Run with the existing audio transport, video evidence transport and video
execution-store suites to protect shared dispatcher/pinning behavior. These
checks do not qualify retained queue execution, hosted services or devices.

### Native video result completion verification

`ObservationVideoCompletionTests` covers V4/V5 exact identity, digest, manifest
and version binding; consumed running/held completion with and without audio;
cancelled-task settlement; byte-identical replay and already-synced results;
conflicting results; account/source/container/row/job/namespace/erasure fences;
stale and unconsumed snapshots; save failures before and after commit; and disk
reopen into settlement, or proof that the committed cleanup receipt persists
with no remaining queue pair. Assertions preserve source, selection, revision
and files while retiring only the queue pair. This is local completion coverage;
retained execution/reader11 lease/awaited cleanup composition and
external/device qualification remain separate.

`ObservationVideoExecutionStore.readSyncedForSettlement` recovers only consumed
running/held work with an already-stored V5 result bound to its exact request.
It checks the result's owner, parent, version, time and bytes, plus current
source/account/namespace/row/job scope. This permits completion after sync and
restart while ordinary reads remain closed on result collisions. Missing or
mismatched results and unconsumed work are rejected; no claim or dispatch permit
is returned. Completion still rechecks exact result bytes before retirement.

Synced settlement compares the result parent with the exact enrolled parent's
stored ID, including supported historical uppercase UUIDs. Queue identity stays
normalized. Case-folding a mismatched child-parent reference is not allowed.

### Retained video execution verification

`ObservationVideoExecutionOwnerTests` covers exact-key coalescing, account lease
release, actual task exit, Auth drains and connectivity fences.
`ObservationVideoExecutionServiceTests` covers disjoint first-dispatch and
consumed-recovery authority, ambiguous consumption saves, cancellation versus
account invalidation, strict results and pre-synced completion.
`ObservationVideoOutcomeReaderTests` checks reader11 identity and lease fences
around its await. `ObservationVideoQueueExecutionTests` checks the injected
queue entry, awaited receipt cleanup, durable pending cleanup after
cancellation, and completion inside the retained lease. Run these alongside
video store/completion and existing audio owner/service/queue regression suites,
then the full native unit target and native static gates. These are scoped local
checks, not device, hosted, activation or Field Trip qualification.

### Completed video history acceptance

`ObservationVideoHistoryJourneyTests` is selected by the runtime audit's
`acceptance` manifest. Silent and audio-bearing fixtures complete an exact V5
result through the existing local completion store, then release that container.
Reader11-shaped page refresh and explicit state preview preserve exact result
bytes, full video provenance, the original selection and the pending cleanup
receipt. A second disk-container reopen retains the derived display and
separately cached authority. Conflicting page results, foreign owner/analysis,
stale revision and changed source snapshots cannot replace the saved result.

The journey exercises the real selection, review-ticket, Field Chat-ticket and
all three reanalysis-source format gates. V5 cannot produce a publication
consent ticket; selection and consent fetch counters remain zero. The original
V3 review ticket remains constructible, avoiding a blanket unavailable fixture.
No provider or execution service is installed in this acceptance test. The
receipt and retained files intentionally remain pending; physical cleanup is
covered by the retained execution suites. This is a disk-container reopen with
injected reads, not OS process relaunch, live RPC qualification, device capture
or activation. Field Trip's held reconciliation consumer remains separate.

## NCO-1 inactive original-photo validation

The native photo owner uses dedicated disk containers and private fixture roots.
`PhotoOriginalPreparationTests`, `PhotoPreparationPersistenceTests` and
`CapturePhotoPreparationTests` exercise original identity, separate derivatives,
retained source-owner liability, interrupted commit/reopen, context/crop
restore, missing/oversized inbox refusal and manual/automatic local held
submission. `MigrationPlanTests` and the real V58 disk fixture validate the
additive V59 route; inventory, purge and isolated Auth-drain suites cover
cleanup barriers. Synthetic SQLite files are retained while Core Data may hold
descriptors; test teardown must not unlink a live store. Fixtures count against
the approved 2 GiB local evidence allowance.

Use the managed build wrapper and exact reviewed candidate manifests in
`.artifacts/local-ios/nco1-20261015/`. A focused pass does not close the
complete unit target, required native readiness phases or user-run
installed/device gates. Source and runtime results, including retained failures
and shared-checkout limitations, are recorded in the
[NCO-1 agreement](../rfcs/client-prepared-media-native-ownership-agreement-2026-10-15.md).
Normal access remains nil; no hosted/provider calls are authorized by these
local tests.

### Empty-profile native photo receiving acceptance

The runtime audit selects `SharedMediaNativeAppReceivingTests` through its
existing `acceptance` manifest. Its empty-profile journey begins with a new
disk-backed container and control parent, without fixture-seeded drafts or
inventory rows. Existing native owners initialize the inventory, acquire two
original photos, prepare derivatives, freeze the ordered cohort and optional
supporting text, and create held receiving work. The two argument cases cover
absent text and exact text including whitespace.

After joined owner shutdown, a distinct ModelContainer opens the same store. The
test decodes the saved received slot, verifies the original prepared identity
and cohort, and checks that prepared-only discovery still refuses received work.
Exact receiving replay succeeds with saves blocked, preserving the slot,
accounting snapshot, supporting envelope and original bytes. This qualifies an
inactive owner path only when its execution passes; it is not OS process
relaunch, live Capture/Auth composition, audio/video or reanalysis acceptance.
The complete native target and other outstanding acceptance remain separate.

## Observation-only queued and native recovery checks

The completion280 backend passed 4,384 Edge tests/1,164 steps against a fresh
owned 515-migration replay with explicit loopback `SUPABASE_DB_TEST_URL`, no
failures or skips, plus all 125 entrypoint typechecks and whole-tree
lint/format. The initial unset-URL run reached an older local fallback catalog
and failed; retain that evidence (HQ-292) rather than counting it as a passing
gate. Never reset an existing local stack to repair such a precondition mistake.

Native integration remains pending: `ScanObservationResponseTests` consumes the
same backend wire fixture through the XcodeGen test resource;
`NativeReceivedStatusTransportTests` and `SharedMediaNativeReceivedStatusTests`
cover exact wire/no fallback and native lifetime;
`CaptureNativeRecoveryClockTests` retains the settled presentation contract;
`QueuedObservationTests` covers positive account/funding evidence, malformed
release-marker refusal, fresh queue/job comparison, deletion in both orders,
pre-start close/background tickets and joined late reads. Run the existing
Content retry and architecture suites with these tests. None of these reads
qualifies original-result recovery, hosted behavior or the final all-media/RUX
acceptance. Source fixes HQ-293/HQ-294 have independent review; runtime remains
required before closing them.

## Private cleanup transport correlation regression

`services/supabase/tests/observation_evidence_erasure_health.sql` runs only on a
fresh owned disposable catalog and rolls back its synthetic state. It covers
pg_net transaction-start timestamp ordering, durable UUID matching, duplicate
responses, legacy NULL holds, valid-looking transport failures, paused
settlement and collision rollback. Its captured HTTP insert is a local
transactional stand-in, not hosted network qualification. Run catalog fixtures
before committed handoff-owner suites; those suites retain synthetic
configuration and are not pristine catalog inputs.

`erase-observation-evidence/receipt_test.ts` owns header validation before work,
legacy/v2 response compatibility and terminal-only correlation. The unchanged
worker handler suite owns retirement/claim/deadline bounds. No iOS DTO or native
build is affected. Full Edge/database/tooling gates remain required; scoped
passes do not waive older local-service failures. See the
[incident](../incidents/2026-11-private-evidence-dispatch-correlation.md).
