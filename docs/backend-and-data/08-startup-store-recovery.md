## November 13 — data-preserving History builds

`ModelContainerBootstrapper.bootstrap()` takes the explicit
`MerianEnvironment.preservesExistingLibrary` policy. It is true in both
`HistoryQualification`, normal-OAuth `HistoryTesting` and enabled `Release`. On
persistent-store failure these builds preserve the existing store, bypass
quarantine/rescue/ recreation and report `existing_store_preserved` before the
in-memory recovery presentation. Normal successful opening and default Debug
recovery remain unchanged. Tests still use their isolated in-memory bootstrap;
no user store is used for the regression fixtures.

# Startup Store Recovery

Boundary failures also provide a privacy-safe diagnostic in the existing Profile
“Local library status” notice. It distinguishes App Group configuration,
container resolution and fence acquisition from later configuration, ownership
or indeterminate-construction failures. It contains build identity, sanitized
error summaries and system path categories only; it does not open a denied
store, export container paths or inspect account/scan contents. The diagnostic
remains available if the in-memory fallback also fails. Sanitized boundary
summaries are shareable without an App Store receipt; detailed diagnostics
retain Debug/TestFlight eligibility. All retry, preservation and admission rules
are unchanged.

Naturebook must never turn a damaged local SwiftData store into account loss.
This document defines the startup recovery contract for `ModelContainer`
failures, quarantined local store files, legacy-store rescue archives,
telemetry, and verification.

## Primary-app qualification preservation

The November 8 CST primary-app qualification revision keeps the shipped App
Group and store/media addressing. In the compiled qualification configuration,
`ModelContainerBootstrapper` takes its safe-mode path on persistent-open failure
before any corruption quarantine or legacy migration rescue/replacement.
Existing store artifacts and journals remain in place. Builds without the
History capability retain their signature-gated recovery policy. Successful
opens can still migrate a supported schema; populated-store migration, signed
install-over and any older-binary rollback compatibility require their own
applicable evidence. Do not erase or recreate the user's library to unblock
qualification. The
[device-review contract](../development-guides/24-identification-history-device-review.md#planned-real-app-qualification-environment)
owns the current operation boundary.

## October 23 startup ownership qualification

Focused shared-checkout qualification covers 133 methods / 134 invocations: 130
unchanged methods / 131 invocations from the first run, two corrected XCTest
methods from the second, and the corrected Swift Testing migration method from
the third. The first run's three failures and the second run's incomplete
selector coverage remain retained. Each run preserved all 2,933 frozen
source/project hashes. Source/project/CI-tooling, adversarial guardrail,
Markdown and diff checks passed. Exact combined evidence is
`.artifacts/native-app-capture-handoff-20261020/startup-closure-combined01.json`.
Actual installed App Group path spelling, full affected-target, isolated-source,
and release-stage process-death/save qualification remain open. These checks do
not authorize a stage/start/cleanup writer or feature activation.

## Ownership

| Area                         | File                                                                                                                                           | Responsibility                                                                                                                                                                                                                                                    |
| ---------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| App composition              | `apps/ios/Merian/App/MerianApp.swift`                                                                                                          | Requests one Store Recovery bootstrap outcome, attaches the returned container, provides its state/notice to Profile, and emits its recovery telemetry after analytics starts.                                                                                    |
| Startup presentation         | `apps/ios/Merian/App/Presentation/AppRootPresentation.swift`                                                                                   | Owns startup-store environment keys, notice rendering, and configuration-warning composition without owning container construction or recovery effects.                                                                                                           |
| Test-execution admission     | `apps/ios/Merian/Configuration/TestExecutionCoordinator.swift`                                                                                 | Sole owner of UI-test and XCTest process detection used to choose the in-memory test store and suppress startup telemetry, lifecycle maintenance, and live cloud-image repair during tests.                                                                       |
| Objective-C exception bridge | `apps/ios/Merian/App/MerianObjCExceptionBridge.*`                                                                                              | Converts Objective-C `NSException`s raised by SwiftData/Core Data into Swift errors.                                                                                                                                                                              |
| Store configuration façade   | `apps/ios/Merian/Core/Data/StoreRecovery/ModelStoreRecoveryCoordinator.swift`                                                                  | Preserves the source-compatible production configuration and exact SwiftData-configured store URL.                                                                                                                                                                |
| Models                       | `apps/ios/Merian/Core/Data/StoreRecovery/Models/`                                                                                              | Owns recent-source and V50 graph values, migration decisions, bootstrap outcomes, startup state/notice/telemetry values, diagnostics projection, the recovery-manifest format, and recovery-local deterministic JSON coding.                                      |
| Policies                     | `apps/ios/Merian/Core/Data/StoreRecovery/Policies/`                                                                                            | Owns migration-hint selection, corruption/migration/checksum classification, quarantine/rescue eligibility, safe-mode feedback, and privacy-safe fingerprints.                                                                                                    |
| Container factory            | `apps/ios/Merian/Core/Data/StoreRecovery/Services/ModelContainerFactory.swift`                                                                 | Owns the exception bridge and plan-free safe mode; its `ModelContainerFactory+Persistent.swift` extension owns source-isolated routing, attempt recording and ordered checksum fallback through one bootstrap session.                                            |
| Persistent bootstrap session | `apps/ios/Merian/Core/Data/StoreRecovery/Services/PersistentStoreBootstrapSession.swift`                                                       | Holds one exact configuration and exclusive parent/control fence through open and recovery; owns sticky denial and the internal, currently unconsumed first-success admission.                                                                                    |
| Shared store fence           | `apps/ios/Merian/Core/Data/SharedMediaStorage/SharedMediaStoreReadFence.swift`                                                                 | Descriptor-relative anchored parent creation for bootstrap only; stable control-file exclusion and replacement checks shared with existing media owners.                                                                                                          |
| Bootstrap orchestration      | `apps/ios/Merian/Core/Data/StoreRecovery/Services/ModelContainerBootstrapper.swift`                                                            | Owns launch diagnostics and the normal, quarantine, rescue, in-memory safe-mode, and terminal blocked outcomes.                                                                                                                                                   |
| Recovery services            | `apps/ios/Merian/Core/Data/StoreRecovery/Services/StoreRecoveryMetadataService.swift`, `StoreRecoveryArtifactArchiver.swift`                   | Reads Core Data metadata, interprets schema/checksum evidence, persists local diagnostics, discovers exact SQLite artifacts, and transactionally writes or rolls back quarantine/rescue archives.                                                                 |
| Focused tests                | `apps/ios/MerianTests/Core/Data/StoreRecovery/`                                                                                                | Verifies configuration, policy, metadata redaction, diagnostics, the live plan-free safe-mode container, terminal-blocked bootstrap results, privacy-safe manifests, archive rollback, focused ownership, and isolation from auth/session managers.               |
| Migration tests              | `apps/ios/MerianTests/Models/MigrationPlanTests.swift`                                                                                         | Validates full-plan initialization independently from safe mode, plus recent source-isolated migrations and disk-backed production plan selection.                                                                                                                |
| Image recovery tests         | `apps/ios/MerianTests/Core/Data/Images/`                                                                                                       | Verifies read-only legacy rescue-store consumption independently from launch-time Store Recovery.                                                                                                                                                                 |
| Startup CI guardrails        | `.github/workflows/ios-project-guardrails.yml`, `.github/workflows/ios-startup-safety.yml`, `scripts/check-ios-migration-source-guardrails.sh` | Runs fast source/project/release-tooling checks on Ubuntu, then focused startup store-recovery and migration tests on macOS when startup inputs change.                                                                                                           |
| Broad compiled CI            | `.github/workflows/ios-build-and-test.yml`, `scripts/check-ios-project-source-membership.sh`, `scripts/validate-ios-critical-test-results.sh`  | Compiles both shared test bundles, executes the complete unit-test target including the startup suites, runs all four deterministic progressive-analyzing, live-to-queue, queued-retry, and queued-completion UI smokes, and verifies an exact-SHA Release build. |

Startup Safety is a focused drift and migration-diagnostic lane, not the only
compile gate. Every build-relevant startup or schema change must also pass
`iOS Build and Test / Production readiness`.

Startup Safety runs without outer event path filters so GitHub cannot truncate
the path list before the detector runs. It checks out complete history and
compares the exact push before/after range, or a pull request's
merge-base-to-head range. A resolved empty or unrelated diff may skip the
focused simulator lane. Missing or malformed event metadata, unavailable
commits, and diff/merge-base failures require the lane to run; GitHub events
never fall back to the tip commit alone. Manual, scheduled, and merge-queue runs
always execute the lane. Only an explicit local invocation uses working-tree and
untracked files, falling back to the current commit when clean. Paths remain
NUL-delimited, including deletions and renames out of the startup tree.
`bash scripts/test-ci-detect-startup-safety-source-changes.sh` exercises these
behaviors with temporary repositories and a real shallow clone. It runs in
Startup Safety and `make test-ios-ci-tooling`. Migration guardrails require the
workflow to invoke that canonical detector and require its inventory to retain
the processed-release V50 snapshot; event-level path filters are not the source
of that coverage.

## Startup Open And Recovery Ladder

1. Select the test-only in-memory branch before resolving production paths or
   reading metadata. Production constructs one `ModelConfiguration` with
   explicit `cloudKitDatabase: .none` and unchanged
   `groupContainer: .automatic`. Its resolved App Group URL is carried through
   metadata, every constructor and recovery. Never reconstruct the path under
   Application Support or construct a second configuration during retry.
2. Retain an exclusive `SharedMediaStoreReadFence` through the synchronous
   bootstrap. First-launch parent creation is descriptor-relative beneath the
   entitlement-backed App Group root. Opening an existing directory uses one
   `O_RDONLY | O_DIRECTORY | O_NOFOLLOW_ANY | O_CLOEXEC` call after lexical
   validation. Before that call, only a leading `/var` component may be expanded
   to `/private/var`, after `readlink("/var")` confirms exactly `private/var` or
   `/private/var`. The suffix is unchanged and the syscall receives a String,
   avoiding Foundation URL standardization that can reintroduce `/var`. Missing
   or unexpected alias targets refuse admission. The kernel rejects symlinks in
   every component of the resulting physical spelling without requiring
   independent read opens of system ancestors outside the container grant. Do
   not fall back to leaf-only `O_NOFOLLOW` or resolve arbitrary symlinks to
   admit a rejected path. Native Inbox initial opening and named-root
   revalidation share this opener, including after held-descriptor transfer.
   Child creation remains descriptor-relative and no-follow. Recheck
   parent/control ownership before and after construction and
   archive/replacement. Legitimate SQLite/WAL/SHM evolution is allowed; this is
   cooperative writer exclusion, not an adversarial filesystem or private
   framework-drain guarantee.
3. Choose the narrowest startup strategy: no artifacts or current V67 opens
   without a plan; known recent V42 through V66 selects its source-isolated
   forward plan; unknown older state uses the full historical plan. V50 requires
   its allowlisted source checksum, and the two V48 source graphs retain their
   existing separate paths. Every applicable plan ends at V67; historical
   schemas and stages remain immutable.
4. Known duplicate-checksum Swift failures retain the ordered retry ladder:
   current store, V66 down through V51, both distinct V50 graphs, then V49
   through V42 (with the existing V48 alternatives). Every attempt uses the same
   held configuration. The factory reports first-success versus retried
   separately from the user-facing `.normal` state. Typed configuration/fence
   failures, Objective-C exceptions and missing-container outcomes bypass all
   persistent retries and archive/rescue and enter in-memory safe mode. They do
   not establish synchronous constructor completion.
5. Inspect the full error chain for verified SQLite/Core Data corruption
   signatures.
6. If the error is corruption and `default.store` artifacts exist, quarantine:
   - `default.store`
   - `default.store-shm`
   - `default.store-wal`
7. Retry the persistent `ModelContainer` exactly once after quarantine.
8. If the error is not corruption but the selected startup strategy was a legacy
   migration path (`recent-source-v42`...`recent-source-v65` or
   `full-historical`), archive the same store artifacts under `store-rescue/`
   and open a fresh persistent current-schema store. This breaks repeated
   SwiftData migration failures out of the safe-mode loop while preserving the
   old files for support or future import work. An unrecognized V50 checksum is
   never guessed; it reaches this preserved rescue boundary.
9. If recovery still fails, boot an empty in-memory `CurrentSchema` safe-mode
   container without a migration plan and show a startup notice. Historical plan
   validation remains a separate test obligation and cannot defeat this
   last-resort path.
10. If even the in-memory container fails, show the startup-blocked fallback UI.

Only a first-attempt successful supported persistent open under the checked
fence can mint ephemeral `NativeReleaseStartupAdmission`, bound to the exact
container, configured URL and fence binding. Retry/recovered/safe-mode outcomes
remain denied for that container lifetime; a later clean launch may qualify. The
value is retained by `MerianApp` from `ModelContainerBootstrapOutcome` and has
no installed writer consumer yet. Its explicit `acquireFence` entry reacquires
only the existing exclusive fence after the startup session ends, then
revalidates the exact container, store URL, parent and control-file identity. It
cannot create a missing fence, adopt a replacement or reverse sticky startup
denial. The caller must keep that same fence through profile resolution;
retaining the value alone neither opens a native profile nor enables Capture.
The future stage/start leaf must explicitly require it with fresh operation
locks and checks. Existing receiving, restage, exact received-P2 recovery and
read-only audits remain token-free; this is not a new durable or fresh-only
continuity grant. Activation remains disabled.

Generic current-store startup failures must not move local store files. They
skip quarantine/rescue and go directly to safe mode.

`StartupStoreFenceTests` covers searchable-but-unreadable ancestors with a
readable target, all-component symlink rejection, target read denial, exclusive
ownership, later revalidation/reopen and unchanged synthetic store bytes. This
filesystem regression does not replace physical-device library-opening proof.

Quarantine and rescue are rollback-protected archive transactions. The operation
reports success only after every discovered SQLite/WAL/SHM artifact has moved
and `recovery-manifest.json` has been atomically written. A move or manifest
failure restores completed moves in reverse order. If restoration itself cannot
complete, the partial archive remains in place as recovery evidence and the
operation still fails; startup must never treat that state as a successful
quarantine or rescue.

Recovery code must not reconstruct the store location as
`Application Support/default.store`. Migration selection, diagnostics,
quarantine, rescue, and container creation must all refer to SwiftData's
configured URL. Rescue-media lookup checks that configured directory first and
also checks Application Support for archives produced by older builds.

When a persistent or safe-mode container is available, startup recovery and
configuration notices never overlay Capture, Explore, Scans, or onboarding.
Profile exposes the notice in a collapsed **Local library status** disclosure
within its scrollable content. Recovery details and the existing diagnostic
sharing action appear only when the user expands it. Sanitized boundary
summaries are shareable in every build, including locally signed Release builds
without an App Store receipt. Other startup diagnostics retain the existing
Debug/TestFlight sharing restriction. Boundary sharing re-encodes the typed
summary and excludes unrelated fields. The startup-blocked fallback remains a
full-screen surface because there is no usable workspace or Profile page behind
it.

A successful persistent open or lossless migration is intentionally silent and
returns no startup notice. Quarantine, rescue, and safe-mode outcomes retain
local diagnostics and telemetry, with their notice available on Profile.

## TestFlight Diagnostic Expectations

For a legacy V42/V43/V44/V45/V46/V47/V48/V49/V50 store that cannot migrate but
is not corrupt, the expected diagnostic shape is:

- `selectedStrategy`: the matching `recent-source-vNN` strategy,
  `recent-source-v50-frozen-snapshot`, `recent-source-v50-released-active`, or
  `full-historical` for unknown older stores
- first failed attempt: the selected migration plan, such as `recent-v42`
- rescue attempt: `post-migration-rescue-current-store`
- `finalOutcome`: `recovered`
- `finalReason`: `legacy_store_rescued`
- `quarantineAttempted` / `quarantinePerformed`: `false`
- `rescueAttempted` / `rescuePerformed`: `true`

If the final outcome is still `safe_mode` after a legacy source migration
failure, treat that as a release-blocking regression unless the diagnostic shows
`persistent_store_rescue_failed`. Current-schema stores are different: a generic
current-store open failure should still keep the files in place and use safe
mode rather than archive user data.

## V49→V50 Release Acceptance (Historical)

The historical V50 candidate froze all eight V49 models in
`SchemaV49Snapshots.swift`, uses V49-qualified relationship endpoints, and keeps
V50 on active global models. Source guardrails reject an active-type alias and
pin the complete frozen snapshot file SHA-256, so persisted-property,
annotation, default, relationship, initializer, or helper drift cannot pass
accidentally. The disk suite creates a source store from the new snapshots,
seeds every V49 entity plus both relationship directions, and opens V50 through
the production source-isolated plan. That proves candidate-self consistency. It
does not measure or reproduce the model identity emitted by the processed
released V49 binary, and it does not turn a test-created store into release
evidence.

The disk-backed simulator fixture proves the migration implementation, emitted
store metadata, and production plan selection. It does not prove that an
installed store created by the released V49 binary survives an application
upgrade on a physical device. Before promoting a V50 candidate beyond the
bounded internal QA group, complete this install-over gate against the exact
processed candidate build:

1. Start from a clean, committed candidate SHA whose **iOS Build and Test /
   Production readiness** result and unsigned Release archive are green.
2. Use a dedicated non-production iPhone on a supported iOS version. Install a
   genuine released V49 binary and let that binary create the store; a
   test-created V49 SQLite fixture or a locally modified V49 build is not
   release evidence.
3. While running V49, create representative offline queue state: an image row, a
   video row, and a mixed-media or description-bearing row. Retain the queue
   media and scheduler state through app termination.
4. Record only sanitized pre-upgrade evidence: app/build, source identity,
   device/OS, current schema V49, and presence of store artifacts. Do not retain
   the raw store, local paths, account identifiers, scan IDs, notes,
   coordinates, or media in the release record.
5. Install the exact V50 candidate over V49 without deleting the app or its
   data, then launch it while collecting the app's public device-console output.
   `ModelContainer bootstrap diagnostics` must show `currentSchema=V50` and the
   candidate source identity; `ModelContainer store-aware migration selection`
   must show `hasStoreArtifacts=true`, `storedSchema=V49`, and
   `strategy=recent-source-v49`. Reaching the normal app UI with no recovery
   notice or safe mode is the required successful-open evidence.
6. If approved internal tooling can retrieve the locally persisted
   `StartupStoreDiagnostic`, cross-check `currentSchemaMajor: 50`,
   `store.storedSchemaMajorVersion: 49`, `selectedStrategy: recent-source-v49`,
   and an `attempts` entry with `name: recent-v49` and `outcome: success`. Do
   not require snake-case recovery telemetry: a normal successful migration does
   not emit a `StartupStoreRecovery` event.
7. Verify every representative queue row, media reference, durable retry field,
   and scheduler record survived. Existing V49 rows must have no spontaneous
   `OfflineQueuedScanGoalHint`; V49 stored no goal selection to backfill.
8. Force-quit and relaunch the V50 candidate. The second launch must select
   `current-store`, retain the migrated queue, and produce no recovery notice.
9. Separately create fresh eligible V50 queue rows and verify goal-hint
   persistence in distinct foreground- and background-completion paths, plus
   relaunch, successful progress acknowledgement, and cancellation/orphan
   cleanup.
10. Record the sanitized diagnostic outcomes and pass/fail decision against the
    exact App Store Connect build in the restricted release record.

## V50→V51 Account-Partition Acceptance

V51 through V55 are frozen; `MerianSchemaV56` owns the active models. V50 was
shipped with two model checksums under the same `50.0.0` identifier:

- `MerianSchemaV50` / `SchemaV50Snapshots.swift` freezes the original
  `ScanCollection.isDeleted` source graph.
- `MerianReleasedActiveSchemaV50` / `SchemaV50ReleasedActiveSnapshots.swift`
  freezes the processed release graph whose Swift property was
  `isPendingDeletion` with `@Attribute(originalName: "isDeleted")`.

The rename preserved the SQLite column but changed the Core Data entity and
model checksums. Startup hashes the stable `NSStoreModelVersionChecksumKey`
value and selects only an allowlisted source graph: `b9fa43ac9095301ecdce20e5`
for the original frozen graph and `9a0841f675241b21f5ad5c10` for the processed
release graph. These are truncated SHA-256 signatures of model metadata, not
user data. The latter exactly matches the build-327 device diagnostic. Unknown
V50 signatures are preserved through rescue rather than opened with a guessed
source schema.

Each graph has a separate custom V50→V51 stage. The stage gives new
preferred-name rows an account-qualified identity and discards existing V50 rows
because their account owner cannot be inferred safely. All other models retain
their exact V50 persisted shape, including collection tombstones, relationships,
and the goal-hint companion. Disk fixtures create both V50 graphs, verify
checksum-based production selection, migrate representative rows, and reopen the
V58 store after the additional lightweight V51→V52→V53→V54→V55→V56→V57→V58 hops.
Those fixtures are candidate-self consistency evidence, not a substitute for a
genuine released-binary install over.

For the exact processed candidate build, use a dedicated non-production device
whose store was created by the released V50 binary. Record only sanitized
device/build/source identity and schema metadata, then install the candidate
over V50 without deleting app data. Successful evidence must show
`currentSchema=V58`, `storedSchema=V50`,
`strategy=recent-source-v50-released-active`, a successful
`recent-v50-released-active` attempt, normal UI (no recovery notice or safe
mode), and preservation of queued scans, media, retry state, goal hints,
collection tombstones, and relationships. Before allowing cloud reconciliation,
verify a V50 device-global preferred-name row was not adopted by the signed-in
account. After reconciliation, only that account's server-owned preferences may
appear; a second non-production account must not inherit the first account's
local row, pending tombstone, freshness timestamp, or diagnostics. Force-quit
and relaunch must then select `current-store`, retain the V58 state, and
preserve the account partition. Verify a true collection tombstone still emits
`is_deleted: true`, resists delayed inbound upserts, and is purged only after
matching cloud acknowledgement. Preserve failed devices and artifacts for
diagnosis; do not uninstall, delete the store, or count recovery into a fresh
store as success.

Wrong plan selection, safe mode, rescue/quarantine, missing queue or media
state, synthesized hints, retained unowned preferences, cross-account leakage,
or a relaunch failure blocks promotion. Preserve the device and evidence for
diagnosis; do not uninstall the app, delete the store, or treat recovery into a
fresh store as migration success. The operator flow is also required by the
[iOS release runbook](../development-guides/14-ios-release-versioning.md#schema-upgrade-acceptance-gate).

## Archive Manifest

Every quarantine or rescue directory includes `recovery-manifest.json`. It is
intentionally small and support-oriented:

- schema version
- timestamp
- app version and build number
- OS version
- archive reason (`corruption_quarantine` or `legacy_migration_rescue`)
- error code, an allowlisted stable framework/app error domain or a
  deterministic SHA-256 fingerprint of any other domain, plus deterministic
  fingerprints of description and failure reason
- moved artifact filenames

The manifest must not include:

- Supabase access or refresh tokens
- Keychain values
- user IDs, usernames, or emails
- scan IDs or species names
- full local filesystem paths outside the archive directory
- arbitrary custom error domains or Core Data metadata identifiers in plaintext

## Identity Boundary

Store recovery is local persistence repair only. It must never call or
reference:

- `KeychainManager`
- `SupabaseManager`
- `PostHogManager.shared.reset`
- `signOut`
- `initializeGhostSession`
- `currentUser`

This boundary preserves the signed-in account and keeps public Explore ownership
attached to the cloud user even when local SwiftData needs repair.

## “Archived” Terminology and Cloud-Media Boundary

`store-rescue` **archives local SQLite artifacts for support**. It does not:

- set every scan's `isLocallyArchived` flag;
- delete a Supabase scan or Explore post;
- call Cloudflare R2; or
- remove an object under `public_uploads/free/` or `public_uploads/pro/`.

Likewise, a Scan Library “Visuals archived” placeholder describes the local
record/presentation state; it is not evidence that cloud bytes were moved into
an R2 archive tier. R2 has no product “archived scan” state.

A migration rescue can still make an image problem more visible: the fresh
SwiftData store rehydrates cloud rows containing R2 URLs, so the device depends
on those URLs unless a surviving Documents file can be reconnected. If the R2
object is independently missing, the rehydrated row remains but image loading
returns 404.

`LocalScanMediaRecoveryResolver` may read preserved `store-rescue` databases
with read-only SQLite access to align the old local filename/media order with
the same current scan ID. That is a separate post-startup media-recovery lane;
it never mutates the rescued database. `MerianApp` does not load that index or
fetch the scan library during container bootstrap. After `ScanRepository`
configuration, Core Data Images owns a cancellation-aware two-pass registration
task. Fresh SwiftData contexts page at most 200 immutable snapshots at a time.
The first pass reserves direct filename matches even for scans without a rescued
row and completes strong scan-ID/media-order evidence across the library before
ordered timestamp fallback. Read failures remain visible as private diagnostics
rather than an empty-library result. The process-local registry independently
enforces that evidence priority across interleaved bounded callers and treats a
multi-image timestamp group as one atomic claim. Revisions invalidate affected
cached/in-flight images and refresh retained views. A timestamp-only match can
render locally but cannot authorize cloud repair; the actor requires direct
filename or registered strong evidence for the exact local URL. See
[`system-architecture/03-image-pipeline.md`](../system-architecture/03-image-pipeline.md)
and the
[July 2026 incident report](../incidents/2026-07-account-scoped-r2-image-loss.md).

## Telemetry

`MerianApp` emits `StartupStoreRecovery` after `AppTelemetry.initialize()` with
only redacted string properties:

| Property                    | Examples                                                                                                                                                      |
| --------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `outcome`                   | `recovered`, `safe_mode`, `blocked`                                                                                                                           |
| `reason`                    | `corruption_quarantined`, `legacy_store_rescued`, `persistent_store_rescue_failed`, `persistent_store_unavailable`, `persistent_and_memory_store_unavailable` |
| `diagnostic_schema`         | `2`                                                                                                                                                           |
| `app_version`               | The app's public short version                                                                                                                                |
| `build_number`              | The app's public build number                                                                                                                                 |
| `current_schema_major`      | `51`                                                                                                                                                          |
| `migration_schemas`         | The app-controlled schema-major sequence                                                                                                                      |
| `migration_stages`          | The app-controlled compact stage description                                                                                                                  |
| `selected_strategy`         | `current-store`, `recent-source-v50-released-active`, `recent-source-v50-frozen-snapshot`, `recent-source-v49`, `full-historical`                             |
| `store_has_artifacts`       | `true`, `false`                                                                                                                                               |
| `store_artifact_count`      | Count of discovered SQLite/WAL/SHM artifacts                                                                                                                  |
| `store_artifacts`           | Optional fixed artifact names and byte sizes; never full paths                                                                                                |
| `stored_schema_major`       | `51`, `50`, `49`, `48`, `none`                                                                                                                                |
| `model_version_identifiers` | SHA-256 fingerprints for Core Data string identifiers; numeric identifiers remain numeric                                                                     |
| `attempt_count`             | Number of recorded startup open attempts                                                                                                                      |
| `attempts`                  | `current-store:success`, `recent-v50-released-active:success`, `recent-v49:failure,...`, or `recent-v48-known-good:failure,recent-v48-optional-queue:success` |
| `final_outcome`             | `recovered`, `safe_mode`, `blocked`, or `unknown`                                                                                                             |
| `final_reason`              | A fixed recovery reason or `none`                                                                                                                             |
| `metadata_fingerprints`     | SHA-256 fingerprints of captured Core Data model/version metadata keys and values                                                                             |
| `metadata_error`            | Optional allowlisted domain or domain fingerprint, code, and error-text fingerprints                                                                          |
| `first_error`               | allowlisted stable domain or domain fingerprint, code, and fingerprints of description/failure/debug text                                                     |
| `quarantine_attempted`      | `true`, `false`                                                                                                                                               |
| `quarantine_performed`      | `true`, `false`                                                                                                                                               |
| `rescue_attempted`          | `true`, `false`                                                                                                                                               |
| `rescue_performed`          | `true`, `false`                                                                                                                                               |

The four evidence fields `store_artifacts`, `metadata_fingerprints`,
`metadata_error`, and `first_error` are omitted when no matching evidence
exists. The same allowlist and redaction rules are mirrored in
[Gamification and Privacy-Bounded Telemetry](../features-and-hardware/03-gamification-and-telemetry.md#apptelemetry-posthog-facade).

The latest startup diagnostic is also persisted locally and shown as a
TestFlight/debug share action on the dismissible safe-mode/recovery card. Do not
attach raw exception text, local paths, user IDs, scan IDs, scan text, media
URLs, or account state to this event or diagnostic payload.

A normal successful migration has no recovery card and does not emit
`StartupStoreRecovery` telemetry. Its minimum release evidence is therefore the
public bootstrap/selection device logs plus a normal open and relaunch. Treat
the persisted camelCase JSON as an optional cross-check only when approved
internal tooling can retrieve it without modifying the exact candidate or
exposing app data.

## Project Guardrails

`make validate-ios-project` checks that:

- markdown documentation is not bundled into iOS app resources
- `MerianObjCExceptionBridge.m` is present in the app target
- `SWIFT_OBJC_BRIDGING_HEADER` points at
  `apps/ios/Merian/Configuration/Merian-Bridging-Header.h`

`make validate-ios-migration-guardrails` checks the SwiftData migration source
contract before Xcode compiles anything. The full path runs through V42→V49,
frozen V50 through V66, then current V67. V43...V48 representatives stay out of
that full path; their dedicated source-isolated plans and both V48 source
variants remain explicit. Every recent source through V66 has its own forward
plan, including both checksum-distinct V50 graphs. Frozen snapshots remain
pinned, and historical preference/deletion mapping checks remain intact.

The guard requires current-store V67 routing and ordered checksum fallback:
current store, V66 down through V51, both V50 graphs, then V49 through V42. The
persistent factory extension must use the session's exact configuration and must
not suppress boundary errors with optional `try?` recovery. Production
configuration explicitly disables CloudKit while preserving automatic App Group
placement. The separate memory factory remains plan-free on `CurrentSchema`;
disk-backed migration tests must not unlink SQLite files. Its adversarial
fixtures also reject replacing the independent full-plan initialization test
with a recent-source plan. The exhaustive recent-source enum must remain
consecutive and end at the schema immediately before `CurrentSchema`; the
container factory has no generic recent fallback, so adding a future source case
also requires a dedicated runtime plan at compile time. Runtime tests separately
assert that V48 required-value validation failures are rescue-eligible because
current SwiftData may reject malformed historical V48 rows before a repair
migration can run. The V49 and V50 disk fixtures invoke the same production
metadata decision used at launch, prove stored major `49` selects
`.recentSource(.v49)` and stored major `50` selects `.recentSource(.v50)`, then
open through the corresponding source-isolated migration path. Both V50 fixtures
additionally prove their checksum variant is recognized and that unowned
preferred-name rows are discarded without disturbing the rest of either graph.

The same source guardrail requires metadata and error-domain sanitizers,
throwing manifest writes, rollback ownership, and deterministic tests for both
partial-move and manifest-write failures. Those tests require every moved
artifact to return to its original path with its original bytes before the
failed archive directory can be removed.

Run both after XcodeGen changes.

## Verification

Fast local checks:

```sh
make validate-ios-project
make validate-ios-migration-guardrails
jq empty apps/ios/Merian/Resources/Changelog/changelog.json
swiftlint lint \
  apps/ios/Merian/App/MerianApp.swift \
  apps/ios/Merian/App/Presentation \
  apps/ios/Merian/Configuration/TestExecutionCoordinator.swift \
  apps/ios/Merian/Core/Data/StoreRecovery \
  apps/ios/Merian/Core/Data/Images/LocalImageLoader.swift \
  apps/ios/Merian/Core/Data/Images/Concurrency/AsyncPermitPool.swift \
  apps/ios/Merian/Core/Data/Images/Policies \
  apps/ios/Merian/Core/Data/Images/Recovery \
  apps/ios/Merian/Core/Data/Images/Services/CloudScanImageRepairActor.swift \
  apps/ios/Merian/Core/Data/Images/Services/ScanMediaRecoveryRegistrationService.swift \
  apps/ios/Merian/Core/Data/Database/ScanRepository.swift \
  apps/ios/Merian/Core/Data/OfflineSync/OfflineQueueManager.swift \
  apps/ios/Merian/Core/Analytics/AppTelemetry.swift \
  apps/ios/MerianTests/Core/Data/StoreRecovery \
  apps/ios/MerianTests/Core/Data/Images/LocalImageLoaderTests.swift \
  apps/ios/MerianTests/Core/Data/Images/LocalImageLoaderTests+RecoveryEvidence.swift \
  apps/ios/MerianTests/Core/Data/Images/LocalScanMediaRecoveryRevisionTests.swift \
  apps/ios/MerianTests/Core/UI/ScanThumbnailLoaderTests.swift \
  apps/ios/Merian/Core/UI/Modifiers/ImageRecoveryReloadModifier.swift \
  apps/ios/Merian/Core/UI/Components/ScanThumbnail.swift \
  apps/ios/Merian/Core/UI/Components/AsyncLocalImageView.swift \
  apps/ios/Merian/Features/Explore/Shared/Media/Components/ExploreHeroImageView.swift \
  apps/ios/Merian/Features/Explore/Feed/Components/Composer/ExplorePostComposerImageView.swift \
  apps/ios/Merian/Features/Profile/UserProfile/Components/Publications/ProfilePublicScanImageView.swift \
  apps/ios/MerianTests/Core/Data/Images/CloudScanImageRepairActorTests.swift \
  apps/ios/MerianTests/Core/Data/Images/ScanMediaRecoveryRegistrationTests.swift \
  apps/ios/MerianTests/Core/Data/Images/ImageLoadingArchitectureTests.swift \
  apps/ios/MerianTests/Core/Data/Database/CoreDataIntegrationArchitectureTests.swift \
  apps/ios/MerianTests/Core/Data/OfflineSync/QueueActorCacheTests.swift \
  apps/ios/MerianTests/Core/Data/OfflineSync/ProfileActorCacheTests.swift \
  apps/ios/MerianTests/App \
  apps/ios/MerianTests/Configuration/TestExecutionCoordinatorTests.swift \
  apps/ios/MerianTests/Models/MigrationPlanTests.swift \
  apps/ios/MerianTests/Core/Analytics/AppTelemetryTests.swift
git diff --check
```

Focused Xcode lane:

```sh
destination="$(bash scripts/select-ios-simulator-destination.sh)"
xcodebuild test \
  -scheme Merian \
  -project Merian.xcodeproj \
  -destination "$destination" \
  -only-testing:merianTests/ModelStoreRecoveryCoordinatorTests \
  -only-testing:merianTests/StartupStoreDiagnosticTests \
  -only-testing:merianTests/StoreRecoveryArtifactArchiverTests \
  -only-testing:merianTests/StoreRecoveryArchitectureTests \
  -only-testing:merianTests/ModelContainerBootstrapperTests \
  -only-testing:merianTests/AppRootArchitectureTests \
  -only-testing:merianTests/AppRootPresentationTests \
  -only-testing:merianTests/LocalImageLoaderTests \
  -only-testing:merianTests/LocalScanMediaRecoveryRevisionTests \
  -only-testing:merianTests/ScanThumbnailLoaderTests \
  -only-testing:merianTests/CloudScanImageRepairActorTests \
  -only-testing:merianTests/ScanMediaRecoveryRegistrationTests \
  -only-testing:merianTests/ImageLoadingArchitectureTests \
  -only-testing:merianTests/CoreDataIntegrationArchitectureTests \
  -only-testing:merianTests/QueueActorCacheTests \
  -only-testing:merianTests/ProfileActorCacheTests \
  -only-testing:merianTests/MigrationPlanTests
```

In sandboxed environments, Xcode may fail before source compilation if it cannot
write SwiftPM diagnostics under `~/Library/Caches/org.swift.swiftpm`. Treat that
as an environment issue, not a recovery-code failure, and run the focused lane
in a normal local or GitHub macOS runner.

`MigrationPlanTests` intentionally keep disk-backed SwiftData store files alive
for the test-process lifetime instead of deleting them in test cleanup. Core
Data can retain SQLite/WAL descriptors after the last visible `ModelContainer`
falls out of scope, and unlinking those files in-process can compromise later
fixtures with sqlite `vnode unlinked while in use` traps.

Every pull request and push to `main` reaches the GitHub Startup Safety
workflow's guardrails and full-history scope detector. Only a successfully
resolved empty or unrelated change range can skip its simulator steps;
unavailable commits, malformed events, and comparison failures require them to
run. Manual, daily scheduled, and merge-queue runs always select the focused
lane. Startup/recovery inputs include the retained-image UI consumers and shared
recovery modifier as well as schema, loader, project, workflow, and
scope-control files. The exact inventory lives in
`scripts/ci-detect-startup-safety-source-changes.sh`; its UI paths and selected
suites are protected by `scripts/test-ios-build-and-test-workflow.sh`. Startup
Safety cancels stale runs on the same ref, restores Swift package checkouts only
when the simulator lane is needed, saves newly fetched checkouts even after a
simulator failure, and runs the source migration guardrail before selecting a
simulator. It then splits Xcode into two bounded phases: `build-for-testing`
compiles the app/test bundle, then `test-without-building` runs only the startup
and migration tests from the same derived-data folder. Build failures should
therefore appear as build diagnostics, while runtime migration failures should
appear as selected test failures. On failure it prints the `.xcresult`
test-failure summary when one exists, appends build diagnostics when Xcode fails
before the test phase, and uploads the `.xcresult` bundle plus extracted JSON
summary so simulator hangs or compiler diagnostics remain inspectable without
rerunning the log loop.

## V51→V52 Provenance Acceptance

V52 adds only optional scan provenance bytes. Freeze V51 before any active-model
edit and preserve its pinned snapshot digest. The candidate's disk fixture must
select `.recentSource(.v51)` from actual store metadata, preserve all saved
entities and relationships, leave legacy provenance nil, and reopen current V58
without a migration plan. The source guard also rejects missing/reordered
V52-through-V58 tails and missing V51 source selection or dispatch.

Before distributing the exact candidate, perform a genuine released-V51 binary
install-over and second launch on a dedicated test device. Retain app data;
verify `currentSchema=V58`, `storedSchema=V51`, `recent-source-v51`, successful
`recent-v51`, preserved scans/media/collections/queue/account preferences, and
no rescue, quarantine or safe mode. Second launch must use `current-store` and
retain saved provenance. Record only sanitized build and schema evidence. Local
synthetic stores and simulator tests do not satisfy this physical release gate.

## V52→V53 Primary Identity Acceptance

V52 is frozen in two pinned snapshot files, including both ends of the
scan/collection and captured-media relationships. V53 adds optional primary
identification and reserved confirmed-species bytes. Existing rows acquire nil
values; there is no network backfill or inferred taxonomic rank. The outgoing
snapshot must compile before any active-model edit.

`v52StoreMigratesWithPrimaryIdentityAndPreservesLegacyState` creates a complete
V52 disk store, verifies `.recentSource(.v52)`, migrates through the production
V52 plan, checks saved entities/relationships/provenance and nil new fields,
then saves and reopens the new optional bytes. Reserved confirmation bytes do
not grant species authority. The source guard pins both V52 snapshots and the
V52→V53 stage and the forward tail through V58 in every applicable plan.

Before distributing the current candidate, install it over a genuine released
V52 binary without deleting app data and verify a second launch. Capture only
sanitized build/schema evidence: `currentSchema=V58`, `storedSchema=V52`,
`recent-source-v52`, successful `recent-v52`, preserved observations, media,
collections, preferences and queue state, with no rescue/quarantine/safe mode.
The second launch must use `current-store`. Synthetic stores establish local
migration behavior; they do not replace this physical release gate.

## V54→V55 Analysis Storage Acceptance

V54 is frozen in two hash-pinned files. V55 adds private child result storage
without seeding synthetic history or changing the existing effective
identification. Existing scans have initialized selection, an empty history, and
nil selected-result, account and revision fields. See the
[canonical storage contract](04-database-schema.md#native-analysis-history-storage-and-v55).
The native migration fixture checks every outgoing scan scalar, review bytes,
correction, mixed media, collections and pending work, then reopens without a
migration plan. The factory selects `.recentSource(.v54)` from actual source
metadata and retains that source-isolated lane in the newest-first checksum
ladder.

Before distributing the exact candidate, install over a genuine released V54
store and verify `currentSchema=V58`, `storedSchema=V54`, `recent-source-v54`, a
successful `recent-v54` attempt, preserved corrections/review/media/queue state,
and a second launch using `current-store`. Do not count rescue into an empty
store as success. These local fixtures do not replace that physical-device gate.

## V55→V56 Unknown Completion Acceptance

V55's nine models are frozen in two hash-pinned snapshot files; they compiled
before the active field changed. V56 makes only child `completedAt` optional so
an imported saved identification can represent unknown execution time. V1/V2
construction still requires completion; V3 requires nil. Migration does not
substitute import time, create history, alter selection or broaden recovery.

`MigrationPlanTests` creates a V55 disk store with immutable child bytes and
existing selection/correction, migrates it through
`MerianRecentV55MigrationPlan`, then inserts a V3 nil-date result and reopens
with the plan-free current schema. Registry tests and source guardrails cover
every older forward tail, V55 startup dispatch and newest-first checksum
recovery. The complete migration and recovery suites remain required; a source
fixture is not a physical upgrade result.

Before distribution, use a genuine outgoing binary/store and verify
`currentSchema=V58`, `storedSchema=V55`, `recent-source-v55`, unchanged dates,
results and reviews, then a second-launch `current-store` open. Keep sanitized
candidate evidence under the release controls; this preparation does not
activate enrollment or restoration.

## V56→V57 Analysis State Acceptance

V56's nine model bodies were frozen and compiled before adding the active
state-cache relationship. V57 adds one owner-private entity and an optional
cascade from immutable result to its state. The lightweight stage preserves
current selection/correction, result bytes and nullable completion; no cache or
display rows are fabricated. `MerianRecentV56MigrationPlan` introduced the
immediate source route for this stage. Current plans retain that stage before
the V58 queue qualification migration. Safe mode and quarantine eligibility are
unchanged.

The disk fixture verifies V56 metadata dispatch, preservation, an empty initial
cache, state persistence/reopen and parent-to-result-to-state cascade.
Guardrails pin both V56 snapshot hashes and require V57 in every supported
forward tail. Before release, separately collect genuine released-binary
install-over and second-launch evidence; source-created fixtures do not replace
that gate.

## V57→V58 Qualified Reanalysis Queue Acceptance

V57 freezes all ten model bodies in two pinned snapshot files, compiled before
active edits. V58 adds the persisted queue work kind and optional parent,
source-analysis and owner linkage; existing queue IDs remain child analysis IDs.
The disk fixture migrates a real V57 store, preserves media/job bytes and the
current identification, selection and review state, verifies ordinary defaults,
then reopens qualified linkage and tests queue-media cascade without parent
loss. `MerianRecentV57MigrationPlan` is the immediate predecessor lane; every
older supported lane advances through V58. Unknown or damaged qualification is
held and cannot reach legacy inference or completion.

Before distribution, separately verify a genuine outgoing-binary install-over
and second launch on a non-production device with preserved data and sanitized
`currentSchema=V58`, `storedSchema=V57`, `recent-source-v57` evidence. Synthetic
fixtures do not replace this physical release gate, and no rollout is enabled.

## V58→V59 inactive photo ownership (NCO-1)

At this historical NCO-1 checkpoint the source schema was V59. The ten outgoing
V58 model bodies are frozen in `SchemaV58ScanSnapshots.swift` and
`SchemaV58QueueSnapshots.swift`; the unchanged goal-hint companion retains its
V50 type. Every full/recent plan appends lightweight V58→V59, and
`MerianRecentV58MigrationPlan` is the new immediate-predecessor lane. V59 adds
four scalar photo-preparation entities with no relationships into the legacy
graph and starts them empty. Startup error classification, quarantine and
safe-mode eligibility are unchanged.

The V59 source guard pins the outgoing snapshots and checks all terminal stages;
the startup-safety detector includes the four entities, owner and tests. The
source-created V58 disk fixture checks existing history bytes and queued
reanalysis identity after migration. Compilation and runtime results are tracked
in the
[NCO-1 agreement](../rfcs/client-prepared-media-native-ownership-agreement-2026-10-15.md);
no installed or released-binary acceptance is implied. Earlier version-specific
acceptance sections retain their historical transitions. For a new V59
candidate, their final open/reopen target is V59 with the additional V58→V59
hop, while the source version/checksum remains exact. Genuine install-over and
second-launch evidence remains a separate user-run gate.
