## Compatible app prerequisite for Gemini activation

The
[Gemini backend release](../backend-and-data/22-gemini-generation3-release.md)
requires the exact I7/V3-capable app version/build/source fingerprint to be
available to the intended TestFlight group before starting its activation
deployment. Continue using Organizer for signing and upload; the compatible app
must work against legacy routing. Availability is manually verified and recorded
in the release record, with no polling or activation trigger. Backend deployment
and its final model activation share one explicit authorization; app
distribution remains separately authorized.

# iOS Release Versioning and Xcode Organizer Runbook

> **Beta policy update — September 18, 2026:** The owner authorized the existing
> beta backend rollout under the
> [Field Chat beta release decision](../release-evidence/field-chat-beta-release-decision-2026-09-18.md).
> `species_dictionary_chat_production_hold` is inactive by explicit exception,
> not because every full-release criterion passed. Statements below requiring
> all external/device/hosted-token evidence before backend rollout describe the
> full-release policy; that evidence remains open. Exact-SHA backend validation,
> live repository controls, runtime security/consent, and audited cutover
> activation remain required. This exception does not authorize iOS
> distribution.

Last updated: August 24, 2026

## Active Consent Release Hold

`CONSENT-001` through `CONSENT-012` are closed in source. Internal development
and the causal-consent replacement may be archived/uploaded for processing under
the ordinary gates below, but that build must not be distributed before the
RPC/ACL migration is deployed in the approved maintenance window and every
direct-writing build is expired or suspended. Do not nominate the current
consent candidate for public production or run strict server cutover until the
clean hosted exact-SHA iOS evidence and validation-only **Supabase Candidate
Validation** result are green on the same immutable SHA, as defined by the
[production consent readiness record](../legal/production-consent-readiness-2026-08-03.md).
Only the current-version replacement build may enter the bounded TestFlight
rollout. That build must retain the clean-install first-scan and forced
`ai_consent_required` recovery evidence in the
[first-scan consent-policy incident](../incidents/2026-08-first-scan-consent-policy-retry-loop.md);
source compilation alone is not release proof. Public production also remains
blocked on archived App Store 18+ and paid Gemini billing/DPA evidence. The
app-owned privacy manifest is implemented in source, but the signed archive's
aggregate privacy report and reconciled App Store answers remain release
evidence under the
[iOS App Privacy Manifest Contract](./16-ios-privacy-manifest.md). This hold
adds prerequisites; it does not change the Organizer-only distribution authority
below.

The global ATS exception is also removed. Source and signed archives must retain
ATS defaults and credential-free HTTPS origins under the
[iOS App Transport Security Contract](./17-ios-transport-security.md).

## History-enabled 1.1.0 candidate

Main-app Release now opts into the primary normal-OAuth History composition. The
shared `validate-ios-history-release.py` check is called by archive and IPA
validation and the unsigned CI archive gate: enabled marker, qualification off,
blank alternate Auth namespace and primary bundle/group/Keychain identities are
required. This metadata check does not replace compiler/source provenance,
signing or functional acceptance. CI additionally rejects the local History
diagnostic category from the Release binary. HistoryTesting and
HistoryQualification still refuse archive/distribution. Follow the
[current candidate checklist](../release-evidence/identification-history-release-checklist-2026-11-13.md)
for remaining exact-source, device and distribution gates.

The main Merian scheme's Run action uses Release so ordinary phone runs include
the same normal-OAuth History composition. Debug remains the test configuration;
it does not install production History access. Regenerate schemes from
`project.yml` with `make xcodegen` when changing this setting. A scheme change
does not replace an already prepared signed artifact: device updates approved
for an exact artifact must still install that preserved artifact.

## Policy

Xcode Organizer is the sole distribution authority for Naturebook iOS builds. It
owns automatic distribution signing, uploaded build-number management, and
delivery to App Store Connect. Apple credentials and private signing material
stay in Xcode and the macOS Keychain; they are not duplicated in GitHub.

GitHub Actions has a separate validation role. It compiles and tests the exact
workflow SHA and creates an unsigned Release archive with
`MERIAN_IOS_VALIDATION_ARCHIVE=1`. That archive proves Release compilation but
is never signed, exported, or uploaded.

Backend evidence is likewise validation-only: **Supabase Candidate Validation**
replays the exact SHA into a disposable database without a Production
environment, production secrets, or deployment. Public release nomination
requires its green SHA to match the iOS workflow SHA. The separate Supabase
production job runs automatically on backend-relevant pushes after its automated
gates; it is currently blocked before its GitHub `Production` environment by the
checked-in `species_dictionary_chat_production_hold`. Clearing that hold still
requires the historical V49→V50 physical install-over baseline and the current
V50→V51 account-partition physical install-over gate in this runbook.
Source-created V49/V50 fixtures prove candidate-self consistency only; physical
results remain release evidence. The Field Chat source controls now include
six-table cleanup and permanent atomic-RPC ownership of conversation insertion,
explicit post-bundle database activation, one executable Swift/Deno prompt-label
policy, automatic live repository checks, and an exact clean mutation-SHA check.
Each live route now exposes a candidate-derived bundle digest, database `ready`
force-selects the chat fleet, activation records the three identities, and
optional evidence audits retrieve/recompute artifacts. No environment review
click or per-commit clearance secret is required for backend deployment. Backend
release remains blocked on non-skipped and hosted evidence, accepted external
GitHub control configuration, the V49 baseline, the V50→V51 install-over, and
external approvals. The canonical requirements are in the
[Supabase hold-exit criteria](../backend-and-data/06-supabase-deployment-runbook.md#species-dictionary-field-chat-hold-exit-criteria).
Author and renew their retained artifacts through the
[release-evidence operations guide](../release-evidence/README.md); a validation
archive or local test result cannot substitute for that protected flow.

Do not add a second publisher through GitHub Actions, Fastlane, command-line
export scripts, or a manually forced distribution identity. Two upload paths
create competing build-number authorities and are the source of the sequential
build failures this policy prevents.

Normal development uses direct commits and pushes to `main`, followed by one
complete iOS validation run for the exact release SHA. The reviewed November 25
consolidation may instead use the
[proportionate acceptance route](08-testing-strategy.md#consolidation-evidence-recovery-and-proportionate-acceptance--november-25-2026),
including its TestFlight-specific prerequisites. A passed alternate assessment
replaces the repeated full-native prerequisite for that candidate; it does not
waive archive, backend compatibility, install-over, consent, device or explicit
upload/distribution authority. Branches and PRs are optional; no merge is
required to make a passing main commit eligible for the existing Organizer
process. See the
[direct-main policy](../release-evidence/README.md#direct-main-development-policy--september-22-2026).

The November 26 Capture successor binds the retained focused follow-ups through
`ios-consolidation-followups.py`. Its merge assessment also requires the
separate exact-source **iOS Consolidation Release Archive** workflow via
`--archive-run`; this runs the unchanged standard unsigned archive job without
restarting unit shards. The six unchanged critical UI smokes remain explicitly
source-bound to the retained combined evidence. The
[follow-up evidence contract](08-testing-strategy.md#november-26-capture-follow-up-evidence)
owns dirty-source equivalence, parameter coverage and applicability checks. This
validation archive does not replace the signed Organizer artifact or the
TestFlight-stage backend/device prerequisites.

The November 27 dependency successor uses the same assessed native evidence only
while its native product tree remains unchanged. The
[dependency successor contract](08-testing-strategy.md#november-27-dependency-successor-validation)
requires fresh exact-commit backend, admin and deterministic Agent Quality
checks, plus a new unsigned archive and signed Organizer artifact. A passing
older signed archive does not qualify a different release commit. Existing
target approval, backend cutover, site promotion and tester-assignment controls
remain in force.

The November 29 History incident successor adds
[scoped incident evidence](08-testing-strategy.md#november-29-history-incident-evidence)
without rewriting earlier native outcomes. The original successful full native
baseline is reverified, and changed native owners require applicable executed
regressions with complete compiled-source binding. Its dirty local executions
remain distinct from the final clean release candidate. The final exact-source
archive, hosted compatibility and installed older-scan journey remain required
at their existing release stages; simulator results alone do not qualify them.

## Version and Build Policy

`project.yml` is the repository source of truth:

- `MARKETING_VERSION` is the customer-visible version, such as `1.0.3`.
- `CURRENT_PROJECT_VERSION` is a positive tracked archive baseline, not the next
  TestFlight build that an operator must increment for every beta.
- Every embedded target inherits both values. The app, Explore widget, Messages
  extension, and watch app must agree.
- The generated `Merian.xcodeproj` must remain synchronized with `project.yml`.

Keep one marketing version for the entire beta train. In Organizer, use
**TestFlight & App Store** and keep **Manage version and build number** enabled.
Xcode then gives each upload an acceptable unique build number and applies it
consistently to the distributable content. Do not run `agvtool`, edit the build
number before every archive, or make build-number-only commits.

Change `MARKETING_VERSION` only when starting the next release train:

1. Edit `MARKETING_VERSION` in `project.yml`.
2. Leave `CURRENT_PROJECT_VERSION` as a valid positive baseline unless there is
   a documented compatibility reason to raise its floor.
3. Run `make xcodegen`.
4. Commit `project.yml` and the generated project together.
5. Run `make validate-ios-versioning`.

## One-Time Xcode Setup

1. Sign in to the Apple account in **Xcode → Settings → Accounts**.
2. Copy `Signing.local.example.xcconfig` to `Signing.local.xcconfig` if the
   local file does not exist.
3. Set `MERIAN_DEVELOPMENT_TEAM` in that ignored local file to the Apple
   Developer team used by the existing App Store Connect app.
4. In **Signing & Capabilities**, keep **Automatically manage signing** enabled
   for Merian, MerianExploreWidget, MerianMessagesExtension, and MerianWatch.
5. Do not set `CODE_SIGN_IDENTITY` to Apple Distribution in project build
   settings. Xcode chooses the correct identity for development and distribution
   while automatic signing is enabled.
6. Confirm the permanent bundle identifiers and capabilities already exist in
   the Apple Developer account.

The production RevenueCat iOS SDK key beginning with `appl_` must resolve in a
Release build. Test Store keys and placeholders are blocked by the archive
preflight.

## Routine TestFlight Upload

### 1. Prepare the source

Use the exact revision you intend to test:

```bash
git switch main
git pull --ff-only
make xcodegen
make validate-ios-project
make validate-ios-privacy-manifest
make validate-ios-transport-security
make validate-ios-versioning
```

The checkout must be clean. For an internal-only upload, use
[combined test results](#combined-test-results-for-internal-testflight). For
external testers or the App Store, obtain one complete **iOS Build and Test**
run on that SHA before distributing. The reviewed November consolidation beta
retains its policy-bound assessment. An internal-only upload can also use the
automated
[reviewed unit results procedure](08-testing-strategy.md#reviewed-unit-results-for-internal-testflight).
Verify the exact new SHA, the successful **Internal TestFlight evidence** job,
the source and fresh group records, independent impact review and the expected
production refusal. Reject unrelated failures. Require the fresh unsigned
archive, exact-SHA backend validation, applicable consent and device gates, and
a new signed Organizer archive from that same clean SHA. Retain the original run
identities. Approval for a different backend SHA does not transfer. The
alternative is an explicit operator prerequisite; the existing Organizer
preflight checks source/signing/version only and does not evaluate the
assessment. CI's unsigned archive is evidence that Release compiles; it is not
the archive uploaded to Apple.

For the December 13 timeout repair, confirm the 14 original group receipts, two
fresh groups and exact-source Startup Safety discovery and execution on `main`.
Never replace a failed group in that automated assessment with a union of
passing cases from different runs.

#### Combined test results for internal TestFlight

Owner decision, December 25, 2026: an internal-only upload does not need every
test to pass in one run. Results may be combined across hosted runs, retries and
the owner's Mac when all of these are true:

1. Every ordinary unit suite has passed in full at least once on the release
   commit. Mac results come from `scripts/local-ios-build.py`.
2. Every failed or timed-out test has a recorded cause and has since passed on
   the same commit. An unexplained failure, or one caused by the app, blocks the
   upload.
3. The six UI checks, the unsigned Release archive and Startup Safety have
   passed on the release commit.
4. Results from an earlier commit count only when every later change is limited
   to Markdown, `apps/ios/MerianTests/` or `apps/ios/TestSupport/`. Rerun the
   suites affected by changed test files.

Record the commit, run links, local logs and failure explanations with the
release evidence. A person makes this assessment; the hosted run keeps its real
conclusion. Use Organizer's **TestFlight Internal Only** option. Backend,
consent, device, signing and upload authorization requirements are unchanged.

### 2. Create one local archive

1. Open `Merian.xcodeproj` in Xcode.
2. Select the **Merian** scheme.
3. Select **Any iOS Device (arm64)** or another generic physical iOS device
   destination, not a simulator.
4. Choose **Product → Archive**.
5. Let the Release Versioning Preflight finish. It blocks dirty source,
   mismatched tracked versions, manual signing, a missing team, and
   non-production RevenueCat configuration.

The archive embeds:

- `MERIAN_SOURCE_REVISION`
- `MERIAN_SOURCE_FINGERPRINT`
- `MERIAN_SOURCE_STATE`
- the main app's validated `PrivacyInfo.xcprivacy`
- a main-app `Info.plist` with ATS defaults and a resolved credential-free HTTPS
  Supabase origin

The source state must be `clean`.

### 3. Review the aggregate privacy report

Before promoting a build beyond internal testing:

1. Control-click the signed archive in Organizer and choose **Generate Privacy
   Report**.
2. Save the generated PDF in the restricted release evidence. Record its
   filename or evidence identifier; do not add private release records to the
   public repository.
3. Confirm the report has no manifest errors and reconcile every app, embedded
   executable, and SDK declaration with the
   [canonical app inventory](./16-ios-privacy-manifest.md), runtime behavior,
   public Privacy Policy, Privacy Choices page, and consent controls.
4. Have the product owner and counsel approve the matching App Store Connect
   privacy answers and ATT conclusion before public release nomination.

An unexpected data category, tracking domain, required-reason entry, or invalid
dependency manifest blocks promotion. Correct the code, declaration, policy, or
dependency as appropriate and create a new archive. Do not edit the generated
report to match an intended answer.

### 4. Distribute with Organizer

In the Organizer archive window:

1. Select the archive just created.
2. Click **Distribute App**.
3. For a build qualified with combined or reviewed unit results, choose
   **TestFlight Internal Only** and restrict assignment to the explicitly
   authorized internal group. For a normally qualified distributable build,
   choose **TestFlight & App Store**.
4. Choose **Upload** and the recommended distribution options.
5. Keep **Manage version and build number** enabled.
6. Keep automatic signing enabled and allow Xcode to manage distribution
   certificates and provisioning profiles.
7. Review Xcode's validation summary, then upload.
8. Record the marketing version, uploaded build number, source SHA, and archive
   date in the release record.

Do not manually rewrite the build number shown by Organizer. The value that App
Store Connect reports after processing is the authoritative uploaded build.

### 5. Promote without rebuilding

After processing completes in App Store Connect:

1. Confirm the version and build number match the Organizer upload.
2. Complete export-compliance and beta-review fields when requested.
3. If `CurrentSchema` or startup store-plan selection changed, assign the build
   only to the bounded internal migration-QA group and complete the
   [schema-upgrade acceptance gate](#schema-upgrade-acceptance-gate).
4. After every applicable release gate is green, assign that processed build to
   the intended internal or external TestFlight groups.
5. Collect QA results against that exact build number.
6. Submit the same uploaded binary to App Review when it becomes the release
   candidate.

An internal-only upload cannot advance to external testing or App Review. Those
destinations still require their existing qualification and distribution
authority. For normally distributable builds, internal TestFlight, external
TestFlight and App Review promote the same uploaded binary. Never rebuild merely
to move a tested build to the next stage.

## Schema Upgrade Acceptance Gate

This gate applies whenever `CurrentSchema` advances or startup migration-plan
selection changes for a schema that has shipped. Simulator and CI fixtures are
mandatory implementation proof, but they do not replace installing the exact
processed candidate over a store created by the released application on a
physical device.

### Current consolidated candidate: source-derived V74 target

The November 26 consolidated application's `CurrentSchema` is `MerianSchemaV74`,
as defined by `apps/ios/Merian/Models/Aliases.swift`; the candidate's migration
plan includes `migrateV73toV74`. The older V50→V51 procedure below is historical
evidence for that boundary, not the current candidate's expected diagnostics.

Before device qualification, record the exact archive/source identity, its
`CurrentSchema` alias, migration-plan source digest and expected startup
strategy for the actual previously shipped store. Discover the genuine prior App
Store/TestFlight version, build and stored schema from sanitized device
diagnostics; do not assume it is V50. An unknown or unmapped prior schema is a
triage result, not a qualifying baseline. Never substitute a fabricated store,
uninstall the app or clear the user's library to obtain a pass.

Install the exact processed candidate over that qualified baseline in the
explicitly approved bounded migration-QA group. Require the source-derived
current schema and matching prior-store migration strategy, successful normal
open without safe mode/recovery/store replacement, preservation of the existing
queue/media/History/selection relationships, then a second launch that selects
`current-store` and preserves the reopened data. Record sanitized versions,
source identity, schema/strategy and pass/fail outcomes only. The historical
V50-specific account-partition/tombstone checks remain applicable if that
boundary is actually crossed; they do not prescribe V51/V52 as this candidate's
target or demand a second device/database setup.

The `qa-upload` assessment exists to avoid requiring a processed-build
install-over result before Apple has processed a build. It checks the exact
signed archive, compatible beta backend and consent rollout readiness for
**upload/processing preparation only**. It authorizes no upload or tester
assignment. Before assigning even a bounded migration-QA group, complete the
consent distribution-safety requirements above, including deployed RPC/ACL
protection and expiration/suspension of older direct-writing builds, and obtain
explicit authorization naming the group. After that controlled QA verifies
install-over and physical media behavior, the final `testflight` assessment
still requires all five prerequisites before general beta assignment. Separate
operation approvals remain mandatory throughout.

### Historical V50→V51 boundary procedure

The prior upgrade partitioned preferred species names by account and deleted
unowned device-global V50 rows while the source schema was active, before the
new unique identifier was materialized. Its retained V49→V50 evidence and
V50→V51 procedure remain historical references. The following recorded expected
values must not be used as current V74 acceptance criteria:

1. Reserve a dedicated non-production iPhone and account. Keep a genuine V50 App
   Store/TestFlight installation on the device; do not replace it with a locally
   modified V50 build or inject a test-created SQLite store.
2. On V50, create and persist representative offline work: an image queue row, a
   video queue row, and a mixed-media or description-bearing row with their
   media and scheduler records. Terminate and relaunch V50 once to prove the
   source state is durable.
3. Record sanitized source evidence: V50 app/build, device and iOS version,
   source identity when available, current schema, and presence of store
   artifacts. Never copy the raw store or record account identifiers, scan IDs,
   text, coordinates, local paths, or media.
4. Through the bounded internal TestFlight group, install the exact processed
   candidate over V50 without uninstalling or clearing app data.
5. Launch the candidate while collecting public device-console output. Require
   `ModelContainer bootstrap diagnostics` to show `currentSchema=V52` and the
   candidate source identity, and require
   `ModelContainer store-aware migration selection` to show
   `hasStoreArtifacts=true`, `storedSchema=V50`, and
   `strategy=recent-source-v50-released-active` for the processed V50 release
   graph. An older original-graph fixture must instead select
   `recent-source-v50-frozen-snapshot`. Reaching the normal UI with no recovery
   notice or safe mode is the required successful-open evidence. A
   current-store, unknown-model, or full-historical selection is a failure.
6. If approved internal tooling can retrieve the persisted
   `StartupStoreDiagnostic`, cross-check `currentSchemaMajor: 51`,
   `store.storedSchemaMajorVersion: 50`,
   `selectedStrategy: recent-source-v50-released-active`, and an `attempts`
   entry with `name: recent-v50-released-active` and `outcome: success`. Do not
   require snake-case recovery telemetry; the normal-success path does not emit
   that event.
7. Before cloud reconciliation, confirm the device-global V50 preferred-name row
   is absent. After reconciliation, only the signed-in account's server-owned
   preference may reappear. Switch between two non-production accounts and
   verify local rows, pending tombstones, freshness, and diagnostics do not
   cross the account boundary.
8. Confirm all representative queue rows, media references, retry fields,
   scheduler records, goal hints, collection relationships, and true/false
   collection tombstones survive. A V50 tombstone must remain mapped to the
   `isDeleted` column while the active property is `isPendingDeletion`.
9. Force-quit and relaunch. The second launch must select `current-store`, keep
   the reopened data, and show no recovery notice.
10. Create separate fresh V51 queue rows and verify the goal-hint companion in
    distinct foreground- and background-completion paths, plus relaunch,
    successful progress acknowledgement, and cancellation/orphan cleanup. Verify
    a deleted collection emits `is_deleted: true`, ignores delayed inbound
    upserts, and is purged only after the matching cloud acknowledgement.
11. Add the sanitized source/target builds, device/OS, diagnostic outcomes,
    queue survival result, relaunch result, V51 account-partition and
    tombstone/goal-hint result, tester, date, and pass/fail decision to the
    restricted release record.

Any failure blocks wider TestFlight assignment and App Review nomination.
Preserve the device in its failed state for diagnosis; do not uninstall, delete
the store, or count recovery into a fresh library as success. Fix the startup
contract, upload a new candidate, and rerun the complete gate. The diagnostic
meanings and exact V50→V51 expectations are canonical in
[`08-startup-store-recovery.md`](../backend-and-data/08-startup-store-recovery.md#v50v51-account-partition-acceptance).

For future schema bumps, replace the source/target versions and expected recent
plan with the actual released predecessor and candidate, while retaining the
same genuine-store, exact-binary, relaunch, data-survival, privacy, and evidence
requirements.

## Archive and Upload Rules

- One archive represents one source/configuration candidate.
- A changed source file, dependency lockfile, build setting, capability, or
  public client configuration requires a new archive and a new upload.
- A failed local archive consumes no App Store Connect build number.
- If Xcode reports upload success, treat the build as uploaded even while it is
  processing.
- If an upload result is ambiguous, check App Store Connect before retrying. Do
  not create parallel uploads from different tools.
- If App Store Connect rejects a build, fix the cause, create a fresh archive,
  and let Xcode manage the next build number.
- Keep Organizer archives until the beta or release train is complete.

## What CI Enforces

The iOS project guardrails verify that:

- `project.yml` and the generated project have matching version values;
- all embedded products inherit the same marketing version and build baseline;
- automatic signing is not combined with a forced distribution identity;
- CI Release archives remain unsigned and validation-only;
- the generated Merian target bundles the app-owned privacy manifest exactly
  once, with the reviewed collection declarations and required API reasons;
- the final archive contains that manifest at the application-bundle root and
  passes `scripts/validate-ios-privacy-manifest.sh`;
- the final archive rejects every ATS exception or insecure/unresolved Supabase
  origin and records `transport_security: "ats-default"`;
- the local archive preflight requires clean source and production client
  configuration;
- no GitHub Actions workflow contains Apple signing credentials or an App Store
  upload implementation; and
- the retired GitHub TestFlight publisher cannot silently return.

Run the complete local tooling contract with:

```bash
make test-ios-ci-tooling
```

If Organizer produces an IPA for retained release evidence, validate that exact
file using `scripts/validate-ios-exported-ipa.sh` and the version, Xcode-managed
build, source revision, and source fingerprint recorded for the archive. The
validator requires exactly one root app manifest and revalidates its complete
contents. See the
[privacy manifest verification procedure](./16-ios-privacy-manifest.md#verification)
for the command shape.

## Troubleshooting

### Conflicting provisioning settings

If Xcode says a target is automatically signed but Apple Distribution was
manually specified:

1. Open the target's **Signing & Capabilities** tab.
2. Enable **Automatically manage signing**.
3. Select the correct team.
4. In **Build Settings**, clear any target-level `Code Signing Identity`
   override for Release instead of forcing Apple Distribution.
5. Run `make xcodegen` if a generated setting drifted.

### Archive menu is disabled

Select the Merian scheme and a generic physical-device destination. Xcode does
not archive the app for an iOS Simulator destination.

### Dirty checkout is blocked

Commit the intended changes, remove unintended generated/user-state files, and
archive the committed revision. Do not bypass the preflight; provenance from an
uncommitted snapshot cannot be reconstructed reliably.

### Version is already closed in App Store Connect

Start a new marketing-version train in `project.yml`, regenerate the project,
and archive again. Do not change only the local Xcode target field because it
will be overwritten by XcodeGen.

### Build number is rejected

Verify that **Manage version and build number** was enabled and that Organizer
used **TestFlight & App Store**. Check whether another upload is still
processing. Once its state is known, create a new archive and upload through the
same Organizer path; do not introduce a manual counter.

### Upload succeeds but the build is missing

Processing can take time. Check App Store Connect activity and Xcode's
distribution log. Do not immediately rebuild or upload through another tool.

## Release Record

For every external beta or App Review submission, record:

- marketing version and App Store Connect build number;
- source Git SHA;
- CI **iOS Build and Test** run, or for this consolidation beta the exact
  recovery workflow and reviewed TestFlight assessment with original compiled
  revisions, combined focused execution and full change-impact record;
- archive evidence showing `privacy_manifest_valid: true`;
- archive evidence showing `transport_security: "ats-default"`;
- Organizer archive creation date;
- aggregate privacy-report evidence identifier and reconciliation decision;
- App Store privacy-answer and ATT owner/counsel approval status;
- upload/processing result;
- SwiftData source/target schema and genuine-store install-over result when the
  schema or startup plan changed;
- migration device/OS, sanitized selected strategy and normal-open evidence,
  structured attempt when approved diagnostic retrieval was available,
  queue-survival and relaunch results, and new-schema persistence result when
  that gate applied;
- assigned tester groups;
- QA decision; and
- App Review submission result when applicable.

Never include certificates, private keys, provisioning profiles, passwords, or
private API credentials in the release record.

## Ownership Summary

| Concern                                    | Authority                           |
| ------------------------------------------ | ----------------------------------- |
| Marketing version and archive baseline     | `project.yml`                       |
| Generated target settings                  | XcodeGen / `Merian.xcodeproj`       |
| Compile and unit-test assurance            | GitHub Actions                      |
| Validation Release archive                 | GitHub Actions, unsigned only       |
| Distribution signing                       | Xcode automatic signing             |
| Uploaded build number                      | Xcode Organizer / App Store Connect |
| TestFlight groups and App Review promotion | App Store Connect                   |

This separation keeps the high-frequency Xcode workflow familiar while making
sequential build ownership unambiguous.

The V52 provenance candidate also requires the startup runbook's released-V51
install-over and second-launch evidence. V51 sources must select
`recent-source-v51`, migrate through lightweight V51→V52, preserve all saved
state, and reopen as `current-store`; rescue into a fresh store does not pass.
