# Merian recovery audit and implementation plan

**December 9, 2026 · Proposed recovery work**

## Recovery handoff · December 12

- **Candidate.** Local `main` fast-forwarded from `fe013cc3b347` to
  `3a3f13e7137a0b2253cb3d82dfa93a712c24116d` on `codex/recovery-20261209`. All
  35 incoming tracked edits matched the snapshot at `1bf295b6e059`. Subsequent
  edits are confined to this handoff. The 11 approved cache deletions reclaimed
  7.73 GiB.
- **Last verified flow.** All 20 simulator UI journeys passed on `ab7619c977bc`,
  including separate photo, audio and video cases with simulated identification
  results and History after relaunch, restoring a previous identification and
  Undo. Six interrupted Identify cases passed. The new revision changes only the
  camera test. All eight cases passed with a thumbnail tap for camera photos and
  automatic Review for imports, including both media orders with and without
  notes.
- **Timings.** A 12 MP photo reached the tray while the previous upload or
  identification was held. Times fell from 18.844 to 3.081 s and 9.225 to 2.877
  s respectively. Both originals reopened intact. Matched warm Xcode activity
  fell from 17.216 to 15.980–16.040 s. Six ownership checks fell from 81.129 to
  3.120 s. Removing the approved duplicate reduced the 17-method selection from
  2,411.011 to 2,291.911 s.
- **Current database.** All 591 migration versions matched. The linked
  Naturebook database passed the privilege audit, selected Capture, History and
  chat contracts, and nine synthetic identification-reader cases. The hosted
  advisor reported eight warning categories. The current native–SQL bridge lacks
  a matching receipt. [Read-only evidence](#current-database-verification).
- **Local verification is complete for this diff.** Reuse 7,664 passing unit
  methods from `ab7619c977bc`, plus 266 Startup Safety methods, 17 measured
  methods and the corrected camera method from `3a3f13e7137a`. This covers all
  7,948 locally eligible methods and 7,411 parameter cases. Reuse the 20 UI
  journeys and unsigned device Release from the earlier revision. The owner
  requires targeted reruns. Run only changed or failed cases with every
  argument, directly affected regressions and genuinely missing coverage. The
  local runner has stopped. Keep the broad rerun on hold.
  [Cumulative evidence and limits](#local-evidence-reuse).
- **Live identification is blocked.** On December 12 the beta still assigned
  every photo, audio and combined request to Gemini 2.5. The November 30 cutoff
  closed both models. A normal push leaves those assignments in place.
  [Read-only routing check](#december-12-beta-identification).
- **Next batch.** Verify compatible TestFlight group availability before a
  separately authorized model activation. Measure shutter-to-tray latency
  independently. Once routing is open, verify four live identifications on the
  iPhone 17 Pro using one photo, two photos, one photo with a recording, and one
  recording alone. Confirm a returned identification and reopen the saved result
  and all media after relaunch. All four live checks remain open. Two photos
  passed simulated uploads, and the mixed case passed preparation, queue and
  request checks. Neither has a full simulated result journey yet. Paired Watch
  behavior, direct Pro chat UI and hosted iOS 27.2 qualification need their
  respective environments. The optional Camera Roll export experiment awaits the
  owner's decision on storage limits.
  [Review findings](#december-10-measurements-and-review-findings).

## Decision summary

Reclaim space for development, reproduce the current app failure, and restore a
short edit-to-test loop. Review the whole app for internal cleanup in parallel
with that work. Implement the cleanup in small batches after establishing a
working reference for each affected flow.

**Preserve the existing UI and UX.** Retain screens, layout, copy, gestures,
navigation, accessibility, presentation order, and user workflows. A repair
restores the intended result of an existing flow. A refactor preserves intended
behavior, stored data, and existing integrations. If current source, prior
working behavior, and the agreed design differ, record the conflict for a
product decision before making that change.

This audit covers the locally observed storage and development costs, the
historical change from Scan ID History, and the paths most relevant to recovery.
The review matrix below defines the remaining whole-app investigation. The
baseline was collected by inspecting Git, local directories, build and test
records, and repository contracts. The December 9 baseline preceded runtime
reproduction and fresh performance measurements. Preserve the uncommitted
Capture and build-tooling work in the current checkout. Keep release and
production operations subject to their existing authorization and evidence
requirements. [Project guidance](../../AGENTS.md) ·
[Behavioral and visual parity](../development-guides/19-code-ownership-and-refactoring.md#behavioral-and-visual-parity)

## Findings

### Disk pressure and retention

The Data volume was at **98% capacity with 23.3 GiB available**. The main
checkout accounted for **about 83 GiB** in the directory scan. Git's current
tree contains 8,051 tracked files totaling about 0.14 GiB. The largest local
consumers are ignored build products and reports, so source cleanup and disk
recovery have different work to do. The directory sizes describe observed disk
accounting. Measure actual free space again after any cleanup, since shared
filesystem blocks can change how much is recovered.

| Location                                         | Measured size | Finding and next decision                                                                                                                                      |
| ------------------------------------------------ | ------------: | -------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `.artifacts`                                     |      63.5 GiB | Largest consumer. Review result retention, candidate copies, and ownership of old handoffs.                                                                    |
| `.artifacts/local-ios`                           |      31.6 GiB | Subset of `.artifacts`. Contains 2,047 top-level XCResult bundles totaling about 22.9 GiB, plus other retained output.                                         |
| `.artifacts/pr-consolidation-20261113`           |      13.7 GiB | Subset of `.artifacts`. Includes a registered Git worktree. Review worktree state and required release evidence before considering removal.                    |
| `.artifacts/native-app-capture-handoff-20261020` |      11.2 GiB | Subset of `.artifacts`. Contains evidence for active regression analysis, including the long November run.                                                     |
| `.build`                                         |      12.9 GiB | Most bytes are in the managed iOS cache. The directory had 407 top-level folders. Folder count alone overstates the cost of legacy directories.                |
| `build`                                          |       4.0 GiB | About 3.7 GiB consists of July Xcode products and module caches. Review those generated subdirectories while preserving the logs and test results beside them. |

The older top-level result bundles are a substantial retention opportunity.
Their modification months were September (335 bundles, 4.18 GiB), October
(1,000, 11.01 GiB), November (663, 7.41 GiB), and December (49, 0.31 GiB). Age
identifies candidates for review. A result referenced by a release, open
incident, or current qualification still has value. `local-ios-build.py`
allocates a new result bundle per invocation. Its managed cleanup deliberately
covers simulator, device, and temporary build directories while preserving
result bundles, archives, package downloads, and legacy directories. The wrapper
warns below 50 GiB and refuses a build below 20 GiB. The current free space is
only about 3 GiB above that stop.
[Managed storage contract](../development-guides/08-testing-strategy.md#local-ios-build-storage)
· [Build wrapper](../../scripts/local-ios-build.py)

### The twenty-hour test run

The locally retained November 5–6 run began at 15:35 UTC and finished at 11:30
UTC the next day. The Swift Testing portion alone reported **71,262.986 seconds
(19 hours 47 minutes 43 seconds)** for 5,606 tests in 786 suites. The Xcode
summary reported 7,095 passes, five failures, and seven skips across its test
frameworks. The documented follow-up corrected some fixture and runtime issues
and passed focused tests. A comparable current full run is still needed to
establish today's duration.
[Original run log](../../.artifacts/native-app-capture-handoff-20261020/completion230-native01.log)
·
[Original result summary](../../.artifacts/native-app-capture-handoff-20261020/completion230-native01-summary.json)
·
[Follow-up evidence](../development-guides/18-ios-runtime-quality-and-benchmarking.md#initial-video-journey-composition--november-5)

| Observed slow case                                                   |     Recorded duration | Investigate first                                                                                                                                    |
| -------------------------------------------------------------------- | --------------------: | ---------------------------------------------------------------------------------------------------------------------------------------------------- |
| `boundedAttemptsKeepStatusAndReleaseOnlyVerifiedApplications()`      |               36m 53s | Repeated durable package creation and recovery up to the configured package limit. Instrument fixture setup, per-package work, replay, and teardown. |
| `explicitInitialContinuationResumesApplicationAndPreservesHistory()` |               27m 54s | Real persistence, continuation, and History recovery in a serialized suite. Time each phase and verify what the shared process-state lease protects. |
| `CaptureNativePhotoRoleAllocationTests`                              | 54m 49s for the suite | Rank member cases and common fixture work. Preserve the distinct coverage for allocation and recovery.                                               |
| `pagesHistoricalTerminalsWithoutCreatingPendingPackages()`           |                5m 27s | Use existing terminal-reader instrumentation to measure the retained History audit and paging path.                                                  |

These observations come from one historical environment and elapsed test
durations can overlap. The documented production-path hotspot is repeated native
storage inspection from `appReceivingQuery` through `ScopedAudit` and
`TerminalScan`. It is a focused investigation target. Confirm its effect on
current tests and measure any user-path performance claim on a matching device
candidate. Preserve durable-write, cold-reopen, race, and authorization coverage
when reducing setup work. Existing test serialization has an owner and needs
evidence-based review before it changes.
[Storage responsiveness acceptance](../development-guides/08-testing-strategy.md#analysishistory-storage-responsiveness-acceptance)
·
[Initial-binding tests](../../apps/ios/MerianTests/Core/Data/SharedMediaStorage/SharedMediaNativeInitialBindingFoundationTests.swift)
·
[Terminal-reader tests](../../apps/ios/MerianTests/Core/Data/SharedMediaStorage/SharedMediaNativeReceivingTerminalReaderTests.swift)

### The Xcode feedback loop

A December 3 device build succeeded in **832.917 seconds (13 minutes 53
seconds)** according to the start and end times in its XCResult. A retained
December 4 focused Capture run took about 10 minutes 27 seconds from log
creation to completion. Its 18 Swift Testing cases accounted for 330.789
seconds. The reported 20-minute Xcode build remains a user observation. A
same-checkout warm no-change build and one-file edit have yet to be timed
separately.
[December 3 build log](../../.artifacts/capture-timing-iphone-build-03.log) ·
[December 4 focused test log](../../.artifacts/capture-repeat-still-native-02.log)

`project.yml` defines three app-target script phases that run without dependency
analysis. They include strict SwiftLint with `--no-cache`, release versioning
preflight, and build provenance. These are candidates for timing. The share of
the measured build spent in each phase is unknown. The local wrapper already
reuses package downloads and build products. The hosted iOS workflow also
compiles unit test products once for its shards. Inspect the actual warm build,
artifact transfer, test setup, and retries before introducing another build lane
or replacing existing caches. [XcodeGen build phases](../../project.yml) ·
[Hosted iOS workflow](../../.github/workflows/ios-build-and-test.yml)

### Scan ID History and scope growth

| Date or boundary        | Evidence                                                                                                                                                                                                                                           | How to use it                                                                                                                                                        |
| ----------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| October 2               | The Scan ID History request was to preserve the previous identification after reanalysis and allow restoration. The RFC records the broader stable-observation, versioning, funding, and deletion design.                                          | Use the original user action as the first behavioral acceptance test. Map later protected behavior to its current owner and requirement.                             |
| October 4               | PR #115 merged at `167dbacb0`, first parent `e8af791a3`. The diff changed 529 files with 60,143 insertions. It included 159 files from the iOS product tree, 69 from iOS tests/support, 36 Supabase migration files, and 214 other Supabase files. | Use the first-parent diff to trace how the feature crossed persistence, media, API, and test boundaries. Establish a known-good app build from runtime evidence.     |
| October 4 to December 4 | The range from that merge to `fe013cc3b` changed 3,879 files and contains roughly 637,000 insertions across product code, tests, docs, tooling, migrations, and other work.                                                                        | Review growth by feature, owner, and dependency. File and line counts help choose areas to inspect. Removal requires evidence about current callers and obligations. |
| November 29             | The incident record describes History opening failing and saved reanalysis failing to open on the phone. The initial report did not establish a root cause.                                                                                        | Reproduce against the actual affected app and installed state. Follow dated corrections and distinguish this failure from Capture staging.                           |
| December 4 to the audit | `main` is at `fe013cc3b` with 30 modified tracked files covering Capture and local build tooling. Existing focused evidence covers part of the changes. The current app failure and the physical iPhone Capture timing remain open.                | Compare the exact installed build, clean source, and pending changes before selecting a repair.                                                                      |

The October-to-December span explains the concern about how long the work took.
The range includes unrelated changes, so estimate elapsed engineering time and
regression ownership from dated evidence and selected commits. One objective of
the review is to understand which later branches of work could have been
delivered and verified independently.
[Original Identification History RFC](./reversible-reanalysis-and-identification-history-2026-10-02.md)
· [PR #115](https://github.com/emreerdener/merian/pull/115) ·
[History opening incident](../incidents/2026-11-history-opening-admission.md) ·
[Current Capture plan](../product/capture-review-plan.md)

### Cross-surface findings to verify during recovery

- **The current documentation gives conflicting baselines.** The documentation
  index identifies SwiftData V73 as current. `CurrentSchema` aliases V74. The
  index also describes ordinary History access as disabled, while `project.yml`
  enables normal-OAuth History in the Release configuration. Record configured
  app behavior, exact build qualification, and installed runtime access with
  their own evidence. Reconcile the index with the current owners once those
  statements are pinned to their scope. [Documentation index](../README.md) ·
  [Active schema alias](../../apps/ios/Merian/Models/Aliases.swift) ·
  [Release configuration](../../project.yml)
- **Some apparently repeated components are executable contracts.** Generated
  Swift DTOs mirror executable Edge schemas. Separate candidate and
  requalification steps run some of the same History suites with distinct
  prerequisites. Verify each lane's inputs and purpose before consolidating
  checks. Use `make validate-edge-dto-contract` for an affected wire-contract
  change. Retain the existing account, authorization, and evidence-ownership
  boundaries throughout cleanup. [Contract validation targets](../../Makefile) ·
  [Backend candidate workflow](../../.github/workflows/supabase-candidate-validation.yml)

## Implementation plan

### 1. Recover working space and prevent another buildup

1. Inventory the largest ignored paths and any registered or active worktree
   inside an artifact tree. Identify which outputs are rebuildable, which carry
   evidence for an open problem or reviewed release, and which need an owner
   decision. Start with the July caches and September/October XCResults.
2. Preview exact cleanup paths and estimated size. Get explicit authorization
   for file removal and verify no build or process owns the paths. Preserve
   current worktree changes, warm simulator and device products, shared
   packages, and the evidence needed for the next two phases.
3. After authorized cleanup, measure free space and classify the largest
   remaining directories again. Use the existing 50 GiB warning as the initial
   headroom benchmark. If that benchmark remains out of reach, document the
   retained evidence and escalation choice before planning an expensive run.
4. Establish a small retention rule within the existing tooling. Retain current
   failure and integration evidence at its original SHA and keep compact
   summaries for routine checks when they carry the necessary proof. Review
   historical bundles and isolated worktrees periodically. Use the existing
   failure-safe scratch cleanup and shared cache for routine builds.

**Exit evidence:** an approved path-by-path record, measured free space before
and after, preserved current evidence and working state, and a documented owner
for recurring retention. The first cleanup should protect the warm caches used
to measure the next step.
[Local iOS build storage](../development-guides/08-testing-strategy.md#local-ios-build-storage)
·
[Retained release evidence](../release-evidence/README.md#retained-evidence-and-optional-audits)

### 2. Restore the app and establish a working reference

1. Record the exact build, source fingerprint, target OS, relevant feature
   flags, and first failing action. Check the last app build known to complete
   the same action. Reuse existing tests and isolated, synthetic or redacted
   data to exercise the same state. Preserve the installed user's data.
2. Follow capture, staging, durable save, reopen after relaunch, reanalysis,
   History, and restoration. Run the scan flow on a newly saved item and an
   existing item. If one failure blocks the rest, repair that owner first and
   continue tracking each other failure independently.
3. Implement the smallest correction in a separate worktree. Capture the failure
   in a focused regression and verify the actual app journey. Inspect SwiftData,
   queue ownership, media retention, cancellation, or backend contracts where
   the trace identifies the failing boundary.

**Exit evidence:** exact candidate and target, a before-and-after reproducer,
app-level verification of the repaired step and adjacent behavior, and recorded
hardware or hosted checks that still need to run. Source validation and
installed app verification have distinct evidence.
[Scan-to-History flow](../development-guides/25-scan-to-history.md) ·
[Incident workflow](../incidents/README.md)

### 3. Shorten the build and test loop

| Batch                | Work and measurement                                                                                                                                                                                                                                                                                                                      |
| -------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Local build baseline | Use the checkout-local wrapper with the same Xcode, SDK, target, signing mode, configuration, and cache state. Measure a cold reference when space permits, a warm no-change build, and repeatable one-file edits. Capture wall time and build timing summaries for Swift work, packages, linking, scripts, and indexing where available. |
| First build change   | Change the largest proved source of redundant work. Candidates include avoiding unnecessary build-product invalidation or reducing repeat lint work while preserving strict lint coverage. Compare repeated timings and confirm the app and required targets still compile.                                                               |
| Test hotspots        | Run the known slow methods individually against existing build products, record phase and wall time, and compare results. Review reusing fixture setup only where isolation and behavior permit it. Preserve exact selectors and assertions for important recovery, migration, and resource cases.                                        |
| CI critical path     | Measure queue wait, runner setup, compile, unit shards, artifact transfers, independent qualification, and retries for representative runs. Look for repeated setup or overlap. Keep required coverage, exact input identity, and release evidence intact while testing a simpler workflow.                                               |

Publish the warm-build and focused-test median and slowest sample under matching
conditions. For full verification, report wall time, slowest suites or shards,
retries, executed tests, and skips. Set practical time budgets from these
current baselines before considering new limits. Keep quick local checks for
frequent edits, targeted compile and regression checks for a repair, and the
complete affected repository gates for a coherent integration candidate. Inspect
XCResults for actual methods and coverage before reusing evidence.
[Coding checkpoints and validation milestones](../development-guides/08-testing-strategy.md#local-coding-checkpoints-and-validation-milestones)
·
[Runtime audit methodology](../development-guides/18-ios-runtime-quality-and-benchmarking.md)

### 4. Review and simplify the whole app

Start with an ownership and dependency inventory. For each area, record its
entry points, current callers, durable state and wire boundaries, test coverage,
and any competing implementation. Include current, legacy, disabled, and
test-only paths in the caller inventory. Identify the smallest removal or
consolidation that makes the area easier to maintain.

| Review area                                   | Questions and evidence                                                                                                                                                                                                                                                                                       |
| --------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Capture, Scans, Insights, and History         | Trace from presentation through drafts, durable originals, analysis, and restoration. Check lifecycle and persistence owners, overlapping state machines, and whether compatibility paths still have installed or runtime callers. Verify existing navigation, staging, loading, errors, and media behavior. |
| App core, startup, session, and data          | Review composition, actor and task ownership, caching, cancellation, offline sync, and migration chains. Prefer fewer state writers and clearer boundaries. Require explicit evidence for old-store, sign-out, retries, and account deletion behavior.                                                       |
| Other feature areas and companion targets     | Inventory modules through the codebase map and source membership. Review folder and dependency ownership, duplicate helpers, and obsolete dependencies in the main app, watch, widgets, Messages, and Photos. Verify each target that compiles shared code.                                                  |
| Supabase, generated API types, web, and admin | Reconcile retained routes, versioned payloads and consumers, migration and privilege contracts, and public projections. Identify proven duplicate paths or stale documentation. Use disposable database and contract evidence for any affected behavior.                                                     |
| Build, test, release, and documentation       | Identify repeat gates, conflicting instructions, obsolete tooling, and redundant reports. For a candidate removal, show which current executable check provides the same protection and what remains independently required.                                                                                 |

Rank findings by user impact, recurring engineering cost, evidence, and the risk
of changing persisted behavior. Each proposed batch names the owner, current
consumers, dependencies it removes or narrows, invariant it preserves, and
targeted verification. Use line counts and file counts to show the affected
delta, and judge the change by responsibility and dependency clarity. Use one
Codex writer, with read-only exploration and independent review for contract,
persistence, concurrency, or release-sensitive work. Start with one Capture or
History ownership issue once runtime evidence supports the choice, then move
through the remaining feature and platform areas.
[Codebase map](../codebase-map.md) ·
[Ownership and refactoring guide](../development-guides/19-code-ownership-and-refactoring.md)
· [Backend API contracts](../backend-and-data/05-api-contracts.md)

## Checkpoints for calling the recovery successful

| Outcome                                         | Evidence to record                                                                                                                                                                              |
| ----------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Disk has usable headroom                        | Measured free space after cleanup, retained evidence inventory, and an owner for artifact growth.                                                                                               |
| Core app behavior is restored                   | The identified failure is reproduced and repaired on the exact affected target. Existing-item and new-item flows pass with the agreed UI and UX.                                                |
| Development has a usable feedback loop          | Before-and-after warm build and focused-test timings under matching conditions. Complete affected gates pass for the integration candidate, with the actual test coverage and timings recorded. |
| Whole-app cleanup is complete enough to sustain | Each review area has a recorded decision. The highest-impact accepted changes are implemented and verified. Remaining work has an owner, reason, and clear entry point.                         |

Keep a single continuation entry with the current exact candidate, measured
baseline, next user journey, open failures, and applicable evidence. Update it
at milestones rather than collecting another parallel set of status files. The
first execution batch is the storage cleanup preview, the exact app failure
reproduction, and one timed warm build plus focused test after sufficient disk
headroom has been established.

## December 9 execution checkpoint

**Candidate.** Main is `fe013cc3b347394924f1f4d967a31cd9de03b3c8`. The incoming
checkout had 31 modified tracked files in Makefile, apps, scripts and docs, plus
this untracked RFC. The SHA-256 of the incoming
`git diff --binary --full-index HEAD` is
`f5efb57927b0dea5ba280ede0a3b01dc2507d493b8a71dfef21a11a0a71bc245`. After setup,
reproduce the incoming hash with pathspecs `Makefile apps scripts docs` and
`:(exclude)scripts/validate-agent-assets.ts`. The only setup changes were the
six agent values and their six approved validator expectations.
`make validate-agent-assets` passed. The live roles were explorer
`gpt-6.2-sol/high`, auditor `gpt-6.2-sol/xhigh`, and reviewer
`gpt-6.2-astra/xhigh`. The single implementation worktree is
`/private/tmp/merian-recovery-20261209` on `codex/recovery-20261209`. Its
incoming 35-file tracked patch and the RFC were verified byte for byte.

1. **Restore and identify.** The December 3 13:11 Central screenshot shows “Your
   retained observation couldn’t be restored yet. Its media is kept.” over the
   camera. The matching install interval used dirty `02d2ddfbc`, fingerprint
   `6291fcb4899521d4e823d3236322659d810d2f882324d8a31e543603477c228c`. Its first
   phone run logged `initialPhotoDraftLoad/photoBusy` before the shutter. A
   later run on that series logged `retainedDraftRestore/photoBusy` and then
   `storageClosed`. The precise throw at the screenshot's timestamp is unknown.
   A successor dirty build recorded a successful phone restore. Commit
   `7b0b66a12` queued draft access behind active storage work. Commit
   `754f27596` made launch camera-first and retained explicit reopening in Saved
   observations. The December 4 Organizer receipt maps archived 275 to uploaded
   279, clean `fe013cc3b`, fingerprint
   `970d3cc0d82a89cbf7ef3559ecbfe6574ea0e710027f4bbbe44198ef92f8cf37`. The
   paired iPhone 17 Pro on iOS 27.2.1 reports 1.1.0 (279). Confirm today's first
   failing action and device provenance before attributing a new failure to the
   older warning. Verify fresh photo/audio, exact saved-draft reopening,
   identification, History and Undo separately.
   [Earlier phone run](../../.artifacts/capture-fast-retention-iphone-live-01.log)
   ·
   [Restore refusal](../../.artifacts/capture-fast-retention-iphone-live-03.log)
   ·
   [Later restore](../../.artifacts/capture-restore-handoff-iphone-live-01.log)
2. **Working space.** The owner approved exactly the directories below. All 11
   passed the tracked-file, physical-path, worktree and open-file checks and
   were removed. The immediate before/after free counts were 24,845,852,672 and
   33,149,009,920 bytes, a gain of 7.73 GiB. Main simulator/device and package
   caches, the registered `unified-development` worktree, result bundles,
   archives, logs and historical build products were retained.

| Directory prefix and exact children                                                                                                                                                                                                         |                           KiB in the same order |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------: |
| `build/critical-scan-derived-data/` — `Build/Intermediates.noindex`, `ModuleCache.noindex`, `SwiftModuleCache`                                                                                                                              |                 1,860,576 / 1,277,044 / 211,520 |
| `build/` — `XCBuildData`, `SwiftExplicitPrecompiledModules`, `Merian.build`                                                                                                                                                                 |                        139,636 / 45,204 / 6,888 |
| `.artifacts/pr-consolidation-20261113/unified-development-preserved-20261128/.build/local-ios/simulator/` — `Build/Intermediates.noindex`, `SDKExplicitPrecompiledModules`, `Index.noindex`, `ModuleCache.noindex`, `SDKStatCaches.noindex` | 3,795,240 / 390,564 / 235,188 / 158,176 / 2,656 |

3. **Build and test time.** Of the December 3 Release build's 832.9 seconds, one
   optimized Swift compilation took 799.9 seconds. Linking took 1.9 seconds,
   provenance 7.2 and lint 6.1. On December 9 the first managed
   `build-for-testing` in the existing simulator cache took **45.693 seconds
   wall** (36.197 seconds of Xcode activity, including relinking). A repeat with
   unchanged compiled sources took 39.936 seconds wall and 31.37 seconds of
   Xcode activity. The RFC had changed between samples. The matched
   one-source-edit and test-only measurements belong to the implementation
   worktree. The November full run's log and exported test summaries survive.
   The original `cb791b28e8904c41b2ba7d2bd0fe8be7.xcresult` could not be found
   under `.artifacts`. The parameterized historical-status method took 43m54s
   across 18 cases. The 5m27s paging test spent 119.5s constructing the fixture,
   154.8s opening the cold owner and 0.206s scanning terminals. Hosted run
   `45460754856` spent 67m05s compiling and 100m37s on three requalification
   suites before shard fan-out. Preserve independent Release, Startup Safety,
   sharded-unit, UI and durable-recovery coverage. Rerun a focused compiled
   selector for edits and verify its actual XCResult count.
   [Managed build](../../.artifacts/local-ios/181870e3a9d84be0871ec0c98d03d4fe.xcresult)
   ·
   [Hosted step timings](../../.artifacts/pr-consolidation-20261113/beta-readiness-20261126/permission-repair-acceptance/recovery-input/original-jobs.json)

4. **App evidence and queue boundary.** On iPhone 17 Pro simulator, iOS 26.5,
   the incoming patch passed five checks for waiting on an active root,
   consecutive stills and cold reopen, rejecting a stale selection, preserving a
   profile during dirty-context refusal, and retrying an interrupted second
   photo. Wall time was 111.513 seconds. A new disk-backed test then reproduced
   a separate pending regression. After photo A, Field notes and photo B, the
   saved order and both frozen Identify-plan assertions failed. The independent
   reviewer confirmed that removing one notes-only comparison restores the
   existing full-order check and retains its no-write fast path. The specific
   phone failure on 279 still needs a fresh observation.
   [Five incoming checks](../../.artifacts/local-ios/9c477434c6a9487081cd68dba96382c8.xcresult)

   A durable Identify request already belongs to the offline worker. The
   acceptance transaction saves its queued scan, job, event, receipt, and
   journal phase together. An interrupted preparatory file write can instead
   have zero queued requests. The code review identified a cold admission
   refusal before the recovery-only owner can list that saved observation.
   Stored originals and the previous identification must remain available.
   [Acceptance transaction](../../apps/ios/Merian/Core/Data/SharedMediaStorage/SharedMediaCaptureAcceptance.swift)
   ·
   [Durable boundary tests](../../apps/ios/MerianTests/Features/Capture/Submission/CaptureInitialDraftSessionTests.swift)

5. **Review decisions.** Retain the public web audio component at the owner's
   request. Post detail uses the carousel and boosted player. Eleven web media,
   poster and telemetry checks passed. The iOS README's Photos directory entry
   was stale. The document-open route imports into the main app. The Widget,
   Messages and Watch targets and the archive checks have live callers. Keep
   their shared brand and snapshot contracts. Preserve the remaining Xcode
   evidence and registered worktrees. For local iterations, compile changed
   sources once, then run related exact methods together with the managed
   disposable simulator and verify each method in the result bundle.

   Explore navigation and notification dismissal, the Scans grid and queued
   detail route, Profile's nine-item preview and paginated library, subscription
   identity fencing, and the public/admin data boundaries have distinct callers.
   Keep them. Library hydration stages legacy details and then invokes a drain
   that can stage them again. Measure passes and fetches against a populated
   disposable store before changing either caller. The first throwing pass
   protects unsynced notes, favorites and tags. Direct scheduler drains require
   their own staging. The call-free `ScanRepository.saveScan` shim remains a
   separate removal candidate. The visual fallback still calls
   `OfflineQueueManager.enqueueCapture` directly. No deletion was made.
   [Hydration](../../apps/ios/Merian/Core/Data/Database/ScanRepository.swift) ·
   [Drain](../../apps/ios/Merian/Core/Data/OfflineSync/Services/LibraryDetailsSyncService.swift)

   Account deletion retains the explicit Settings action and the app's
   restart/foreground recovery marker. Both reach the same native cleanup owner.
   Identify admission checks for pending deletion, and destruction waits for the
   Identify worker to finish. The integrated unit inventory includes the
   existing erasure tests for joining an active borrower, retrying after partial
   cleanup and rejecting a changed store parent. Onboarding entry and the Field
   Chat hosts in Insights, Explore and the species dictionary also have distinct
   callers.

   The documentation index now describes V74 and the normal-OAuth Release
   composition. The selection contract records reader 18 and keeps its earlier
   protocol history. Native selection/Undo uses the authenticated selection RPC
   with a revision-bound intent. Reanalysis appends a child while retaining the
   previous result. Source capability and the November beta evidence do not
   establish current hosted or installed status.

**First repair.** The isolated source patch for the first reviewed candidate
(`Makefile apps scripts docs`, excluding the setup validator) was
`9fdb905355f1694ca38cd50ece8519e8d3abf5f8e0c41fd8ef531e27ac19dab6`. The new
note-order test failed three assertions in `dc1fe39579d74acdb58dec3a0d208ace`.
After the one-line correction it passed in `fc4e2ef405494ba6a87b35b635ae000c`.
The fresh worktree build-and-test took 525.286 seconds (421.246 building); the
one-source-edit rerun took 256.956 seconds (163.238 building). The latter
emitted the app module in 116.260 seconds, linked the app debug library in 1.591
seconds, ran provenance in 6.597 seconds and lint in 5.323. The warm and fresh
cache conditions differ. These are measurements of developer workloads, not a
speedup attributable to the one-line repair. Results are under
`.artifacts/local-ios/` in the implementation worktree.

**First repair app flow.** On the repaired products, a managed
`test-without-building` run took 490.757 seconds. XCResult
`3fa9fc9df0b143daa434ebb17663c769` contains seven passed methods. The four UI
methods cover synthetic photo and audio results and History after relaunch,
saved History selection/Undo, and a recovered reanalysis that preserves the
earlier identification. The three durable methods cover the note order,
derivative-only recovery, and both sides of reservation and acceptance saves
(four injected interruption cases in the last method). These fixtures use
synthetic services and media. Reported physical capture and live identification
on the installed build still need a current observation.

**Build experiment.** The fingerprint script opened the same two private
temporary files for every regular source entry. Reusing those descriptors keeps
the manifest bytes and raw Git hashing identical. Six interleaved whole-tree
runs returned the same digest. Script median fell from 3.821 to 2.639 seconds
and slowest from 4.721 to 2.651 seconds. Empty, mixed, executable, dangling
symlink, deletion, gitlink, invalid-name and hidden-index fixtures agreed on
exit status and digest. The versioning gate passed.

Four subsequent warm build-for-testing samples used the same local simulator,
Xcode 27.2 and commit. The matched original ran 26 top-level tasks in 17.216 s
(XCResult `829d384e`). The two optimized samples ran those same tasks in 15.980
and 16.040 s (`9ffcd239`, `0e59acf0`). Provenance fell from 5.866 to 4.644 and
4.658 s. None compiled or linked. The initial original sample (`2ce7f6c0`,
22.358 s) also performed 24 plist/copy tasks and is excluded from the matched
estimate. These are Xcode activity times. The reference script was temporarily
restored for the original samples, which left a dirty stamp on their build
products.

**Cold admission.** The production coordinator regression failed at the closed
lifetime assertion in `cd50132620924cd880abace02db6da90` (180.707 seconds wall).
The correction accepts only the exact ambiguous derivative of a verified attempt
and repeats full root qualification with that one file allowance. Ordinary
operations keep their existing readiness gates. The three selected recovery
methods passed in `e86d83bdf49744e58a7e1f283b72920a` (346.895 seconds wall),
including two unrelated opening failures and cold completion of a previously
committed abort with the original bytes and notes. The legacy ambiguous
preparation has no durable funding context. Selecting it retains the saved
observation and cannot submit it. Current typed recovery requires a single
unfinished draft.

**Interrupted Identify candidate.** Baseline `1bf295b6e` includes the incoming
working copy and approved agent settings. `db46365d4` restores note ordering and
cold saved-draft admission and speeds up the fingerprint build phase.
`f15f566672f9b58766faaf3e0adda8fc9aa2ac93` records future Identify requests
before submission rendering and resumes them through the existing offline queue
on relaunch. It retains the original sources, crop recipes, ordered notes, goal
and funding. A v1 journal or an interruption before the first intent save cannot
establish that the user requested Identify. The independent reviewer cleared the
account, funding, dispatch and UI changes. Local acceptance and known-response
recovery have simulator evidence. The installed phone still needs a current
capture and result.

| Managed XCResult                   | What ran                                                                                                                                                                                                                                                                 | Wall time |
| ---------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | --------: |
| `892f9b07abdc4f728cd2bcaf46ae7577` | Five cold recovery cases, funding, last-slot behavior, six architecture checks and cold allocation                                                                                                                                                                       | 627.612 s |
| `111b048fefde4f4c9846ab4e8d0971fe` | 11 passed methods, 19 executions. Six cold Identify cases include a blocked sibling resumed in the same wake. Four lost-acknowledgement cases cover reservation and acceptance. Upload stops on withdrawn permission and retains the prior receipt.                      | 707.403 s |
| `33902166a87c48cab2ce5b41a240b727` | Both failed-save credit cases, twelve primary transport cases, sealed-completion recovery, three post-response cancellation/claim cases and network source ownership passed. The sole failing method reproduced an unreadable Photos inbox head blocking the next image. | 532.277 s |

The queue declaration-owner check fell from 7.809 s to 0.711 s. All six
queue-architecture methods passed in 0.792 s. The cold-allocation fixture fell
from 36.755 s to 32.281 s in one matched case after removing a duplicate audit.
The complete historical 18-case fixture has no matched after timing. The full
local iOS CI tooling gate, project and migration guardrails, Edge DTO contract
and project agent validation passed. Fifteen synthetic backend
staging/completion checks passed with outbound network disabled. Hosted
milestone gates are Production Readiness (Release archive, unit shards and
critical UI), Startup Safety, iOS Project Guardrails and Supabase Candidate
Validation. Local Xcode 27.2 and its iOS 26.5 simulator cannot issue the hosted
Xcode 27.0 receipts.

**Import and toolbar baseline.** `880322b5564b48e2999a052b78f4962a` (383.260 s
wall) passed the two-receipt FIFO, admission and capacity checks. The toolbar
test reproduced an enabled Identify action rejecting the saved request at
preparation. The prefilter baselines for the policy and utilities
declaration-owner methods were 53.370 s and 49.367 s respectively. Existing UI
checks still cover the earlier product. On the latest backend source, 1,815
files passed Deno lint and 605 migration-contract tests passed.

**Messages ordering.** Capture repair `e7cdb41f2514ef35057c2d37631e83c225aa39af`
has independent review and the verified simulator cases above. An older Messages
writer restored an earlier location after a private snapshot in
`1c8053ba21d14c1893474fb4de1ee4b6`. Revision ordering alone passed the original
8-method suite. Two stronger checks then failed three assertions in
`f9c7b54b892b45acb65e42420298e4a4`. A cancelled producer claimed a later
revision, and a newer renderer reused the earlier writer’s unpublished JPEG.
Both Capture refresh callers remain live. The extension resolves filenames from
its open snapshot. A prototype using unique filenames risked losing the
attachment for an already-open Messages row after a same-scan refresh. The
candidate instead keeps stable filenames and stages encoded JPEGs privately
until the current refresh can publish them. The complete local backend tooling
gate passed after the synthetic launcher tests received pseudo-terminal access.

The independent reviewer cleared the eventual Messages patch `3f4473b63e6794e3`.
Its complete 11-method suite passed in `1b594f54eea54dbcb86130605786182c`
(278.401 s wall). This includes the two writer orderings, cancelled callers,
legacy file reuse, an already-open row, and retaining a published attachment
through a staging-write failure while applying a private location setting. One
unlinked temporary file per renderer holds the current refresh’s encoded JPEGs.
A newer refresh releases that file immediately.

**Integration baseline.** On clean `58c5d448575a14bbd1b3417c9a57aa51be72bbde`,
generic simulator build-for-testing took 511.245 s of Xcode activity with both
simulator architectures. Result `9da5b958e8144813a479646b49eda820` records 482
compiler tasks and 3,777.224 aggregate compiler seconds. This is a different
workload from the single-architecture warm samples. On iOS 27.0, the six
critical UI checks, photo and audio identification across relaunch, and
reanalysis with History and Undo passed. Imported saved History stopped at a
test lookup in `f775d17ccaa94d138cb2668d26952137` (537.820 s wall for ten
methods). The expanded menu's accessibility tree showed the “Identification”
button with its real label and no identifier. The same product passed this
journey on iOS 26.5 in `f5626a20a1f44755861ec751a1ebda05` (124.278 s wall). The
reviewed test correction accepts both exposed names and still requires the
Identification sheet, saved entries, restore and Undo. The candidate also
resolves four compiler warnings about actor isolation and sendable closures. The
22-method iOS 27.0 retest passed with zero skips in
`aff28631ad8840ce8bcde977b75a52e4` (468.850 s wall including compilation). It
covers restored History and Undo, eleven Messages methods, all seven Foundation
parser cases, twelve primary transport inputs and the saved-funding
acknowledgement cases. The four changed-source warnings cleared.

**Hosted timing reference.** The November 24–25 run `45460754856` at
`88ee71ef48fd` took 13 h 44 m 38 s from scope start to its failed readiness
result. Its test builder took 2 h 58 m 35 s, including 67 m 05 s of compilation
and 100 m 37 s of separate requalification. The 16 shards then took 9 h 16 m 01
s with up to four running together. Median times per shard were 93 s for guest
preparation, 4 m 20 s for guest identity, 10 s for product download, and 37 s
for digest and unpacking. The November 27–28 run `46083108083` also ended with
failed readiness after 13 h 32 m 12 s. Its shard phase took 8 h 51 m 17 s.
Neither run measures this candidate's full suite or the savings from local
fixture and source-check improvements. Retuning weights on 1,073 ordinary suites
improved a four-runner scheduling projection on the training run by 6.33 min. It
worsened the projection on independent passing run `46173288223` by 5.95 min.
Keep the existing weights. The native photo role allocation suite accounted for
99.37 of 100.62 min in the separate requalification run.

**Verification checkpoint.** Exact local implementation
`731734cc19548cb664069b020f57f756f7652e1b`, clean product fingerprint
`a23fce2746ab51b5ff8438bad97575a0d3920693b0df05768dcf8ae782155cc9`. Generic
build-for-testing passed in `6167943bfc914fc1825c44f20cf94b1a` (487.840 s wall);
switching from the concrete simulator rebuilt both architectures. Saved History,
prior identification selection and Undo also passed on the exact product on iOS
26.5 in `e42cc183848c44afbac4f6fcdb47ec31` (147.735 s wall). The compiled
inventory has 7,932 unit methods. Startup Safety owns 266 of them across 23
suites. The 7,664 remaining ordinary methods form four disjoint local groups.
The native/SQL bridge and hosted simulator identity need separately qualified
environments. The local Docker daemon did not answer its health request. All ten
selected iOS 27.0 UI methods passed in `72beb6cd6037467c8600cda9e3a14495`
(580.547 s wall). Synthetic photo and audio reached an identification across
relaunch. Reanalysis, imported saved History, selection, and Undo retained both
identifications. Startup Safety ran all 266 methods in
`7ad7534d2ff94e4586e1a0a5de6e3ed5` (261.805 s wall). One source guard classified
the 611-line persistent store factory as a test file because Foundation returned
a different spelling of the checkout path. The production rule allows 611
physical lines. Resolving both paths matched all 2,315 production Swift files in
0.067 s. The guard had counted 612 newline segments against a 600-segment test
limit. The unsigned device Release build passed in
`e9bcc6faea35410b9801bccbfe6766e2` (660.366 s wall). The app had the expected
clean source revision and fingerprint, privacy manifest, embedded Watch app,
Messages extension and Explore widget.

Four additional source checks reproduced the alias failure in
`6c32a69890ee4e858d436fc739ad3299` (88.639 s wall), covering Core Network, Core
UI, Species Preferences and Capture controls. The test-only correction shares
one checked relative-path calculation across the ownership suites. Each suite
keeps its existing expected owners, imports, selectors and line rules. A
temporary symlink and a same-prefix sibling exercise both path spellings and the
containment check.

**December 10 verification.** `96cebfc29a4fa908e4ed83c92a79179b6c090923` adds
only architecture tests and this record to `731734cc1`. The reviewer cleared
source diff `0285436ba0c03cf9`. The generic simulator build-for-testing passed
in `06e3841e923b4e14a79800cd0d02a63c` (195.151 s wall). The clean product
fingerprint is
`21518428e0894d0d3e6fc5eb91714aa646d2bde763471a0397715dda834386c2`. Fresh
enumeration found 7,933 unit methods. All 266 Startup Safety methods passed in
`ac62619dce2244e78f0991cf90d04e9a` (236.245 s), including 45 parameter results.
All 122 methods across the other 23 affected source-check suites passed in
`ff2853ab6d79471180b8e99a7c3c78cf` (167.246 s), with zero skips or missing
methods in either run.

The clean unsigned Release build passed in `b0be89a3989647f3bfd01945c8f0efe2`
(36.737 s warm). All ten selected UI methods passed in
`e272e39fcf95450bab50fea36730080a` (563.613 s). These cover initial photo/audio
identification across relaunch, reanalysis, imported saved History, restore,
Undo and the six critical smokes.

The ordinary runner recorded
`explicitInitialContinuationResumesApplicationAndPreservesHistory()` passing in
563.780 s, versus the historical 27 min 54 s under different conditions. A
two-second sample during that method reached the scoped store audit and
release-state validation. It provides a location for phase timing; only matched
reruns can attribute a speedup.

The durable package-limit method also passed in 1,710.208 s. It allocates the
complete package limit, interrupts readback after real writes, verifies
admission refusal at capacity, then releases verified applications and admits
the next package. Its historical November local duration was 36 min 53 s.

**Ordinary test evidence.** Reconcile the four disjoint ordinary groups (7,543
methods) against the same product. Group 0 passed all 1,600 methods and 1,465
parameter results with zero skips or duplicate methods in
`f37a8511aeec43709f1f95447cf0c47a` (14,802.223 s wrapper wall).
`efc2858403e64feeb535da081fe5ca73` retained 1,668 of 1,845 methods after an
orderly interruption (4,028.096 s wrapper wall). Of those, 1,666 passed. The
cancelled method was `inspectionAbsenceSurvivesVerificationFailure(_:)`. The
other failed method confirmed owned session acknowledgement and a false
measured-transfer flag. The 32 MiB upload and mid-stream cancellation both
reached the measured-transfer assertion on iOS 27.0 build 24A434. Its Debug
receiver admits local iOS 26.5 build 23F77 on iPhone 17 Pro and hosted 27.2
build 24B8117 on iPhone 18 Pro. Preserve the 27.0 failures. Both upload
arguments passed with the same binary on iPhone 17 Pro, iOS 26.5 build 23F77.
XCResult `f1d8618325e141059e800ad893422b5d` recorded one method, two distinct
passing arguments and zero skips in 62.225 s wrapper wall. The next candidate
runs all nine upload-task and eight allocation methods on 26.5 and all seven
Foundation methods on 27.0. The independent hosted qualification still requires
its own product and runtime receipts.

Verified method receipts and the compiled inventory are also retained under
`.artifacts/recovery-20261209/verification-96cebfc29a4f/` in the original
checkout. Its suite lists, fresh inventory and completed result summaries are
under `.artifacts/recovery-gate-96cebfc29a4f/` in the implementation worktree.
Verified XCResults are retained under `.artifacts/recovery-20261209/local-ios/`
in the original checkout. A two-second sample of the disposable test process
reached the artifact audit during draft recovery. On a pending-to-ready
promotion, measure the two budget evaluations separately from post-save
qualification. An already-ready draft skips the persistence evaluation. The
Consent ownership method took 39.07 s on the simulator. Across all 2,315 source
files, the original Darwin Foundation word-boundary search took 57.266 and
57.377 s for 30,095 file/token pairs. Adding a literal presence check before the
same regex took 1.460 and 1.455 s. All pairs agreed, including all 51 positive
matches. The six actual Swift Testing methods passed on macOS against the same
source tree in 81.075 s before and 3.152 s after the proposed change. Three
further interleaved runs per version gave medians of 81.129 and 3.120 s and
slowest samples of 81.610 and 3.169 s. Consent fell from 58.639 to 2.098 s. The
five OfflineSync suites share a matcher and read each file once per suite in the
proposed patch. The reviewer cleared test patch `ed433593cb369b55`, retained in
`.artifacts/recovery-20261209/source-ownership-ed433593.diff`. The app candidate
under simulator verification still uses the previous matchers. Run the six
methods on the simulator when integrating this next test-only batch.

The native/SQL method requires its disposable database; simulator identity
requires hosted iOS 27.2 build 24B8117. The Watch manager reported Recording and
suppressed the next tap after the recorder returned false. Its permission, start
and completion methods had seven failures in a controlled host fixture. Patch
`39e90079b5e939d0` returned to idle, kept the 15-second retry, and ignored a
late finish for the refused recorder. The fixture passed, the full source
type-checked against the watchOS SDK and the reviewer cleared the diff. The
patch and fixture are retained under `.artifacts/recovery-20261209/`. Integrate
with the real companion build. Physical microphone and haptics still need a
paired Watch observation.

On the Profile Settings sheet, the native Close button was present and hittable
but disabled when committed sign-out recovery appeared. The calibrated downward
drag dismissed the sheet and exposed the working root Retry. XCResults
`5f0ffe90bc7846798aa5d672b7996c9d` (27.0) and `24434fe1583047c29a01de5f93870680`
(26.5) used a synthetic presentation state. The probe exercised the real sheet
and gesture.

A button-only change made Close appear enabled but left the sheet open on both
guests. Enabling its containing navigation stack only while it displays the
blocked recovery state restored direct dismissal and access to the original
Retry. Sign-out, signed-in transfer, guest transfer and independently disabled
provider controls all passed on 27.0 (`983f67b8c8814e6d81b437098a51a72f`, 150.55
s wall) and 26.5 (`a7325fb4ec534efa85e0e482b31b6e19`, 159.09 s). The production
diff is `38ed276e1e7e`. The fixture-only patch retained in
`.artifacts/recovery-20261209/profile-recovery-controls-50b9505cb2ef.diff` can
repeat the test without distributing the injected transitions.

The clean integrated simulator build `7e875de34a974f57b96de1929f164ca2` carries
fingerprint `b7b424bcd0364316a77fc8cfc854131e596af9c8b7b2cc59c9725427bd75b26f`.
The fresh inventory includes 7,933 unit methods. Six focused ownership methods
passed in `ed184cdd950a4eb4983efc0a49acaeea` on iOS 27.0. Their reported method
durations totaled 3.601 s, versus 52.734 s for the same six inside the prior
broader run on that guest. The standalone check took 61.512 s including
simulator setup and teardown. The repeated Mac samples above provide the matched
workload comparison.

The generic Debug build for this probe spent 370.822 s in Xcode. Its two app
module emissions took 103.90 s and 103.23 s, and its two unit-test module
emissions took 45.14 s and 45.35 s. These four intervals did not overlap.
Linking totaled 7.18 s, lint 4.80 s and provenance 4.89 s. Use the concrete
simulator destination for edits on one guest. Keep the generic product for the
integration inventory.

For full library hydration, keep the first durable legacy staging pass and the
separately leased drain. The reviewed change (`5137afcc553d`) consults note
authority only when a blank projected note has a legacy value available for
import. A populated, in-memory SwiftData fixture ran three interleaved samples
per version on iOS 27.0. Note-authority lookups across the initial pass and the
drain fell from 128 + 128 to 2 + 1. Median combined time fell from 47.824 ms to
27.166 ms. Each run preserved the explicit clear, imported the tag-only scan's
note in order, and completed the same four operations for the owner. Result
`08e80012bfb84425ba15a4439bbd17ef` holds the action log. Production disk or
network latency was outside this measurement.

For a cold draft promotion, the first full budget audit took 0.968235 s, the
second 0.910250 s, the save and readback 0.007403 s, and the post-save root
qualification 1.244008 s within a 3.209062 s call. The lost-acknowledgement and
cold-reopen tests passed in `320b8a94684f48cb99dd228d481333ff` and
`87fc28795b6d4ec2a5e5bce062321717`. Keep the last physical audit after source
selection. A file can change without advancing the database revision; a later
error during root qualification cannot undo a committed ready journal. The
0.910-second observation applies only to interrupted-original promotion.

For focused capacity work, the one-package application replay took 139 s across
two arguments, and the headroom policy case took 0.002 s. The five-package
1,710.208 s case proves actual admission at the four-entry limit, refusal of the
fifth clock, explicit status without a save, then release and readmission. The
30 seconds passed to clock settlement are simulated elapsed time. The widget
fallback assets, public web audio component, and separate Favorites, notes and
History mutations have retained owners.

The December 3 timing build was dirty `02d2ddfbc` with fingerprint
`65f0bebf9634975b1ed3c182c27b3eb3a44ea6e59c371ed4f32e5dfaa42ce7b3`. One
successful photo took 5.587 s to load the draft before the shutter, 1.748 s in
camera capture and 55.106 s in original retention. Camera Roll export took 0.172
s, notes 0.068 s and review preparation 6.871 s. The checkpoint records model
staging. A physical timing ends when the thumbnail is visible and can open
Review. The reduced save and single-tile projection on the recovery branch have
not been measured on this phone. The retained consecutive-still fixture uses a
4-point synthetic image. Its second run measured 0.867 and 0.880 s from
ready-save start to tray projection. For the new report, measure full-size
synthetic images and cold owner admission. A previous accepted scan awaiting a
transport can also hold the shared store. Compare an idle store with a held mock
upload and a held primary request before attributing the phone delay.
[December 3 phone timings](../../.artifacts/capture-timing-iphone-live-02.log) ·
[Consecutive-still fixture](../../.artifacts/capture-repeat-still-native-02.log)

The frozen-capture, first-PUT and assigned-role tests each call the same
`runCapture("accepted")` with a new one-photo store. All three verify the three
ordered PUTs, status and progress reads, corrupt-order refusal and cold replay.
For local changes to this path, use
`CaptureNativePhotoRoleAllocationTests/firstOriginalPutChecksExactProgressOnce(_:)`
on the admitted iOS 26.5 guest; it adds the open-upload and lost-progress cases.
In hosted run `46173288223`, the assigned-role positive case took 194.990 s in
requalification and 170.626 s in its shard. The owner approved dropping that one
repeated input. At `41838e54618c` the three accepted calls took 106.457, 106.777
and 105.352 s in that order. Commit `cfe3216120c0` removes the third. Its two
other callers and the assigned-role two-photo case remain. On the same iOS 26.5
guest, every other argument identity passed again. The frozen-capture and
first-PUT counts stay pinned by the live and historical result validators.
[Requalification argument results](../../.artifacts/history-gemini-beta-release-20261129/native-baseline-originals/requalification/tests.json)

The Watch context review traced the live `CLLocationManager` delegate,
WeatherKit completion and outgoing WatchConnectivity message. The old manager
kept its last location and weather across recordings. The controlled harness
failed 11 of 18 assertions, including a denied second recording, delayed prior
weather and a precision downgrade during audio encoding. A preliminary fix still
mislabeled a precise sample when a reduced-authorization callback ran under a
newly full grant. The final patch `726eeb980acff0f4` bound GPS acquisition to
the live grant and rechecked the current permission before handoff. All 18
controls passed, including a valid fresh reduced-accuracy fix, a late grant,
refusal/retry, and replay of the original authorized envelope. The full Watch
source type-checked with Swift 6 strict concurrency against the watchOS 27.2
SDK. The retained fixture uses synthetic tokens for location and weather, real
audio file reads of synthetic bytes and in-process transport. The phone receiver
has its own unimplemented contract.

## December 10 measurements and review findings

- **Candidate.** `codex/recovery-20261209` at
  `2b9a50ec240be369a3d1164172003ee5e083952c` in
  `/private/tmp/merian-recovery-20261209`. The original working copy still has
  its incoming edits. Deleting the 11 approved idle caches reclaimed 7.73 GiB.
  The most recent build preflight measured 35.2 GiB free. The reviewed candidate
  passed its static checks and generic simulator build-for-testing (458.287 s,
  `0703d7a230a14bd79b173d10b63a4334`). The compiled inventory contains 7,942
  methods. The unsigned device Release passed in 596.634 s
  (`028724bfc18d42cca85f5160ef09f6d8`) with the expected source fingerprint,
  privacy manifest, Watch, Messages and widget. All 316 focused methods and 211
  parameter results passed in 1,435.571 s of wrapper time
  (`2676345a3bdf4fb3a17dd6d85a899252`). The device build reported one implicit
  strong capture warning in `CaptureWorkspacePresentationBindings.swift`. The
  hosted guest identity and literal native–SQL bridge require separate
  environments.
- **App flow.** All 11 iOS 27.0 UI journeys passed on `2b9a50ec240b`. The
  wrapper took 597.257 s (`eb37e5404e7b44acb6a8d68237f50c12`). Synthetic photo,
  audio and video reached identification and History across relaunch.
  Reanalysis, restoring a previous identification and Undo passed. The prior
  ten-case selection at `cfe3216120c0` took 570.004 s
  (`e09d170d770e46bfa6b0f00c0203e61e`). Future saved Identify requests resume
  through the offline queue. The December 3 screenshot predates the December 4
  upload. Physical Capture on installed build 279 and iOS 27.2.1 needs a current
  phone observation.
- **Post-shutter delay.** The owner saw about two minutes on every photo. On
  December 3 a phone recorded 1.748 s in the shutter, 55.106 s in retention and
  6.871 s in review. On the same simulator, the first and second full-size
  photos took 2.228 s and 4.390 s from camera bytes to tray projection at
  `fe013cc3b`, then 1.379 s and 1.087 s at `cfe3216120c0`. Both 4032 × 3024
  originals reopened byte-for-byte on each version. Physical screen timing on
  the affected phone is outstanding. In a separate simulator run at the same
  commit, the next photo took 18.844 s with an earlier upload held, and 9.225 s
  with an earlier identification held. Neither photo was ready before the
  corresponding response was released. At `203cc7c41fe7` the matched fixture
  reached the tray projection in 3.081 s during upload and 2.877 s during
  identification, with the earlier response still held in both cases. First and
  second idle photos took 1.336 s and 1.051 s. Cold reopen verified the original
  bytes in all three scenarios.
  [Matched repair timings](../../.artifacts/recovery-20261209/photo-phase-times-8216a9063429473eaea663b080c3b4e4.json).
  Both earlier requests finished and the new originals reopened. The owner
  confirmed that new captures take priority over previous observations. The
  repair must allow foreground media to become usable while preserving the
  earlier request, including across account changes.
  [Earlier timings](../../.artifacts/recovery-20261209/photo-phase-times-39f8fd117c204c50bc385b4333a9cf48.json)
  ·
  [Recovery timings](../../.artifacts/recovery-20261209/photo-phase-times-03eb43c808d842aca0f525d2eee94a61.json)
  ·
  [Held-request timings](../../.artifacts/recovery-20261209/photo-phase-times-dbf4b9eb776d46de8931154da0fa6bcb.json)
- **Foreground capture verification.** With the earlier HTTP response held, a
  new photo reached Review and reopened byte-for-byte. The earlier
  identification inserted one result (`9b274e9201104f2a83473087eb1ec2d4`). A
  subsequent simulator run proved the same foreground custody for a recording
  and a video with its companion WAV. The earlier upload recorded both
  acknowledgements. An unexplained inventory change prevented its
  acknowledgement while the new originals still reopened
  (`bf2560cab30b4d1e8f039e97c47c12fb`). These are focused methods from
  development runs. The final five-method selection passed, including discard
  and a new Identify request during an earlier upload, in 397.524 s
  (`327ab96a6d7a4709ab1c60069b17445e`). The overlap test for one observation
  also passed with the production wake-up signal
  (`98392b8ca05f4bb49d1d2370aad5ff85`). Independent review cleared the committed
  diff. In a separate video baseline the retained MP4 and companion WAV were
  both ready. Staging still waited for the optional Photos callback, reproducing
  the issue at `203cc7c41fe7` (`22788d3444314dd9882669fdde6d9e44`). A pending
  repair let the video reach Review with Photos still held, made the shutter
  available for the next recording, and joined the submitted write on account
  shutdown. The native regression passed in 21.306 s
  (`f34ac151d3164858885117adcfdbd654`). The setting remains optional. The
  reviewer found that repeatedly recording and discarding observations can
  accumulate waiting export files if Photos never returns. The 19-file patch is
  retained separately pending the decision about missed Camera Roll copies when
  temporary space fills.
  [Video patch](../../.artifacts/recovery-20261209/retained-video-export-1608365293071372.diff).
- **Changes under integration.** On each of iOS 26.5 and 27.0, two Profile
  checks confirmed that Close exposed Retry. Two more checked guest access and
  disabled sign-in controls. The Watch recorder released a refused capture in
  the controlled fixture. In a 128-scan synthetic library, the two legacy
  staging passes used 3 note-authority lookups, previously 256. They completed
  the same four operations.
- **Build and test timings.** Matched warm Xcode activity fell from 17.216 s to
  15.980 and 16.040 s. Two ownership checks fell from 53.370 to 2.151 s and
  49.367 to 2.270 s. Six additional checks fell from a median 81.129 s to 3.120
  s on the Mac. Median combined library staging and drain time fell from 47.824
  ms to 27.166 ms in the in-memory fixture.
- **Verification.** The Watch patch passed 18 controlled recording and
  permission checks; its predecessor failed 11. The reviewer cleared the final
  app diff and the subsequent approved test-only change. At `cfe3216120c0` the
  simulator test build passed in 146.378 s and the unsigned device Release in
  38.251 s, including Watch, Messages, widget and privacy manifest. All 202
  focused and 266 Startup Safety methods passed with 63 parameter results.
  Project checks, locked CI tooling, agent assets, all 15 changed Markdown files
  and recursive backend formatting passed.
- **Test cleanup.** The 17 measured methods passed on iOS 26.5. Dropping the
  approved duplicate input reduced the suite from 2,411.011 s to 2,291.911 s.
  Individual argument IDs confirmed exactly which one of 47 was removed. Both
  other one-photo success cases and all 46 remaining arguments passed. The nine
  pinned-upload cases together took about 0.76 s of reported argument time. Keep
  their full-size files. The two-photo allocation case took 316.472 s, including
  durable original acquisition, derivative creation, and validation. No
  phase-level evidence isolates redundant setup in that test. A further
  optimization needs a breakdown of setup, submission, streaming and cold reopen
  on the same iOS 26.5 fixture.
- **Earlier unit results and populated photo fixture.** Group 2 passed all 1,942
  methods and 2,075 parameter cases in 9,967.927 s. Group 3 executed 2,023
  methods in 12,725.794 s. The sole failure compared two spellings of the same
  SizeEstimator source URL. All four analogous ownership assertions failed in
  the focused baseline. The existing symlink containment test passed. At
  `6eaa70ce02ec` the four corrected checks and the containment test passed,
  including both alias directions (`d8545fa901c54edca4bdb197f4774da7`). The
  reviewer cleared that diff. The next batch qualifies the foreground repair on
  the complete local simulator inventory. A populated fixture also timed five
  full-size photos in three observations, with two, two and one photo. The
  bytes-to-tray times were 0.876, 1.256, 3.300, 1.601 and 4.203 s. All five
  originals reopened intact. With the reviewed receipt-formatting change, the
  same five shots took 0.999, 1.053, 2.630, 1.434 and 3.789 s. Opening a new
  observation on an already-populated store was the slowest step in both runs. A
  separate Mac measurement of 4,096 digest encodings fell from a median 128.525
  ms to 4.182 ms. Fixed digest vectors, persisted receipt roundtrip and cold
  reopening of all five originals passed. The storage audits still check earlier
  queue entries, funding and file ownership.
  [Populated baseline](../../.artifacts/recovery-20261209/populated-photos-f34ac151d3164858885117adcfdbd654.json)
  ·
  [Matched fixture](../../.artifacts/recovery-20261209/populated-photos-e1c2431c97f54767a0eb83f6282cb237.json).
  Hosted qualification, disposable SQL and phone timing have separate
  prerequisites.

- **Two requests and saved-observation paging.** The cold Identify fixture with
  two requested observations located the interrupted draft using the last row in
  a database result. Both observations were accepted. The test examined the
  sibling and failed seven assertions. The lead interrupted the group for
  diagnosis. Of 1,707 selected methods, 1,471 passed, one failed its assertions,
  one was cancelled during execution and 234 were still unrun
  (`8fa498b46f5b4f85b4699b2b6fe84531`). The repair binds the assertion to the
  intended scan and generation and uses stable IDs to exercise a deferred
  sibling retry on every run. An independent iOS 27.0 regression showed that a
  cold Saved observations listing could return empty with one ready original and
  16 historical released journals (`39f546a40811469e80d7dfa0acb1f0c4`). Keyset
  discovery now uses the same lexical comparison for sorting and its
  continuation predicate. The registered root, receipt and source checks still
  run, and visible list order remains date then ID. Disk-backed tests also
  reproduced six ordering failures in execution, funding and completed History
  recovery. With the four readers repaired, the full focused selection passed,
  including the explicit continuation case and exact original bytes. The
  reviewer cleared the eight-file diff. The previously interrupted paired-media
  retirement test passed independently in 32.179 s.
  [Cursor ordering probes](../../.artifacts/recovery-20261209/swiftdata-cursor-order-2b9a50ec.json)
  ·
  [Background recovery baseline](../../.artifacts/recovery-20261209/foreground-focus-5f2280fc481f4f5699097c9979f1938b.json)
  ·
  [Reviewed recovery result](../../.artifacts/recovery-20261209/reviewed-patch-0a9d81de3934.json).

- **Whole-app follow-up.** Preserve the consent-first Onboarding route and all
  six Dictionary navigation hosts. The next user-visible case to reproduce is an
  Explore or Dictionary Field Chat that closes after a send fails and then
  reopens on the same account. An empty server transcript can replace the local
  Retry/Edit bubble. Use an injected endpoint to check the same message UUID, a
  matching server answer, deletion and account or subject replacement. Also test
  cancelling a cold Dictionary entry lookup during its final viewer check. Its
  memory cache should stay empty. The old standalone Dictionary sheet has no
  production callers. An architecture test and documentation still reference it.
  Insight, Scans, Explore, Explore author and comment sheets, and Profile all
  push the page content into a host-owned stack. Before removing the old shell,
  regenerate the Xcode project and verify the architecture, Explore and Capture
  deep-link tests and the Insight → Dictionary → lookalike → Back journey in
  standalone and embedded Insight. Leave removal pending. Keep the local
  compiler index and retained screenshots and failures. The managed simulator
  index measured 285.4 MiB. An opt-in compile can measure its effect on time.

- **Migration checker.** Keep the case-sensitive fixed-string checks. A proposed
  shell shortcut passed the 85 existing fixtures but accepted a wrong-case
  migration identifier under Bash's case-insensitive matching option. The
  original rejected it. The full fixture took 179.610 s before and 218.832 s
  with the shortcut during concurrent iOS qualification. This run established no
  overall time saving.

- **Private History work and Dictionary cancellation.** An interrupted private
  question beyond the first page could disappear from the status query. A
  malformed first page of reanalysis receipts could also starve a valid cleanup
  receipt on a later page. Disk-backed tests failed on both readers. Matching
  their sort comparator to their continuation predicate restored the expected
  rows. The existing damage, original-owner and changed-container checks still
  passed. A separate Dictionary lookup now checks cancellation after awaiting
  its final viewer lookup and before updating its memory cache. All eight checks
  passed in 1.650 s of test execution, 274.479 s including the wrapper. The 16
  preflight parity checks passed in 27.108 s when run sequentially with the
  native build.
  [Verified candidate](../../.artifacts/recovery-20261209/reviewed-patch-3e2cf872ec22.json).

- **Physical shutter timing.** The simulator camera implementation throws before
  delivering photo bytes. Existing simulator checks can measure receipt-to-tray
  staging and the next capture while previous work is held. The remaining device
  check starts at each tap of **Take photo** and ends at **Review photo 1** or
  **Review photo 2**, then reopens both originals from Saved observations. It
  needs an approved device installation or an observation on the affected build.
  On the audio path, finishing a recording can rebuild an earlier photo preview.
  Measure the cost with a mixed photo/WAV draft before changing the owner of the
  disposable playback copy.

- **Explore and Dictionary chat.** Reopening the same conversation after a
  failed send cleared the question and its Retry/Edit controls in both public
  hosts. Preserve the private pending question for that viewer and subject.
  Match the canonical request and conversation IDs against the server before
  restoring it. A confirmed deletion, replacement, answer or different
  unanswered question takes precedence. The sheet closes on an account change,
  and protected transport binds load, send and delete to the viewer. Returning
  an explicit deletion acknowledgement let the single production caller and its
  test use the same method. The old forwarding method had no other callers.
  During a pending deletion the send controls expose their disabled state. The
  focused selection exercised late responses, account switching, edited text,
  transport routing and visual fixtures. All 14 methods passed in 282.62 s
  including the wrapper.
  [Reviewed repair](../../.artifacts/recovery-20261209/reviewed-patch-74675a90b676.json).

## December 11 qualification

At `ab7619c977bcf8fce24586a81f55ed355d76289f` the generic simulator
build-for-testing took 501.954 s. The unsigned device Release took 609.092 s and
included the Watch app, Messages, widget and privacy manifest. The critical 11
UI journeys took 628.106 s and the additional nine took 879.343 s. All passed.
The repaired Saved observations list reopened the original from a 17-record
store. The iOS project, locked tooling, source-policy parity and all 20 backend
source checks passed, including 130 Edge entrypoints and 605 migration
contracts. The compiled inventory contained 7,950 unit methods. Hosted runtime
identity and the native–SQL bridge require separate runs.
[Verification receipts](../../.artifacts/recovery-20261209/verification-ab7619c977bc).

The clean candidate's completed unit selections ran on the local iOS 27.0
simulator. Wrapper time ends when the build wrapper exits. Verified time also
includes the subsequent product and method checks. Each method identifier
appears in one selection.

| Selection  | Methods passed | Parameter cases | Wrapper seconds | Verified seconds |
| ---------- | -------------: | --------------: | --------------: | ---------------: |
| Focused    |            443 |             651 |       2,608.927 |        2,613.616 |
| Ordinary 1 |          1,676 |           1,343 |       9,735.274 |        9,740.561 |
| Ordinary 0 |          1,701 |           1,447 |      11,364.411 |       11,370.164 |
| Ordinary 3 |          1,963 |           1,825 |      11,393.822 |       11,399.894 |

Ordinary group 2 ran all 1,882 selected methods in 10,568.728 s of wrapper time.
It passed 1,881 methods and 2,046 parameter cases. All eight arguments of one
method failed while requiring an automatic camera review session. An isolated
replay reproduced all eight failures. Startup Safety and the measured selection
were held for the correction.
[Group 2 receipt](../../.artifacts/recovery-20261209/verification-ab7619c977bc/ordinary-2-00eeed774d674d2ca178633e4652f6f8.json)
·
[Replay](../../.artifacts/recovery-20261209/local-ios/95a9a73799c74c7993010e71dab57dfb.xcresult).

The full ordinary unit group includes release-continuation cases with a 4×4 PNG
and real persistent ownership, fault, and replay checks. The prior hosted shard
ran the six reappearance cases in 436–504 s each and the four uncertain
continuation cases in 459–715 s each. During the local group, a two-second
sample from the isolated simulator found 89 samples in the release-stage
dispatcher, including 68 in the scoped audit and 32 in asset verification. These
counts overlap. They identify time in durable-state validation during that
interval. They do not measure the entire argument or assign its time to image
generation. Retain the ten cases. For a future optimization, time setup, the
dispatch audit, prefix verification and cold reopen separately. Within one
synchronous read, the pending-graph validator has already checked terminal
capacity, and the continuation reader has already calculated the survivor
projection before its caller compares it. Measure reuse at those two sites. Keep
all fresh reads, grants and physical file checks across suspension.
[Release-stage sample](../../.artifacts/recovery-20261209/verification-ab7619c977bc/active-symbol-sample-ordinary-1-1796980088179085000.json).

A second two-second sample in ordinary group 3 observed 45 samples in received
media discovery, 42 in fresh opening, and 34 in photo-allocation snapshot
reading. The stacks overlap and do not identify a single test case. For the next
timing batch, the historical-photo-status test provides a known sequence of
discovery, invalidation, cold reopen and rediscovery. Within one snapshot read,
the loader and its private initializer reconstruct the same immutable received
transaction. Within one allocation claim, encoding repeats the same
reconstruction. Measure these two sites with the actual test arguments before
changing either. Preserve each fresh open, row check and grant check.
[Photo-allocation sample](../../.artifacts/recovery-20261209/verification-ab7619c977bc/active-symbol-sample-ordinary-3-1797000145105641000.json).

### Current database verification

The owner approved using the existing Naturebook database. On December 11 it ran
PostgreSQL 17.6. The deployed migration ledger matched all 591 local versions
through `20261129023034`. All 91 public tables had row-level security enabled.
All 913 public and internal indexes were valid and ready. The privileged-routine
catalog checks found zero violations across 438 public security-definer
routines, including the 48 reviewed authenticated grants and 345 reviewed
service-role grants.

The selected contracts passed 108 function permission checks and 168 table
permission checks. These cover private Capture staging, History enrollment,
selection, review and Undo, and the Field Chat routing and reply functions. Both
public chat hosts retained their per-viewer conversation key and their unique
client request key for retries. Two scan-read policies reference the installed
review-reader function. Its complete body matched the candidate. On synthetic
reviewed input it accepted protocols 6 and 7 and returned `PT426` for all six
unsupported or malformed header cases. A clear review remained readable. The
checks used read-only transactions and accessed no user observations or
conversations.

Supabase completed its security, performance and health checks. It reported
eight warning categories. The three duplicate-index pairs on Field Trip
publications, Scans and Dictionary matched in definition and storage options,
and none backed a constraint. One index from each pair totals 280 KiB on the
hosted database. Keep all six during recovery. The 48 authenticated
security-definer warnings matched the number of reviewed grants in the privilege
audit.

Hosted run `46361335986`, attempt 1, ran the full database scope on
`58eb7f21087a9043813b1ba02750ffc260a9cc6d`. The database migration fleet, pgTAP
fixtures, executable Edge sources and backend workflow are identical on
`ab7619c977bc`. This is retained evidence for migration replay, concurrency and
seeded SQL behavior. Running those suites on the current database would create
accounts and change rollout state or reset the database. The historical
native–SQL bridge used older app inputs and 75 fewer migrations. A current
bridge result is still outstanding.
[Prior hosted acceptance](../../.artifacts/history-gemini-beta-release-20261129/final-58eb-acceptance01/acceptance.json)
·
[Hosted receipt](../../.artifacts/recovery-20261209/verification-ab7619c977bc/hosted-read-only-catalog.json)
·
[Database gate implementation](../../services/supabase/scripts/test_database_catalogs.sh)
·
[Review-reader fixture](../../services/supabase/tests/identification_rejection.sql).

### December 12 beta identification

Read-only checks of the linked beta against local `65fdaf97eedb` confirmed all
591 migration versions and the December 11 review-reader digest. Routing
revision 0 was current with zero activation releases. Across the four enabled
plans for each of the photo, audio and photo-with-audio profiles, every binding
used Gemini 2.5 Flash or Pro. The hosted dispatch check returned false for both.
One and two photos share the photo profile. The installed fresh quota path
checks dispatch and rejects closed assignments with `ai_quota_unavailable`. This
blocks new identifications. It does not explain slow local capture or prove
which error the phone displayed. No observations or provider calls were needed
for these checks.

The recovery diff from `fe013cc3b347` changes no migrations or executable Edge
code. That earlier revision's
[hosted validation](https://github.com/emreerdener/merian/actions/runs/47478972621/job/145545268632)
stopped when a disposable database failed to start during handoff qualification.
Its retained evidence reports no applied migration names. Production was
skipped. The build 279 upload alone cannot establish availability to the
intended group. Follow the
[activation contract](../backend-and-data/22-gemini-generation3-release.md#release-sequence-and-authorization)
before changing routing. Retain the
[legacy cutoff](../../services/supabase/migrations/20261114073411_settle_gemini_transport_evidence.sql)
and existing saved-request identities.

## December 12 camera verification

The camera test previously required Review immediately after a still and
simulated Add More even with a full tray. The camera stays open until a
thumbnail tap, while imports open Review. The corrected test checks the newly
appended ID, original reference, source, selected review node, unchanged framing
and free slot limit. It uses Add More between acquisitions and Identify on the
final review. The real local receipt, ordered evidence, frozen draft and held
queue row remain required. The reviewer cleared the test-only diff. All eight
arguments passed in 291.734 s of test time, 684.771 s including the wrapper. The
camera input was injected. Device shutter and rendered crop measurements require
separate evidence.
[Corrected test](../../apps/ios/MerianTests/Features/Capture/Submission/CaptureNativeCameraDraftTests.swift)
·
[Focused result](../../.artifacts/recovery-20261209/local-ios/2fc1277b7bd34a62ad8e9835aff235f9.xcresult).

### Local evidence reuse

Only the first method of `CaptureNativeCameraDraftTests.swift` changed between
`ab7619c977bc` and `3a3f13e7137a`. App and companion sources, shared fixtures,
dependency locks, project, UI tests, backend and build scripts match. The
retained device Release and new simulator build both record Xcode 27.2
(`27B52`). The ordinary runs used iOS 27.0 (`24A434`) on arm64 iPhone 18 Pro
simulators. The measured selection used iOS 26.5 (`23F77`) on an arm64 iPhone 17
Pro simulator. The inventories are byte-identical at 7,950 methods. Both
test-run manifests and the UI test executable match. The rebuilt debug app
library, unit test binary and source fingerprint differ. The receipt keeps the
two sets of fingerprints and their original bundle IDs.

I launched the broad repeat because my local reconciliation script required one
revision and one compiled product manifest for every selection. That script
imposed an unnecessary condition for this test-only checkpoint. The owner
directed targeted reuse. The project permits reusing valid results and requires
separate exact-candidate checks at an integration or release milestone. A
same-revision local suite and the hosted production-readiness gate remain
unclaimed.
[Local testing policy](../development-guides/08-testing-strategy.md#local-coding-checkpoints-and-validation-milestones)
·
[Hosted gate](../development-guides/08-testing-strategy.md#compiled-ios-ci-gate).

| Source and selection                                    | Distinct methods credited | Parameter cases credited |
| ------------------------------------------------------- | ------------------------: | -----------------------: |
| `ab7619c977bc` focused and ordinary groups 0, 1 and 3   |                     5,783 |                    5,266 |
| `ab7619c977bc` passing methods in ordinary group 2      |                     1,881 |                    2,046 |
| `3a3f13e7137a` Startup Safety, 255.945 s in the wrapper |                       266 |                       45 |
| `3a3f13e7137a` measured selection, 2,274.887 s          |                        17 |                       46 |
| `3a3f13e7137a` corrected camera method                  |                         1 |                        8 |
| **Cumulative local total**                              |                 **7,948** |                **7,411** |

Both ordinary group 2 attempts retain their original unsuccessful status. The
old attempt failed the eight camera cases. The new one recorded 1,668 passes and
one cancellation before stopping at 6,820.597 s, leaving 213 methods unrun. The
earlier bundle passed all 213 and all five arguments of the canceled reservation
test. The new one passed all four camera methods, including the eight corrected
cases. One passing observation per method was credited. The clean successor
built for testing in 511.177 s. The runner exited before another Release, UI,
focused or ordinary group started.

No local rerun is pending for this change. Preserve the hosted guest identity
and the native–SQL bridge as two separate checks. The 20 UI passes, unsigned
device Release and 20 backend source checks retain their original revision.
[Cumulative report](../../.artifacts/recovery-20261209/verification-3a3f13e7137a/cumulative-local-observations.json)
·
[Earlier receipts](../../.artifacts/recovery-20261209/verification-ab7619c977bc)
·
[Interrupted attempt](../../.artifacts/recovery-20261209/verification-3a3f13e7137a/ordinary-2-a1d925e7fb8c4e74bdf1d7a45cf18ff9.json).
