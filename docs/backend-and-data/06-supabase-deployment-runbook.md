## Prepared hosted recovery observation

The
[hosted recovery observer](../../services/supabase/scripts/private_evidence_observation/README.md)
prepares a manual GitHub Production run independent of the developer Mac. It is
separate from the scheduled aggregate health monitor and does not reconcile,
clear or restart cleanup. A source-bound first dispatch can observe a separately
approved restart for four hours; its sole guardian owns one separately
authorized protective-pause attempt. The restart packet must remove local
protection and appoint this post-observer job as the sole protection sender; it
is not a concurrently running watchdog. Missing evidence or runner/platform loss
is unverified and requires manual recovery; GitHub is not a guaranteed pause
watchdog. The 90-second bound qualifies observation continuity, not
protective-pause latency. Publication, hosted validation and the exact
restart/protection approval remain required. No site promotion or TestFlight
operation is included.

A recovery successor must bind the completed predecessor observation, guardian
and immutable artifacts. The reviewed private attempt/result and no-effect
readback remain separately bound by the local restart operator; checked-in
hashes are attestations, not independent proof of their contents. The first
successor dispatch owns that generation across source SHAs, preventing a
documentation-only commit from creating retry authority. Complete all remote
identity and approval reads before the final drain, within the original
nonadvancing 90-second deadline. No remote read may follow a positive final
drain before the single reserved SQL send. Preserve the transaction-time guard,
the original cutoff, and consumed-attempt evidence when transient activity
rejects execution; do not classify an uncertain worker as drained or retry it.

### Monitor installation and production scope

Installing the observer must not implicitly run database migration, ACL,
secret-synchronization or activation steps. The production scope detector
excludes only the observer module tree, its contract test, the workflow security
test, the cleanup worker README, and the detector plus its regression tests.
These are operational controls, tests and documentation; they are not deployed
Edge or database inputs. Observer workflows and canonical documentation are
already outside the production path list.

All other Supabase paths retain the existing production selection rule. In
particular, migrations, Edge runtime and shared dependencies, configuration,
ordinary operational scripts, and the deployment workflow still select
production execution. The detector checks the complete undeployed source range:
a monitor-only commit cannot hide an earlier undeployed backend change, and a
mixed monitor/runtime range still deploys. Manual deployment remains an explicit
full selection. Source validation, environment protections, exact restart and
protective-pause authority remain unchanged; a no-deployment result is not
permission to restart cleanup.

## November 24 proposed beta source-hold clearance

The local release-candidate proposal sets the History integration source hold
inactive so its final commit can be validated before the release decision. That
flag would permit automatic production deployment after merge; it is not an
approval or a record of completed validation. Keep the candidate off `main`
until the approved merge packet, exact-target release decision and cleanup
pause/drain prerequisites pass. The
[November 24 candidate record](../release-evidence/unified-beta-release-candidate-2026-11-24.md)
defines the proposed scope and distinguishes backend C1/handoff evidence from
separate app activation/distribution acceptance. Earlier held-state descriptions
below record the preceding preparation stage. No activation or deployment is
performed by preparing this proposal.

## Historical November 23 baseline before the clearance candidate

The pre-clearance baseline through `67ae9e327` retained the active
`identification_history_integration_hold`. It included History, Capture and
guarded Gemini work beyond the independently validated PR152 source. Neither
PR152 approval nor its passing jobs qualify this broader source. For that held
source, the automatic release verifier returns `deploy_allowed=false`. The
proposed inactive successor above still requires an exact-source release
decision and every applicable prerequisite before reaching main; feature flags
are not substitutes.

See the
[unified baseline preparation record](../release-evidence/unified-development-baseline-2026-11-23.md)
for source preservation, migration identities, outstanding validation and the
separate PR150 exclusion. No main merge, publication or deployment is performed
by local consolidation.

## Prepared composition release compatibility — November 14

Mixed-media reanalysis is implemented locally behind new default-off composition
gates. Release preparation must bind the migrations, analyze/recovery/upload
routes, result-6 reader14 and native delivery together. Selection enablement is
also required: successful completion atomically makes the new version current.
Old readers refuse affected histories rather than projecting partial media. No
local build or migration replay authorizes deployment or activation. See the
[composition contract](05-api-contracts.md#prepared-shared-toolbar-composition-contract--november-14)
and retained candidate evidence before preparing an exact release request.

## Gemini activation as the final backend release step

Follow the [Gemini activation contract](./22-gemini-generation3-release.md) for
the optional `gemini_activation_release` manual-dispatch input. Verify the exact
compatible Organizer build is available to the intended TestFlight group before
starting. The authorized release includes bounded paid smokes and
revision-fenced protective suspension. Existing production lock, exact-source
controls, mandatory gates, and feature holds remain required. Ordinary
deployments and migrations retain routing. TestFlight availability never
triggers activation.

# Supabase Deployment Runbook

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

Naturebook's long-term Supabase release path is GitHub Actions, while backend
function, RPC, migration, and storage identifiers retain their Merian technical
identity. Local `supabase login` is useful for emergency maintenance, but
production deploys should be repeatable from CI with explicit secrets and
validation.

## Manual read-only migration inspection

The separate
[`Supabase Migration Inspection (Read Only)` workflow](../../.github/workflows/supabase-migration-inspection.yml)
reads only `version` from `supabase_migrations.schema_migrations` in project
`qlarqavoqhkuwzmevrmf`. It uses the existing **Production** environment secrets:
`SUPABASE_DB_URL`, or `SUPABASE_DB_PASSWORD` with `SUPABASE_DB_POOLER_HOST` and
optional pooler-port/database variables. No local database password or new
secret is required. It does not invoke the Supabase CLI or create a temporary
login role.

This manual workflow runs only from `main`, checks out the dispatched SHA, and
validates the fixed project, database, user, port and URL options before
resolving DNS. It requires certificate-verified TLS, one connection and a
read-only transaction with statement/lock/idle limits. A wrong target, missing
existing credential, inaccessible migration table, invalid version or truncated
inventory fails closed with a fixed phase and allowlisted failure category.
Messages, unknown error codes and connection details remain suppressed.

The inspector explicitly trusts the public Supabase Root 2021 CA in
`services/supabase/scripts/certificates/supabase-prod-ca-2021.crt`, retaining
`rejectUnauthorized: true` and the driver's normal hostname verification.
Supabase's
[dashboard certificate link definition](https://github.com/supabase/supabase/blob/master/apps/studio/hooks/custom-content/custom-content.json)
resolves to the
[production certificate](https://supabase-downloads.s3-ap-southeast-1.amazonaws.com/prod/ssl/prod-ca-2021.crt).
The PEM SHA-256 is
`700723581420dd1ac98fd7e9ac529f0ef210eadcaf87fc868a3ad7d114c2f3b7`; the
certificate SHA-256 fingerprint is
`807025AD50D4ED219D2C9C7D299C004F824EB00CF7F65AFEF607D07B72E6CAFA`. This public
trust anchor expires April 26, 2031; it is not a credential and is not fetched
dynamically during inspection. Review certificate rotations against the official
source and rerun the local TLS regression before updating the pin. That
regression generates disposable certificates and proves trusted hostname success
plus untrusted-CA and wrong-hostname rejection using the inspector’s TLS options
directly in the pinned Deno runtime, without hosted access. The Postgres driver
integration is separately source-reviewed; the regression does not establish a
complete Postgres connection or hosted success. Do not disable TLS verification
to make an inspection succeed; correct the connection configuration through the
normal credential controls.

After separately authorized publication and dispatch, its job summary and 14-day
artifact contain only the project, comparison SHA, timestamp, version
lists/counts and differences. Five-digit legacy versions are preserved. A green
inspection means metadata was read successfully; differences remain visible and
do not authorize migration repair, deployment, feature activation or
account-data reads. The comparison uses the workflow's checked-out main commit.
To assess an unpublished candidate, compare its version inventory separately
against the sanitized remote list. Version presence does not prove SQL contents
or deployed function compatibility.

The standalone inspection publication includes the active
`identification_history_integration_hold` in
`services/supabase/release-holds.json`. It blocks the full Supabase production
mutation job while permitting this read-only inspection. Keep that hold active;
removing it requires separate backend release authorization. Do not dispatch the
existing deployment workflow to obtain this report: it has no read-only
inspection mode. Inspection approval does not authorize merging or deploying the
broader History/PR116 candidate.

## Observation analysis history activation hold

Function source/configuration is not excluded from the normal main-branch deploy
workflow. In particular, a `services/supabase/config.toml` change selects the
whole function fleet for deployment. Default-off runtime flags do not constitute
a deployment hold. This draft candidate must not be merged or deployed without
the separately authorized exact-SHA release decision and corresponding controls.
No deployment or hosted activation is authorized by local validation alone.

The prepared public-photo transport and staging ledger do not authorize public
copying. Keep `publication_copy_enabled` false. The ledger's fixed ten-minute
staging deadline also applies after readiness; no publisher may treat that state
as durable public availability. The prepared atomic binding coordinates cleanup
before this deadline; keep `publication_binding_enabled` false. The service-only
erasure endpoint is now prepared behind default-false
`publication_erasure_enabled`, with no schedule. Qualify cleanup first, then
keep its independent gate enabled if admission is rolled back; existing claim
acknowledgements remain usable even when it closes. Keep publication held until
durable allocation, deletion-safe cleanup and public publication invalidation
are wired. Require a verified CDN cache bypass for `publication_media/v1/`,
permanent erasure-marker lifecycle protection, dedicated credential ownership
and authorized nonproduction edge tests after erasure. Origin no-store headers
do not prove cached bytes were revoked. Metadata-bearing and HEIC inputs remain
held; any sanitized derivative requires separate immutable source approval.
Admission must preflight the supported container before provider quota
admission. See the
[prepared storage boundary](05-api-contracts.md#prepared-public-photo-storage-boundary).

The authenticated publication intake is separately held by default-false
`publication_operation_enabled`. Keep it false until the durable
execution/status owner, source preflight, moderated copy/binding and terminal
recovery are wired. HTTP 202 acceptance saves consent only; it does not schedule
or complete public sharing. Preserve accepted receipts and original
quota-address hashes through admission rollback, subject to owner/deletion
fences. Source configuration remains part of normal future main deployment
planning. See the
[intake contract](05-api-contracts.md#prepared-authenticated-publication-operation-intake).

The October 2 reversible-history work is a locally validated backend
preparation, not an activated feature. The three forward migrations beginning
`20261002213257`, `20261002215330`, and `20261002215809` prepare private
storage, deletion/retention protection, and selection transactions. Keep
`internal.observation_history_rollout.enrollment_enabled` and
`selection_enabled` false. The additional `20261003034325` reader migration adds
`reader_enabled`; keep it false as well. Its owner-only RPC and native
protocol-9 adapter are prepared but have no normal app call site. The later
`20261003152940` saved-baseline import adds protocol 9 and
`saved_import_enabled`; keep that gate false until native and authority
consumers are ready. Do not grant API access to the private tables or selection
function to bypass this hold. The fifth preparation migration, `20261003043015`,
adds the unexposed append primitive and default-false `append_enabled`; keep
that gate false too. Its canonical builder accepts only description evidence. It
neither settles funding nor constitutes protected media delivery. The immutable
first-selection permission defaults false and is not a migration enrollment
rule. A future new-observation admission owner must prove creation eligibility
before setting it at history insertion.

The sixth migration, `20261003051251`, prepares private evidence receipts and an
erasure outbox with default-false `media_enabled` and `media_reader_enabled`.
Keep both false. The protocol-8 read adapter and media endpoint source are
prepared below; there is no deployed route or cleanup schedule. Description
append still rejects media. Before activation, bind ready receipts to a
versioned result manifest, connect owner delivery and admitted intent cleanup,
and integrate explicit observation/account erasure completion. The separate
bucket must pass the
[credential and lifecycle audit](13-server-credentials-and-database-release-safety.md#prepared-history-evidence-credentials).
Empty erasure markers must survive forever under the dedicated
conditional-writer contract; this is not platform-enforced Object Lock. Require
a real authorized nonproduction R2 race/HEAD/read-expiry test. No private bucket
was provisioned or hosted policy verified in local validation.

The later audio-cohort checkpoint `20261007154709` adds
`prepared_audio_evidence_enabled`, also default false. Keep it closed. The
separate binary upload endpoint and gated audio execution are now prepared;
neither is deployed or activated. `20261007171421` adds the independent false
`audio_analysis_enabled` gate. Keep it closed until native reader 10, mutation
RPC compatibility and durable audio production/delivery are accepted. Existing
photo replay remains unchanged. The shared private-erasure worker can retire
matching expired unbound audio receipts while retaining their
cohort/object/deadline; this adds no schedule. Future audio activation requires
coordinated binary validation, provider profile, native persistence and reader
compatibility plus the same storage/erasure qualification. See the
[audio cohort contract](05-api-contracts.md#prepared-audio-cohort-rpcs).

The seventh migration, `20261003054717`, prepares description-only funded child
intents. Keep `admission_enabled` and `dispatch_enabled` false. Its private
admission, one-time dispatch accounting, immutable draft, atomic completion and
terminal release share the existing credit settlement owner. Gated authenticated
provider orchestration, ready-media binding and bounded completion recovery are
now prepared below; no route or schedule is deployed. Before activation require
qualified ambiguous-execution handling, native delivery, analytics that
distinguishes child analysis IDs from observation IDs, and all existing
compatibility/deletion gates. The new guards on legacy ingestion, quota, usage
reporting and scan insertion must ship with the private lifecycle; never roll
them back independently while intents or retired child IDs exist.

The eighth migration, `20261003063309`, binds ready private still photos to V2
analysis intents and results, with `protected_analysis_enabled` default false.
Keep it false along with all previous gates. Private V2 completion, pinning and
terminal/unbound cleanup and gated authenticated provider materialization/result
safety/completion recovery are now prepared. Native delivery and cleanup
scheduling remain outstanding. Protocol 7 rejects whole V2 histories after
authorization. Require coordinated protocol-8 native
reader/decoder/persistence/media resolution and real storage evidence before V2
production use; never enable V2 merely because the older reader gate is ready.
Audio/video binding remains separate work, and no public Identify/media DTO
changes here.

The ninth migration, `20261003070545`, adds protocol-8 mixed owner reads and the
service-only completed-photo resolver. `resolve-history-photo` authenticates and
returns short-lived no-store tickets; native V2 admission and ephemeral photo
loading are prepared. Keep both reader gates false. No bucket or route has been
deployed. Require real private-bucket, signed-URL expiry, erasure and native
presentation evidence before activation. Do not grant direct client receipt
access or route these photos through public media caches.

The tenth history migration, `20261003074429`, prepares authenticated analysis
orchestration and bounded completion recovery. Keep `orchestration_enabled`
false alongside all earlier gates. Source routes `analyze-observation` and
`recover-observation-analyses` are not deployed or scheduled. Require actual
private-bucket evidence, qualified handling of ambiguous provider execution,
moderation-policy integration, verified enrollment and native callers before
activation. Never substitute an expired work claim for proof of provider
failure. See the
[worker contract](05-api-contracts.md#prepared-child-analysis-orchestration-and-recovery).

The
[V55 native storage foundation](04-database-schema.md#native-analysis-history-storage-and-v55)
adds private child storage and preserves existing projections during upgrade. It
does not relax these gates. A separate prepared account-bound reader/admission
service can append only to already-enrolled local observations and leaves
selection/review state untouched. Verified enrollment/backfill, canonical
completion producers, protected media and normal sync scheduling remain
required.

Any separately authorized backend rollout must validate the exact candidate SHA,
apply the migrations with gates closed, and deploy the matching `delete-scan`
handler before any future enrollment. This is preparation order, not permission
to deploy or an activation procedure. No deployment or activation evidence is
recorded for this slice. Deletion requests without `includesHistory: true` must
keep receiving `409 legacy_observation_delete_requires_upgrade` for enrolled
observations before tombstone or media work; rollback must preserve that refusal
and retention exclusion wherever history exists.

Explicit history deletion ships as migration
`20270101161525_delete_finished_scan_with_history.sql` and then the matching
`delete-scan` bundle; the bundle calls `request_observation_deletion`, which the
migration creates. Deploy both before, or together with, an app that sends the
field. An app that reaches an older server stays correct but keeps the deletion
queued until the server part arrives. No deployment of this pair is recorded
here. Removing the private evidence copies from storage still waits for
`private_evidence_erasure_enabled`.

Activation requires the complete
[RFC acceptance matrix](../rfcs/reversible-reanalysis-and-identification-history-2026-10-02.md),
including safe current-selection-preserving backfill; strict result/evidence
producers; child ingestion/replay/media deletion fences; native history
migration, account-scoped sync, retention exclusion and legacy-task quarantine;
explicit versioned deletion; revision-ordered authority/credit reconciliation;
protected history media; pinned public identification and immutable chat
admission; and the account-deletion scientific allowlist materialized before
private history clears. The current app may already delete its local original
during replacement, so the server refusal alone does not satisfy compatibility.
Native source now holds the exact server refusal durably, quarantines unknown
legacy provenance, and pages past held tasks with a bounded continuation. New
requests carry local account/origin metadata and dispatch under a matching
account lease. These safeguards do not identify old task owners/origins, restore
local history, or reconcile held intent.

The
[verification matrix](../development-guides/08-testing-strategy.md#observation-analysis-history-preparation)
records the implemented checks and remaining concurrency/device scenarios.
Candidate success does not establish historical recovery, hosted behavior, or
feature readiness. Any future rollback must stop new work without dropping
retained results, resetting selection revisions, or replaying old choices.

## OpenAI photo adapter deployment order

Deploy the source-enabled `openai_photo_v1` adapter while the identification
catalog still assigns Gemini. Confirm the exact-SHA Function deployment before
merging any migration that assigns `multimodal_photo_v1` to OpenAI. The ordinary
workflow pushes migrations before Function deployment; combining first-time
adapter enablement and assignment activation would expose the new assignment to
an older disabled Function bundle.

Migration `20260928165412_activate_openai_beta_photo_identification.sql` is the
second deployment. It changes only still-photo assignments, preserving quota
policy keys, native moderation, original-attempt recovery, result readers, and
separate audio/video/text assignments. The subsequent correction migration
`20260928183305_defer_openai_consent_during_beta.sql` defers OpenAI-specific
collection and enforcement for every beta account, regardless of historical
OpenAI choices. Ordinary required consent remains authoritative. No consent
receipts are created, deleted, or rewritten. The matching native build hides
OpenAI permission controls and makes owned legacy pauses explicitly retryable;
older binaries retain local checks until updated. Provider credentials never
select a route. The
[photo rollout](../rfcs/identification-openai-photo-rollout-2026-09-28.md)
records the beta scope and remaining source/runtime evidence. This staged
adapter release alone makes no OpenAI identification request. After the second
deployment, retain the exact SHA, target, successful deployment and catalog
evidence. For rollback, use a reviewed forward migration restoring only photo
rows to `gemini` / `gemini_baseline_v1` / `google_gemini`, NULL provider model
and identification minimum 0; preserve quota keys, stored attempts and V2
readers. Never reinterpret an already committed OpenAI attempt or automatically
resubmit it to Gemini. The
[beta activation record](../release-evidence/openai-beta-photo-activation-2026-09-28.md)
preserves the original deployment evidence; the
[beta consent correction](../incidents/2026-09-beta-openai-consent-gate.md)
records the superseding policy and its validation/deployment status. Before a
public consent rollout, pair enforcement with a direct **Review permission**
action on every relevant alert and return to the same saved scan for explicit
retry. Do not re-enable only the server gate.

## OpenAI confidence prompt activation

The owner-authorized 30 September activation switches the existing production
photo builder to `openai_identify_vision_confidence_v1`. It uses the completed
assessment request without changing model/settings, response shape, moderation,
provider assignment, saved scores or 0.95/0.60 display bands. No migration or
secret update is required for the switch. The confidence evaluation binding
remains excluded from production admission. See the
[activation record](../release-evidence/openai-confidence-activation-2026-09-30.md)
for the exact source, target, reader evidence, checks and deployment result.

Ship through the ordinary exact-SHA candidate and Production workflow. The
updated reader recognizes this prompt; old readers may show Needs review. A
rollback is a reviewed forward source change restoring the observed-traits
selector/request transformation followed by the same workflow. Keep reader
support, historical provenance and saved scores intact; never resubmit completed
observations or change badge cutoffs as part of rollback.

## Dormant primary identification foundation

The source preparation for explicit primary resolution is not a provider
activation. Apply `20260929144441_prepare_primary_identification_resolution.sql`
before deploying a bundle that selects `primary_identification` from scans and
ingestion jobs. Use the ordinary approved exact-SHA candidate/deployment path;
local validation does not authorize a hosted mutation. Retain the migration and
bundle receipts together. The shared runtime change also regenerates
identification and Field Chat bundle digests through their checked-in
generators.

This migration leaves current bindings, models, consent policy, saved attempts
and confidence interpretation unchanged. It recognizes protocol 5, which the
prepared native reader now advertises after the consumer implementation. Deploy
the additive migrations and compatible Edge bundle before distributing that
native build: a backend that only recognizes protocol 4 can reject its requests.
Verify the signed upgrade from the previous released app, including launch and
saved observations, before distribution.

The reserved schema `merian_identify_primary_v1` still has no admitted producer.
Consumer and reader support does not qualify a model profile. A future producer
needs its own closed minimum-5 tuple, a separately qualified model profile and
explicit activation authorization. Existing Gemini/minimum-0 and
OpenAI/minimum-4 assignments continue to serve capability-5 readers.

An additive dormant rollback retains the new columns and guards; it does not
drop or rewrite stored answers. Once a future producer emits explicit results,
keep their compatibility readers and immutable backups even if fresh assignment
is rolled back. See the
[slice acceptance plan](../rfcs/identification-primary-resolution-contract-2026-09-29.md)
for the reader-readiness evidence and remaining producer qualification work.

## Legacy Location-Label Repair

If a scan has exact coordinates but no `semantic_location`, changing an Explore
post’s `location_sharing` cannot produce a label. Preview a targeted repair
with:

```bash
SCAN_ID=<scan-uuid> DRY_RUN=true deno run --allow-net --allow-env \
  services/supabase/scripts/retroactive_geocoding.ts
```

Remove `DRY_RUN=true` to write the resolved label. Omit `SCAN_ID` for the
resumable, paginated full backfill. The script requires `SUPABASE_URL` and a
server key resolved from `SUPABASE_SERVER_API_KEY`, deploy-synchronized
`MERIAN_SUPABASE_SERVER_API_KEY`, platform `SUPABASE_SECRET_KEYS`, the singular
`SUPABASE_SECRET_KEY` local/manual fallback, or the migration-only
`SUPABASE_SERVICE_ROLE_KEY` fallback. It rate-limits Nominatim requests and
updates only scans that have exact coordinates and a missing semantic location.
Existing database triggers sanitize the scan label and reproject every linked
Explore post while preserving its saved post-level location-sharing choice.

## Prepared Gemini photo return

The
[3 October candidate](../rfcs/identification-gemini-photo-return-2026-10-03.md)
restores only still-photo catalog assignments to the existing Gemini tier
policy. It does not rewrite attempts or stored results. Require explicit
operation/production-target authorization, exact-SHA candidate validation and
the protected Production workflow. Verify the expected source tuple before
application; verify new Gemini admission and old OpenAI replay afterward.
Exclude unrelated uncommitted scan-history migrations. Recovery is a separately
reviewed forward assignment change; preserve both readers and all historical
evidence.

## Production Path

> **Active release evidence gate (2026-07-28):** DwC-A is hidden in Release iOS
> and authoritatively disabled in PostgreSQL for the initial launch. Processing
> cron is stopped, capabilities are revoked, and archive cleanup remains active.
> Base promotion remains blocked until the exact-SHA fresh-catalog, complete-CI,
> and public-web/scan-finalization production-smoke criteria in
> [`14-dwca-and-public-web-release-hold-2026-07-27.md`](./14-dwca-and-public-web-release-hold-2026-07-27.md)
> are complete. Default-off export isolation narrows runtime scope; it does not
> waive catalog or application evidence for objects that remain deployed.

Every `main` push runs `.github/workflows/deploy.yml`. Its validation resolver
first looks for the latest standalone, manually dispatched **Supabase Candidate
Validation** run for the exact source SHA in this repository. It reuses that
result only when the run and its latest attempt succeeded within 24 hours, all
three expected jobs and every named validation step actually passed, and both
same-attempt C1/handoff evidence artifacts remain available with matching GitHub
provenance and digests. PR, fork, different-SHA, skipped, failed, stale,
incomplete, expired and ambiguous evidence cannot qualify. A newer failed
attempt prevents reuse of an older green result. A concurrent rerun invalidates
the inspected attempt. Evidence inspection uses read-only GitHub access outside
Production and never downloads or executes artifact contents.

The resolver re-lists runs and rechecks the latest attempt before deciding.
These are bounded snapshots, not an atomic scheduling lock; a run started after
the final observation cannot be detected by that decision.

An observed active same-SHA standalone run stops the deployment prerequisite
instead of starting duplicate validation; allow that run to finish before an
authorized retry. Missing or unverifiable evidence runs the complete existing
reusable gate. The final candidate-validation job requires either verified reuse
with the fresh gate skipped, or successful fresh validation; resolver failures
and cancelled/skipped fresh gates cannot authorize production. This changes no
release approval, current-main check, source hold, production lock, migration
control or live smoke requirement. The first commit containing this resolver
must itself be validated before reuse can apply. Optional PRs still receive
candidate checks and manual validation dispatch remains available. The normal
development flow is commit, push to main, and wait for the exact-SHA checks; no
PR or pre-push check is required. See the
[direct-main policy](../release-evidence/README.md#direct-main-development-policy--september-22-2026).

The production-scope, release-hold and deploy jobs explicitly use `!cancelled()`
with successful prerequisite results and their existing output gates. This
permits the intentional fresh-validation skip after verified reuse without
inheriting GitHub Actions' default ancestor-skip behavior. Failed, skipped or
cancelled prerequisite gates still prevent deployment. A successful workflow
conclusion alone is not deployment evidence: the exact candidate's actual
`deploy` job must complete successfully.

After successful validation, a read-only production-scope job resolves the last
successful actual `deploy` job and compares that ancestor SHA with the current
candidate. `PRODUCTION_SOURCE_PATHS` in `deploy.yml` owns the production path
inventory: backend/deployment-support paths, generated inference DTOs,
`SupabaseManager`, `MerianNetworkClient`, `PinnedNetworkTransport`, extracted
Auth owners, and Core Security. The complete Git diff includes deletions and
both sides of renames without GitHub's path-filter limit. A docs-only candidate
with no undeployed production inputs skips the hold and Production jobs; if a
previous backend push is still undeployed, the newer commit includes that work.
An unavailable or unsafe baseline blocks automatic production selection. Use an
explicitly authorized manual deployment to establish a baseline; manual dispatch
selects full production scope.

Candidate Validation retains the pinned tools, full source/type/tooling tests,
fresh disposable migration replay, every catalog and Edge/concurrency test,
lint, and advisors. `deploy.yml` requires that successful same-SHA result and
does not repeat those checks. The validation workflow has no Production secrets,
migration push, Function deployment, or production smoke. Do not dispatch
`deploy.yml` merely to obtain candidate evidence; dispatch
`supabase-candidate-validation.yml` for validation alone.

An in-scope candidate first verifies its exact workflow SHA, main ref, and clean
checkout outside Production. If it is an ancestor of a newer `origin/main`, the
workflow reports `release_status=superseded` and `deploy_allowed=false`, then
skips hold evaluation and Production as a successful no-op. A diverged,
mismatched, or dirty candidate still fails closed. Only the current main head
evaluates the checked-in source hold. A valid active hold yields `held` and
`deploy_allowed=false`; malformed holds fail closed. Only a clear hold allows
the `deploy` job into Production. That job pins and clean-checks the exact
current-main SHA and runs `--mode automatic-release` with read-only
`MERIAN_GITHUB_RELEASE_AUDIT_TOKEN` before using Supabase credentials. The
verifier requires protected main, direct pushes without mandatory PRs or
pre-push status checks, administrator enforcement, no force pushes/deletions,
and automatic environment policy. `Production` and `Release Evidence` retain
protected-branches-only restrictions with no required reviewers, wait timers, or
custom approval gates. The production concurrency lock applies only to the
mutation job, so validation-only pushes do not replace pending production work.
Scheduled health monitors are unchanged.

The locally approved October 13 history integration candidate adds active
`identification_history_integration_hold` in
`services/supabase/release-holds.json`. It holds the entire Supabase production
job, including unrelated releases, without changing the inactive Field Chat
exception. It is not yet published or installed on main. The
[approved integration plan](../rfcs/client-prepared-media-approved-local-plan-2026-10-13.md)
requires a separate exact-SHA/target release decision before clearing this hold;
activation flags do not replace it. Older running jobs and external deployment
integrations require their own verification before any later merge decision.

The Field Chat source hold is inactive under the owner-authorized beta decision
linked above. The unfinished full-release checklist remains an owner obligation;
it is not a machine-enforced backend hold or an automatic expiry. Ordinary
subsequent commits require automated validation rather than fresh
`MERIAN_PRODUCTION_RELEASE_CLEARANCE_JSON` records. Optional audit tooling still
downloads each uniquely assigned artifact, recomputes the archive digest, and
verifies exact-SHA provenance; a digest proves retained bytes, not the issuing
authority. Green held/skipped runs are not production deployment evidence.

### Primary identification accounting release order

Apply `20260927230801_account_identification_invocations.sql` before releasing
the primary multimodal bundle that calls `commit_identification_invocation` and
`complete_identification_invocation`. Candidate evidence must include the
invocation catalog and concurrency tests, migration replay, and existing
privilege and account lifecycle catalogs. This migration creates private
accounting state, an effective OpenAI photo tariff, and a bounded minute cron;
it does not activate OpenAI or change the app's provider assignments.

After an authorized deployment, verify both service-only RPC signatures and
`reconcile_identification_usage` cron registration. Reports that fail leave a
pending witness; after five minutes it becomes an unknown, unpriced event.
Monitor `identification_usage_report_unavailable` and unknown-event counts.
Missing usage is not zero cost. OpenAI dispatch requires an effective reviewed
tariff, while actual pricing also requires compatible returned native counters.

For a bundle rollback, keep the forward migration and reconciler. Older bundles
omit the new accounting marker and retain the legacy successful-scan writer;
already marked scans and pending witnesses keep their original owner. Do not
remove accounting rows or rewrite historical prices as a rollback step. Follow
the normal exact-SHA authorization and release controls; this source change
provides no deployment or provider-activation authorization. See the
[accounting contract](./04-database-schema.md#primary-identification-attempt-accounting).

### Function deployment bundling

The graph-selected deployment helper retains local Docker bundling and one job
(`MERIAN_FUNCTION_DEPLOY_JOBS=1`). CLI `2.109.1` rejects parallel jobs with
local bundling. Its API upload omits the shared lock referenced by each
Function's `deno.json`, so `--use-api` is not a substitute for this frozen local
graph.

Before bundling, `prepare_function_bundler_image.sh` verifies the CLI pin and
Docker availability, then reuses the cached `edge-runtime:v1.74.2` image or
pulls that same tag from Supabase's ECR, GHCR, and Docker Hub mirrors in order.
A successful fallback is tagged as the CLI's canonical ECR image. Missing
Docker, version drift, retagging errors, or failure of every mirror stops the
rollout before any Function deploy command. Batch selection, compatibility
order, isolated retries, exact-SHA checks, and post-deploy probes remain
required. When upgrading the CLI, review its bundler image pin with this helper.

### Reviewed out-of-order migration recovery

The production push first runs `scripts/plan_database_migration_push.ts` against
read-only migration-version metadata. Ordinary forward migrations use the normal
push. Two digest-pinned recoveries are reviewed:

- The missing `20260927220537_hide_reported_explore_posts.sql` when the remote
  tip is exactly `20260927230801_account_identification_invocations.sql`.
- The eight observation-history migrations from `20261002213257` through
  `20261003063309` when the remote tip is exactly
  `20261003063950_restore_gemini_beta_photo_identification.sql`. Successful
  [deployment #1860](https://github.com/emreerdener/merian/actions/runs/37105971469)
  applied that Gemini migration before the earlier history migrations merged.
  [Deployment #1861](https://github.com/emreerdener/merian/actions/runs/37237878028)
  passed candidate validation but rejected those unreviewed gaps. This recovery
  changes no historical SQL and leaves the history rollout switches closed.

The planner verifies every reviewed candidate SQL file name and SHA-256 digest,
including the file corresponding to the remote tip, before allowing
`--include-all`. Remote metadata supplies versions, not deployed SQL bytes. An
interrupted recovery may resume only after a contiguous earliest prefix of the
reviewed migrations was applied; the remaining gaps must be the ordered suffix.
Every file in the approved set must still match. Remote-only versions, duplicate
or malformed history, another gap, a later remote tip with gaps still open, or
changed recovery SQL fail closed. An already-recovered database returns to
normal push behavior. No migration is renamed and no history entry is repaired.

Failures report a closed reason code such as `unreviewed_history_gap` or
`reviewed_content_changed`. Unexpected connection/runtime errors remain
`database_or_runtime_failure`; raw exception messages, causes, connection URLs,
and credentials are never emitted. Candidate success cannot detect every
production migration-history divergence.

The workflow runs `db push --dry-run` with the selected mode before applying it,
under the existing Production concurrency lock and exact-current-main controls.
`test_migration_recovery_replay.sh` independently reconstructs both reviewed
histories in private disposable databases, verifies that ordinary push refuses
the gaps, applies the approved recovery, and checks normal mode afterward. The
Explore scenario runs report-visibility, invocation-accounting, and privileged
routine catalogs. Its `run_recovery_catalogs.py` wrapper verifies the generated
local project, Unix Docker endpoint, fixed recovery port, and immutable running
container identity before changing only that disposable database's
`reconcile_identification_usage` cron job. It records the exact job and active
state, suspends it, verifies suspension and no unfinished cron run, and restores
and verifies the original state in `finally`, including fixture failure, before
database cleanup. This prevents background accounting writes from racing the
accounting fixture's test-trigger DDL; direct reconciler calls and all three
catalogs remain required. An unknown or busy job fails before fixtures, without
cancelling it. The history scenario runs Gemini assignment, history, reader,
append, evidence, funding, protected-analysis, and privileged-routine catalogs
to prove the delayed order preserves the deployed photo policy and closed
rollout defaults. Candidate Validation runs both regressions in addition to
normal chronological replay and the complete catalog suite.

A superseded candidate skips deployment at the source hold gate; use the newest
validated candidate instead of retrying an older SHA. If main advances after
that gate, the separate current-main check under the production lock still fails
closed. A successful superseded no-op never advances the deployed baseline,
which is derived only from an actual successful `deploy` job. A green candidate
or a checked-in recovery does not establish production application. Production
execution still requires the normal release authorization and post-deploy
checks.

### Scan admission preview release order

Migration `20260809155517_add_scan_admission_preview.sql` must reach the target
database before any iOS build that calls
`get_my_scan_admission_preview(boolean)` is distributed. Disposable candidate
validation must prove the exact signature, caller-bound `auth.uid()` behavior,
single-row decision shape, `authenticated`-only execute grant,
privileged-routine allowlist entry, and the absence of any quota reservation or
counter mutation. Production release evidence must then show the migration
applied before the iOS binary is promoted; never treat an iOS fallback as
permission to reverse this order.

The client request itself is deliberately shorter than the database function's
five-second statement limit: an exact-route bridge over the shared certificate-
pinned Supabase session applies a two-second request and wall-clock deadline, no
wait for connectivity, no cache, and no PostgREST retry. Only classified URL
transport failure plus current local eligibility may select queue-only, and that
route creates no foreground provider attempt. Missing/malformed data,
authentication/TLS and server failures, and valid plan/quota denials remain
fail-closed. Queue replay must still pass the authoritative
`reserve_ai_quota(...)` transaction before provider dispatch.

Candidate validation is the required place to prove these source, migration,
documentation, and protected-test contracts without production access. A failed
candidate readiness summary means the SHA is not releasable; it does not imply
that the production environment, production secrets, or production data were
used. Those remain confined to the later Production job after a successful
reusable candidate gate.

The deploy workflow is a backend production gate only. It must not wait for the
iOS simulator startup-safety lane, and the iOS lane must not be treated as proof
that Supabase migrations or Edge Functions deployed. The deployment and iOS
guardrail workflows write a **Workflow context** summary that shows purpose,
trigger, commit, attempt, and changed-file categories so an operator can quickly
tell whether a visible failure belongs to backend deployment, iOS startup
safety, or another independent check. Large commits render at most 100
changed-file bullets and then append a truncation marker.
`test-ci-run-summary.sh` locks that behavior without an early-closing pipeline,
because `set -o pipefail` would otherwise turn an expected SIGPIPE into exit 141
before validation or deployment begins.

The workflow separates validation from mutation. Steps 5–8 below are proven by
the verified exact-SHA standalone run or run in the fresh reusable Candidate
Validation job before production scope, source holds, or Production access. The
Production job consumes that exact-SHA result and performs only setup, live
controls, planning, mutation, and runtime verification. The combined pipeline
retains these checks:

1. Writes the workflow context summary and exercises its large-change regression
   test.
2. Uses every third-party action by an immutable reviewed 40-character commit
   SHA, under explicit workflow-level `contents: read` permission. Checkout
   retains the full history required by cumulative deployment planning but sets
   `persist-credentials: false`, leaving Git credential-free; the later GitHub
   API lookup receives its read token only through that step's explicit
   `GITHUB_TOKEN`. `_tests/workflowSecurity.test.ts` enforces those pins and
   permissions across every checked-in workflow, rejects job-scoped secret
   references, and limits `contents: write` to the taxonomy checklist's isolated
   follow-up job. The import job itself remains `contents: read` and passes only
   a one-day artifact to its writer. iOS distribution runs through Xcode
   Organizer and requests no repository write access.
3. Installs the exact reviewed Deno `2.9.4` runtime and Supabase CLI `2.109.1`,
   then executes the repository pin guard before any config parse or mutation.
   The repository-local Deno setup action retries the immutable installer at
   most three times for transient GitHub release-download failures, verifies the
   exact runtime, and fails closed after the final attempt.
4. Fails fast if required deployment, RevenueCat, DwC-A pseudonym, or dedicated
   R2 Object Read credentials are missing; if either webhook credential is
   shorter than 32 characters; if the DwC-A key is invalid Base64 or decodes
   below 32 bytes; or if an explicitly configured AI quota HMAC override is
   shorter than 32 characters.
5. Validates whole-tree formatting and TypeScript lint across both Edge
   Functions and `services/supabase/scripts`, then runs the discovery-based
   complete tooling gate. That gate type-checks every standard script, runs
   every `*_test.ts` (including ghost-user audit and cleanup), exercises the
   isolated executable Identify response contract, checks the exact generated
   Swift nested/coding-key/decoder block across the complete iOS source graph,
   runs deployed runtime-contract tests, and syntax-checks/tests shell tooling.
   Deployment/provider secrets are scoped only to the individual steps that
   consume them; they are not job-wide environment values and are never
   persisted through `GITHUB_ENV`.
6. Confirms exact set parity between function entrypoints and
   `[functions.<name>]` entries, then verifies every function has a current
   generated local `deno.json`, only approved aliased runtime imports, and a
   graph fully represented by the shared frozen `dependencies.lock`; finally it
   type-checks all entrypoints with the exact local config Supabase will
   discover.
7. Runs focused workflow-policy, shared-helper, AI quota, RevenueCat webhook,
   DwC-A claim/stream/idempotency, and static migration-contract tests in
   addition to the complete tooling gate. The migration execution contract
   enumerates every SQL migration and rejects direct or dynamic
   pipeline-incompatible concurrent index DDL plus schema-qualified `SUBSTRING`
   calls that use the unqualified `FROM`, `FOR`, or `SIMILAR` expression forms,
   as well as schema-qualified `EXTRACT(field FROM source)` expressions. The
   public-schema contract rejects transaction controls in new files, requires
   effective RLS, and locks final grants/default ACLs plus bounded user-FK index
   behavior. The species-count contract separately preserves its immutable
   historical `BEGIN → LOCK TABLE → final trigger → COMMIT` cutover ordering.
   Source-inspection tests receive explicit read grants because Deno does not
   grant `readTextFile` access merely because a source is in the import graph.
8. In the reusable Candidate Validation job, starts a disposable local Postgres
   instance, applies all pending migrations, and discovers every
   `services/supabase/tests/*.sql` pgTAP fixture through
   `test_database_catalogs.sh`. An empty fixture directory or any failed catalog
   test blocks deployment; there is no curated SQL allowlist to forget when a
   new security contract is added. It then invokes the checked-in recursive
   `deno task test` with an explicit database URL, so route-local tests cannot
   be omitted by a curated CI list and database-backed tests cannot silently
   skip. While that database is still running, it executes `db lint` for the
   `public` and `internal` schemas plus both security and performance advisors;
   lint warnings fail the job, advisor warnings remain visible as reviewed
   historical debt, and advisor errors fail the job. Warning-level advisor
   blocking requires an explicit baseline so existing debt cannot strand a
   deployment. The workflow-security contract reads the exact Deno task
   definition, rejects a filtered or non-recursive complete task, and requires
   disposable database startup, all discovered catalogs, the complete Edge
   suite, lint, and both advisors to finish before deployment planning,
   migration push, or Function deployment.
9. Builds an affected-function deployment plan across the cumulative Git range
   from the most recent successful production `deploy` job SHA through the
   current exact SHA—not merely the triggering commit or newest green workflow.
   A sole `completed/skipped` deploy job is conclusive nondeployment regardless
   of why it was skipped, so the resolver ignores that run and continues to
   older workflow history. A missing or duplicate deploy job, an incomplete job,
   or any other conclusion makes the baseline unavailable. The baseline must be
   a 40-character hexadecimal SHA and an ancestor of the current revision.
   Manual dispatch, no actual deployment in bounded history, a lookup error, or
   an unsafe Git relationship selects the full fleet and enables every predeploy
   fence. The workflow token has only `actions: read` plus `contents: read`,
   which is sufficient to list prior workflow runs and their jobs without
   granting write access. The lookup has explicit request-deadline,
   response-size, retry, ten-page, and 50-job-inspection bounds; exhausting a
   bound falls back to the same full plan. Therefore green held/skipped runs
   cannot become deployment baselines, and a fixture-only follow-up after one or
   more failed or held runs still deploys every pending runtime change.
10. Prepares a Postgres connection string for database migrations without
    calling `supabase link`. The workflow prefers a full `SUPABASE_DB_URL`, but
    can also construct a session-pooler URL from `SUPABASE_DB_POOLER_HOST` plus
    `SUPABASE_DB_PASSWORD`. Before any database write, independent compatibility
    flags predeploy the fail-closed scan-recovery consumers when their migration
    pair is pending and predeploy `merge-ghost-profile` plus
    `reconcile-ghost-profile-merges` whenever a Ghost merge migration or either
    Function changed since the last successful actual deploy. Manual dispatch
    and an unsafe or unavailable baseline enable both predeploy fences. Before
    either fence can mutate production, the exact workflow SHA must pass the
    fresh disposable database replay, every catalog test, the complete Edge
    suite (including the two-session Ghost merge schedules), strict database
    lint, and both advisors in the required same-SHA Candidate Validation job.
    No hosted staging project or manual SHA attestation is required.
11. Runs a read-only production `pg_proc.proacl`, `has_function_privilege()`,
    search-path, owner, allowlist, and default-privilege report before any
    database write.
12. Pushes database migrations with `supabase db push --db-url`.
13. Re-runs the production catalog audit in enforcement mode and stops the
    release if any privileged-routine invariant fails.
14. Synchronizes the reviewed `AI_QUOTA_IP_HASH_SECRET` override when present;
    otherwise the functions use a built-in server-only Supabase key.
    Synchronizes the required paid Gemini key. When configured, synchronizes the
    optional `NATUREBOOK_OPENAI_API_KEY` through its isolated env-backed CLI
    template. OpenAI synchronization verifies the exact stored SHA-256 digest
    before Function deployment; a failed write or verification blocks the
    release. Missing OpenAI configuration skips this step without deleting an
    existing runtime key. This does not activate the dormant provider.
15. Synchronizes all three required RevenueCat credentials from the GitHub
    `Production` environment to Supabase Edge secrets.
16. Synchronizes the required version-1 DwC-A pseudonym HMAC key from the GitHub
    `Production` environment to Supabase Edge secrets.
17. Synchronizes required bucket-scoped R2 Object Read credentials and the
    optional R2 event-ingress secret to Supabase Edge.
18. Resolves a callable production server key plus every real public project key
    through the Management API and masks the selected server value.
19. Synchronizes that exact selected key into the non-reserved
    `MERIAN_SUPABASE_SERVER_API_KEY` Edge fallback. This closes a management
    plane/runtime provisioning gap without changing request transport or trying
    to overwrite a reserved built-in.
20. Reads the stored secret's SHA-256 digest through the pinned CLI and compares
    it with the exact selected key locally. A missing, duplicate, malformed, or
    mismatched digest stops the release without printing the key or digest.
21. Deploys the planned functions in bounded batches. A failed batch is retried
    function-by-function, so a transient graph failure cannot restart the whole
    fleet deployment.
22. Requires every public key to receive `401` from Community Taxonomy status
    before the propagation-aware, format-aware positive suite smoke-tests
    internal functions and PostgREST RPCs, including scan-media health, one-item
    Explore direct-origin reconciliation, and a dry-run bounded GBIF import.
    Positive requests make at most six attempts for transient deployment
    statuses. Final Function failures report endpoint, status, and only whether
    the fixed `X-Merian-Handler: 1` marker was present. Final Data API failures
    are classified separately as PostgREST/RPC diagnostics and do not expect a
    Function marker. Response bodies and request-ID values remain withheld; no
    variable header value is printed. Every production smoke `curl` has explicit
    connect and whole-request timeouts plus `--max-filesize 1048576`; an
    oversized response fails closed without printing its body.
23. Runs the aggregate Ghost profile merge health audit after the production
    smoke suite. The read-only, single-connection query reports only counts and
    ages for recent prepared receipts, pending Auth cleanup, and missing or
    misdirected destination RevenueCat queues. A warning fails the deployment
    workflow after mutation so the release cannot be declared healthy while an
    invariant is degraded; the scheduled monitor continues the same audit every
    15 minutes. That scheduled workflow may check out `main` before a blocked
    migration is deployed, so its read-only destination comparison mirrors the
    canonical helper's immutable uppercase-UUID expression inline and remains
    compatible with the immediately preceding production catalog.

Local and CI database rebuilds use the exact reviewed Supabase CLI `2.109.1`.
The CLI owns migration transaction and history boundaries. Its normal apply path
wraps pipeline-compatible statements with the history insert, while
pipeline-incompatible statements and immutable historical boundary artifacts can
require standalone handling. New migrations must not add top-level transaction
controls because an embedded commit can split schema state from migration
history. Top-level timeout guards use session `SET` plus matching `RESET`, not
`SET LOCAL`, so they remain effective during fresh replay. Historical applied
files that contain explicit controls remain immutable compatibility artifacts,
not future examples.

The deploy workflow, database catalog gate, and mutation-capable Supabase Make
targets run `require_supabase_cli_version.sh` before config parsing or mutation.
An exact-pin failure is a toolchain failure: install/switch to `2.109.1`; never
rewrite the checked-in `[local_smtp]` section to accommodate an older parser.

Checked-in migrations may not contain `CREATE INDEX CONCURRENTLY`,
`DROP INDEX CONCURRENTLY`, or `REINDEX ... CONCURRENTLY`, including executable
dynamic SQL. Fresh databases replay every file even though production skips
versions already in history. For a populated relation where a blocking index is
unsafe, run the reviewed concurrent command as a separately supervised owner
operation outside a transaction and outside `db push`. Verify both
`pg_index.indisvalid` and `indisready`, then retry the unchanged size-gated
migration. Partitioned relations require valid child indexes before a
metadata-only parent operation. The canonical rules are in
[`13-server-credentials-and-database-release-safety.md`](./13-server-credentials-and-database-release-safety.md).

Actual GBIF taxonomy imports are intentionally separated into
`.github/workflows/import-community-taxonomy.yml`. The deploy workflow only
smoke-tests a dry run; it does not write taxonomy rows or advance import
cursors.

The deployment subset is computed from the TypeScript runtime import graph
rather than a hand-maintained list. Explicit `import type` / `export type` edges
are erased from deployed bundles and therefore excluded from selection; the
whole-tree Deno check still validates them. A route-local runtime change selects
that route. A shared-module change selects every function that transitively
runtime-imports it. A function-local `deno.json` change selects that function.
Changes to `config.toml`, the root dependency manifest, or the shared lock
select the full fleet because they can affect any bundle. New, deleted, or
otherwise unresolvable shared runtime files also fall back to the full fleet.
Docs and test-only changes select no functions. This preserves shared-helper
consistency without paying for an unconditional full-fleet deployment on every
backend commit.

The graph/configuration test compares the sorted function names discovered from
`functions/*/index.ts` with the sorted `[functions.<name>]` names parsed from
`config.toml`. It deliberately has no numeric fleet-size assertion: adding or
retiring a function changes the fleet naturally, while a missing or stale
configuration entry fails with the differing names. Do not repair this class of
failure by changing a count.

Run the complete Supabase tooling preflight from any working directory with:

```bash
make test-supabase-tooling
```

The runner discovers TypeScript and shell tests by naming convention. Do not
replace it with a selected list in CI; use the targeted commands below only to
diagnose a planner or dependency-graph failure.

For a planner or graph-parity failure, run:

```bash
deno test --frozen \
  --config services/supabase/functions/deno.json \
  --allow-read=services/supabase \
  services/supabase/scripts/function_dependency_tools_test.ts

deno run --frozen \
  --config services/supabase/functions/deno.json \
  --allow-read=services/supabase \
  services/supabase/scripts/validate_function_dependencies.ts
```

If the reported function is new, add its reviewed `config.toml` entry and
generate its local `deno.json`. If the configuration is stale, follow the
explicit decommission procedure below before removing it. A green parity test
means every configured route has a discoverable graph; it does not authorize a
remote deletion or weaken the route's JWT policy.

Deleting a function directory is intentionally not treated as a zero-function
deploy: the planner fails with an explicit-decommission message because normal
deploys do not prove that the remote route was removed. Retire a function as a
reviewed operational change, confirm all clients and schedules are off the
route, delete the remote function explicitly, and then remove its source and
config. Do not silently rely on source deletion or enable fleet-wide `--prune`
in the routine deployment path.

Database/function releases use an expand/migrate/contract sequence. A migration
in the deploy workflow must be backward-compatible with the function versions
already serving traffic: add nullable columns, new tables, or compatible RPCs
first; deploy readers/writers that understand both shapes; backfill or observe;
then remove old columns, constraints, RPC signatures, or compatibility code in a
later release. The workflow deliberately does not pretend migrations and Edge
bundles switch atomically.

## Privileged Routine ACL Release Gate

Migration `20260723144640_harden_privileged_routine_execution.sql` is the
deny-by-default boundary for public-schema `SECURITY DEFINER` functions. It
revokes historical execution, installs owner-only function defaults for the
`postgres` migration owner, applies an empty `search_path`, and restores only
the exact authenticated/service entries in `internal.privileged_routine_grants`.
Every authenticated entry has a caller-bound check; every service entry calls
`internal.require_service_role()`.

Migration `20260727010340_fix_service_role_authorization_guard.sql` is the
server-key compatibility layer for that in-function check. It preserves legacy
JWT detection, adds PostgREST's protected standard `role` signal for opaque
secret keys, and retains direct migration/repair sessions. It does not change
the execution allowlist. Apply it before privileged-route smoke tests; do not
recover availability by broadening a public RPC grant.

Before a manual production push, run:

```bash
make validate-supabase-migrations
make test-supabase-privileged-routines

export MERIAN_DATABASE_URL='postgresql://...'
deno run --frozen \
  --config services/supabase/functions/deno.json \
  --allow-env --allow-net \
  services/supabase/scripts/audit_privileged_routine_acl.ts \
  --report
```

The report is read-only and intentionally includes every public definer's
identity, owner, language, raw `proacl`, `proconfig`, and effective
`has_function_privilege()` result for `anon`, `authenticated`, and
`service_role`. It also reports default-privilege leaks, API roles with `CREATE`
on `public`, and API roles able to read the private allowlist. Retain this JSON
with the release evidence.

For an independent SQL spot-check, use an owner connection:

```sql
BEGIN TRANSACTION READ ONLY;
SET LOCAL search_path TO pg_catalog;

WITH probe AS (
    SELECT
        'sb_' || 'secret_probe_' || REPEAT('a', 20) AS server_api_key
)
SELECT
    function_row.oid::REGPROCEDURE::TEXT AS signature,
    owner_row.rolname AS owner,
    function_row.proacl,
    function_row.proconfig,
    HAS_FUNCTION_PRIVILEGE(
        'anon',
        function_row.oid,
        'EXECUTE'
    ) AS anon_can_execute,
    HAS_FUNCTION_PRIVILEGE(
        'authenticated',
        function_row.oid,
        'EXECUTE'
    ) AS authenticated_can_execute,
    HAS_FUNCTION_PRIVILEGE(
        'service_role',
        function_row.oid,
        'EXECUTE'
    ) AS service_role_can_execute
FROM pg_proc AS function_row
JOIN pg_namespace AS namespace_row
  ON namespace_row.oid = function_row.pronamespace
JOIN pg_roles AS owner_row
  ON owner_row.oid = function_row.proowner
WHERE namespace_row.nspname = 'public'
  AND function_row.prosecdef
ORDER BY signature;

ROLLBACK;
```

After `db push`, enforcement is mandatory:

```bash
MERIAN_DATABASE_URL='postgresql://...' \
  make audit-supabase-privileged-routines
```

Expected invariants are zero `PUBLIC`/`anon` execution, no unlisted
authenticated or service execution, no missing reviewed grants, empty search
paths, caller checks in every exposed routine, owner-safe defaults, no API-role
schema creation, and no non-`postgres` application definer owner. Counts may
change as reviewed RPCs are added; the allowlist, not a hard-coded count, is the
source of truth.

After applying the compatibility migration, run this read-only owner check in
the target environment:

```sql
BEGIN TRANSACTION READ ONLY;
SET LOCAL search_path TO pg_catalog;

SELECT
    POSITION(
        'auth.role() IS DISTINCT FROM ''service_role'''
        IN function_row.prosrc
    ) > 0 AS checks_legacy_jwt_role,
    POSITION(
        'CURRENT_SETTING(''role'', TRUE)'
        IN function_row.prosrc
    ) > 0 AS checks_postgrest_role,
    POSITION(
        'SESSION_USER NOT IN (''postgres'', ''service_role'')'
        IN function_row.prosrc
    ) > 0 AS permits_repair_sessions,
    NOT HAS_FUNCTION_PRIVILEGE(
        'authenticated',
        'public.refresh_public_author_identity(uuid)',
        'EXECUTE'
    ) AS authenticated_cannot_refresh_author,
    HAS_FUNCTION_PRIVILEGE(
        'service_role',
        'public.refresh_public_author_identity(uuid)',
        'EXECUTE'
    ) AS service_role_can_refresh_author
FROM pg_proc AS function_row
WHERE function_row.oid =
    'internal.require_service_role()'::REGPROCEDURE;

ROLLBACK;
```

Require one row with all five booleans `true`. Then share one eligible scan from
the Scan Library and one through the full Insight composer. Both paths must
complete without `service_role authorization required` in Edge/database logs.
The immediate guard repair is database-only and does not require an iOS rebuild.
The complete server-key migration also deploys every function batch that imports
the shared resolver/client and the server-only web app.

After `20260727013416_future_proof_server_key_boundaries.sql`, run the broader
catalog check:

```sql
BEGIN TRANSACTION READ ONLY;
SET LOCAL search_path TO pg_catalog;

SELECT
    TO_REGPROCEDURE(
        'internal.server_api_request_headers(text)'
    ) IS NOT NULL AS sql_header_policy_exists,
    internal.server_api_request_headers(probe.server_api_key) =
        JSONB_BUILD_OBJECT(
            'Content-Type',
            'application/json',
            'apikey',
            probe.server_api_key
        )
        AS opaque_key_uses_apikey_only,
    NOT EXISTS (
        SELECT 1
        FROM pg_proc AS function_row
        JOIN pg_namespace AS namespace_row
          ON namespace_row.oid = function_row.pronamespace
        WHERE namespace_row.nspname IN ('public', 'internal')
          AND function_row.prosrc ~* 'net[.]http_post'
          AND function_row.prosrc ~*
              '''Bearer ''[[:space:]]*[|][|][[:space:]]*service_role_key'
    ) AS routines_have_no_bearer_only_server_key,
    NOT EXISTS (
        SELECT 1
        FROM cron.job
        WHERE active
          AND command ~* 'net[.]http_post'
          AND command ~*
              '''Bearer ''[[:space:]]*[|][|][[:space:]]*service_role_key'
    ) AS active_cron_has_no_bearer_only_server_key,
    NOT EXISTS (
        SELECT 1
        FROM pg_proc AS function_row
        JOIN pg_namespace AS namespace_row
          ON namespace_row.oid = function_row.pronamespace
        WHERE namespace_row.nspname = 'public'
          AND function_row.prosecdef
          AND function_row.prosrc ~*
              'auth[.]role[(][)][[:space:]]*=[[:space:]]*''service_role'''
    ) AS definers_have_no_jwt_only_service_dispatch
FROM probe;

ROLLBACK;
```

Require all five booleans `true`. In addition to both share entry points, smoke
identity refresh after an Explore comment, Field Trip mutation, Community
request, and ghost-profile merge. Exercise one internal route and
`get_owned_explore_media_incidents(uuid)` with the current opaque key, and prove
a real anon/publishable key receives `401` from the internal route. See the
[July 2026 server-key incident report](../incidents/2026-07-server-key-authorization-mismatch.md)
for the full affected-surface and legacy-key shutdown checklist.

Treat a pre-deploy `PUBLIC` or `anon` finding as an active security incident.
Apply the reviewed hardening migration as soon as an owner connection is
available; do not wait for an Edge release. If post-deploy enforcement fails, do
not deploy functions. Preserve the revocations and default privileges, fix the
allowlist/body/search path with a forward migration, and rerun enforcement.
Never recover availability by granting `PUBLIC`, `anon`, or a blanket
`authenticated` grant. Any emergency out-of-band ACL correction must be captured
immediately in an idempotent repository migration so the next rebuild cannot
reintroduce drift.

The repository migration role cannot alter a Supabase-managed owner's default
privileges. If the audit finds a public application definer owned by
`supabase_admin` or another role, stop the release and resolve ownership or that
creator's defaults with the appropriate platform authority; do not exempt it
from the audit.

### Disposable Catalog-Gate Failure Triage

An image-pull `toomanyrequests` failure before database startup is registry
infrastructure failure, not a migration result. The pinned
[`supabase/setup-cli` action](https://github.com/supabase/setup-cli/blob/45a513f8c64c0bc8e0e3dfe572b5c95be85f6359/src/main.ts)
preserves the built-in registry fallback for the pinned CLI. Candidate
validation also clears `SUPABASE_INTERNAL_IMAGE_REGISTRY` after the exact CLI
version check so
[`2.109.1`'s built-in registry fallback](https://github.com/supabase/cli/blob/v2.109.1/apps/cli-go/internal/utils/docker.go)
can try public ECR, GHCR and Docker Hub with the same image tags. This applies
to the reviewed CLI; candidate validation explicitly exercises the fallback,
including advisor images. Do not add production credentials, change the reviewed
CLI/database version, or waive the catalog gate to recover from a registry
throttle. If all mirrors fail, preserve the failure and retry candidate
validation after the registry recovers.

A failure while `supabase db start` is applying the disposable catalog occurs
before the workflow prepares a production connection, runs `db push`,
synchronizes secrets, deploys Functions, or smoke-tests production. Treat the
line immediately preceding the first PostgreSQL exception—normally
`Applying migration <version>...`—as the failing release object. A failure at
this gate means no production mutation occurred in that workflow attempt.

For `SQLSTATE 42601` with `At statement: 0` or `syntax error at end of input`,
first verify that the checked-out migration blob is complete:

```bash
git show "$GITHUB_SHA:services/supabase/migrations/<migration>.sql" \
  | shasum -a 256
shasum -a 256 services/supabase/migrations/<migration>.sql
```

Matching hashes rule out checkout truncation; they do not prove PostgreSQL can
parse the statement. Inspect the reported caret and its containing PL/pgSQL
predicate, dollar delimiters, control blocks, and embedded SQL. Keep large
service-only recovery logic in bounded private `SECURITY INVOKER` helpers,
revoke those helpers from `PUBLIC`, `anon`, `authenticated`, and `service_role`,
and expose only the guarded wrapper. Compute expected values before complex
predicates instead of rebuilding a deeply nested `CASE`/Boolean expression.
Static source and ACL contracts preserve that shape, but only a fresh disposable
PostgreSQL replay proves server parsing; CLI dry-run is not a substitute.

A successful `supabase db push --local` proves that the migration DDL replayed;
it does not prove that every SQL statement embedded in a PL/pgSQL routine can be
planned. The next workflow step deliberately runs `plpgsql_check` over every
public application `SECURITY DEFINER` routine and trigger.

When this gate fails, use the first PostgreSQL exception as the root cause. The
ordinary-routine and trigger diagnostics include the exact signature, source
line, SQLSTATE, statement, query, detail, and hint. The later pg_prove output
(`Dubious`, `Bad plan`, or `planned 1 tests but ran 0`) only means the exception
aborted the pgTAP block before its planned assertion. The catalog runner then
reruns each failed repository fixture in isolation against the same disposable
catalog so the log retains its first PostgreSQL diagnostic; these reruns are
diagnostic only and cannot turn the aggregate failure into passing evidence.

Every `plpgsql_check` call for a trigger routine must pass the trigger table OID
as its second argument. In a mixed routine registry, carry
`(function_oid, trigger_relation_oid)` explicitly: use zero only for ordinary
routines and the concrete relation OID for each trigger. A
missing-trigger-relation exception means the assurance harness omitted that
context; do not remove the trigger routine from static validation.

For SQLSTATE `42883`, compare both the function name and argument types with the
actual `pg_proc` identity. An explicit schema does not repair a misspelling or
select an unavailable overload. The AI quota advisory key intentionally calls
`pg_catalog.HASHTEXTEXTENDED(text, bigint)` and casts its seed as `0::BIGINT`;
`aiQuotaMigrationContract.test.ts` prevents either part from drifting.

Do not schema-qualify PostgreSQL conditional expressions as though they were
entries in `pg_proc`. For example, `COALESCE` is syntax, so
`pg_catalog.COALESCE(...)` fails static validation with SQLSTATE `42883`. For an
idempotent insert using
`ON CONFLICT DO NOTHING RETURNING TRUE INTO event_inserted`, use
`event_inserted IS NOT TRUE` to recognize the null left when no row is returned.

`EXTRACT(field FROM source)` is also parser syntax, not a schema-qualifiable
routine. Write `EXTRACT(EPOCH FROM interval_value)`, never
`pg_catalog.EXTRACT(EPOCH FROM interval_value)`. Workflow run 1687 stopped while
fresh-replaying the stable purchase-principal migration at this exact parser
boundary; the fleet contract now rejects schema-qualified `EXTRACT` before
disposable startup.

Workflow run 1688 proved that parser repair by replaying the full migration
fleet, then failed only after entering the 37-file pgTAP catalog. The first
concrete defects were final-definition and fixture drift: the stable-principal
migration had reintroduced the legacy reconciler's constraint-invalid
zero-subject `applied` seed, an unread queue row plus uncontrolled `INTO STRICT`
claim failure, and two user foreign keys backed only by partial indexes. The new
purchase-principal fixture also repeated a trigger-created `public.users`
insert, while service-role fixture phases read private handoff and principal
tables despite the catalogs correctly requiring no such grant.

For this failure shape, preserve the product ACLs. Carry the prior reconciler
repairs into the final replacement (`PERFORM 1 ... FOR UPDATE`, explicit
SQLSTATE `55000`, and `ignored` for a zero-subject seed), add non-partial
leading indexes for the complete foreign-key domains, make Auth-triggered
profile setup conflict-safe, and move private-state assertions back to the
catalog owner. Service-role phases should retain expected arguments in narrowly
granted temporary fixtures and exercise only guarded RPCs. The later `Dubious`
and `Bad plan` summaries are consequences of those PostgreSQL exceptions, not
evidence that production was contacted.

Workflow run 1689 replayed every migration and reduced the catalog failures to
three fixtures. Two shared one root cause: all three purchase-principal advisory
locks called the nonexistent `HASHTEXTENDED` name, so resolver execution and the
global `plpgsql_check` definer audit both stopped before their planned pgTAP
result. Use the exact `pg_catalog.HASHTEXTEXTENDED(text,bigint)` overload with
`0::BIGINT`, and pin that spelling/count in the migration contract.

The remaining RevenueCat failure was coexistence drift. The previous webhook RPC
still updated only the old watermark while the new reconciliation path read
`legacy_revenuecat_entitlement_state`, creating an unexpected synthetic seed on
the first sweep. During the expand/migrate window, keep both the old mutation
and scheduler signatures only as authoritative compatibility adapters. Route
their legacy UUID subjects into the identity ledger and scheduler, acquire the
same cutover advisory lock as stable completion before principal/user row locks,
and recheck under lock. An activation that wins either race must return SQLSTATE
`55000`; neither old RPC may remain an independent state or queue writer.

Retire the two legacy signatures only with a later reviewed forward migration,
after both the active and rollback-eligible webhook bundles use the identity
mutation and scheduler and the deployment plan has no old-bundle caller. Until
that gate is recorded, preserve their service-only ACLs and fail-closed adapter
behavior.

Do not combine schema qualification with PostgreSQL's keyword-separated
`SUBSTRING` expression forms. `SUBSTRING(value FROM pattern)`,
`SUBSTRING(value FOR count)`, and `SUBSTRING(value SIMILAR pattern ...)` are
valid only as unqualified SQL expressions. A qualified call must use ordinary
function arguments, for example `pg_catalog.SUBSTRING(value, pattern)` or
`pg_catalog.SUBSTRING(value, 1, count)`. Workflow run 1550 reached
`20260728233000_recover_identity_merge_interrupted_scans.sql` and stopped at
exactly this parser seam. The migration-fleet contract now rejects that syntax
before disposable startup, and every executable runbook example uses ordinary
invocation too.

Workflow run 1551 proved the corrected migration fleet replays completely, then
found two pgTAP setup failures. In this schema an `auth.users` insert
synchronously fires the `on_auth_user_created` AFTER INSERT trigger and creates
the matching `public.users` row. A fixture that needs custom profile fields must
therefore use a trigger-aware `ON CONFLICT (id) DO UPDATE` or update that exact
row; it must not issue a second plain insert. The proposed row must still
satisfy every immediate CHECK before conflict handling, including the current
3–24-character public-username policy. Use deterministic IDs unique across
catalog fixtures and keep setup inside `BEGIN` / `ROLLBACK`.

Treat a `jsonb_to_record(...)` field declared as `TEXT` as wire input, not as a
catalog enum. Validate the allowed strings first, then cast explicitly to the
fully qualified enum type at the write boundary. Otherwise migration replay can
succeed while `plpgsql_check` later reports SQLSTATE `42804` for the embedded
statement. Avoid PL/pgSQL variable names such as `authorization` that collide
with SQL grammar; use a purpose-qualified name such as `authorization_result`.

Durable scan deletion tombstones intentionally reserve a scan UUID forever.
After a fixture exercises deletion or ownerless tombstoning, it must use a new
deterministic UUID for later insert coverage. Do not disable the generation
guard or delete its tombstone merely to make a test reusable. Likewise, when a
migration replaces a trigger to correct lock order, catalog tests must validate
the replacement trigger and function; remove the detached predecessor routine
once all dependencies have moved.

Before a fixture expects `recover_missing_owned_scan(...)` to return
`recovered`, seed eligible ingestion evidence for that exact scan UUID and
owner. A job completed through the canonical finalization path is eligible; for
direct fixture setup, seed `failed_terminal` with terminal reason
`replay_exhausted` before the recovery call. A `media_reconciliation_abandoned`
fixture must also seed exact chronological quota and owner/scan dead-letter
evidence. The modern allowed case uses a failed reservation followed by
structured evidence binding that reservation id/request id, validated provider
output, and completed safety evaluation. The legacy allowed case uses an
unstructured dead letter whose exact ID belongs to the migration-time immutable
snapshot and whose timestamp is before the private rollout cutoff, after the
vulnerable producer’s first committed normal reservation, with no charged
replay, and an audited multimodal post-safety failure message. Because fixtures
run after migrations, catalog-owner setup must explicitly insert only the
reviewed historical row IDs into the private snapshot and must omit a backdated
post-rollout row to prove timestamp alone grants no authority. Also seed a
pre-safety user-prerequisite dead letter and prove it remains blocked. Reserved
attempts, a dead letter older than the latest charged authority, invalid
terminal timestamps, unsnapshotted or post-cutoff unstructured evidence,
incomplete structured safety evidence, and capture rows marked
`moderation_rejected` or `moderation_pipeline_error` must keep recovery
deferred. The same terminal reason without the composite proof must remain
deferred. The fixture must also prove the hourly quota prune retains all exact
failed/committed normal and replay authority for this unresolved terminal job
while deleting unrelated old and exact refunded reservations. After recovery or
explicit terminal-reason resolution, ordinary 30-day pruning must resume. Never
direct-write `complete`, which must remain protected by the completion fence.
No-ledger, active, unknown-terminal, unproven-abandonment, and
different-generation evidence must remain nonrecoverable. Do not insert a scan
directly or relax the production recovery predicate to repair the fixture.

Never embed a mutating routine call in an `AND` or `OR` assertion that also
reads the state it changes. PostgreSQL does not define subexpression evaluation
order and may skip or reorder the call. Execute the mutation in its own
statement, validate its returned status, and only then issue separate post-state
queries. Keep those queries independent enough to identify which invariant
failed.

If any catalog fixture instead fails a `public.users` identity constraint,
update the owner-only fixture to include `public_username`,
`public_author_name`, and `public_identity_source`. Direct table inserts bypass
the Auth trigger that normally derives those fields. A fixture username must
pass `public.is_valid_public_username(...)`: it is currently 3–24 lowercase
characters, starts with a letter, ends with an alphanumeric character, contains
no `__`, and is not reserved. Keep it deterministic and unique. Do not relax a
production identity constraint to make a fixture pass.

Repair the routine or fixture, preserve the ACL/search-path/constraint checks,
and rerun the same disposable-database sequence:

```bash
supabase --workdir services db push --local
supabase --workdir services test db --local \
  services/supabase/tests/privileged_routine_security.sql \
  services/supabase/tests/ai_quota_security.sql \
  services/supabase/tests/revenuecat_webhook_security.sql \
  services/supabase/tests/species_observation_stats_security.sql
```

## Authoritative AI Quota Release Gate

Migration `20260723160229_enforce_server_ai_quotas.sql` must land before the
Edge bundles that import `_shared/aiQuota.ts`. It adds only compatible columns,
private tables, RPCs, grants, and triggers, so the previously deployed functions
continue serving during the migration. The new functions fail closed until both
RPCs exist. `AI_QUOTA_IP_HASH_SECRET` is an optional key-separation override;
without it, Edge uses the built-in server-only Supabase secret/service-role key
with a quota-specific HMAC domain.

Preflight:

```bash
# Optional: generate a dedicated override. If used, store it as the GitHub
# Production environment secret AI_QUOTA_IP_HASH_SECRET. Never paste it into
# source, docs, or logs.
openssl rand -hex 32

deno test --frozen \
  --config services/supabase/functions/deno.json \
  --allow-read=services/supabase/functions,.github/workflows/deploy.yml \
  services/supabase/functions/_shared/aiQuota_test.ts \
  services/supabase/functions/_shared/entitlement_test.ts \
  services/supabase/functions/_tests/aiQuotaCoverage.test.ts

deno test --frozen \
  --config services/supabase/functions/deno.json \
  --allow-read=services/supabase/migrations \
  services/supabase/functions/_tests/aiQuotaMigrationContract.test.ts

supabase --workdir services db push --local
supabase --workdir services test db --local \
  services/supabase/tests/privileged_routine_security.sql \
  services/supabase/tests/ai_quota_security.sql
```

After the production migration and before treating the Edge deploy as healthy,
run these read-only checks with an owner connection:

```sql
BEGIN TRANSACTION READ ONLY;
SET LOCAL search_path TO pg_catalog;

SELECT
    routine.oid::REGPROCEDURE::TEXT AS signature,
    routine.proacl,
    HAS_FUNCTION_PRIVILEGE('anon', routine.oid, 'EXECUTE')
        AS anon_can_execute,
    HAS_FUNCTION_PRIVILEGE('authenticated', routine.oid, 'EXECUTE')
        AS authenticated_can_execute,
    HAS_FUNCTION_PRIVILEGE('service_role', routine.oid, 'EXECUTE')
        AS service_role_can_execute,
    routine.proconfig
FROM pg_proc AS routine
WHERE routine.oid IN (
    'public.reserve_ai_quota(uuid,text,uuid,text)'::REGPROCEDURE,
    'public.finalize_ai_quota_reservation(uuid,uuid,uuid,text)'::REGPROCEDURE
)
ORDER BY signature;

SELECT
    attribute.attname AS column_name,
    HAS_COLUMN_PRIVILEGE(
        'anon',
        'public.users',
        attribute.attname,
        'INSERT'
    ) AS anon_can_insert,
    HAS_COLUMN_PRIVILEGE(
        'anon',
        'public.users',
        attribute.attname,
        'UPDATE'
    ) AS anon_can_update,
    HAS_COLUMN_PRIVILEGE(
        'authenticated',
        'public.users',
        attribute.attname,
        'INSERT'
    ) AS authenticated_can_insert,
    HAS_COLUMN_PRIVILEGE(
        'authenticated',
        'public.users',
        attribute.attname,
        'UPDATE'
    ) AS authenticated_can_update
FROM pg_attribute AS attribute
WHERE attribute.attrelid = 'public.users'::REGCLASS
  AND attribute.attnum > 0
  AND NOT attribute.attisdropped
  AND (
      HAS_COLUMN_PRIVILEGE(
          'anon',
          'public.users',
          attribute.attname,
          'INSERT'
      )
      OR HAS_COLUMN_PRIVILEGE(
          'anon',
          'public.users',
          attribute.attname,
          'UPDATE'
      )
      OR HAS_COLUMN_PRIVILEGE(
          'authenticated',
          'public.users',
          attribute.attname,
          'INSERT'
      )
      OR (
          attribute.attname NOT IN ('default_geoprivacy', 'marketing_opt_in')
          AND HAS_COLUMN_PRIVILEGE(
              'authenticated',
              'public.users',
              attribute.attname,
              'UPDATE'
          )
      )
  )
ORDER BY attribute.attnum;

SELECT
    operation,
    effective_plan,
    model,
    allowed,
    enabled,
    policy_version,
    daily_bucket,
    daily_limit,
    user_window_seconds,
    user_window_limit,
    ip_window_seconds,
    ip_window_limit
FROM internal.ai_quota_policies
ORDER BY operation, effective_plan;

SELECT
    state,
    operation,
    COUNT(*) AS reservations,
    MIN(updated_at) AS oldest,
    MAX(updated_at) AS newest
FROM internal.ai_quota_reservations
WHERE updated_at >= NOW() - INTERVAL '1 hour'
GROUP BY state, operation
ORDER BY operation, state;

ROLLBACK;
```

Expected routine ACLs are `false`, `false`, `true` for
anon/authenticated/service-role, with `search_path=""`. The unexpected
`public.users` column-ACL query must return zero rows. The policy query must
return all 30 reviewed rows. Shortly after deploy, normal traffic should create
`committed` reservations; provider failures create `failed` rows without
refunding counters, and cache/no-op or expired pre-provider paths create
`refunded` rows. `reserved` rows are cost-safe because their counters remain
consumed, but none should remain beyond the ten-minute lease plus one
five-minute cleanup interval. A growing older population indicates cron,
settlement, or database availability problems.

Monitor Edge logs for `ai_quota_reservation_failed`,
`ai_quota_reservation_invalid_response`, and `ai_quota_finalization_failed`, and
API responses for:

- elevated `503 ai_entitlement_unavailable` (database/profile/policy incident);
- elevated `429 ai_user_rate_limit_exceeded` or `ai_ip_rate_limit_exceeded`
  (automation or ceilings too low);
- unexpected `409 ai_request_already_completed` (client reused a key for a new
  logical request, or a scan-producing route failed to replay durable
  completion);
- provider traffic without a corresponding reservation (release blocker).

Do not recover availability by granting the RPCs to `authenticated`, lowering
caller checks, restoring a process-local cache, or treating database failure as
functional Pro. If a partial function deployment leaves an older unguarded
provider route live, stop the release and fail provider access closed (including
temporarily removing the provider secret if necessary) until every affected
route is on the guarded bundle. Fix forward; keep the quota schema and durable
reservation evidence.

### Incremental Species-Count Release Gate

Migration `20260724222838_optimize_species_count_trigger.sql` is database-only.
It replaces the `unified_species_count_sync` row trigger with the private
`internal.user_species_scan_counts` ledger and four statement-level transition
triggers. No Edge Function deployment or new secret is required. This already
applied file is an immutable historical explicit-boundary exception; it is not a
template for a new migration.

The migration deliberately takes `SHARE ROW EXCLUSIVE` on `public.scans`.
Existing writes finish first; new scan inserts, updates, deletes, and cascading
owner/species changes wait while one grouped backfill runs, projected totals are
repaired, and the trigger set is swapped. The lock is held until the migration
transaction commits. The migration file must retain its explicit `BEGIN` before
`LOCK TABLE` and final `COMMIT`; PostgreSQL rejects a table lock outside a
transaction block, and removing either boundary also destroys the atomic cutover
guarantee for replay paths that processed this historical file statement by
statement. New migrations leave transaction and migration-history ownership to
the pinned CLI and must not add these controls. Before production deployment,
inspect the planner estimate and physical size:

```sql
SELECT
    relation.reltuples::BIGINT AS estimated_scan_rows,
    pg_size_pretty(
        pg_total_relation_size('public.scans'::REGCLASS)
    ) AS total_scan_storage
FROM pg_class AS relation
WHERE relation.oid = 'public.scans'::REGCLASS;
```

For a materially larger table than the local/preview fixtures, deploy in a
low-write window and watch active transactions before the push. Do not remove
the lock to make the migration appear non-blocking: an unlocked backfill leaves
a cutover interval where committed scan writes are absent from the ledger.

Run the complete local contract before deployment:

```bash
make validate-supabase-migrations
supabase --workdir services db start
supabase --workdir services db push --local
supabase --workdir services test db --local \
  services/supabase/tests/privileged_routine_security.sql \
  services/supabase/tests/species_count_trigger_security.sql
```

The dictionary-delete case forces the deferred ledger foreign key after the
scan's `ON DELETE SET NULL` transition. Its constraint name must remain
schema-qualified as `internal.user_species_scan_counts_species_id_fkey`; an
unqualified name is not visible when the fixture's search path excludes
`internal`.

Workflow run 1458 failed during disposable `supabase db start` with
`SQLSTATE 25P01: LOCK TABLE can only be used in transaction blocks`. Treat that
signature as an explicit-boundary regression: restore `BEGIN` before the scan
lock and keep `COMMIT` after the final trigger. Do not remove the lock, split
the backfill from the trigger swap, copy this exception into a new migration, or
run `supabase migration repair`. Disposable database validation runs before the
production `db push`, so this failure does not create a hosted migration-history
entry; fix the unapplied migration file and rerun the workflow.

After production migration history confirms the file, use a direct read-only
database session—not PostgREST—to verify the trigger catalog:

```sql
SELECT
    trigger_row.tgname,
    (trigger_row.tgtype::INTEGER & 1) = 0 AS statement_level,
    trigger_row.tgoldtable,
    trigger_row.tgnewtable
FROM pg_trigger AS trigger_row
JOIN pg_class AS relation_row
  ON relation_row.oid = trigger_row.tgrelid
JOIN pg_namespace AS namespace_row
  ON namespace_row.oid = relation_row.relnamespace
WHERE namespace_row.nspname = 'public'
  AND relation_row.relname = 'scans'
  AND NOT trigger_row.tgisinternal
  AND trigger_row.tgname LIKE 'sync_user_species_counts_after_%'
ORDER BY trigger_row.tgname;
```

Expected: four rows, every `statement_level` is true, insert/delete/update have
their documented transition aliases, and truncate has no transition alias.
`unified_species_count_sync` and `public.sync_global_species_count()` must be
absent.

Then verify the public projection against the private ledger:

```sql
WITH ledger_totals AS (
    SELECT
        users.id AS user_id,
        COUNT(counts.species_id)::INTEGER AS species_count
    FROM public.users AS users
    LEFT JOIN internal.user_species_scan_counts AS counts
      ON counts.user_id = users.id
    WHERE users.id
        <> '00000000-0000-0000-0000-000000000000'::UUID
    GROUP BY users.id
)
SELECT COUNT(*) AS projection_mismatches
FROM public.users AS users
JOIN ledger_totals AS totals
  ON totals.user_id = users.id
WHERE users.total_species_discovered
    IS DISTINCT FROM totals.species_count;

SELECT
    (
        SELECT COALESCE(SUM(counts.scan_count), 0)
        FROM internal.user_species_scan_counts AS counts
    ) AS ledger_assigned_scans,
    (
        SELECT COUNT(*)
        FROM public.scans AS scans
        WHERE scans.species_id IS NOT NULL
          AND scans.user_id
              <> '00000000-0000-0000-0000-000000000000'::UUID
    ) AS source_assigned_scans;
```

Expected: zero projection mismatches and equal assigned-scan totals. The second
query reads the scan index/table and should be run once during the same
low-traffic verification window. Also confirm API roles have neither table
access nor EXECUTE on the five internal routines; the disposable pgTAP test owns
the exact signatures.

If the migration fails before commit, PostgreSQL rolls back the table, backfill,
function, and trigger changes together. If a post-commit invariant is nonzero,
stop the release and write a forward repair migration that takes the same scan
lock and rebuilds the ledger. Never run an unlocked manual backfill, enable the
legacy row trigger alongside the new triggers, grant API access to the ledger,
or edit `total_species_discovered` independently.

### Public Species Dictionary Eligibility Release Gate

Migration `20260901180000_add_public_biological_species_eligibility.sql` must
land before the matching `species-dictionary` bundle and strict iOS client. It
adds the stored generated `species_dictionary.is_public_biological` value,
partial alphabetical and Recently Added keyset indexes, and a country-summary
function that uses the same eligibility decision. The new function bundle
selects that column and therefore must not deploy first. This rollout changes no
public JSON field or schema version.

The migration bounds lock acquisition and execution with session `lock_timeout`
and `statement_timeout`, then resets both settings before exit. The static
migration contract is the source-review guard for the generated column, both
partial indexes, the country-summary predicate, and those paired resets.

Preflight:

```bash
deno test --frozen \
  --config services/supabase/functions/deno.json \
  --allow-env --allow-net --allow-read=. \
  services/supabase/functions/_shared/publicSpeciesProjection_test.ts \
  services/supabase/functions/species-dictionary/db.test.ts \
  services/supabase/functions/species-dictionary/handler_test.ts \
  services/supabase/functions/_tests/speciesDictionaryPublicEligibilityMigrationContract.test.ts

supabase --workdir services db push --local
supabase --workdir services test db --local \
  services/supabase/tests/species_dictionary_public_eligibility.sql
```

After migration and Function deployment, verify catalog pages are nonempty and
cursor-stable across an ineligible-row boundary, overview All/country counts use
the same eligible set, and `mode: "tree"` returns the marked handler-owned `400`
without public cache headers. Verify UUID hit, UUID miss plus exact local-name
recovery, dual local miss `404` without provider work, name-only external
fallback, and existing ineligible local-row `404`. Only then ship the strict iOS
consumer, which requires schema version 1 and matching response identity before
caching. Roll back with forward migrations/functions only; do not hand-edit or
remove the generated column from an applied environment.

### Species Dictionary Resolution Release Gate

Apply `20260921043256_resolve_verified_dictionary_species.sql` before deploying
`resolve-species-dictionary`, then distribute the iOS caller. The migration
supplies both service-only RPCs and the bounded GBIF-key lookup index. The
function shares `_shared/verifiedSpecies.ts` with
`refresh-species-model-content`; validate both graphs whenever that helper
changes. This rollout does not authorize or replace the separate Field Chat
activation and release controls.

Before an explicitly authorized rollout:

- Run the focused resolver handler/db tests, shared verification tests in
  `refresh-species-model-content/lookalikeCandidates.test.ts`, and
  `_tests/speciesDictionaryResolutionMigrationContract.test.ts`, followed by the
  complete Edge, tooling, dependency/config, and recursive type-check gates.
- Replay the full migration history on a disposable local database and execute
  every catalog test, including `species_dictionary_resolution.sql`. Enable both
  cases in `_tests/speciesDictionaryResolutionDb.test.ts` with a disposable
  loopback `SUPABASE_DB_TEST_URL`. They must execute, not skip: simultaneous
  accepted-name variants must reuse one UUID for both a new species and a legacy
  exact-name record missing its GBIF key. Never log the database URL.
- Run the focused iOS receipt, service, page-state, and presentation tests plus
  the complete unit target. Complete the
  [name-only navigation acceptance checks](../features-and-hardware/16-species-dictionary.md#testing)
  on the candidate app against the intended authorized test environment.
- Preserve the deploy workflow's critical-route negative smoke: missing user
  authentication must return a handler-owned `401` before lookup or mutation.

After deployment, use a dedicated test account and an explicitly authorized
smoke target. Test an existing public identity, then a valid GBIF species absent
from that test catalog; verify the version-1 receipt, a follow-up UUID read, and
stable UUID reuse on repeat opens. Use a verified synonym to exercise a legacy
record with a missing taxon key. Confirm reference content remains readable
while resolving, Share and Field Chat become available only after exact UUID
validation, and only an explicit Field Chat tap enters the existing entitlement
and conversation flow. Do not create a production test record without separate
authorization for that target and operation.

Verify unavailable/conflicting identities use nondisclosing `404` responses,
unverified names use `422`, provider failures use `503`, and admission
exhaustion uses `429`. Exercise rate exhaustion only in an isolated test
environment so it does not consume the shared production allowance. Resolver
POSTs have no automatic ambiguous-response replay; manual Retry is bounded by
admission and must preserve the readable reference page. Detailed limits and
error semantics are in the
[resolver contract](../../services/supabase/functions/resolve-species-dictionary/README.md).

For recovery, retain canonical rows and their chat IDs. Use the authorized
Function/app rollback or a reviewed forward repair; do not drop the migration,
erase resolved records, or merge historical taxon-key duplicates as part of a
routine rollback. Historical writers do not share the resolver's advisory lock;
global uniqueness and historical cleanup require their own migration and
evidence. Source validation alone does not establish hosted rollout success.

### Species Lookalike Recovery Release Gate

Migration `20260903163744_recover_species_lookalike_enrichment.sql` must land
before the matching `refresh-species-model-content` bundle. The new worker
requires `claim_species_model_enrichment_jobs(...)` and
`persist_species_model_lookalikes(...)`. The migration does not requeue legacy
rows by itself; it writes the recovery marker only when the new worker claims an
eligible job, so applying it while the previous worker is still deployed is
safe. The iOS UUID/scientific-name filtering change is rollout-independent and
remains compatible with older payloads.

Preflight:

```bash
deno check --frozen \
  --config services/supabase/functions/refresh-species-model-content/deno.json \
  services/supabase/functions/refresh-species-model-content/index.ts

deno test --frozen \
  --config services/supabase/functions/deno.json \
  --allow-env --allow-read=. \
  services/supabase/functions/refresh-species-model-content/db.test.ts \
  services/supabase/functions/refresh-species-model-content/lookalikeCandidates.test.ts \
  services/supabase/functions/_tests/speciesLookalikeRecoveryMigrationContract.test.ts

make validate-supabase-migrations
make test-supabase-privileged-routines
```

The database gate must execute
`services/supabase/tests/species_lookalike_recovery.sql` against a disposable,
fully migrated catalog. It verifies exact service-role ACLs, preview/claim
ordering, normal backoff, running-job exclusion, one-time versioning, bounded
candidate writes, same-genus trigger suppression, other hydration queues,
review/provenance preservation, idempotence, identity conflicts, and terminal
empty outcomes. A skipped or connection-refused fixture is not passing evidence.

After the authorized Function deployment, send a service-role `dry_run` limited
to `content_groups: ["lookalikes"]`. Confirm its preview is priority ordered and
does not change attempts, locks, status, or
`metadata.lookalike_resolution_version`. Then run one explicitly bounded worker
batch and inspect only aggregate queue health: a provider or identity-resolution
failure must remain failed/retryable, a partial result may persist usable
relations while remaining retryable, and a resolution-complete empty result may
finish as `no_data`. Confirm newly materialized candidates receive reference,
habitat, and group-tag jobs without a lookalike job or automatic same-genus
fan-out.

Stop the rollout if the RPCs are absent, executable by an API role, return
malformed accounting, overwrite reviewed relations/curated provenance, or if
lookalike failures are completing as `no_data`. Use a forward migration or
Function rollback tied to the reviewed SHA. Never infer failure from an empty
relation set, blanket-reset `lookalikes_flash_attempted`, or manually reopen
legacy rows; a verified empty result is terminal and the versioned claim is the
only recovery owner.

### Public Species Observation Stats Release Gate

Migration `20260724170709_harden_species_observation_stats.sql` must land before
the hardened `species-observation-stats` bundle. The migration adds private rate
counters, fenced population leases, and four service-only RPCs without breaking
the older cache table. The IP preflight is consumed before optional user-token
validation, so invalid-token floods are bounded before reaching Supabase Auth.
No new production secret is required: daily purpose-separated IP HMACs use the
built-in server-only Supabase secret/service key. The iOS change may ship after
the backend; it adds the user bucket by sending the existing valid session with
its GET.

Preflight:

```bash
deno test --frozen \
  --config services/supabase/functions/deno.json \
  --allow-read=services/supabase/functions,services/supabase/migrations,services/supabase/config.toml \
  services/supabase/functions/_shared/clientAddress_test.ts \
  services/supabase/functions/_shared/mediaBudgets_test.ts \
  services/supabase/functions/species-observation-stats/db.test.ts \
  services/supabase/functions/species-observation-stats/security.test.ts \
  services/supabase/functions/_tests/speciesObservationStatsCoverage.test.ts \
  services/supabase/functions/_tests/speciesObservationStatsMigrationContract.test.ts

supabase --workdir services db push --local
supabase --workdir services test db --local \
  services/supabase/tests/privileged_routine_security.sql \
  services/supabase/tests/species_observation_stats_security.sql

xcrun swiftc -frontend -parse \
  apps/ios/Merian/Core/Network/MerianNetworkClient.swift \
  apps/ios/Merian/Core/Network/Endpoints/MerianNetworkClient+SpeciesDictionary.swift \
  apps/ios/Merian/Core/Network/Decoding/SpeciesDictionaryResponseValidator.swift \
  apps/ios/Merian/Core/Network/Caching/SpeciesDictionaryResponseCache.swift \
  apps/ios/Merian/Features/SpeciesReference/Models/*.swift \
  apps/ios/Merian/Features/SpeciesReference/Services/*.swift \
  apps/ios/Merian/Features/SpeciesReference/ViewModels/*.swift \
  apps/ios/Merian/Features/SpeciesReference/Views/*.swift \
  apps/ios/Merian/Features/SpeciesReference/Components/Charts/*.swift \
  apps/ios/MerianTests/Features/SpeciesReference/*.swift \
  apps/ios/MerianTests/Core/Network/Endpoints/SpeciesObservationStatsEndpointTests.swift \
  apps/ios/MerianTests/Core/Network/Decoding/SpeciesObservationStatsAPIModelsTests.swift \
  apps/ios/MerianTests/Core/Network/Decoding/SpeciesDictionaryResponseValidatorTests.swift \
  apps/ios/MerianTests/Core/Network/Caching/SpeciesDictionaryResponseCacheTests.swift
swiftlint lint --strict \
  apps/ios/Merian/Core/Network/MerianNetworkClient.swift \
  apps/ios/Merian/Core/Network/Endpoints/MerianNetworkClient+SpeciesDictionary.swift \
  apps/ios/Merian/Core/Network/Decoding/SpeciesDictionaryResponseValidator.swift \
  apps/ios/Merian/Core/Network/Caching/SpeciesDictionaryResponseCache.swift \
  apps/ios/Merian/Features/SpeciesReference \
  apps/ios/MerianTests/Features/SpeciesReference \
  apps/ios/MerianTests/Core/Network/Endpoints/SpeciesObservationStatsEndpointTests.swift \
  apps/ios/MerianTests/Core/Network/Decoding/SpeciesObservationStatsAPIModelsTests.swift \
  apps/ios/MerianTests/Core/Network/Decoding/SpeciesDictionaryResponseValidatorTests.swift \
  apps/ios/MerianTests/Core/Network/Caching/SpeciesDictionaryResponseCacheTests.swift
```

After production deploy, request one known dictionary UUID/name pair. Expect
`200`, `schema_version: 2`, the canonical name, and either a positive
`source.inaturalist_taxon_id` or a bounded `no_data`/`unavailable` result.
Request the same UUID with a forged name and expect
`404 species_stats_species_not_found` with no iNaturalist call. A burst past a
reviewed limit must return `429` with `Retry-After`. A compatibility POST body
larger than 4 KiB must return `413` without attempting JSON allocation beyond
that bound.

Confirm public traffic still reaches the function through the hosted Supabase
gateway. If a custom proxy or CDN is introduced, it must overwrite `x-real-ip`,
`cf-connecting-ip`, and `x-forwarded-for`; forwarding caller-supplied values
would make the IP rate boundary untrustworthy. A request without a trusted
address deliberately joins the shared `unavailable` bucket.

The iOS client must reject malformed UUIDs and empty/overlong names before
networking. It must also reject—and not memoize—a response below schema version
2 or whose returned UUID/normalized scientific name differs from the request.
Inspect a successful response and confirm `Vary: Accept-Encoding` does not
include Authorization; the body is public and identity-independent. Error
responses must instead remain `Cache-Control: private, no-store` and vary by
Authorization.

Use an owner connection for the read-only catalog check:

```sql
BEGIN TRANSACTION READ ONLY;
SET LOCAL search_path TO pg_catalog;

SELECT
    checks.routine_signature,
    HAS_FUNCTION_PRIVILEGE(
        'anon',
        checks.routine_signature,
        'EXECUTE'
    ) AS anon_can_execute,
    HAS_FUNCTION_PRIVILEGE(
        'authenticated',
        checks.routine_signature,
        'EXECUTE'
    ) AS authenticated_can_execute,
    HAS_FUNCTION_PRIVILEGE(
        'service_role',
        checks.routine_signature,
        'EXECUTE'
    ) AS service_role_can_execute
FROM (
    VALUES
        ('public.preflight_species_observation_stats_request(text)'),
        ('public.authorize_species_observation_stats_request(uuid,text,uuid)'),
        ('public.claim_species_observation_stats_population(uuid,uuid,text)'),
        ('public.finalize_species_observation_stats_population(uuid,uuid,integer,jsonb,text,text)')
) AS checks(routine_signature)
ORDER BY checks.routine_signature;

SELECT
    COUNT(*) FILTER (
        WHERE lease_expires_at > NOW()
    ) AS active_population_leases,
    COUNT(*) FILTER (
        WHERE lease_expires_at <= NOW()
    ) AS expired_population_leases,
    MIN(lease_expires_at) AS oldest_expiry,
    MAX(lease_expires_at) AS newest_expiry
FROM internal.species_observation_stats_population_leases;

SELECT
    scope_type,
    bucket,
    COUNT(*) AS counter_rows,
    MAX(request_count) AS peak_count
FROM internal.species_observation_stats_rate_counters
WHERE updated_at > NOW() - INTERVAL '15 minutes'
GROUP BY scope_type, bucket
ORDER BY scope_type, bucket;

SELECT
    species_id,
    scientific_name,
    status,
    fetched_at,
    expires_at,
    updated_at,
    pg_catalog.ROUND(
        EXTRACT(
            EPOCH FROM (pg_catalog.NOW() - fetched_at)
        )::NUMERIC / 86400,
        2
    ) AS payload_age_days,
    provider_error
FROM public.species_observation_stats_cache
ORDER BY updated_at DESC
LIMIT 25;

ROLLBACK;
```

Expected ACLs are `false`, `false`, `true` for all four routines. Monitor Edge
logs and API metrics for `species_stats_rate_limited`,
`species_stats_refresh_in_progress`, `species_stats_unavailable`, provider
timeouts, oversized request/provider responses, and superseded lease
finalization. Expired lease rows older than the ten-minute cleanup horizon
indicate a cron or deployment problem.

The local pgTAP fixture deliberately expires a positive row and finalizes a
failed refresh. It must retain the old payload and `fetched_at`, mark both cache
and payload `stale`, record the new provider error, remove the lease, and set a
roughly five-minute retry backoff. It separately proves an exact taxon miss
receives the 24-hour `no_data` TTL. In production, recent `stale` rows with an
older `fetched_at`, a newer `updated_at`, and a short `expires_at` are therefore
expected during a provider incident; an empty `partial` row is not.

Do not recover an incident by restoring `taxon_name`, raising/removing the
global cold-population ceiling, granting internal tables to API roles, writing
the cache directly, or making finalization ignore the lease token. Serve stale
positive data, preserve negative caching, and fix forward.

### Durable Account Deletion Release Gate

Migrations `20260725030308_durable_account_deletion.sql`,
`20260725035737_repair_tombstone_profile_seed.sql`,
`20260725041308_ownerless_account_deletion_tombstones.sql`,
`20260725052337_enforce_account_storage_erasure.sql`,
`20260726041109_fence_storage_erasure_claims.sql`,
`20260727001630_monitor_account_deletion_health.sql`, and
`20260731154139_retain_scientific_coordinates_after_account_deletion.sql`, plus
the shared server-key transport migration
`20260727013416_future_proof_server_key_boundaries.sql` and user-FK index
migration `20260727190804_index_user_foreign_keys_for_identity_lifecycle.sql`,
the Apple provider migration
`20260806203700_durable_apple_provider_revocation.sql`, and the hash-only
recovery migration
`20260813053000_add_account_deletion_recovery_capabilities.sql`, the
non-destructive two-proof preparation migration
`20260813142638_prepare_account_deletion_recovery_v2.sql`, its forward expiry
repair
`20260813162506_reject_expired_account_deletion_preparation_promotion.sql`,
`register-apple-revocation-token`, `safe-delete`, `recover-account-deletion`,
`reconcile-account-deletions`, `generate-upload-urls`, and
`replay-scan-ingestion`, form one release unit. The Apple stage requires
`APPLE_SIGN_IN_TEAM_ID`, `APPLE_SIGN_IN_KEY_ID`, and `APPLE_SIGN_IN_PRIVATE_KEY`
in the GitHub `Production` environment. The deploy workflow validates them
before database mutation and synchronizes them to Edge before function
deployment. The reaper uses the existing Supabase service-role and R2 values,
and the independent GitHub monitor resolves a server key with the existing
`SUPABASE_ACCESS_TOKEN`. The reaper still requires non-empty `SUPABASE_URL` and
an active server key in the compatibility-named `SUPABASE_SERVICE_ROLE_KEY`
Vault slot (or the documented app-setting fallback); missing values now produce
a critical monitor result. Its current transport sends a modern `sb_secret_...`
Vault key only in `apikey`, or a legacy service-role JWT in both `apikey` and
Bearer Authorization. The value must match an active project server key. Do not
replace only the Vault value; rotate it and the project key together.

The checked-in v2 preparation source contract is aligned: native iOS uses the
operation-specific four-field preparation receipt, accepted/recovery receipts
retain their required provider disposition, and the handler plus native tests
consume one shared identity-free fixture. See the
[preparation receipt contract](../../apps/ios/Merian/Core/Network/README.md#preparation-receipt-contract).
This source regression is necessary but not sufficient promotion evidence; the
remaining real-session, old-client, deployment, and operational gates in this
runbook still apply.

The release must also satisfy the normative
[scientific-observation retention contract](./17-scientific-observation-retention.md),
including its public-copy, fresh-catalog, catalog-ACL, staging-smoke, and
production-verification requirements.

The `20260725035737` file is an explicit executable no-op. It is a compatibility
bridge for production run 1461, where its superseded public-only sentinel insert
failed the existing profile-to-Auth foreign key before the migration version was
recorded. The no-op ensures the failed timestamp is recorded without mutating
data. The following forward migration converges both production and any
preview/local catalog that happened to accept the earlier sentinel. Together the
migration sequence:

- creates private `internal.account_deletion_jobs`;
- blocks public-profile recreation while an account-deletion job is active;
- deduplicates `pending_storage_deletions` and adds one-row-per-user
  idempotency;
- makes `scans.user_id` nullable under a validated constraint that allows only
  tombstoned ownerless rows;
- migrates any legacy all-zero-owner scans to ownerless tombstones, clears exact
  coordinates/elevation and intervention notes, and removes the invalid
  public-only sentinel;
- fails closed if an operator previously manufactured an all-zero Auth user,
  which must be reviewed and removed through Auth Admin before retry;
- normalizes `public.users.id → auth.users.id` as a validated
  `ON DELETE RESTRICT` foreign key, blocking Auth-first deletion without
  creating an Auth identity;
- excludes tombstoned scans from the broad anonymous scans policy;
- removes all synthetic-profile behavior from `apply_user_tombstone`;
- excludes the public profile's own Auth foreign key from generic Ghost
  reparenting;
- clears every compatibility media URL, captured-media reference, semantic
  location and public label, device locale/time-zone context, free-form note,
  and custom tag on retained tombstones while preserving exact
  location/elevation and every other scientific field unchanged;
- upgrades the storage marker to a five-prefix cursor-persisted sweep, capped at
  four 50-key pages per Edge invocation, followed by a delayed 25-hour
  verification sweep;
- prevents new signed uploads while deletion is active;
- adds `storage_pending` and requires completed storage before `auth_pending`;
- makes every storage claim require the matching cleaned-up `storage_pending`
  private job while vetoing live profiles and owned scans;
- creates private Apple credential and token-free registration-receipt tables,
  with Vault storage and a restrictive Auth foreign key;
- records `pending`, `completed`, `manual_required`, or `not_required` provider
  disposition on each deletion job;
- requires claimed Apple revocation and Vault-secret destruction after storage
  verification and before Auth deletion, while returning the manual fallback for
  legacy Apple identities without a stored token;
- installs service-only account and storage claim/advance/failure RPCs;
- stores only SHA-256 deletion-recovery hashes, atomically binds them to intake,
  and adds service-only recover/acknowledge/aggregate-health RPCs;
- adds indexed, identity-free aggregate health for active/due age, retries,
  leases, storage backlog, recovery-proof age/cardinality, cron state, and
  credential readiness; and
- schedules `reconcile_account_deletions_every_five_minutes`.

The ownerless migration takes bounded `SHARE ROW EXCLUSIVE` locks in Auth →
scans → public-profile order. A lock timeout is a safe deployment failure; retry
the unchanged migration after the conflicting transaction finishes.

The user-FK migration reuses every valid, ready, non-partial index whose first
key is the FK column. It creates missing indexes inline only for relations no
larger than 32 MiB. It never recursively builds a missing index on a partitioned
parent. Before production deployment, run this read-only inventory:

```sql
WITH missing_user_fk_index AS (
    SELECT DISTINCT
        source_table.oid AS table_oid,
        source_table.relkind AS relation_kind,
        source_namespace.nspname AS schema_name,
        source_table.relname AS table_name,
        source_column.attname AS column_name
    FROM pg_catalog.pg_constraint AS constraint_row
    JOIN pg_catalog.pg_class AS source_table
      ON source_table.oid = constraint_row.conrelid
    JOIN pg_catalog.pg_namespace AS source_namespace
      ON source_namespace.oid = source_table.relnamespace
    JOIN pg_catalog.pg_attribute AS source_column
      ON source_column.attrelid = constraint_row.conrelid
     AND source_column.attnum = constraint_row.conkey[1]
    WHERE constraint_row.contype = 'f'
      AND constraint_row.confrelid IN (
          'public.users'::REGCLASS,
          'auth.users'::REGCLASS
      )
      AND source_namespace.nspname IN ('public', 'internal')
      AND source_table.relkind IN ('r', 'p')
      AND pg_catalog.ARRAY_LENGTH(constraint_row.conkey, 1) = 1
      AND NOT EXISTS (
          SELECT 1
          FROM pg_catalog.pg_index AS index_row
          WHERE index_row.indrelid = constraint_row.conrelid
            AND index_row.indisvalid
            AND index_row.indisready
            AND index_row.indpred IS NULL
            AND index_row.indexprs IS NULL
            AND index_row.indkey[0] = constraint_row.conkey[1]
      )
)
SELECT
    schema_name,
    table_name,
    column_name,
    relation_kind,
    CASE
        WHEN relation_kind = 'p' THEN 'partitioned parent'
        ELSE pg_catalog.PG_SIZE_PRETTY(
            pg_catalog.PG_RELATION_SIZE(table_oid)
        )
    END AS relation_size,
    CASE
        WHEN relation_kind = 'p' THEN NULL
        ELSE pg_catalog.FORMAT(
            'CREATE INDEX CONCURRENTLY %I ON %I.%I (%I);',
            'idx_'
                || pg_catalog.SUBSTRING(table_name, 1, 24)
                || '_'
                || pg_catalog.SUBSTRING(column_name, 1, 16)
                || '_'
                || pg_catalog.SUBSTRING(
                    pg_catalog.MD5(
                        schema_name || '.' || table_name || '.' || column_name
                    ),
                    1,
                    8
                )
                || '_user_fk',
            schema_name,
            table_name,
            column_name
        )
    END AS concurrent_index_command
FROM missing_user_fk_index
ORDER BY schema_name, table_name, column_name;
```

Run each returned concurrent command separately through an owner connection,
outside a transaction and outside `supabase db push`. Inspect any same-named
invalid index left by an interrupted build before dropping and rebuilding it.
For a partitioned parent (relation kind `p`), build an equivalent valid leading
index concurrently on every leaf partition first, then create the parent
partitioned index non-concurrently as a metadata-only operation. Do not run a
single recursive blocking build against the parent.

Require both `indisvalid` and `indisready` before deployment. The migration then
converges without rebuilding the index; its size guard prevents a forgotten
preflight from turning the release into a prolonged write outage.

Run before deployment:

```bash
cd services/supabase/functions
deno task test
cd ../../..

deno test --frozen --config services/supabase/functions/deno.json \
  --allow-read=services/supabase/functions,services/supabase/migrations,services/supabase/scripts,services/supabase/tests/account_deletion_security.sql,services/supabase/config.toml,apps/ios,.github/workflows \
  services/supabase/functions/_shared/appleSignIn_test.ts \
  services/supabase/functions/register-apple-revocation-token/handler_test.ts \
  services/supabase/functions/_tests/safeDelete.test.ts \
  services/supabase/functions/_tests/accountDeletionCoverage.test.ts \
  services/supabase/functions/_tests/accountDeletionMigrationContract.test.ts \
  services/supabase/functions/safe-delete/protocol_test.ts \
  services/supabase/functions/safe-delete/db_recovery_test.ts \
  services/supabase/functions/recover-account-deletion/handler_test.ts \
  services/supabase/functions/reconcile-account-deletions/handler_test.ts \
  services/supabase/functions/safe-delete/storageWorker_test.ts \
  services/supabase/scripts/monitor_account_deletion_health_test.ts

make validate-supabase-migrations
make test-supabase-privileged-routines
```

The production workflow applies migrations before Edge bundles. During that
short interval, the previous worker rejects the new
`provider_revocation_pending` return value before Auth; the restrictive
credential/Auth foreign key and terminal SQL fence remain independent backstops.
Legacy manual notices require the new response bundle and iOS client, so avoid
deliberately exercising account deletion until
`register-apple-revocation-token`, `safe-delete`, `recover-account-deletion`,
and `reconcile-account-deletions` are deployed. The deployment-workflow change
selects the complete function fleet, ensuring all shared Apple transport
consumers install together. Do not distribute the supporting iOS build before
this backend release and its Apple smoke pass.

Publishing that build is not, by itself, the legacy-account rollout gate. Older
binaries ignore `manual_provider_revocation_required` and cannot persist the
manual-removal notice. Before public promotion, either enforce a minimum
supported build that contains this contract and gives the user a clear update
path back to in-app deletion, or deploy and verify an independent
server-delivered manual-revocation fallback. This repository has neither control
as of 2026-08-06; treat that absence as a release blocker.

After deployment, confirm the relational invariants, cron, and aggregate state
without printing user identifiers:

```sql
SELECT
    constraint_row.conname,
    constraint_row.convalidated,
    constraint_row.confdeltype = 'r' AS blocks_auth_first_delete
FROM pg_catalog.pg_constraint AS constraint_row
WHERE constraint_row.contype = 'f'
  AND constraint_row.conrelid = 'public.users'::REGCLASS
  AND constraint_row.confrelid = 'auth.users'::REGCLASS;

SELECT
    constraint_row.conname,
    constraint_row.convalidated,
    constraint_row.confdeltype = 'r' AS blocks_credential_bypass
FROM pg_catalog.pg_constraint AS constraint_row
WHERE constraint_row.contype = 'f'
  AND constraint_row.conrelid =
      'internal.apple_sign_in_revocation_credentials'::REGCLASS
ORDER BY constraint_row.conname;

SELECT
    (SELECT COUNT(*)
     FROM internal.apple_sign_in_revocation_credentials) AS credential_rows,
    (SELECT COUNT(*)
     FROM internal.apple_sign_in_credential_registrations) AS registration_receipts,
    (SELECT COUNT(*)
     FROM internal.apple_sign_in_revocation_credentials AS credential
     INNER JOIN vault.decrypted_secrets AS secret
       ON secret.id = credential.refresh_token_secret_id
     WHERE secret.decrypted_secret IS NULL) AS missing_decrypted_secrets;

SELECT
    attribute.attnotnull = FALSE AS scan_owner_is_nullable,
    constraint_row.convalidated AS ownerless_check_validated
FROM pg_catalog.pg_attribute AS attribute
JOIN pg_catalog.pg_constraint AS constraint_row
  ON constraint_row.conrelid = attribute.attrelid
 AND constraint_row.conname = 'scans_ownerless_requires_tombstone_check'
WHERE attribute.attrelid = 'public.scans'::REGCLASS
  AND attribute.attname = 'user_id'
  AND NOT attribute.attisdropped;

SELECT
    COUNT(*) FILTER (
        WHERE user_id IS NULL AND is_tombstoned IS NOT TRUE
    ) AS invalid_ownerless_scans,
    COUNT(*) FILTER (
        WHERE user_id =
            '00000000-0000-0000-0000-000000000000'::UUID
    ) AS legacy_sentinel_scans
FROM public.scans;

WITH tombstone_definition AS (
    SELECT pg_catalog.LOWER(
        pg_catalog.PG_GET_FUNCTIONDEF(
            'public.apply_user_tombstone(uuid)'::REGPROCEDURE
        )
    ) AS body
), generation_guard_definition AS (
    SELECT pg_catalog.LOWER(
        pg_catalog.PG_GET_FUNCTIONDEF(
            'internal.reject_deleted_scan_generation_mutation()'::REGPROCEDURE
        )
    ) AS body
)
SELECT
    tombstone.body !~ 'gps_lat_exact[[:space:]]*=[[:space:]]*null'
        AS retains_exact_latitude,
    tombstone.body !~ 'gps_long_exact[[:space:]]*=[[:space:]]*null'
        AS retains_exact_longitude,
    tombstone.body !~ 'gps_elevation[[:space:]]*=[[:space:]]*null'
        AS retains_elevation,
    tombstone.body ~ 'public_location_label[[:space:]]*=[[:space:]]*null'
        AS clears_public_location_label,
    generation_guard.body ~
        'to_jsonb[[:space:]]*\([[:space:]]*new[[:space:]]*\)[[:space:]]*-[[:space:]]*account_detachment_columns'
        AS generation_guard_compares_scientific_fields
FROM tombstone_definition AS tombstone
CROSS JOIN generation_guard_definition AS generation_guard;

SELECT COUNT(*) AS invalid_sentinel_profiles
FROM public.users
WHERE id = '00000000-0000-0000-0000-000000000000'::UUID;

SELECT COUNT(*) AS invalid_synthetic_auth_users
FROM auth.users
WHERE id = '00000000-0000-0000-0000-000000000000'::UUID;

SELECT jobname, schedule, active
FROM cron.job
WHERE jobname = 'reconcile_account_deletions_every_five_minutes';

SELECT *
FROM public.get_account_deletion_health();

SELECT *
FROM public.get_account_deletion_recovery_health();

SELECT *
FROM public.get_account_deletion_recovery_preparation_health();

SELECT
    status,
    COUNT(*) AS jobs,
    MAX(attempt_count) AS max_attempt_count,
    MIN(next_attempt_at) AS oldest_next_attempt
FROM internal.account_deletion_jobs
GROUP BY status
ORDER BY status;

SELECT
    provider_revocation_status,
    manual_provider_revocation_required,
    COUNT(*) AS jobs
FROM internal.account_deletion_jobs
WHERE status <> 'completed'
GROUP BY provider_revocation_status, manual_provider_revocation_required
ORDER BY provider_revocation_status, manual_provider_revocation_required;

SELECT
    status,
    phase,
    COUNT(*) AS jobs,
    MAX(attempt_count) AS max_attempt_count,
    MIN(next_attempt_at) AS oldest_next_attempt
FROM public.pending_storage_deletions
GROUP BY status, phase
ORDER BY status, phase;

WITH claim_definition AS (
    SELECT pg_catalog.LOWER(
        pg_catalog.PG_GET_FUNCTIONDEF(
            'public.claim_pending_storage_deletions(integer)'::REGPROCEDURE
        )
    ) AS body
)
SELECT
    pg_catalog.POSITION(
        'inner join internal.account_deletion_jobs' IN body
    ) > 0 AS joins_private_job,
    pg_catalog.POSITION(
        'deletion_job.status = ''storage_pending''' IN body
    ) > 0 AS requires_storage_pending,
    pg_catalog.POSITION(
        'deletion_job.cleanup_completed_at is not null' IN body
    ) > 0 AS requires_cleanup,
    pg_catalog.POSITION(
        'from public.users as live_user' IN body
    ) > 0 AS vetoes_live_profile,
    pg_catalog.POSITION(
        'from public.scans as owned_scan' IN body
    ) > 0 AS vetoes_owned_scans
FROM claim_definition;

SELECT COUNT(*) AS fenced_due_storage_rows
FROM public.pending_storage_deletions AS deletion
LEFT JOIN internal.account_deletion_jobs AS deletion_job
  ON deletion_job.user_id = deletion.target_user_id
WHERE deletion.status IN ('pending', 'processing')
  AND deletion.next_attempt_at <= NOW()
  AND (
    deletion_job.status IS DISTINCT FROM 'storage_pending'
    OR deletion_job.cleanup_completed_at IS NULL
    OR deletion_job.storage_completed_at IS NOT NULL
    OR EXISTS (
      SELECT 1
      FROM public.users AS live_user
      WHERE live_user.id = deletion.target_user_id
    )
    OR EXISTS (
      SELECT 1
      FROM public.scans AS owned_scan
      WHERE owned_scan.user_id = deletion.target_user_id
    )
  );
```

Expected: at least one validated restrictive profile/Auth foreign key, both
validated restrictive Apple-credential foreign keys, zero missing decrypted
secrets, a nullable scan owner plus validated ownerless check, zero invalid
ownerless scans, zero legacy sentinel scans/profiles, zero synthetic all-zero
Auth users, all provider disposition rows satisfying their installed
constraints, all five scientific-retention booleans true, all five claim-fence
booleans true, an active cron, and `reaper_cron_active = true` plus
`reaper_credentials_configured = true` in the health row. The other health
fields reflect the current aggregate queue and must not contain identifiers. The
credential boolean checks nonblank effective values only; it does not validate
the URL or key. Recovery health must contain zero expired-unacknowledged proofs
and `maximum_active_capabilities_per_job <= 8`; review any nonzero active count
as aggregate in-flight work, never by printing proof, job, or account rows.

Manually dispatch `Account Deletion Health Monitor` once after the migration.
The run must complete successfully under the Production environment and retain
both summary artifacts. Its defaults fail on warning: 10/30 minutes for oldest
claimable work, 27/36 hours for oldest active work, and 25/100 jobs for
warning/critical backlog. The end-to-end threshold intentionally includes the
mandatory 25-hour delayed verification window. The same run must successfully
validate the deletion-recovery health shape and fail closed for any expired
unacknowledged proof or per-job cardinality above eight.

The deploy workflow must also prove the hosted recovery contract at the exact
deployed SHA: service credentials can execute the issue, recover, acknowledge,
and health routines with valid response shapes; every real anon/publishable
credential is denied direct RPC execution; and the public Edge route is
reachable but rejects a bounded malformed capability with `400 invalid_request`.
These are route/ACL/shape smokes only. They neither create a deletion job nor
replace the device crash-boundary matrix below.

`fenced_due_storage_rows` is an audit count, not an expected-zero correctness
gate. A nonzero result can identify historical outbox rows that the new routine
correctly leaves inert. Review those rows under restricted operator access; do
not sweep their prefixes or make them actionable merely to clear the count.

Smoke-test with two staging-only Apple accounts that each own at least one scan:
one authorized by the supporting iOS build and one legacy fixture authorized
before token capture was deployed. Confirm:

1. fresh Apple sign-in creates exactly one private credential mapping and one
   matching Vault secret without logging the code or token;
2. `/safe-delete` for the fresh account returns `200 completed` or `202 pending`
   with `manual_provider_revocation_required = false`;
3. the retained scan has `user_id IS NULL` and `is_tombstoned = true`;
4. all compatibility media URLs and structured media references are empty, and
   its semantic/public location labels, device context, notes, and custom tags
   are null/empty; exact location/elevation, time, taxonomy, identification,
   environmental, quality, and provenance fields equal their pre-deletion
   values;
5. anonymous table access does not return the tombstoned scan;
6. the original public profile is absent and one storage job exists with all
   five canonical prefixes;
7. before deletion, a deliberately stale/orphaned outbox row for a separate live
   fixture account cannot be returned by `claim_pending_storage_deletions`;
8. recreating the original public profile while the job is active is rejected;
9. a new upload-signing request is rejected while deletion is active;
10. Auth and the Vault credential remain present through `storage_pending`;
11. after the empty delayed verification pass, Apple revocation succeeds, the
    credential mapping and Vault secret disappear, provider status becomes
    `completed`, and only then does Auth disappear;
12. the terminal fresh-account job is `completed` with `user_id IS NULL`;
13. deleting the legacy fixture returns
    `manual_provider_revocation_required = true` without blocking privacy
    deletion;
14. iOS records the notice before sign-out, shows it after relaunch/foreground,
    opens Apple's instructions, and clears it only after explicit user
    acknowledgement;
15. an Apple revoke failure in the disposable/injected failure fixture retains
    Auth and the Vault token for the next claimed retry; and
16. on a physical device with a separate staging-only Apple account, removing
    Naturebook from Sign in with Apple causes the app to query the active
    provider-specific subject and clear that matching local session after Apple
    reports a non-authorized credential state. Reauthorize afterward and prove a
    new Vault credential registration succeeds. Do not log or retain the Apple
    subject while collecting this evidence;
17. terminate the supporting iOS build after capability/marker persistence but
    before `/safe-delete`, after server acceptance but before the receipt, after
    local Auth sign-out, after the SwiftData commit but before preferences
    cleanup, after verified preferences/runtime reset, after acknowledgement,
    and after Keychain proof removal. At every boundary, relaunch must remain on
    the blocking recovery surface, use the same proof, avoid restoring or
    creating an account, and converge exactly once;
18. repeat the lost-receipt case after removing the cached Auth session. The
    public `/recover-account-deletion` route must recover using only publishable
    `apikey` plus the capability, without a user Bearer token or any identity in
    the request/response/logs; and
19. prove a random/unknown capability leaves local cleanup fenced, while a
    disposable matched-expired fixture permits conservative local erasure,
    expiry-tolerant cleanup acknowledgement, and proof retirement without
    falsely claiming Apple-provider revocation;
20. with the operation-specific preparation receipt in the candidate, for
    protocol v2, terminate after the two-proof Keychain envelope, after
    non-destructive prepare but before commit, and after commit loses its HTTP
    response. The first two cases must recover as `not_committed` and preserve
    Auth/SwiftData; the committed case must recover pending/completed and
    perform cleanup exactly once;
21. prepare deletion from two devices for the same staging account, commit from
    one device (including the legacy authenticated intake path), and prove both
    recovery proofs resolve the same deletion job. Neither device may observe
    `not_committed` after the job exists, and each distinct acknowledgement
    proof may acknowledge only its own receipt; and
22. confirm the scheduled monitor reads
    `get_account_deletion_recovery_preparation_health()`, treats any expired
    preparation as critical until the bounded reaper prunes it, and the deploy
    smoke denies public credentials for all six v2 service RPCs.

Separately verify the selected older-binary rollout control: either an older
binary is prevented from starting legacy Apple deletion until it follows a clear
supported-update path, or the independent server fallback durably delivers
Apple's manual-removal instructions even though that binary ignores the new
response field. App Store availability of the new build is not evidence that
every installed binary has adopted the contract.

Do not use a real customer as the legacy fixture and do not manufacture one by
deleting a production Vault secret. Establish it before the staging rollout or
inside the disposable catalog.

The independent workflow is the SLA/stuck-job alert and is intentionally offset
from the reaper. Critical conditions are a disabled/missing cron, absent reaper
credentials, orphaned active storage work, oldest-due or end-to-end SLA
breaches, and critical backlog. Any retry error, expired lease, warning age, or
warning backlog is a warning; the default policy fails that run. Continue
structured-log alerts on `account_deletion_attempt_deferred`,
`account_deletion_reconciliation_deferred`, and
`account_storage_erasure_deferred` for immediate dependency failures.

On alert:

1. open the workflow's identity-free Markdown/JSON summary; do not print user
   IDs into logs, tickets, or chat;
2. if cron/configuration is false, restore the exact named cron and the Vault
   URL/service credential, then manually rerun the health workflow;
3. otherwise inspect bounded `safe-delete`, `reconcile-account-deletions`, R2,
   Apple, and Auth logs for the failing dependency without printing provider
   credentials or response bodies;
4. for an orphan critical, use restricted operator access to classify the exact
   outbox row, matching private job, request/audit provenance, live profile, and
   owned scans without copying identifiers outside that session;
5. if deletion intent is legitimate, restore it only through the reviewed
   durable request boundary; if the marker is stale or unauthorized, preserve
   evidence and prepare a reviewed forward metadata migration after provenance
   is understood;
6. repair the dependency and let claim-fenced, database-backed retries resume;
   and
7. escalate if oldest active age reaches 36 hours or backlog reaches 100.

Never recover a `pending`, `storage_pending`, or provider-pending job by
deleting Auth manually, deleting/copying a Vault token, or editing a cursor,
lease, provider status, or next-attempt timestamp. Never blanket-delete outbox
rows, sweep their prefixes, make them due, or run ad-hoc SQL merely to clear an
alert. A legacy Auth-first incident can be placed into the durable pipeline only
after an operator verifies the recorded UUID and invokes
`request_account_deletion` through a reviewed service-role or owner session.

Do not roll back by dropping the private table, unique outbox index, or cron;
that would discard deletion intent. Fix forward while keeping the reaper
available.

The provider-specific design, rotation procedure, client rollout limitation, and
complete exit gate are normative in
[`20-sign-in-with-apple-account-deletion.md`](./20-sign-in-with-apple-account-deletion.md).

#### Account-scoped image-loss containment and repair

The July 2026 incident response adds two migrations and one Edge Function:

- `20260726041109_fence_storage_erasure_claims.sql` is the containment boundary
  and must reach Postgres before any further reconciliation invocation is
  trusted;
- `20260726041338_repair_owned_scan_image_references.sql` installs the atomic
  metadata repair RPC; and
- `repair-scan-image` exposes owner-authenticated inspection and repair.

The normal workflow order—migrations before Edge bundles—is required. The SQL
claim fence protects against the existing worker immediately after migration; it
is not dependent on deploying a new worker bundle. If the five-prefix migration
is present but the fence migration is absent, treat account-storage
reconciliation as unsafe and apply the forward fence immediately. If deployment
is blocked, pause only the named account-deletion reconciliation cron under the
normal reviewed change-control procedure, record its prior state, and restore it
only after all claim-fence booleans below are true. Do not drop the job or
discard deletion intent.

Before deployment, retain successful output from:

```bash
cd services/supabase/functions
deno task test
cd ../../..

make validate-supabase-migrations

supabase --workdir services db start
supabase --workdir services db push --local
supabase --workdir services test db --local \
  services/supabase/tests/account_deletion_security.sql \
  services/supabase/tests/scan_image_repair_security.sql
```

After deployment:

1. confirm both migration versions are recorded;
2. require all five claim-definition booleans above to be true;
3. record and review `fenced_due_storage_rows` without printing UUIDs or keys;
4. verify a stale outbox row for a live staging fixture remains unclaimable;
5. call `/repair-scan-image` without `restored_object_key` for one healthy, one
   missing, and one unreferenced owned fixture URL;
6. repair one missing staging fixture and verify the new durable R2 object,
   ordered scan array, captured-media path, normalized asset, and Explore
   snapshot;
7. repeat the repair request and prove it is safe/idempotent. Commit the atomic
   metadata RPC while dropping its response and verify exact owner
   source/replacement reads recover success without deleting the replacement; if
   those reads are unavailable, the replacement must remain intact; and
8. review request-correlated logs for promotion or rollback failures without
   retaining raw object keys in public incident notes.

Repository mitigation, production deployment, production runtime verification,
and recovered-object coverage are separate status fields. Do not call the
incident resolved merely because the migration and function exist in `main`. The
canonical evidence, leading cause, recovery limits, and exit criteria are in the
[July 2026 incident report](../incidents/2026-07-account-scoped-r2-image-loss.md).

#### Explore media-health and reversible-quarantine release gate

Ship the Explore response to unexpected object loss as one compatibility unit:

1. `20260726144647_add_explore_media_quarantine_lifecycle.sql` commits the two
   enum values separately;
2. `20260726144754_implement_explore_media_quarantine_state_machine.sql` adds
   item/post health, private leases and continuity, projection gates,
   notifications, owner/service RPCs, audit rows, repair reset, and the
   five-minute cron;
3. `20260726174555_align_explore_author_publication_contract.sql` aligns author
   count/preview/grid visibility and adds owner and service aggregate summaries;
4. `20260729120000_align_explore_share_state_media_health.sql` aligns the
   owner-facing scan share-state visibility bit with moderation, aggregate
   quarantine, and usable-item projection boundaries while retaining the post
   identifier for repair;
5. deploy `reconcile-explore-media-health`, `get-explore-media-incidents`, and
   `ingest-r2-media-events`;
6. redeploy `get-explore-author-profile`, `get-explore-author-posts`, and
   `send-push-notification`;
7. verify Vault has `SUPABASE_URL` and an active current or legacy server key in
   the compatibility-named `SUPABASE_SERVICE_ROLE_KEY` slot, then configure
   bucket-scoped Object Read credentials in `R2_READ_ACCESS_KEY_ID` /
   `R2_READ_SECRET_ACCESS_KEY` at the GitHub and Supabase boundaries;
8. optionally configure the same high-entropy `R2_EVENT_WEBHOOK_SECRET` in
   GitHub/Supabase and the trusted Cloudflare Queue consumer; and
9. release the iOS owner banners, notification routes, repair refresh, and scan
   deletion warning only after the backend owner endpoints are available.

Do not combine the enum migration into the state-machine transaction: PostgreSQL
cannot safely use a newly added enum value in the same transaction. The
state-machine migration initializes existing rows as healthy/due and does not
claim historical loss without R2 evidence.

Pre-deploy:

```bash
make validate-supabase-migrations

deno test --config services/supabase/functions/deno.json \
  services/supabase/functions/reconcile-explore-media-health/worker_test.ts

supabase --workdir services db start
supabase --workdir services db push --local
supabase --workdir services test db --local \
  services/supabase/tests/explore_media_quarantine_security.sql \
  services/supabase/tests/scan_image_repair_security.sql
```

Use a disposable database for the integration tests. The tracked local
configuration uses the current `[local_smtp]` section expected by the pinned
Supabase CLI.

Post-deploy structural checks:

```sql
SELECT version
FROM supabase_migrations.schema_migrations
WHERE version IN (
  '20260726144647',
  '20260726144754',
  '20260726174555',
  '20260729120000'
)
ORDER BY version;

SELECT
  pg_catalog.HAS_FUNCTION_PRIVILEGE(
    'service_role',
    'public.claim_explore_media_health_checks(integer,integer)',
    'EXECUTE'
  ) AS service_can_claim,
  pg_catalog.HAS_FUNCTION_PRIVILEGE(
    'authenticated',
    'public.claim_explore_media_health_checks(integer,integer)',
    'EXECUTE'
  ) AS client_can_claim,
  pg_catalog.HAS_FUNCTION_PRIVILEGE(
    'authenticated',
    'public.get_owned_explore_media_incidents(uuid)',
    'EXECUTE'
  ) AS owner_can_list_incidents,
  pg_catalog.HAS_FUNCTION_PRIVILEGE(
    'authenticated',
    'public.get_owned_explore_publication_summary(uuid)',
    'EXECUTE'
  ) AS owner_can_read_publication_summary,
  pg_catalog.HAS_FUNCTION_PRIVILEGE(
    'authenticated',
    'public.get_explore_publication_health_summary()',
    'EXECUTE'
  ) AS client_can_read_global_summary,
  pg_catalog.HAS_FUNCTION_PRIVILEGE(
    'service_role',
    'public.get_explore_publication_health_summary()',
    'EXECUTE'
  ) AS service_can_read_global_summary,
  pg_catalog.HAS_FUNCTION_PRIVILEGE(
    'service_role',
    'public.get_scan_explore_share_state(uuid,uuid)',
    'EXECUTE'
  ) AS service_can_read_scan_share_state,
  pg_catalog.HAS_FUNCTION_PRIVILEGE(
    'authenticated',
    'public.get_scan_explore_share_state(uuid,uuid)',
    'EXECUTE'
  ) AS client_can_read_scan_share_state_directly;

SELECT jobname, schedule, active
FROM cron.job
WHERE jobname = 'reconcile_explore_media_health_every_five_minutes';
```

Require all four migration versions, `service_can_claim = true`,
`client_can_claim = false`, `owner_can_list_incidents = true`,
`owner_can_read_publication_summary = true`,
`client_can_read_global_summary = false`,
`service_can_read_global_summary = true`,
`service_can_read_scan_share_state = true`,
`client_can_read_scan_share_state_directly = false`, and one active
`*/5 * * * *` cron row.

Staging smoke matrix:

1. publish a two-image fixture and verify Feed, Map, author profile, detail,
   notifications, and public share agree;
2. delete one fixture object through the reviewed staging storage path;
3. verify the first direct check yields `suspected_missing` and leaves the item
   public;
4. after at least five minutes, verify the second direct `404` yields `missing`,
   the item is omitted, and the post remains public as `degraded`;
5. delete the second fixture object and repeat confirmation; verify
   `quarantined`, every public surface omits the post, and the owner endpoint,
   in-app notification, push, Profile explanation, and Scan Library banner
   expose recovery; verify `get_scan_explore_share_state(...)` retains the owner
   post UUID but reports `is_explore_feed_visible = false`;
6. verify the post row, `unshared_at`, likes, and comments are unchanged;
7. restore one object and run reconciliation; verify the post automatically
   returns as degraded and owner share-state visibility returns to `true`;
8. restore the second object; verify healthy state, one in-app `media_restored`,
   no restore push, and no owner banner;
9. mark the fixture author-unpublished and prove a later healthy check does not
   republish it; and
10. verify author-profile `published_post_count`, `preview_posts`, and all
    `get-explore-author-posts` pages contain the same canonical visible set;
11. verify the author-post response supplies `next_cursor` until the final page
    and `null` at the end; and
12. run `refresh_explore_post_media` while the fixture is quarantined and prove
    the private continuity ledger preserves both missing statuses.

Review recent run health without printing media URLs:

```sql
SELECT
  started_at,
  finished_at,
  status,
  claimed_count,
  healthy_count,
  missing_observation_count,
  retryable_error_count,
  error_count
FROM public.explore_media_health_reconciliation_runs
ORDER BY started_at DESC
LIMIT 20;
```

Alert when no successful run exists in 15 minutes, oldest due active media is
over 15 minutes, leases expire repeatedly, result recording fails, or confirmed
loss rises suddenly. A Cloudflare event may make a row due but is never proof;
scheduled direct-origin reconciliation is the correctness path.

The deploy workflow also invokes `get_explore_publication_health_summary()` with
the service-role key and prints only aggregate totals. Treat
`affected_author_count` as the production scope signal: `1` confirms an
account-scoped cohort at that moment; any larger value requires investigation of
additional owners. This smoke must never print owner IDs or media keys.

Rollback is fix-forward. Do not clear `missing`, set posts healthy in bulk,
delete notifications, or rewrite `unshared_at`. If the worker bundle is faulty,
pause only `reconcile_explore_media_health_every_five_minutes`, preserve item
and audit state, deploy the correction, then resume the same job. Existing
quarantined posts remain preserved while checks are paused.

Canonical product, schema, API, security, recovery, and monitoring details are
in
[Explore Media Health and Quarantine](./12-explore-media-health-and-quarantine.md).

#### Idle dispatch and lookalike write efficiency

The separate forward migrations
`20260917144755_skip_idle_explore_media_dispatch.sql` and
`20260917144804_avoid_unchanged_lookalike_writes.sql` reduce verified
unnecessary work. They do not establish the cause of the Disk I/O warning. No
worker bundle, client, request/response shape, or new public RPC is required.
Deployment to a named project remains a separate explicitly authorized
operation, with the existing exact-SHA Candidate Validation and release
controls.

The media migration changes only the named job command, preserving its
`*/5 * * * *` schedule and paused state. Fixed clock minutes divisible by ten
always dispatch; alternate ticks first check due media using the claim RPC's
publication, moderation, tombstone, due-time, and active-lease predicates. An
idle skipped tick reads no credentials and queues no HTTP request. Claiming and
locking stay in the claim RPC. Scheduled headers, batch 200, 300-second lease,
and 120-second timeout remain unchanged. Every actual invocation retains its
audit. Normally timed, fully idle operation therefore produces 144 scheduled
worker invocations daily instead of 288, without implying proportional disk
savings. Delayed starts use actual clock time; retain the existing 15-minute
missing-success alert and due-backlog alerts.

Lookalike persistence keeps service-only authorization, taxonomy validation, the
advisory lock, reviewed decisions, and curated provenance. Unchanged candidate
taxonomy and relationship values cause no dictionary/relationship updates; the
subject changes only when its compatibility array or attempt flag changes.
Existing valid relationships still count as persisted. Successful refreshes
retaining or materializing an unreviewed model relationship continue advancing
non-curated provenance freshness even when the relationship is unchanged.
Verified empty or wholly rejected results retain their existing provenance
behavior and do not create a refresh solely for the empty result. This
deliberately retains provenance writes for qualifying model relationships.

Before release, run the full **Supabase Candidate Validation** gate on the
reviewed candidate, including fresh disposable migration replay, catalogs,
privileges, recursive type checks, lint, database lint/advisors, and Deno tests
with a configured disposable database. The discovered pgTAP fixtures include
`explore_media_dispatch.sql`, `lookalike_write_efficiency.sql`, and the existing
`species_lookalike_recovery.sql`. The cron fixture executes the installed
command after substituting a controlled clock, covering idle heartbeat/skip, due
equality, active/expired leases, unpublication, moderation, and tombstones.
Synthetic HTTP requests are rolled back before pg_net can dispatch. Never run
these write fixtures against a hosted project.

The focused disposable benchmark and reciprocal concurrency test run with:

```sh
SUPABASE_DB_TEST_URL=postgresql://postgres:postgres@127.0.0.1:54322/postgres \
  deno test --frozen --config services/supabase/functions/deno.json \
  --allow-env --allow-net --allow-read=services/supabase \
  services/supabase/functions/_tests/backendWriteEfficiencyDb.test.ts
```

The benchmark extracts the historical routine into a temporary function and
compares 50 identical synthetic replays against the installed RPC, in separate
rolled-back transactions. It asserts identical accounting and compatibility
results, 100 dictionary/50 relationship updates before versus zero after, and 50
provenance updates in both cases. A disposable PostgreSQL 17 run on 2026-09-17
confirmed those counts, unchanged accounting/cache results, and successful
reciprocal concurrency. The instrumented 50-call batches took 157 ms
historically and 186 ms with the installed routine; this run demonstrates fewer
tuple updates, not a latency improvement. Trigger instrumentation and client
round trips affect elapsed time; do not extrapolate production latency or
physical I/O from this benchmark. The separate concurrency fixture commits two
synthetic species only within the disposable database, observes advisory-lock
blocking for reciprocal requests, verifies both directions, and cleans up its
rows. An ignored or inaccessible-database test is not passing evidence.

For hosted measurement, use `services/supabase/scripts/backend_io_snapshot.sql`
with an existing authenticated PostgreSQL 17 connection that can read monitoring
counters. It opens a short read-only transaction and records timestamps, reset
markers, tuple operations (including `net` and `cron`), query-ID
execution/block/WAL counters, server I/O/WAL counters, and media-worker
aggregate outcomes/backlog. It excludes query text, credentials, response
bodies, object keys, and owner identifiers. It does not install extensions or
reset statistics. If monitoring views are unavailable, record that limitation
rather than changing the server.

Run it twice, 15 minutes apart, retaining outputs outside the repository:

```sh
# Existing libpq connection settings must already identify the intended project.
# Do not place connection secrets in command arguments or retained evidence.
psql -X -q -f services/supabase/scripts/backend_io_snapshot.sql > /tmp/merian-io-before.jsonl
# Wait 15 minutes, then run the identical read-only query set.
psql -X -q -f services/supabase/scripts/backend_io_snapshot.sql > /tmp/merian-io-after.jsonl
```

Compare counter deltas only across matching server/reset intervals; a restart,
reset, deallocation, or disappearing query ID makes affected deltas incomplete.
Table counters can also be reset individually; reject negative or otherwise
inconsistent deltas. Keep nested and top-level query totals separate. The
15-minute worker aggregates are window summaries, not cumulative counters to
subtract. No returned status rows means no starts in that window. Tuple/block
counters and WAL are not a substitute for platform disk throughput/IOPS;
Supabase CLI 2.109.1 `traffic-profile` estimates its write blocks from relation
pages and tuple operations. See
[Supabase inspection guidance](https://supabase.com/docs/guides/observability/inspect)
and
[PostgreSQL statement counters](https://www.postgresql.org/docs/17/pgstatstatements.html).

After a separately authorized deployment, compare worker invocation counts,
oldest due backlog, errors, memory/swap, and actual disk throughput/IOPS and
burst budget over 24–48 hours. Record compute size and any resize timestamp;
measure a Nano-to-Micro upgrade separately. Do not reset counters, clean data,
or perform a compute upgrade as part of this measurement. Fix forward if needed,
preserving media health, publication intent, provenance, and audit history.
Never reactivate an intentionally paused job as an optimization step.

#### Run 1461 partial-production recovery

Run 1461 committed the species-count, export, and durable deletion-state
migrations individually, then failed before recording `20260725035737` and
before deploying Edge Functions. Until a corrective workflow succeeds, do not
exercise account deletion in production.

On the next push:

1. Supabase should skip the three already-recorded migrations.
2. It should execute and record the no-op `20260725035737` bridge.
3. It should apply `20260725041308` and the later account/storage hardening
   migration, then deploy the complete function fleet.
4. Run the invariant queries and staging-only smoke test above.

Do not mark the failed version applied with migration repair, insert an all-zero
`auth.users` row, drop/disable the production foreign key, or edit one of the
already-applied migrations. If the forward migration encounters a lock timeout,
stop deliberate account-deletion testing, allow the conflicting transaction to
finish, and rerun the workflow unchanged.

`legacy_auth_sentinel_requires_operator_removal` means an out-of-band workaround
created the forbidden all-zero Auth principal. Verify that exact reserved UUID
has no legitimate identity or sessions, remove it through the Supabase Auth
Admin API/dashboard, and rerun. Do not delete arbitrary Auth rows from SQL.

Workflow run 1460 separately caught two disposable-catalog test regressions:
direct `public.users` fixtures must first create matching transactional Auth
fixtures, and the deferred species-ledger foreign key must be referenced as
`internal.user_species_scan_counts_species_id_fkey`. Keep both protections in
the complete disposable database gate.

### Darwin Core Export Release Gate

Migrations `20260724230849_harden_dwca_export_jobs.sql`,
`20260725052339_bound_dwca_export_work.sql`, and the ordered source-bound pair
`20260725175312_bound_dwca_export_source_bytes.sql` /
`20260725180321_validate_dwca_export_source_bounds.sql`, and
`20260726025103_snapshot_dwca_export_sources.sql`, followed by
`20260726230837_scale_dwca_export_continuations.sql` and
`20260727233841_add_public_web_explore_boundary_and_immutable_dwca_rows.sql`,
then `20260728001723_repair_dwca_privacy_visibility_and_snapshot_work.sql`, then
`20260728035237_harden_dwca_downloads_and_scan_finalization.sql`, must land with
`request-export-dwca`, the resumable `export-dwca` bundle, `download-dwca`, and
`reconcile-dwca-archive-cleanup`. This describes migration/bundle compatibility,
not production sign-off; the active evidence gate must still pass before
promotion. Before the first deployment, generate a dedicated version-1 pseudonym
key:

Forward migration `20260728133835_disable_dwca_exports_for_launch.sql` must
follow that sequence for the initial launch. It creates the private default-off
release singleton, installs the alphabetically first BEFORE INSERT gate,
replaces request check-then-insert with one release-row-locked,
account-serialized service-only RPC, terminalizes nonterminal generations,
revokes capabilities, enqueues known archives, clears terminal work
manifests/leases, and unschedules only `resume_dwca_exports_every_minute`. It
must deploy with the gate-aware request, worker, and download bundles plus the
Release iOS flag defaulting off.
`reconcile_dwca_archive_cleanup_every_five_minutes` must remain active.

The same final migration must precede the updated `delete-scan`, all four
scan-producing routes, `replay-scan-ingestion`, and
`reconcile-scan-media-assets`, and must deploy `reconcile-scan-deletions` in the
same release unit. Confirm `internal.scan_deletion_tombstones` is RLS-enabled
and has no API-role table privileges; `request_scan_deletion(uuid,uuid)`,
`request_observation_deletion(uuid,uuid)`, `complete_scan_deletion(uuid,uuid)`,
`request_nonbiological_scan_retention_deletions(integer)`,
`claim_scan_deletion_jobs(...)`, `release_scan_deletion_job(...)`, and
`get_scan_deletion_health()` must be executable only by `service_role`. In
staging, interrupt deletion after its request transaction, stop the client
retry, verify a delayed scan update and owner-row recovery both fail, then let
the independent server reaper finish it. R2 404 must converge to success, the
scan row must disappear, and the private tombstone must remain completed with
`user_id`, `claim_token`, and `lease_expires_at` null. Finally run account
deletion on a fixture with a pending scan deletion tombstone and verify the same
unlink/completion state while the scan UUID fence remains.

Before pushing the migration, run a read-only legacy-data audit. Any nonzero
count will make constraint validation stop the deployment and must be corrected
through a reviewed data repair, not by dropping or leaving the constraint
unvalidated:

```sql
SELECT
    COUNT(*) FILTER (
        WHERE NOT internal.text_array_elements_are_bounded(
            video_storage_urls,
            5,
            4096
        )
    ) AS invalid_video_arrays,
    COUNT(*) FILTER (
        WHERE NOT internal.text_array_elements_are_bounded(
            audio_storage_urls,
            5,
            4096
        )
    ) AS invalid_audio_arrays,
    COUNT(*) FILTER (
        WHERE NOT internal.text_array_elements_are_bounded(
            custom_tags,
            50,
            256
        )
    ) AS invalid_tag_arrays,
    COUNT(*) FILTER (
        WHERE user_identification_override IS NOT NULL
          AND OCTET_LENGTH(user_identification_override) > 1024
    ) AS invalid_override_text
FROM public.scans;
```

After migration replay, verify the API-role boundary explicitly:

```sql
SELECT
    HAS_TABLE_PRIVILEGE('anon', 'public.scans', 'INSERT')
        AS anon_can_insert,
    HAS_TABLE_PRIVILEGE('anon', 'public.scans', 'UPDATE')
        AS anon_can_update,
    HAS_TABLE_PRIVILEGE('anon', 'public.scans', 'DELETE')
        AS anon_can_delete,
    HAS_TABLE_PRIVILEGE('authenticated', 'public.scans', 'INSERT')
        AS authenticated_can_insert,
    HAS_TABLE_PRIVILEGE('authenticated', 'public.scans', 'UPDATE')
        AS authenticated_can_update,
    HAS_TABLE_PRIVILEGE('authenticated', 'public.scans', 'DELETE')
        AS authenticated_can_delete;

SELECT
    HAS_TABLE_PRIVILEGE('anon', 'public.scans', 'SELECT')
        AS anon_can_read,
    HAS_TABLE_PRIVILEGE('authenticated', 'public.scans', 'SELECT')
        AS authenticated_can_read,
    HAS_TABLE_PRIVILEGE('service_role', 'public.scans', 'SELECT')
        AS service_role_can_read,
    HAS_TABLE_PRIVILEGE('service_role', 'public.scans', 'INSERT')
        AS service_role_can_insert,
    HAS_TABLE_PRIVILEGE('service_role', 'public.scans', 'UPDATE')
        AS service_role_can_update,
    HAS_TABLE_PRIVILEGE('service_role', 'public.scans', 'DELETE')
        AS service_role_can_delete,
    HAS_TABLE_PRIVILEGE('service_role', 'public.scans', 'TRUNCATE')
        AS service_role_can_truncate,
    HAS_TABLE_PRIVILEGE('service_role', 'public.scans', 'REFERENCES')
        AS service_role_has_references,
    HAS_TABLE_PRIVILEGE('service_role', 'public.scans', 'TRIGGER')
        AS service_role_has_trigger,
    HAS_TABLE_PRIVILEGE('service_role', 'public.scans', 'MAINTAIN')
        AS service_role_can_maintain;

SELECT grantee, column_name
FROM information_schema.column_privileges
WHERE table_schema = 'public'
  AND table_name = 'scans'
  AND privilege_type = 'UPDATE'
  AND grantee IN ('anon', 'authenticated')
ORDER BY grantee, column_name;

SELECT
    checks.signature,
    HAS_FUNCTION_PRIVILEGE('anon', checks.signature, 'EXECUTE')
        AS anon_can_execute,
    HAS_FUNCTION_PRIVILEGE(
        'authenticated',
        checks.signature,
        'EXECUTE'
    ) AS authenticated_can_execute,
    HAS_FUNCTION_PRIVILEGE(
        'service_role',
        checks.signature,
        'EXECUTE'
    ) AS service_role_can_execute
FROM (
    VALUES
        ('public.update_owned_scan_custom_tags(uuid,text[])'),
        ('public.update_owned_scan_identification_review(uuid,text,boolean,uuid,public.user_review_state)'),
        ('public.request_nonbiological_scan_retention_deletions(integer)')
) AS checks(signature);
```

All six client-mutation table booleans must be false. The three read and three
canonical `service_role` mutation booleans must be true; the four extra
`service_role` authority booleans must be false. `anon` must have no UPDATE
column rows; `authenticated` must have exactly the five documented tag/review
columns and no owner/media/privacy column. Any `PUBLIC` table or column ACL is a
release blocker. Each metadata RPC row must be `false`, `true`, `false`; the
retention RPC row must be `false`, `false`, `true`. Remove the five-column
bridge only after the minimum supported app version uses both metadata RPCs. In
staging, copy another owner's otherwise-valid public media URL into a controlled
legacy fixture, delete the fixture scan, and prove that only the exact
canonical-owner URL was sent to R2. The foreign object must remain. Also prove
that a no-ledger recovery request returns `deferred`, while an existing
complete-but-missing, exact `replay_exhausted`, or exact post-result-proven
`media_reconciliation_abandoned` fixture can recover once. The same abandonment
reason without its composite dead-letter/quota/media-lifecycle proof must remain
deferred; so must a historical dead letter older than later charged
normal/server-replay authority. Run the quota pruner in the same rolled-back
fixture and prove all exact failed/committed normal and replay reservations
survive as chronological authority while the terminal ledger is unresolved,
exact refunded and unrelated old rows prune normally, and resolution restores
the 30-day boundary.

```bash
openssl rand -base64 32
```

Store the output as `DWCA_PSEUDONYM_HMAC_KEY_V1` in the GitHub `Production`
environment. Do not reuse a JWT secret, service-role key, R2 credential, Resend
key, or an example value. CI requires valid Base64 decoding to at least 32 bytes
and synchronizes the exact value to Supabase before function deployment.

The download endpoint requires the existing bucket-scoped
`R2_READ_ACCESS_KEY_ID` / `R2_READ_SECRET_ACCESS_KEY` credentials. Optional
`DWCA_DOWNLOAD_IP_HASH_SECRET` can provide a dedicated Base64/random server-only
HMAC secret; without it, the shared client-address helper domain-separates the
active platform server key. This optional value belongs in Supabase Edge
secrets, not Vercel or an iOS configuration.

#### Initial-launch disabled verification

Run these checks as a database administrator immediately after migration push:

```sql
SELECT singleton, enabled, updated_at
FROM internal.dwca_export_release_control;

SELECT status, COUNT(*)
FROM public.export_jobs
WHERE status IN ('pending', 'processing')
GROUP BY status;

SELECT COUNT(*) AS live_download_grants
FROM internal.export_download_grants
WHERE revoked_at IS NULL
  AND cleaned_at IS NULL;

SELECT jobname, active
FROM cron.job
WHERE jobname IN (
    'resume_dwca_exports_every_minute',
    'reconcile_dwca_archive_cleanup_every_five_minutes'
)
ORDER BY jobname;
```

Require exactly one release-control row with `enabled = false`, zero
pending/processing jobs, zero live download grants, no active continuation cron,
and one active archive-cleanup cron. With real credentials, require anon and
publishable requests to the service-only release RPC to fail, a valid
permanent-account `/request-export-dwca` call to return
`403 feature_unavailable`, a valid service-key `/export-dwca` call to return
`200` with `"disposition":"disabled"`, and any old capability URL to return
no-store `410 download_unavailable`. Confirm a Release archive does not contain
the Settings export section. These negative checks—not an iOS screenshot
alone—prove the launch gate.

The DwC-A health monitor remains enabled. Export backlog and due counts should
stay zero; archive-cleanup backlog may be temporarily nonzero while revoked
objects drain. Alert on cleanup age/leases normally. Do not silence that monitor
or unschedule cleanup merely because generation is disabled.

#### Later DwC-A feature enable

Do not update the private singleton ad hoc and do not flip only the iOS default.
Enabling is a separate release requiring:

1. exact-SHA fresh-catalog and complete Edge/tooling/iOS checks;
2. hosted maximum-shape snapshot, page, assembly, R2 multipart, Resend,
   capability, and cleanup measurements inside agreed PostgreSQL and smallest
   published Edge budgets;
3. production R2 lifecycle, credential, pseudonym-key, catalog ACL/RLS,
   service-key, monitor, and provider smokes;
4. a reviewed forward migration that sets the singleton true and restores the
   bounded once-per-minute continuation schedule from
   `20260726230837_scale_dwca_export_continuations.sql`; and
5. server-first promotion and negative/positive smoke before a later iOS Release
   changes `.dwcaExports` to true in
   `apps/ios/Merian/Configuration/FeatureFlags.swift`.

A rollback is another forward migration that first sets the singleton false,
unschedules continuation, terminalizes nonterminal jobs, revokes capabilities,
and enqueues archives using the same parent-row/advisory-lock order. Keep
archive cleanup running. Never rewrite migration
`20260728133835_disable_dwca_exports_for_launch.sql` after it reaches a shared
environment.

When enabled, the public request route queues personal exports only. Do not
expose global scope to iOS or ordinary authenticated callers; repository-wide
exports require a reviewed internal workflow. Every job pins immutable canonical
budgets: 5,000 CSV rows and an 8 MiB archive by default, with hard database
ceilings of 20,000 rows and 16 MiB.

When enabled, the worker does not finish a complete export in `waitUntil`. A
minute-level cron synchronously drains five-job oldest-due waves. Each claim
still performs only one occurrence page, multimedia page, assembly, or delivery
phase; the dispatcher starts no new phase after its 40-second soft cutoff and
attempts at most 40 phases. Successfully advanced jobs rotate behind older due
work, while failed/contended IDs are suppressed for the rest of that invocation.
The database caps data pages at 100 scans and 256 KiB of serialized source under
the active claim; validated row checks bound media, interactions, and selected
taxonomy before the read. Job insertion examines at most the canonical row
budget plus one lookahead as UUIDs, then a parameterized lateral cursor
projects, measures, and inserts one DTO at a time. Total source JSON is limited
to four times the archive budget with a 64 MiB hard cap; projection stops at the
first violation and removes partial rows. Confirmed identity is authoritative.
Exact GPS keys are persisted only for an opted-in, snapshot-unprotected personal
export. A later scan or ordinary edit cannot change immutable DTO content.

The compact page hash remains, and a separate full-member predicate verifies
count, version, durable invalidation, current eligibility, and every stored hash
before assembly, staging, email, and completion. Relevant scan and taxonomy
changes durably invalidate affected jobs. A mismatch is terminal and removes
download authority immediately while durable cleanup removes the uploaded/staged
object. Opaque application capabilities stay in private work state while
processing; the public application URL and completed status appear in one
final-fence transaction. Failed jobs purge DTO rows immediately; completed DTOs
remain only until verified grant cleanup. Every download click reruns the
full-member predicate before a read-only R2 redirect valid for at most 30
seconds. A fixed-capacity incremental encoder caps CSV output at 512 KiB. CSV
pages are stored as claim-token-fenced R2 chunks and committed to a durable
cursor/manifest with cumulative budgets. These phase, deadline, and byte
boundaries are the production memory/time contract.

Every mixed source/grant/cleanup transition must lock in this order: canonical
`public.export_jobs` row `FOR UPDATE`, per-job advisory generation lock, then
child rows. Privacy triggers visit affected job UUIDs in order. A lock timeout
is a failed release gate; do not bypass the helper or weaken timeouts. The
fresh-catalog suite must exercise delivery, privacy invalidation, job deletion,
and stale cleanup concurrently to prove no deadlock or cross-generation
revocation.

Do not take an export-parent row lock from a scan/species `TRUNCATE` trigger.
The statement already owns source-table `ACCESS EXCLUSIVE`, while an export
worker can own the parent and wait for source-table `ACCESS SHARE`; requesting
the parent there would deadlock. The reviewed trigger only sets monotonic
`source_state.invalidated_at`/reason values. Click-time authorization then fails
closed, and the independent cleanup claimant discovers those states through
`export_job_source_state_invalidated_cleanup_idx`, visits parents in UUID order,
revokes grants, and enqueues archives. Revoked-grant discovery is supported by
`export_download_grants_revoked_due_idx`.

Before the database push, run this owner-only, read-only legacy-row preflight.
It must return zero rows. Repair invalid source values through the canonical
data path; do not skip validation or weaken the limits:

```sql
BEGIN TRANSACTION READ ONLY;
SET LOCAL search_path TO pg_catalog;

WITH violations AS (
    SELECT
        'public.scans'::TEXT AS source_table,
        scans.id::TEXT AS record_id
    FROM public.scans AS scans
    WHERE CARDINALITY(scans.image_storage_urls) > 24
       OR EXISTS (
           SELECT 1
           FROM UNNEST(scans.image_storage_urls) AS media(url)
           WHERE media.url IS NULL
              OR OCTET_LENGTH(media.url) > 4096
              OR media.url ~ '[[:cntrl:]]'
       )
       OR (
           scans.ecological_interactions IS NOT NULL
           AND (
               CARDINALITY(scans.ecological_interactions) > 10
               OR EXISTS (
                   SELECT 1
                   FROM UNNEST(scans.ecological_interactions)
                       AS interactions(value)
                   WHERE interactions.value IS NULL
                      OR OCTET_LENGTH(interactions.value) > 2048
                      OR interactions.value ~ '[[:cntrl:]]'
               )
           )
       )
    UNION ALL

    SELECT
        'public.species_dictionary',
        species.id::TEXT
    FROM public.species_dictionary AS species
    WHERE OCTET_LENGTH(species.scientific_name) > 1024
       OR OCTET_LENGTH(species.kingdom) > 512
       OR OCTET_LENGTH(species.phylum) > 512
       OR OCTET_LENGTH(species.class) > 512
       OR OCTET_LENGTH(species."order") > 512
       OR OCTET_LENGTH(species.family) > 512
       OR OCTET_LENGTH(species.genus) > 512
       OR (
           species.iucn_red_list_status IS NOT NULL
           AND OCTET_LENGTH(species.iucn_red_list_status) > 128
       )
)
SELECT
    violations.source_table,
    COUNT(*) AS violation_count,
    (ARRAY_AGG(violations.record_id ORDER BY violations.record_id))[1:10]
        AS sample_ids
FROM violations
GROUP BY violations.source_table
ORDER BY violations.source_table;

ROLLBACK;
```

Because production migrations precede function bundles, applying the migration
creates a private two-hour legacy payload deadline. Only jobs created in that
finite cohort receive canonical row hints understood by the previous bundle.
Pre-existing nonterminal jobs remain eligible to finish under the same bounded
compatibility path but do not receive a new webhook merely because the migration
landed. After the deadline, new webhook bodies contain `job_id` only and the
database rejects direct processing without a claim. The hardened bundle ignores
the hints at all times. If function deployment has not converged by the
deadline, export intake fails closed: finish or roll forward the function
deployment and let affected jobs reach the watchdog/retry path. Do not extend
the private deadline or weaken the claim trigger out of band. Once a new worker
has claimed a cohort job, the transition trigger rejects an old bundle's
redundant `processing` write, raw failure, and staged-result overwrite; terminal
result fields are immutable. The previous bundle did not inspect update errors
reliably, so do not manually redeliver a cohort job while an old invocation may
still be running. The new worker never claims an unclaimed cohort row already
marked `processing`; let the 30-minute watchdog fail it and then issue a new
request.

The checked-in migration uses ordinary idempotent index DDL because fresh-schema
pipeline replay cannot run `CREATE INDEX CONCURRENTLY`. Before the production
push, inspect `pg_stat_user_tables.n_live_tup` for `public.scans`. If an
ordinary build would hold the scan-write lock for an unacceptable interval, use
an owner connection in a supervised pre-deploy window:

```sql
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_scans_dwca_personal_keyset
    ON public.scans (user_id, id)
    WHERE is_live_capture = TRUE
      AND ecology_type <> 'domesticated';

CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_scans_dwca_global_keyset
    ON public.scans (id)
    WHERE is_live_capture = TRUE
      AND ecology_type <> 'domesticated'
      AND geoprivacy = 'open';

SELECT
    index_class.relname,
    index_row.indisvalid,
    index_row.indisready
FROM pg_catalog.pg_index AS index_row
JOIN pg_catalog.pg_class AS index_class
  ON index_class.oid = index_row.indexrelid
WHERE index_class.relname IN (
    'idx_scans_dwca_personal_keyset',
    'idx_scans_dwca_global_keyset'
);
```

Both flags must be true before the normal deployment. The migration's
`IF NOT EXISTS` statements then converge without rebuilding those indexes. Do
not run concurrent index DDL inside `supabase db push`.

Preflight:

```bash
deno fmt --check \
  services/supabase/functions/export-dwca \
  services/supabase/functions/download-dwca \
  services/supabase/functions/reconcile-dwca-archive-cleanup \
  services/supabase/functions/reconcile-scan-deletions \
  services/supabase/functions/request-export-dwca \
  services/supabase/functions/_tests/dwcaLaunchGateCoverage.test.ts \
  services/supabase/functions/_tests/exportDwcaMigrationContract.test.ts \
  services/supabase/functions/_tests/dwcaDownloadAndScanFinalizationMigrationContract.test.ts \
  services/supabase/functions/_tests/exportDwcaSecurityCoverage.test.ts \
  services/supabase/functions/_tests/publicWebExploreCoverage.test.ts \
  services/supabase/functions/_tests/publicWebExploreMigrationContract.test.ts

deno test --frozen \
  --config services/supabase/functions/deno.json \
  --allow-read=services/supabase/functions,services/supabase/migrations,services/supabase/scripts,services/supabase/tests,apps/ios,.github/workflows \
  services/supabase/functions/_tests/dwcaLaunchGateCoverage.test.ts \
  services/supabase/functions/_tests/exportDwcaMigrationContract.test.ts \
  services/supabase/functions/_tests/dwcaDownloadAndScanFinalizationMigrationContract.test.ts \
  services/supabase/functions/_tests/exportDwcaSecurityCoverage.test.ts \
  services/supabase/functions/_tests/publicWebExploreCoverage.test.ts \
  services/supabase/functions/_tests/publicWebExploreMigrationContract.test.ts \
  services/supabase/functions/export-dwca/archive_test.ts \
  services/supabase/functions/export-dwca/crc32_test.ts \
  services/supabase/functions/export-dwca/db_test.ts \
  services/supabase/functions/export-dwca/drain_test.ts \
  services/supabase/functions/export-dwca/index_test.ts \
  services/supabase/functions/_shared/dwcaReleaseState_test.ts \
  services/supabase/functions/export-dwca/mail_test.ts \
  services/supabase/functions/export-dwca/pseudonym_test.ts \
  services/supabase/functions/export-dwca/storage_test.ts \
  services/supabase/functions/export-dwca/worker_test.ts \
  services/supabase/functions/export-dwca/zip_test.ts \
  services/supabase/functions/download-dwca/handler_test.ts \
  services/supabase/functions/download-dwca/db_test.ts \
  services/supabase/functions/reconcile-dwca-archive-cleanup/worker_test.ts \
  services/supabase/functions/reconcile-dwca-archive-cleanup/db_test.ts \
  services/supabase/functions/request-export-dwca/db_test.ts \
  services/supabase/functions/delete-scan/db_test.ts \
  services/supabase/functions/reconcile-scan-deletions/worker_test.ts \
  services/supabase/functions/reconcile-scan-deletions/db_test.ts

deno test --frozen \
  --config services/supabase/functions/deno.json \
  --allow-read=services/supabase/migrations \
  services/supabase/functions/_tests/exportDwcaMigrationContract.test.ts

supabase --workdir services db push --local
supabase --workdir services test db --local \
  services/supabase/tests/privileged_routine_security.sql \
  services/supabase/tests/export_dwca_security.sql \
  services/supabase/tests/export_dwca_snapshot_security.sql \
  services/supabase/tests/dwca_export_queue_security.sql \
  services/supabase/tests/dwca_export_launch_gate_security.sql \
  services/supabase/tests/dwca_download_and_scan_finalization_security.sql \
  services/supabase/tests/public_web_explore_security.sql
```

Keep the focused Deno read roots synchronized with every file read through
`Deno.readTextFile` or another explicit filesystem API. Local module discovery
does not authorize those transitive contract reads. In particular,
`dwcaDownloadAndScanFinalizationMigrationContract.test.ts` inspects both
`services/supabase/tests` catalog fixtures and `apps/ios` release-boundary
sources. `services/supabase/scripts/tooling_gate_test.ts` rejects a focused
workflow command that includes this contract without both roots. Run 1539 is
negative evidence for this rule: 122 tests completed, but fixture loading then
failed because `services/supabase/tests` was absent from `--allow-read`.

The database test must prove all three source constraints are validated, API
roles cannot read the immutable DTO store/projection, only `service_role` can
execute the source-page RPC, a byte ceiling can stop a page before its row
ceiling, and the returned completion flag remains false when more keyset work
exists. Both phases must retain creation-time DTOs, confirmed identity must win
over the original AI identity, ordinary source edits must leave the stored DTO
unchanged, privacy revocation in the current candidate page must return no
payload, failed status must purge DTOs, and queue health must distinguish due,
live-claim, and expired-claim work without widening its ACL. The new catalog
test must additionally prove hash-indexed grants, distributed rate limits,
click-time full-source revocation, leased archive cleanup and health, atomic
claim-versus-recovery ordering, claimed-key disposition checks, and
completion-last canonical media verification. It must also prove a stale cleanup
generation cannot revoke a replacement grant or purge active source state, and
that every mixed DwC-A transition uses the parent-first generation lock. Those
existing assertions are insufficient for release.

The exact-SHA database/worker suites must pass the implemented regression
scenarios: revoke an early row after final paging, revoke after preparation and
after staging, and prove full-member validation blocks assembly, email, and
completion while removing/inactivating the object. Personal/global
protected-species escalation and deletion/tombstoning must cover applicable
windows. A stale claim must be unable to pass any final validation or side
effect.

Migration
`20260727233841_add_public_web_explore_boundary_and_immutable_dwca_rows.sql`
fences and restarts all nonterminal export preparation because hash-only source
membership cannot be upgraded into immutable DTOs. Expect prior attempt-scoped
CSV objects to become lifecycle-cleaned orphans. Repair migration
`20260728001723_repair_dwca_privacy_visibility_and_snapshot_work.sql` replaces
the all-projection aggregate with UUID lookahead plus row-at-a-time lateral
cursor enforcement. Do not use a successful small fixture as scale proof:
capture hosted statement duration, temporary bytes, WAL, lock age, and memory
pressure. A lock or statement timeout is a deployment failure; inspect active
export RPCs and roll forward rather than manually copying live rows into the
private source table.

Migration `20260726235158_amortize_dwca_archive_crc.sql` intentionally fences
and restarts nonterminal jobs in occurrence, multimedia, or assembly because
their legacy temporary manifests have no durable CRC. It reuses the existing
immutable membership snapshot and does not restart jobs already delivering a
staged archive. Expect old attempt-scoped CSV objects to become
lifecycle-cleaned orphans; do not manually splice them into the new manifest.
The migration locks affected canonical job rows in UUID order before chunk-table
DDL. If its ten-second lock timeout expires, inspect active export RPCs and
retry the deployment rather than weakening the lock order. A worker already
inside an export database routine can finish before the fence; the migration
re-evaluates its committed phase. A worker in an affected phase still doing R2
I/O blocks at its next fenced database transition and loses its deleted claim
after commit.

Supabase's
[canonical Edge Function limits](https://supabase.com/docs/guides/functions/limits),
verified 2026-07-26, currently list 2 seconds of active CPU and 256 MB of memory
per hosted request. The
[CPU troubleshooting page](https://supabase.com/docs/guides/troubleshooting/edge-function-cpu-limits)
still lists 200 milliseconds, while the newer
[546 guide](https://supabase.com/docs/guides/troubleshooting/edge-function-546-error-response)
lists 2 seconds and 250 MB. Do not resolve this documentation mismatch by
assuming the larger budget is safely available. Preserve the bounded phase
shapes and recheck the canonical page and hosted behavior for every ceiling
change.

After the repair migration passes preflight, queue one personal test export and
deliberately redeliver the same job UUID while a phase owns the lease. Both
wake-ups return `200`; no phase is owned by both workers, a contended attempt
reports `not_claimed` without source/provider work, and each targeted response
reports exactly one or zero attempted steps without discovering unrelated jobs.
Confirm a separate empty-body minute-cron wake-up advances several fast pages in
one invocation while reporting no more than 40 attempted steps.

Before production sign-off, run a reviewed internal export at the maximum
intended row/archive shape in staging or an equivalent hosted project. Inspect
the function Metrics and Logs during preparation and assembly. There must be no
HTTP 546 response, `WORKER_RESOURCE_LIMIT`, `CPU Time exceeded`, or unexpected
isolate retirement, and queue oldest-due age must recover after the job. Record
the tested commit, job UUID, canonical budgets, observed CPU/memory range, and
result in the deployment evidence. A local CRC microbenchmark validates the
algorithmic regression only and cannot satisfy this hosted release gate.

The hosted sign-off must also exercise final eligibility invalidation after
preparation and after staging. No email or usable download may survive that
invalidation. Record object cleanup/inaccessibility as evidence alongside Edge
resource metrics.

The storage test suite also proves that an S3-compatible HTTP-200 `<Error>`
completion body is rejected and that R2/Resend response bodies stop at their
byte ceilings. After completion, verify with an owner connection:

```sql
BEGIN TRANSACTION READ ONLY;
SET LOCAL search_path TO pg_catalog;

SELECT
    jobs.id,
    jobs.user_id,
    jobs.export_scope,
    jobs.pseudonym_key_version,
    jobs.max_export_rows,
    jobs.max_archive_bytes,
    jobs.status,
    jobs.archive_object_key,
    jobs.archive_ready_at,
    jobs.failure_code,
    claims.attempt_count,
    claims.lease_expires_at
FROM public.export_jobs AS jobs
LEFT JOIN internal.export_job_claims AS claims
  ON claims.job_id = jobs.id
WHERE jobs.id = '<test-job-uuid>'::UUID;

SELECT
    work.phase,
    work.occurrence_after_id,
    work.multimedia_after_id,
    work.occurrence_rows,
    work.multimedia_rows,
    work.csv_bytes,
    work.chunk_sequence,
    work.retry_count
FROM internal.export_job_work AS work
WHERE work.job_id = '<test-job-uuid>'::UUID;

SELECT
    source_state.snapshot_version,
    source_state.snapshot_at,
    source_state.source_scan_count,
    source_state.source_byte_count,
    source_state.max_source_bytes,
    source_state.source_too_large,
    source_state.purged_at,
    (
        SELECT COUNT(*)
        FROM internal.export_job_source_rows AS source_rows
        WHERE source_rows.job_id = source_state.job_id
    ) AS retained_source_rows
FROM internal.export_job_source_state AS source_state
WHERE source_state.job_id = '<test-job-uuid>'::UUID;

SELECT
    chunks.phase,
    chunks.sequence,
    chunks.byte_count,
    chunks.crc32,
    chunks.object_key ~
        '/work/(occurrence|multimedia)/[0-9]{8}-[0-9a-f-]{36}\.csv$'
        AS claim_fenced_key
FROM internal.export_job_chunks AS chunks
WHERE chunks.job_id = '<test-job-uuid>'::UUID
ORDER BY
    CASE chunks.phase WHEN 'occurrence' THEN 0 ELSE 1 END,
    chunks.sequence;

SELECT
    protocol.legacy_payload_until,
    protocol.legacy_payload_until > NOW() AS rollout_cohort_open
FROM internal.export_worker_protocol AS protocol
WHERE protocol.singleton;

SELECT
    health.generated_at,
    health.backlog_count,
    health.due_count,
    health.active_claim_count,
    health.expired_claim_count,
    health.oldest_due_at,
    health.oldest_due_age_seconds
FROM public.get_dwca_export_queue_health() AS health;

SELECT
    grants.job_id,
    grants.expires_at,
    grants.revoked_at,
    grants.revocation_reason,
    grants.cleaned_at,
    grants.token_sha256 ~ '^[0-9a-f]{64}$' AS hashed_capability
FROM internal.export_download_grants AS grants
WHERE grants.job_id = '<test-job-uuid>'::UUID;

SELECT *
FROM public.get_dwca_archive_cleanup_health();

SELECT
    checks.routine_signature,
    HAS_FUNCTION_PRIVILEGE(
        'anon',
        checks.routine_signature,
        'EXECUTE'
    ) AS anon_can_execute,
    HAS_FUNCTION_PRIVILEGE(
        'authenticated',
        checks.routine_signature,
        'EXECUTE'
    ) AS authenticated_can_execute,
    HAS_FUNCTION_PRIVILEGE(
        'service_role',
        checks.routine_signature,
        'EXECUTE'
    ) AS service_role_can_execute
FROM (
    VALUES
        ('public.get_due_export_job_ids(integer)'),
        ('public.claim_export_job_step(uuid,uuid)'),
        ('public.advance_export_job_step(uuid,uuid,text,uuid,integer,text,integer,bigint,boolean)'),
        ('public.get_export_job_chunks(uuid,uuid)'),
        ('public.stage_prepared_export_archive_with_download_grant(uuid,uuid,text,text,text,timestamp with time zone)'),
        ('public.complete_prepared_export_job_with_download_grant(uuid,uuid)'),
        ('public.enqueue_dwca_archive_cleanup(uuid,text,text)'),
        ('public.authorize_dwca_archive_download(text,text)'),
        ('public.claim_dwca_archive_cleanup_jobs(uuid,integer,integer)'),
        ('public.complete_dwca_archive_cleanup_job(uuid,uuid)'),
        ('public.release_dwca_archive_cleanup_job(uuid,uuid,text)'),
        ('public.get_dwca_archive_cleanup_health()'),
        ('public.release_export_job_step(uuid,uuid,text,boolean)'),
        ('public.renew_export_job_claim(uuid,uuid)'),
        ('public.get_dwca_export_queue_health()')
) AS checks(routine_signature)
ORDER BY checks.routine_signature;

ROLLBACK;
```

The completed row must be a personal export within both canonical budgets, use
key version `1`, have an attempt-scoped `exports/{user}/{job}/{claim}.zip` key,
and have no failure code. The work phase must be `completed`; every chunk key
must be claim-fenced and every CRC must be in `0...4294967295`. ACL results must
be `false`, `false`, `true` for each routine. Verify the received message
contains one 24-hour `/functions/v1/download-dwca?token=...` application
capability and no direct R2 host/signature. Click it before and after a
controlled source-privacy change: the first request must produce only a no-store
redirect with `X-Amz-Expires <= 30`; the second must fail closed and enqueue the
exact archive for deletion. Verify duplicate processing did not send a second
email. The private protocol/work/manifest/grant/cleanup tables are owner-visible
operational state only; API roles, including `service_role`, must lack direct
`SELECT`.

Confirm the **DwC-A Export and Archive Health Monitor** workflow is enabled for
the Production environment. Dispatch it once with the default 5/15-minute age,
25/100-job backlog, and `fail_on=warning` settings. It independently calls both
the continuation and archive-cleanup health RPCs, so a missing worker cron or
Vault configuration cannot make the system appear healthy. A drained staging
queue should report `ok`, zero due jobs, no expired claim, zero pending archive
deletes, and no expired cleanup lease. During an alert, inspect the structured
`dwca_export_queue_health`, `dwca_export_step_complete`, and
`dwca_archive_cleanup_health` events, repair cron/Vault/R2/database/Resend
availability, and let claim-fenced retries resume. Never clear a claim, rewrite
a cursor, or edit the cleanup outbox to silence the monitor.

The production deployment smoke invokes `reconcile-dwca-archive-cleanup` once
with the exact server credential, validates its bounded counters, and rejects a
critical cleanup-health result. For a manual deployment, perform the same
invocation and inspect `get_dwca_archive_cleanup_health()`. Before promotion,
legacy `file_url` values must be scrubbed, all due legacy/revoked archive rows
must drain, `expired_lease_count` must be zero, and oldest-due age must be below
15 minutes. Confirm a transient R2 failure releases the row for retry and does
not restore download authorization. In staging, complete an older-attempt
cleanup after a replacement archive/grant has been staged for the same job. The
old outbox row may complete, but the current grant and unpurged source state
must remain unchanged.

The same deployment smoke invokes `reconcile-scan-deletions` with the exact
server credential and rejects a critical health result. Confirm
`reconcile_scan_deletions_every_five_minutes` exists and the independent Scan
Media Health Monitor is enabled for Production. A clean queue reports no expired
lease and oldest-pending age below 15 minutes. Simulate one transient R2 failure
in staging: the exact lease must release with a future `next_attempt_at`, a
stale token must not clear a replacement lease, and a later run must finish
without a client retry. Worker and health logs must contain aggregate counters
only, never scan IDs, owner IDs, or media URLs.

Do not treat the 40-step ceiling as a guaranteed per-minute rate or calculate a
fixed delivery time from it. The dispatcher checks its soft cutoff between
durable phases, while page, assembly, delivery, and provider durations vary. Use
oldest-due age and backlog trends to decide whether capacity is healthy. If
warnings persist after dependency recovery, profile phase duration and database
plans before changing concurrency. Scale only through bounded workers that use
the existing oldest-due discovery and claim-token protocol; do not raise the
step ceiling or add overlapping cron calls without validating Edge CPU, memory,
wall-clock, and R2/Resend limits.

For key rotation, first add `DWCA_PSEUDONYM_HMAC_KEY_V2` to GitHub, extend the
workflow to validate/synchronize it, and deploy code capable of reading both
versions. Only then migrate the `export_jobs.pseudonym_key_version` default to
`2`. Keep V1 configured until all V1 jobs are terminal and past operational
retention. Never overwrite V1 with new bytes: doing so silently changes stable
pseudonyms for jobs already pinned to version 1.

If storage or Resend is transiently unavailable, do not bypass the claim RPC,
edit a job to completed, reuse a stale claim token, or restore caller-supplied
scope/user fields. Let the lease/watchdog expose the normal failed/retry path.
Cloudflare's lifecycle policy remains a safety net for orphan attempt/work
objects and incomplete multipart sessions; the durable cleanup outbox owns known
final archives. Before release, compare the live rules with
`docs/r2-lifecycle.json`: the bucket must retain the global seven-day
incomplete-multipart abort rule as well as the one-day `exports/` expiration
rule.

### RevenueCat Webhook Release Gate

Migrations `20260723201500_secure_revenuecat_webhook_delivery.sql` and
`20260725052338_reconcile_revenuecat_subscribers.sql`, followed by
`20260726031502_scale_revenuecat_reconciliation.sql` and
`20260809055035_canonicalize_revenuecat_app_user_ids.sql`, must land before the
hardened `revenuecat-webhook` and `reconcile-revenuecat-subscribers` bundles.
Populate and configure the credentials before merging the first deployment:

1. Generate at least 32 random characters for `REVENUECAT_WEBHOOK_SECRET`, for
   example `openssl rand -hex 32`. Configure RevenueCat's webhook Authorization
   header as `Bearer <that value>` and store the raw value in the GitHub
   `Production` environment secret.
2. Enable HMAC signing for the webhook in RevenueCat. Copy the signing secret
   shown once into GitHub `Production` as `REVENUECAT_WEBHOOK_SIGNING_SECRET`.
   Do not generate a different local value.
3. Create or select a RevenueCat secret server API key authorized for the same
   project and store it as `REVENUECAT_SECRET_API_KEY`. It must begin with
   `sk_`; do not use any public SDK/Test Store key.
4. Confirm the webhook URL targets the production
   `/functions/v1/revenuecat-webhook` route and that the RevenueCat project
   contains the reviewed `pro` or `Naturalist Tier` entitlement plus `pro_week`.
   If the integration filters event types, it must include `TRANSFER` as well as
   the subscription/purchase lifecycle events, including production
   `NON_RENEWING_PURCHASE` events from promotional grants; RevenueCat sends no
   separate expiration/renewal pair for a transfer.

### Case-sensitive customer IDs and beta migration

RevenueCat project billing being Pro enables integrations such as webhooks; it
does not grant Merian Pro to any customer. RevenueCat App User IDs are
case-sensitive, and `GET /v1/subscribers/{app_user_id}` is get-or-create. The
legacy compatibility lane therefore uses the uppercase RFC 4122 Supabase UUID
everywhere. The stable lane uses only the immutable server-issued App User ID
returned by `/resolve-purchase-principal`; it never derives a new customer ID
from an Auth UUID. The GET returns `200` for an existing customer and `201` for
a customer created by that request; both are successful CustomerInfo responses.
The promotional grant POST returns `201`.

The forward migration canonicalizes only queue lookups already proven to be the
same UUID, clears their outstanding claim leases, makes those rows immediately
due, and preserves emails, provider aliases, `$RCAnonymousID` values, and
nonmatching identifiers. Because immediately due rows can run before a
promotional grant exists, this migration and a beta grant are one supervised
cutover when the same cohort depends on both.

> **Exact operation gate (2026-08-09):** The P1 grant client, Ghost-capable
> explicit cohort, stable purchase identity, conflict handoff, unauthorized
> recovery, and empty-shell cleanup are repaired in source. Provider mutation is
> allowed only from the exact current exports/Auth audit, reviewed cohort,
> dry-run digest/count, project/expiration, results path, and operator approval
> required below. Source readiness or beta cleanup authorization alone is not an
> executable customer batch. The remaining evidence and exit criteria are
> normative in the
> [RevenueCat customer identity incident](../incidents/2026-08-revenuecat-customer-identity-drift.md).

Before the migration, export `public.users` from Supabase and use RevenueCat
Customers → All customers → Export all. The RevenueCat `.csv.gz` export can be
passed directly to the offline audit:

```bash
make audit-revenuecat-customers ARGS='--supabase-users-csv /secure/users.csv --revenuecat-customers-csv /secure/revenuecat-customers.csv.gz --summary-json /tmp/revenuecat-customer-summary.json --review-csv /secure/revenuecat-review.csv'
```

The console and summary JSON are aggregate-only. The optional review CSV
contains App User IDs and must remain in operator-controlled storage. It
classifies canonical UUIDs, case variants, RevenueCat anonymous IDs, unknown
UUIDs, and linked/unlinked aliases; purchase or promotional history always fails
closed to retention. This workflow performs no API requests and never deletes a
customer.

Do not select dashboard rows and bulk-delete them. Deletion permanently removes
customer history, attributes, aliases, and promotional grants, while the iOS SDK
or a get-or-create call can create a new empty record later. That repopulation
is not recovery. The beta-authorized cleanup below begins only after the
stable-identity release has stopped new duplication and deletes only an exact
shell that both offline evidence and live provider revalidation prove empty.

Create and retain these three inputs independently:

1. `/secure/beta-cohort.csv`: an operator-reviewed one-column CSV whose exact
   header is `id`; this file alone defines beta membership.
2. `/secure/users.csv`: a fresh `public.users` export. It classifies the current
   free/timed-Pro/permanent-Pro projection but never adds or removes a member.
3. `/secure/anonymous-auth-audit.csv`: a fresh
   `audit-ghost-users --snapshot-csv` artifact. Every cohort row must join to
   `auth_exists=true`; strict `auth_is_anonymous=true` and `false` linked users
   are both eligible, while missing or malformed evidence aborts the entire run.

Generate the Auth evidence through the read-only audit under the normal
server-credential preflight:

```bash
make audit-ghost-users ARGS='--snapshot-json /secure/anonymous-auth-audit.json --snapshot-csv /secure/anonymous-auth-audit.csv --summary-md /tmp/anonymous-auth-audit.md'
```

The legacy RevenueCat beta tool is now audit-only and rejects `--apply`. Create
an identity-free, database-bound account-ledger plan instead:

```bash
make grant-account-access ARGS='--target production --source-sha <reviewed-40-hex-sha> --operation-id <new-uuid> --approval-sha256 <approval-artifact-sha256> --users-csv /secure/users.csv --cohort-csv /secure/beta-cohort.csv --auth-audit-csv /secure/anonymous-auth-audit.csv --grant-kind beta --expires-at <beta-end-iso8601> --summary-json /tmp/account-grant-plan.json --summary-markdown /tmp/account-grant-plan.md'
```

Dry-run performs no database mutation and no RevenueCat request. Require the
clean source SHA, production project reference, live PostgreSQL system
identifier, input-artifact hashes, candidate-set hash/count, anonymous plus
linked counts, aggregate projection counts, rollout modes, grant kind, and
finite expiration to match the reviewed evidence. The summary contains only
aggregates and digests. Duplicate, malformed, missing, or nonexistent Auth
identities abort before a plan is approved.

iOS allows purchase, restore, and offer-code redemption for the exact linked
Supabase identity when requested and linked account kinds match and normalize to
either `anonymous` or `authenticated`. Ghost purchasing is intentional. A
generic Edge `401` preserves that UUID; only a stable missing/invalid-session
response followed by failed SDK refresh may replace it. The normal OAuth link
keeps the same UUID. The existing-account conflict path still requires the
RevenueCat **Transfer to new App User ID** restore behavior to be configured and
proven. After the database merge, the server mirrors and verifies source Pro on
the destination before source Auth deletion; the durable client then calls
`syncPurchases()` to transfer the real receipt before removing its proof.
RevenueCat-only promotional grants have no receipt, which is why the server
mirror is mandatory.

After the remaining incident gates pass and the user/operator separately
authorizes this exact production operation, choose one finite beta end date. Set
`MERIAN_ACCOUNT_ACCESS_GRANT_APPLY_CONFIRMATION` to
`production:account-access-grant:<source-sha>:<operation-id>:<approved-plan-sha256>`
and repeat the unchanged command with
`--apply --approved-plan-sha256 <approved-plan-sha256>
--approved-plan-json /tmp/account-grant-plan.json`.
The tool revalidates the clean checkout, target/system identity, rollout modes,
cohort artifacts, and plan digest under a serializable transaction. It calls the
existing service-guarded `record_account_access_grant(...)` boundary for every
sorted account, then commits one immutable aggregate
`internal.account_access_grant_operations` receipt in the same transaction. A
response-lost replay returns that receipt; a changed plan or reused operation ID
fails closed. This path never calls RevenueCat and never creates or mutates a
RevenueCat customer. Existing legacy provider promotions remain comparison input
during `dual_read`, but every new account-owned grant comes only from the
Supabase ledger.

After accidental identity creation outside explicit user sign-out has stopped,
retain a fourth independent artifact: `/secure/protected-cohort.csv`, a nonempty
exact one-column `id` list of every beta or otherwise protected customer,
including Ghosts. Plan the historical empty-shell cleanup with all four fresh
sources:

```bash
make cleanup-revenuecat-shells ARGS='--supabase-users-csv /secure/users.csv --auth-audit-csv /secure/ghost-audit.csv --revenuecat-customers-csv /secure/revenuecat-customers.csv.gz --protected-cohort-csv /secure/protected-cohort.csv --inactive-days 7 --summary-json /tmp/revenuecat-cleanup-plan.json --review-csv /secure/revenuecat-cleanup-review.csv'
```

Dry-run makes zero requests and emits all four source hashes, exact candidate
count, and candidate SHA-256. The authorization digest binds the four exact
source artifacts, inactivity threshold, current-Supabase-shell flag, and stable
candidate identity/evidence fields; it intentionally excludes the display-only
`inactive_days` value so an unchanged plan does not drift as wall time advances.
Review the identity-bearing CSV. The default plan protects current canonical
Supabase customers, every active Auth UUID, the protected cohort,
purchase/promotion evidence, linked aliases, recent use, and unknown recency. Do
not add `--include-current-supabase-shells` to the historical duplicate cleanup.
In a separately reviewed orphan-profile operation, that flag can include an
inactive `public.users` UUID only when the full audit says `auth_exists=false`;
an active Auth UUID remains protected unconditionally.

Apply only the identical reviewed inputs and inactivity threshold:

```bash
REVENUECAT_CLEANUP_V2_API_KEY='<sk_...>' \
make cleanup-revenuecat-shells ARGS='--supabase-users-csv /secure/users.csv --auth-audit-csv /secure/ghost-audit.csv --revenuecat-customers-csv /secure/revenuecat-customers.csv.gz --protected-cohort-csv /secure/protected-cohort.csv --inactive-days 7 --project-id <proj...> --approved-plan-sha256 <sha256> --confirm-count <count> --results-csv /secure/revenuecat-cleanup-results.csv --summary-json /tmp/revenuecat-cleanup-result.json --apply --confirm-delete-empty-revenuecat-shells'
```

`REVENUECAT_CLEANUP_V2_API_KEY` is a dedicated V2 key with Customers read/write,
Subscriptions read, and Purchases read. No audience, charts, invoice, or project
configuration permission is required. Never store this temporary operator key in
the app, Supabase Edge secrets, or GitHub production environment; revoke it
after the retained cleanup results are complete.

Before each exact V2 delete, apply confirms the project/customer response,
requires live `last_seen_at` to be no newer than the reviewed export and still
inactive, requires no active entitlements or customer attributes, requires a
complete self-only alias list, and requires complete empty V2 subscription,
purchase, and customer-event lists. It deliberately never calls the V1
get-or-create subscriber endpoint. Any changed, paginated, malformed, or
ambiguous response becomes `protected_live_evidence`; it is never coerced into
deletion. The tool does not call Supabase.

RevenueCat dashboard exports currently encode `last_seen_at` as epoch
milliseconds truncated to a whole second, while the V2 customer endpoint can
restore the original millisecond portion. Live revalidation treats only the
remainder of that same exported second as the reviewed observation. A timestamp
in any later second, or one inside the inactivity window, remains protected. The
results ledger distinguishes customer identity, recency, active-entitlement,
attribute, alias, and history evidence so an all-protected run can be diagnosed
without exposing customer identifiers.

### Exceptional full RevenueCat prelaunch reset

`reset-revenuecat-customers-prelaunch` is a separate, irreversible project-reset
tool. It is permitted only before public launch after the product owner records
that every customer, purchase, promotion, attribute, alias, and history item in
the target RevenueCat project is synthetic and may be erased. It never reads or
mutates Supabase. Do not use this path to deduplicate a live project, answer a
privacy request, or clean individual users.

First preserve a fresh **Customers → All customers → Export all** artifact in
restricted storage. Dry-run binds the exact artifact bytes, every exact App User
ID, the dashboard export project ID, and the V2 project ID. It makes no network
request and surfaces how many rows contain purchase/entitlement or customer
attribute evidence:

```bash
make reset-revenuecat-customers-prelaunch ARGS='--revenuecat-customers-csv /secure/revenuecat-all-customers.csv --project-id <proj...> --export-project-id <dashboard-project-id-without-proj-prefix> --summary-json /secure/revenuecat-prelaunch-reset-plan.json --review-csv /secure/revenuecat-prelaunch-reset-review.csv'
```

Review the complete identity-bearing CSV and preserve the source checksum,
candidate count, and candidate SHA-256. Apply accepts only that exact plan and
requires both destructive acknowledgements:

```bash
REVENUECAT_PRELAUNCH_RESET_V2_API_KEY='<sk_...>' \
make reset-revenuecat-customers-prelaunch ARGS='--revenuecat-customers-csv /secure/revenuecat-all-customers.csv --project-id <proj...> --export-project-id <dashboard-project-id-without-proj-prefix> --approved-plan-sha256 <sha256> --confirm-count <count> --concurrency 2 --results-csv /secure/revenuecat-prelaunch-reset-results.csv --summary-json /secure/revenuecat-prelaunch-reset-result.json --apply --confirm-prelaunch-revenuecat-project-reset --acknowledge-entitlement-alias-and-history-erasure'
```

Use a temporary V2 key with only Customers read/write and revoke it after the
retained result is complete. The target issues only exact V2 customer DELETEs;
`200` is recorded as deleted, `202` as queued, `404` as already absent, and any
other terminal response as failed. It receives no Supabase credential and
reports `supabase_mutations=false`.

This operation erases RevenueCat-only Pro grants. It does not delete Supabase
profiles or app content, and it does not disable the SDK, webhook processing, or
the reconciliation queue. Therefore an app session or backend repair may create
a new customer during or after the batch. Take a fresh RevenueCat export after
the apply result settles. A nonzero export is expected when a writer ran; it is
not recovery of erased provider history. Review any remainder as a new snapshot,
never extend the approved digest to unseen IDs, and restore beta Pro only for a
separately reviewed exact cohort.

Once the incident exit criteria are green on one exact SHA, use this supervised
production order:

1. Retain both fresh exports, the offline audit, the explicit cohort checksum,
   exact count, finite expiration, dry-run summary, and candidate SHA.
2. Verify pre-cutover webhook credentials, queue health, and the independent
   reconciliation monitor.
3. Pause only `reconcile_revenuecat_subscribers_every_fifteen_minutes` for a
   bounded maintenance window and record its exact prior schedule.
4. Deploy the forward canonical-ID migration through the normal exact-SHA
   workflow.
5. Apply only the approved explicit cohort. Require GET `200|201`, promotional
   POST `201` for each missing grant, and zero unexplained failures.
6. Verify authoritative CustomerInfo, Supabase Pro projection, and one eligible
   Field Chat customer path without writing identities into release artifacts.
7. Restore the exact reconciliation schedule and require the due backlog and
   oldest-due age to return below monitor thresholds.
8. Apply `20260812011914_add_signout_purchase_handoffs.sql` followed by
   `20260812032543_harden_signout_purchase_handoff_interlocks.sql`, deploy
   `/transfer-signout-purchases`, and prove their exact ACL/catalog suite before
   any iOS build that invokes them. Confirm the RevenueCat project uses
   **Transfer to new App User ID** Restore behavior. This repository change does
   not itself authorize any of those production operations.
9. Release the custom-ID-only iOS build containing the stable-identity and
   purchase-handoff fences only after the backend is healthy. On a clean test
   device with an active StoreKit subscription, **Sign out** must produce
   exactly one fresh Supabase-anonymous UUID and matching custom RevenueCat ID,
   never a `$RCAnonymousID`, and the destination's CustomerInfo and Supabase
   projection must cover the prepared horizon. A promo-only source must retain
   its grant without granting the anonymous destination. Force prepare,
   proof-persist, anonymous-bootstrap, receipt-sync, completion, and
   entitlement-refresh failures; require the linked session or device-only proof
   to be retained as appropriate, purchase/restore/redeem to stay fenced, and
   relaunch to resume safely. Backdate a bound proof past its pre-bind expiry
   and confirm it still completes. In the disposable/provider-fixture suite,
   expire the prepared finite purchase horizon before first completion: a
   now-free source and destination must finish free, while a renewed source must
   remain pending until the destination covers that renewal. While a proof is
   bound, require confirmed-missing-session recovery to preserve the same UUID
   and require account deletion, empty-anonymous cleanup, and direct
   guest-profile merge to fail without mutation. In separate clean cycles, both
   **Continue with Apple** and **Continue with Google** must return through the
   provider-bound merge when the identity already exists, preserve access,
   synchronize the receipt, and emit expected transfer evidence. A generic `401`
   must preserve identity and normal first-time OAuth linking must retain it.
10. Generate the fresh cleanup plan only after step 9 proves new duplication has
    stopped. Apply the exact reviewed digest/count, retain the results ledger,
    and require zero unexplained failures or deletions of protected live
    evidence.

Do not introduce RevenueCat V2 customer transfer as a sign-out shortcut. It
cannot select StoreKit history independently from promotional subscription
history and documents no idempotency key. The staged replacement is the
[purchase-principal/auth separation RFC](../rfcs/purchase-principal-auth-separation.md);
its provider cutover has independent migration and release gates.

### Stable purchase-principal staged rollout

Migrations `20260812144948_introduce_stable_purchase_principals.sql`,
`20260816033107_add_stable_purchase_principal_signout_rotations.sql`, and the
forward routine repair
`20260819194315_repair_stable_signout_rotation_routine_definitions.sql`, the
additive `/resolve-purchase-principal` route, stable webhook resolution, the two
reconciliation queues, and the iOS stable branch are prepared in source. The
principal migration intentionally inserts `principal_mode = legacy` and
`account_grant_mode = dual_read`; landing it does not activate stable identity.
No source change, green CI run, or database deployment implicitly authorizes a
mode flip or a RevenueCat mutation.

The only supported mode-change path is migration
`20260813040000_add_purchase_identity_rollout_control.sql`, the private
`purchase_identity_rollout_operations` receipt ledger, and owner-only
`apply_purchase_identity_rollout_operation(...)`. Start from
`docs/release-evidence/purchase-identity-rollout-template.json`; copy the
completed identity-free evidence outside the source checkout (for example,
`/secure/purchase-identity-rollout.json`) so the exact-SHA cleanliness check
remains meaningful. From a trusted owner workstation, with the target database
URL supplied out of band, generate the read-only plan:

The current evidence contract is schema version 2. Its generic database, device,
and health statuses do not substitute for the rotation-specific fields:
`database.signout_rotation_concurrency` must point through the candidate
artifact to the prepared-versus-resolver, claim-versus-cancel, expiry, and
terminal-intent-fence schedules; `ios.signout_rotation_recovery`,
`ios.signout_rotation_unrelated_session_rejection`, and
`ios.signout_rotation_entitlement_gate` must be supported by the physical-device
artifact; `compatibility.live_rotation_rollback_support` must prove already
issued rotations remain claimable/cancellable throughout rollback; and
`monitoring.required_signout_rotation_health` plus
`monitoring.signout_rotation_expiry_and_thresholds` must be supported by the
hosted monitor artifact. The control tool accepts only the exact version-2 shape
and requires these fields before enablement; do not carry a version-1 evidence
file forward or mark a summary `passed` without its linked exact-SHA detail.

```bash
deno run --frozen \
  --config services/supabase/functions/deno.json \
  --allow-env=MERIAN_DATABASE_URL \
  --allow-read=/secure/purchase-identity-rollout.json,/tmp/purchase-identity-plan.json \
  --allow-write=/tmp \
  --allow-net \
  --allow-run=git \
  services/supabase/scripts/control_purchase_identity_rollout.ts \
  --action enable_stable \
  --target production \
  --source-sha <reviewed-40-hex-sha> \
  --minimum-client-protocol 3 \
  --evidence-json /secure/purchase-identity-rollout.json \
  --operation-id <new-uuid> \
  --approval-sha256 <approval-artifact-sha256> \
  --summary-json /tmp/purchase-identity-plan.json \
  --summary-markdown /tmp/purchase-identity-plan.md
```

Review and retain both outputs. Do not apply unless the user/operator gives
**separate explicit authorization** naming `enable_stable` and the production
target. After that authorization, set
`MERIAN_PURCHASE_IDENTITY_ROLLOUT_APPLY_CONFIRMATION` to
`production:enable_stable:<source-sha>:<approved-plan-sha256>` and repeat the
same command with
`--apply --approved-plan-sha256
<approved-plan-sha256> --approved-plan-json
/tmp/purchase-identity-plan.json`.
The tool verifies the checkout is clean and at the reviewed SHA, the connection
URL names the checked-in production project reference, the live PostgreSQL
system identifier equals the approved plan, and the evidence was reviewed within
24 hours (with at most five minutes of future clock skew). Placeholder
`.invalid` hosts, localhost, and credential-bearing artifact URLs are rejected.
The remaining external HTTPS artifact URLs and pass/fail values are explicit
operator attestations, not independently fetched or authenticated by the tool.
Any changed database health/evidence changes the plan digest and fails closed;
create and approve a fresh dry run. Never put the database URL, confirmation, or
approval material in source, CI logs, or an issue. The candidate/deploy
workflows validate the tool but never call apply.

Use a new operation ID for every transition. `enable_authoritative` is a later,
separately approved step. Each rollback uses its own action and includes
`--rollback-of <enable-operation-id>`; the database permits one rollback per
enable receipt and preserves active principals, bindings, queues, and minimum
protocol. A rollback is operational recovery, not permission to delete or
retarget RevenueCat customers. Rollback still requires exact-SHA candidate,
database, compatibility/rehearsal, required-health-RPC, and approval evidence,
but queue debt or a currently unavailable physical/provider matrix does not
block the recovery action. Those conditions remain recorded in the new plan and
therefore require a freshly reviewed digest.

Use this order for a separately authorized rollout on one reviewed exact SHA:

1. Replay the migration into a disposable database and run
   `purchase_principal_security.sql` plus all existing privilege, webhook,
   handoff, merge, and deletion fixtures. Require exact RLS/grants, capability
   replay, same-install Auth rotation, grant-owner immobility, stable-before-
   UUID webhook resolution, locked detached-pass adoption, durable refund
   revocation through a later reconciliation claim, and `authoritative`-mode
   promo exclusion. Run `purchasePrincipalCompatibilityConcurrencyDb.test.ts`
   against that same disposable catalog and require stable completion to hold
   the shared cutover lock, the old writer to wait, and the post-activation
   recheck for a target with no durable legacy-provider state to reject without
   creating a legacy state, queue, or event row. Require the target's ordinary
   pre-binding queue to be removed and an identity update after binding to
   remain unable to recreate it. Separately prove that a target with an existing
   durable legacy snapshot retains that snapshot and its compatibility queue.
   Treat a provider read claimed before binding as an allowed in-flight
   compatibility operation: its claim-fenced database apply must either commit
   first as durable legacy input or lose without state, queue, or event
   mutation. The pgTAP fixture must also prove that an accepted legacy scheduler
   call retains its verified RevenueCat lookup alias rather than replacing it
   with the resolved Supabase UUID. Also run
   `purchasePrincipalSignoutRotationConcurrencyDb.test.ts`: hold a protocol-3
   preparation open, force an unrelated permanent resolver to wait on the
   capability lock, commit preparation, and require that resolver to fail with
   `purchase_principal_signout_rotation_required` while the original binding and
   prepared row remain unchanged. Run both claim-versus-source-cancel lock
   orders and require exactly one terminal winner, then expire a prepared row,
   require claim to terminalize it without moving the binding, and prove an
   ordinary resolver can resume only after that terminal state. The pgTAP
   fixture must reject source deletion, a permanent destination, wrong proof, a
   pre-existing anonymous destination, and a destination with a prepared Ghost
   merge; accept only an anonymous identity created after preparation; prove
   exact same-destination claim replay; and reject the same proof for a
   different destination.
2. If the live mode is already `stable` below protocol 3, use the separately
   authorized rollback control to return `principal_mode` to `legacy` without
   lowering its current minimum or deleting active principals. The rotation
   migration intentionally rejects deployment into `stable` below 3. Deploy the
   migration, additive route, and worker changes while the database remains in
   `legacy` / `dual_read`. The hosted smoke must validate every new service RPC,
   deny all of them to the public credential, validate both aggregate health
   schemas, and prove the resolver's unauthenticated boundary. Old apps and new
   apps must still use the unchanged legacy path at this point; the database
   must not require a proof before a supported client can create one.
3. Inventory active StoreKit and promotional state from fresh provider and
   Supabase evidence. Import every approved beta/promotion/support grant into
   `internal.account_access_grants` through the dry-run-first
   `grant_account_access_entitlements.ts` boundary; retain its immutable
   operation receipt and compare the legacy-provider, stable-StoreKit,
   account-grant, and effective projections until divergence is zero. The old
   RevenueCat beta script and Make target are network-disabled and reject apply.
   Do not make the grant ledger authoritative while any external or unreviewed
   operational process can still issue a RevenueCat promotional grant outside
   this source-controlled boundary.
4. Review adopted RevenueCat customers for legacy subscriber attributes. A
   stable purchase principal may survive account switching, so email, username,
   avatar, display name, Auth UUID, and similar account attributes must not
   remain on a shared customer. The stable client deletes the legacy keys and
   synchronizes attributes before opening paid readiness, but the staged
   provider fixture must verify the deletion and operators must retain aggregate
   results. The app never writes new account PII in stable mode.
5. Release and enforce the protocol-3 iOS build or complete the old-client
   retirement window. An older build can still log in to an Auth-UUID customer
   and invoke the legacy transfer path, so stable mode is not safe while such a
   build remains admitted. New clients must continue to interpret explicit
   `mode: legacy` and a definite missing route as compatibility only before
   first stable activation. After activation, the device-only monotonic
   fingerprint must reject both responses without changing provider identity.
   Treat auth, timeout, configuration, and provider failures as fail-closed. The
   current build must persist its rotation ID and raw one-use proof before
   prepare, persist the server expiry before local sign-out, claim only a fresh
   anonymous destination, cancel only from the exact restored source, and keep
   every permanent non-source session off the generic resolver and RevenueCat
   link. The server authorization expires after 30 days; the monitor's 30-minute
   warning is an operational stuck-transition threshold, not the proof lifetime.
   Protocol-2 clients cannot enter stable mode.
6. Canary `principal_mode = stable` only after steps 1–5 are retained as release
   evidence. Confirm the RevenueCat project uses **Transfer to new App User
   ID**, not legacy **Share between App User IDs**; cross-install restore must
   emit distinct source/destination `TRANSFER` subjects rather than aliasing two
   stable principals into one ambiguous customer. On clean physical
   StoreKit/RevenueCat sandbox devices, exercise linked account → **Sign out** →
   cold relaunch → anonymous session → **Continue with Apple**, repeat with
   **Continue with Google**, and repeat for account switch, deletion, offline
   recovery, Keychain unavailable before first unlock, reinstall/new capability,
   refund, renewal, finite pass, lifetime purchase, promo-only, and mixed
   StoreKit/promo customers. The same installation must keep one stable provider
   ID through ordinary Auth rotation, emit no `$RCAnonymousID`, make no
   receipt-sync or customer-transfer call, and never move an account grant.
   During a prepared sign-out, inject an unrelated permanent Auth session before
   anonymous creation and require paid readiness, generic resolution, and
   RevenueCat linking to remain closed. Pause a generic resolver after its begin
   phase, prepare the rotation, then claim, cancel, and expire separate
   fixtures; the delayed completion must remain stale in every case. Kill the
   app after server preparation and after claim response; both relaunches must
   replay the same proof and destination exactly once. Restore the source before
   claim and require server cancellation. Test Keychain unreadability, an older
   anonymous identity, claim expiry, duplicate claim, deletion, and Ghost merge;
   none may select a fallback destination. After a successful claim, force
   RevenueCat readiness and `EntitlementManager.beginSession(...)` failures and
   require the Keychain journal plus paid-operation fence to remain until the
   same anonymous destination completes both checks. A new installation may
   require explicit App Store restore and must never recover a prior principal
   from sign-in alone. For the pass case, retain historical refunded
   CustomerInfo, deliver an unrelated later webhook, and run scheduled
   reconciliation; all three paths must remain free after the signed refund.
   Also refund an older pass while a newer pass is active and require only the
   newer horizon to remain eligible.
7. Keep `account_grant_mode = dual_read` through the canary and rollback window.
   Require both reconciliation queues to drain, zero expired claims, zero stale
   pending principals, zero unexpectedly expired sign-out rotations, bounded
   prepared-rotation age/count, and zero unbound active principals with current
   StoreKit access. Investigate every dual-read divergence and webhook identity
   mismatch; require each stable claim's pass-policy value to match the latest
   signed pass event, and do not repair any mismatch by moving a binding or
   editing `public.users` directly. The scheduled monitor must require
   successful responses from both `get_purchase_principal_health()` and
   `get_purchase_principal_signout_rotation_health()`; a missing or malformed
   aggregate, any preparation newly expired by the health pass, a prepared age
   over the configured warning/critical threshold, 100 concurrent prepared rows
   by default, or a critical volume of 500 concurrent rows is alertable rather
   than a fake zero. Override those count thresholds only through the reviewed
   workflow inputs, with the critical value strictly above the warning value.
8. Change `account_grant_mode` to `authoritative` only after all provider promos
   are represented in the private ledger, the retired provider-promo apply path
   is proven unreachable, every current issuer produces an immutable account-
   grant operation receipt, the old-client window is closed, and rollback is
   rehearsed. In this mode provider promo records are observed for evidence but
   cannot recreate account access. StoreKit state remains purchase-principal
   scoped.
9. Retain the legacy UUID resolver, `/transfer-signout-purchases`, its tables,
   DTOs, and tests throughout the documented client and rollback window. Remove
   them only in a later reviewed migration after telemetry proves no supported
   client invokes them.

Rollback before `authoritative` means returning `principal_mode` to `legacy` and
preserving every principal, binding, state, queue, and audit row for diagnosis.
That switch stops new or pending adoption, but every already active capability
must still resolve and rebind the exact same stable provider ID; verify both
behaviors with the disposable fixture and hosted resolver before calling
rollback complete. It never means switching an active device to an Auth-UUID
customer, deleting provider customers, deleting capabilities, lowering the
protocol-3 minimum, or deleting a prepared/completed rotation. Rollback clients
must retain claim/cancel support for every already-issued rotation until it is
terminal. After `authoritative`, rollback also requires restoring the exact
account-grant issuance and dual-read assumptions—do not improvise it during an
incident.

If apply partially fails, reconcile only failed IDs from the retained results
ledger. If the maintenance window cannot finish, restore the worker so ordinary
subscription correctness resumes and leave the beta rollout incomplete. Never
change the expiration silently, clear queue state, leave an unrecorded cron
pause, or delete any provider customer outside the exact cleanup plan.

Run the complete preflight:

```bash
deno test --frozen \
  --config services/supabase/functions/deno.json \
  --allow-read=services/supabase/functions,services/supabase/scripts,services/supabase/config.toml,.github/workflows \
  services/supabase/functions/_tests/revenueCatWebhookCoverage.test.ts \
  services/supabase/functions/_tests/purchasePrincipalMigrationContract.test.ts \
  services/supabase/functions/_shared/subscriptionPass_test.ts \
  services/supabase/functions/resolve-purchase-principal/protocol_test.ts \
  services/supabase/functions/resolve-purchase-principal/db_test.ts \
  services/supabase/functions/resolve-purchase-principal/handler_test.ts \
  services/supabase/functions/revenuecat-webhook/handler_test.ts \
  services/supabase/functions/revenuecat-webhook/index_test.ts \
  services/supabase/functions/revenuecat-webhook/signature_test.ts \
  services/supabase/functions/revenuecat-webhook/subscriber_test.ts \
  services/supabase/functions/merge-ghost-profile/revenuecat_test.ts \
  services/supabase/functions/reconcile-ghost-profile-merges/worker_test.ts \
  services/supabase/functions/reconcile-revenuecat-subscribers/db_test.ts \
  services/supabase/functions/reconcile-revenuecat-subscribers/worker_test.ts \
  services/supabase/scripts/monitor_revenuecat_reconciliation_test.ts \
  services/supabase/scripts/revenuecat_customer_operations_test.ts

deno test --frozen \
  --config services/supabase/functions/deno.json \
  --allow-read=services/supabase/migrations \
  services/supabase/functions/_tests/revenueCatWebhookMigrationContract.test.ts

supabase --workdir services db push --local
SUPABASE_DB_TEST_URL="postgresql://postgres:postgres@127.0.0.1:54322/postgres" \
  deno test --frozen \
  --config services/supabase/functions/deno.json \
  --allow-env=SUPABASE_DB_TEST_URL,PGAPPNAME,PGDATABASE,PGHOST,PGOPTIONS,PGPASSWORD,PGPORT,PGUSER \
  --allow-net=127.0.0.1:54322 \
  services/supabase/functions/_tests/purchasePrincipalCompatibilityConcurrencyDb.test.ts \
  services/supabase/functions/_tests/purchasePrincipalSignoutRotationConcurrencyDb.test.ts
supabase --workdir services test db --local \
  services/supabase/tests/privileged_routine_security.sql \
  services/supabase/tests/ai_quota_security.sql \
  services/supabase/tests/purchase_principal_security.sql \
  services/supabase/tests/revenuecat_webhook_security.sql \
  services/supabase/tests/species_observation_stats_security.sql
```

After production deploy, send a RevenueCat test webhook for a linked test UUID.
The delivery must return `200`, and the following owner-only read should show
one event row, its per-user subject row, and the matching watermark:

```sql
BEGIN TRANSACTION READ ONLY;
SET LOCAL search_path TO pg_catalog;

SELECT
    events.event_id,
    events.event_type,
    events.event_timestamp_ms,
    events.outcome,
    events.subject_count,
    events.applied_count,
    events.stale_count,
    subjects.subject_kind,
    subjects.authoritative_snapshot_at_ms,
    subjects.outcome AS subject_outcome,
    subjects.entitlement_version,
    events.received_at
FROM internal.revenuecat_webhook_events AS events
JOIN internal.revenuecat_webhook_event_subjects AS subjects
  ON subjects.event_id = events.event_id
WHERE subjects.merian_user_id = '<test-user-uuid>'::UUID
ORDER BY events.received_at DESC
LIMIT 10;

SELECT
    states.last_event_id,
    states.last_event_timestamp_ms,
    states.last_authoritative_snapshot_at_ms,
    users.subscription_tier,
    users.subscription_expires_at,
    users.entitlement_version
FROM internal.revenuecat_customer_state AS states
JOIN public.users AS users
  ON users.id = states.merian_user_id
WHERE states.merian_user_id = '<test-user-uuid>'::UUID;

SELECT
    queue.next_reconcile_at,
    queue.last_snapshot_at_ms,
    queue.last_reconciled_at,
    queue.attempt_count,
    queue.claim_token IS NULL AS claim_released
FROM internal.revenuecat_reconciliation_queue AS queue
WHERE queue.merian_user_id = '<test-user-uuid>'::UUID;

SELECT *
FROM public.get_revenuecat_reconciliation_health();

SELECT
    index_class.relname,
    PG_GET_INDEXDEF(index_row.indexrelid) AS index_definition,
    PG_GET_EXPR(index_row.indpred, index_row.indrelid) AS predicate
FROM pg_index AS index_row
JOIN pg_class AS index_class
  ON index_class.oid = index_row.indexrelid
JOIN pg_namespace AS namespace_row
  ON namespace_row.oid = index_class.relnamespace
WHERE namespace_row.nspname = 'internal'
  AND index_class.relname IN (
      'revenuecat_reconciliation_due_idx',
      'revenuecat_reconciliation_claim_expiry_idx'
  )
ORDER BY index_class.relname;

SELECT
    checks.routine_signature,
    HAS_FUNCTION_PRIVILEGE(
        'anon',
        checks.routine_signature,
        'EXECUTE'
    ) AS anon_can_execute,
    HAS_FUNCTION_PRIVILEGE(
        'authenticated',
        checks.routine_signature,
        'EXECUTE'
    ) AS authenticated_can_execute,
    HAS_FUNCTION_PRIVILEGE(
        'service_role',
        checks.routine_signature,
        'EXECUTE'
    ) AS service_role_can_execute
FROM (
    VALUES
        ('public.get_revenuecat_webhook_event_result(text,bigint,text,text)'),
        ('public.resolve_revenuecat_identity_subjects(jsonb)'),
        ('public.apply_revenuecat_identity_state(text,bigint,text,text,bigint,jsonb)'),
        ('public.apply_revenuecat_customer_state(text,bigint,text,text,bigint,jsonb)'),
        ('public.schedule_revenuecat_identity_reconciliation(jsonb)'),
        ('public.schedule_revenuecat_reconciliation(jsonb)'),
        ('public.claim_revenuecat_reconciliations(integer)'),
        ('public.get_revenuecat_reconciliation_health()'),
        ('public.apply_revenuecat_reconciliation(uuid,uuid,bigint,text,timestamp with time zone)'),
        ('public.fail_revenuecat_reconciliation(uuid,uuid,text)')
) AS checks(routine_signature)
ORDER BY checks.routine_signature;

ROLLBACK;
```

Expected ACLs are `false`, `false`, `true` for every row. Redeliver the same
RevenueCat test event: the ledger row count for its ID must remain one, the HTTP
outcome must be `duplicate`, and no second CustomerInfo request should appear in
Edge logs. Compare the projected tier with the RevenueCat CustomerInfo shown for
that App User ID. A recurring entitlement must persist the later of its
expiration and grace-period expiration; only an explicitly lifetime entitlement
may have a null expiry. `pro_week` must have an expiry exactly seven days after
its authoritative purchase time.

Confirm the active `reconcile_revenuecat_subscribers_every_fifteen_minutes` cron
and its 120-second `pg_net` timeout, then invoke the service-only route once. It
must process repeated six-row waves rather than stop after one wave. Its
aggregate response must report no unpersisted failures, its queue claims must be
released, and an equal/older CustomerInfo snapshot must report stale without
changing the tier. Temporarily suppressing a staging webhook and allowing the
sweep to observe a newer authoritative snapshot is the missed-delivery recovery
smoke test. Pro rows should next be due in roughly six hours and free rows in
roughly 24 hours.

Confirm the `RevenueCat Reconciliation Health Monitor` workflow is enabled for
the Production environment. Dispatch it once with the default 30/60-minute
thresholds and `fail_on=warning`; after this migration it must read both
`get_revenuecat_reconciliation_health()` and `get_purchase_principal_health()`.
The summary artifact should be `ok` with no expired claim, stale pending
principal, or unbound active principal carrying current StoreKit access. The
source initially keeps the scheduled invocation in compatibility mode only
before the first additive deployment. The hosted smoke has now established the
RPC contract, so the checked-in scheduled invocation is `required`: a missing
principal-health RPC fails even while `principal_mode = legacy`. During an
alert, inspect the structured `revenuecat_reconciliation_health` Edge event,
`last_error_code`, and `attempt_count`. Restore RevenueCat/database availability
and let claim-fenced retries drain the queue. Never clear leases or edit user
tiers manually.

Also exercise the configured RevenueCat restore/transfer behavior with two
disposable test customers. The single `TRANSFER` event must show
`subject_count = 2`, one `transfer_source`, one `transfer_destination`, and the
source/destination tiers must match their two authoritative CustomerInfo
responses. A `mixed` outcome is valid only when one user already has a strictly
newer watermark; there must never be a one-sided database commit after a failed
provider lookup.

Rotate the API key by deploying the new key before revoking the old key. For the
Authorization or HMAC credential, coordinate the RevenueCat dashboard change and
GitHub secret update in one supervised window, immediately dispatch the
workflow, then send a test event. HMAC rotation invalidates the previous signing
secret immediately; non-2xx deliveries during the short window should retry.

Do not recover an incident by disabling HMAC, widening the replay window,
trusting `event.type`, directly editing the private ledger, or restoring direct
service-client tier updates. Keep provider deliveries retrying with non-2xx
responses while fixing forward. Preserve the event ledger during rollback or
repair because it is the durable replay and ordering evidence.

### Naturebook Public Rebrand Release

The rebrand is a forward-only data and response-copy change, not a backend
rename. Deploy it through the normal CI path with:

- `services/supabase/migrations/20260716012046_rebrand_public_surfaces_to_naturebook.sql`
- the affected Edge Functions selected by the deployment planner;
- the production Edge secret
  `RESEND_FROM_EMAIL="Naturebook Data Exports <exports@naturebook.earth>"`.

The migration updates current permission attribution, changes the existing
`refresh_merian_reference_images` function's generated public attribution, and
reserves `naturebook` plus `naturebookearth` usernames. It intentionally keeps
the function name, `source = 'merian'`, database objects, storage paths, RPC
names, and previous migration files unchanged. Never edit historical migrations
to remove old public strings.

After deployment, verify:

```sql
select candidate,
       public.is_reserved_public_username(candidate) as is_reserved
from unnest(array['merian', 'naturebook', 'naturebookearth']) as candidate;

select count(*) as stale_permission_licenses
from public.species_reference_images
where license = 'Used with permission via Merian';

select pg_get_functiondef(
  'public.refresh_merian_reference_images(integer,integer,boolean,double precision)'::regprocedure
)
  like '%Used with permission via Naturebook%' as naturebook_license_active;
```

All three reserved-name results must be true, the stale count must be zero, and
the function check must be true. Smoke-test user-facing response and export
email copy, but continue to expect durable Merian values in internal logs,
headers, analytics, source fields, and route names. See the
[public brand compatibility contract](../system-architecture/08-public-brand-compatibility.md)
and
[rebrand rollout runbook](../development-guides/15-naturebook-rebrand-rollout.md).

## Manual Data Repair Utilities

Processed-material scan pollution must be repaired manually, not as an automatic
migration. If historical scans linked artifacts such as wool rugs, kilims,
textiles, leather goods, or man-made objects to biological species rows, run the
audit script in dry-run mode first:

```sh
SUPABASE_URL=... SUPABASE_SERVER_API_KEY=... \
  deno run --allow-net --allow-env \
  services/supabase/scripts/repair_processed_material_scan_pollution.ts
```

Review every planned row before applying:

```sh
SUPABASE_URL=... SUPABASE_SERVER_API_KEY=... \
  deno run --allow-net --allow-env \
  services/supabase/scripts/repair_processed_material_scan_pollution.ts --apply
```

The script only plans rows whose scan evidence explicitly contains
artifact/process terms, then nulls scan species links, marks the scan
non-biological, clears biological metadata/candidates, and restores or removes
polluted dictionary English names. It is intentionally narrow and should not be
converted into a broad production migration.

Media-upload contract changes are migration-plus-function releases. For example,
the video staging contract that allows five sampled inference frames plus one
playback clip requires the `scan_media_assets.scan_id` and
`scan_media_assets.url` nullable repair migrations to be pushed before the
updated `/generate-upload-urls` bundle handles six-file signing requests in
production. A database-only deploy leaves clients on the old signing cap; a
function-only deploy can still fail staged row creation if an early production
table kept `scan_id NOT NULL` or `url NOT NULL`.

The scan-media uniqueness repair is database-only. Apply
`20260720230648_repair_scan_media_asset_uniqueness.sql` when reconciliation
reports `23505` against `scan_media_assets_scan_id_order_index_key`. Verify the
legacy table constraint is absent and both partial indexes named in the
migration have the expected definitions. Then invoke
`reconcile-scan-media-assets` with `dryRun: true`; run the live repair only when
the candidate count is expected and `error_count = 0`. The live run should leave
no stale `capture_upload` rows for that incident and should write a `success`
row to `scan_media_reconciliation_runs`.

Video audio-metadata fixes are also migration-plus-function releases. The
`20260707041259_fix_video_has_audio_metadata.sql` helper/backfill and the
composer/share/edit function bundles must deploy together so `scan_media_assets`
and `explore_post_media` never infer `has_audio` from video kind alone. That
migration's nested captured-media audio reference is legacy compatibility
evidence. Captured Media Wire V1 canonical rewrites drop nested audio, so
current function releases must source positive `has_audio` from verified
normalized or other durable playback metadata and otherwise write `false`.

Audio moderation-attestation releases are migration-first. Apply
`20260711055524_add_explore_audio_moderation_attestations.sql` before deploying
the updated `_shared/audioModeration.ts`, `share-scan-to-explore`,
`request-community-identification`, and `update-explore-field-notes` bundles.
Functions safely fall back to live Gemini when the table is temporarily
unavailable, but deploying the migration first avoids unnecessary provider calls
and cache-error logs. Never deploy a function that treats a cache error as
approval.

Legacy-audio sharing also requires
`20260711143348_repair_scan_media_assets_audio_constraints.sql` in production.
Without it, `/generate-upload-urls` fails before upload with SQLSTATE `23514`
and `scan_media_assets_kind_check` when it inserts a staged `kind = 'audio'`,
`role = 'audio'` row. Apply the constraint repair before validating the iOS
legacy-recovery flow.

Explore audio spectrogram releases are function-plus-web releases with no new
database migration. Deploy the updated `share-scan-to-explore`,
`update-explore-field-notes`, and `delete-scan` bundles plus the new
`backfill-explore-audio-spectrograms` bundle before deploying `apps/web`.
Because `_shared/audioSpectrogram.ts` and `_shared/aws.ts` are bundled into each
dependent function, partial deployment can leave publication or deletion on an
older lifecycle contract. After function deployment, invoke the service-role
backfill in WAV-only batches while `generated_count` remains greater than zero,
then deploy the web app so cached feed/detail payloads can resolve the persisted
posters. Legacy non-WAV rows are intentionally outside the backfill candidate
set and retain normal playback plus the speaker fallback.

Field trips releases are migration-plus-function releases too. Deploy
`20260708021110_field_trips_v1.sql` before `20260708033451_field_trips_v2.sql`
before `20260708042713_field_trips_v3_community.sql` before
`20260708051414_field_trips_v4_challenges.sql` before
`20260717150222_contextual_outing_objective_guides.sql` before
`20260717195751_active_outing_capture_context.sql` before
`20260717213641_preserve_standard_outings_in_capture_context.sql` before
`20260717224544_retire_forest_edges_outing.sql` before
`20260718043218_expose_field_trip_completion_scan_ids.sql` before
`20260718051748_expose_field_trip_publication_status.sql` before
`20260718150932_add_credited_field_trip_progress.sql` before
`20260718162409_scope_credited_progress_to_current_attempt.sql` before
`20260719045306_first_field_trip_achievement.sql` before
`20260719160750_field_trip_lifecycle_controls.sql` before
`20260720014446_update_backyard_safari_copy.sql` before
`20260722025411_persistent_field_trip_scan_contributions.sql` before
`20260722064704_harden_atomic_field_trip_progress.sql` before
`20260722195453_exclude_ants_from_bee_wasp_goal.sql` before
`20260722211636_tighten_field_trip_goal_matching.sql` before
`20260730023042_gate_field_trip_progress_by_confidence.sql` before
`20260802053044_simplify_backyard_and_pollinator_levels.sql` before
`20260803015025_auto_enroll_backyard_safari_level_one.sql` before
`20260808215410_restore_field_trip_capture_entitlement_helper_access.sql` before
`20260808230028_restore_field_trip_capture_context_source_reads.sql`, then
deploy the updated scan-ingestion functions, `field-trips`, and the
Explore/profile activity bundles together. V1 creates the Field trip tables,
progress/publication/comment storage, profile visibility helpers, and
publication snapshots. V2 adds guided template detail, explicit starts, Recent
compatibility pagination, and profile pins. V3 adds the Community publication
RPC, Field trip in-app activity storage, and Explore activity union/read/count
RPC updates. V4 adds curated seasonal challenge storage, explicit joins,
challenge-specific item completions, completion badges, challenge entry
snapshots, challenge entry comments/likes, and scan-scoped hashtag suggestion
helpers. The contextual-guide migration supplies the structured Tips content
used by focused target navigation. The capture-context migration adds the
private service-role RPC and its active-field trip/challenge lookup indexes
consumed by the Scan indicator. The preservation migration keeps the shared
standard field trip eligible after a Seasonal Challenge join while leaving
challenge-specific progress out of the capture payload. The Forest retirement
migration deactivates the placeholder while retaining existing progress and
evidence. The completion-evidence migration redefines the private catalog/detail
projections to expose the exact completing scan ID without a media URL and
restricts both RPCs to `service_role`. The publication- status migration keeps
template detail private and adds only the owner's active, non-deleted
publication ID/timestamp for the Private/Published badge. The credited-progress
migrations replace the standard/challenge progress RPC bodies without changing
their signatures or permissions and adds optional credited level/count fields
for scan-completion feedback. Those values preserve the just-completed level
when the existing current-level fields have already advanced to the next level
and stay scoped to checklist items matched by the current attempt when an older
scan is re-identified. The first-achievement migration adds the
server-authoritative earliest completion, and the lifecycle migration adds
private active periods plus Stop/Reset. The persistent- contribution migration
enforces one credit per scan per outing/Event, adds the private selected-goal
preference, supports correction removal/move for unfinished experiences, and
creates the service-role-only scan contribution read model used by Insight. It
transactionally aborts if completed trips, publications, completed/badged Event
participations, Event badges, or Event entries already exist. Confirm the
expected empty-artifact assumption before deployment; an abort is a data/product
review blocker and must not be bypassed. The atomic-hardening migration adds the
private scan-revision receipt and ingestion/correction triggers, combines
standard outing progress, joined Event progress, selected-goal persistence, and
first-outing achievement evaluation in one transaction, repairs completed-outing
publication materialization, and replaces the profile-pin RPC's temporary table
with a lintable ordered-array mutation. It revokes every Field trip/Event
`SECURITY DEFINER` routine from direct client roles. Only `service_role` retains
execute. The ant-exclusion migration introduces the excluded-family matcher and
repairs ant-backed Bee or wasp credit. The goal-hardening migration then makes
the final active catalog authoritative: compound goals require both their
taxonomy and their ecology/habitat/semantic signal; Spider requires `Araneae`;
Backyard Butterfly requires the butterfly category; Bee or wasp requires
Hymenoptera plus `bee|wasp`; unverifiable “near flowers” prompt text is removed;
and Pollinator habitat becomes Meadow plant. It removes newly invalid
standard/Event completions, reopens affected progress, clears stale
preferences/receipts and badges, and withdraws invalid completion
publications/entries. A function-only deploy cannot serve `capture_context` or
V4 actions until all migrations are applied; a database-only deploy leaves the
app without the Field trips action router. Do not release the indicator-enabled
iOS client until both the capture-context migration and updated function are
live. Do not release the completed-goal thumbnail route until the
completion-evidence migration is live; its optional decode keeps older database
responses compatible during a staged rollout. Release the status badge only
after the publication-status migration; its optional fields render Private
against the older payload. Deploy both credited-progress migrations, in order,
before the progress-toast iOS client. The client can decode the legacy shape and
fall back to current counts during a staged rollout. All Field Trip migrations
through `20260808230028_restore_field_trip_capture_context_source_reads.sql`,
updated ingestion functions, and updated `field-trips` must precede the
Insight-card iOS client. The confidence migration applies the tier-specific
Possible-match boundary (`Flash >= 0.75`, `Pro >= 0.65`), repairs prior weak
unreviewed credit, and preserves selected-goal hints pending explicit
confirmation or correction. Confidence, inference tier, confirmation, and the
pending hint participate in the durable receipt revision. Future evidence
downgrades run the same reconciliation even after completion: they remove
standard/Event credit, reopen the earliest incomplete level, clear derived Event
badges, and soft-delete invalid completion publications or entries without
producing a new completion toast. Older clients omit the hint and continue to
receive deterministic fallback behavior.

The starter-level migration preserves checklist identities while moving Backyard
Safari and Park Pollinators into 2/4/4 progressions. The following
auto-enrollment migration inserts Backyard Safari Level 1 plus a private
activity window for existing accounts without prior state and installs a
deny-by-default `public.users` trigger for future signed-in and ghost accounts.
Its conflict path must remain `DO NOTHING`: never resume completed, stopped, or
reset state during enrollment. The activity window begins at enrollment, so
older scans are not eligible for retroactive credit.

The two capture-context ACL follow-ups preserve the projection as
`SECURITY INVOKER`. The first restores `service_role` execution of the private
functional-entitlement helper. The second grants that role `SELECT` on exactly
`users`, `user_field_trips`, `field_trip_templates`, `field_trip_levels`,
`user_field_trip_item_completions`, and `field_trip_checklist_items`, which are
the relations read by the projection. Neither migration grants a browser role
execution or adds a table mutation privilege.

Immediately after the production migration push, the deploy workflow runs
`audit_field_trip_capture_context_acl.ts --enforce` through a read-only
transaction. It fails before secret synchronization or Function deployment if
the capture RPC is no longer a service-only `SECURITY INVOKER`, its private
entitlement helper loses the exact service-role edge, its qualified dependency
shape drifts, or any of the six source reads is absent. The aggregate report
contains catalog names and booleans only; it reads and emits no user rows.

Before applying the auto-enrollment migration, record the complete
`user_field_trips` row and activity-period counts for one stopped, one reset,
and one completed Backyard Safari cohort member. Those row fields and period
sets must be unchanged afterward. After deployment, the completeness query must
return zero:

```sql
WITH backyard_template AS (
  SELECT id
  FROM public.field_trip_templates
  WHERE slug = 'backyard_safari'
)
SELECT COUNT(*) AS accounts_missing_backyard_safari
FROM public.users AS account
CROSS JOIN backyard_template
WHERE NOT EXISTS (
  SELECT 1
  FROM public.user_field_trips AS trip
  WHERE trip.user_id = account.id
    AND trip.template_id = backyard_template.id
);
```

The trigger must exist and every API-facing role must remain unable to invoke
its privileged function directly. Every returned column must be `TRUE`:

```sql
SELECT
  EXISTS (
    SELECT 1
    FROM pg_catalog.pg_trigger AS database_trigger
    WHERE database_trigger.tgrelid = 'public.users'::REGCLASS
      AND database_trigger.tgname =
        'auto_enroll_backyard_safari_level_one_on_user_insert'
      AND NOT database_trigger.tgisinternal
  ) AS trigger_installed,
  NOT pg_catalog.has_function_privilege(
    'anon',
    'internal.auto_enroll_backyard_safari_level_one()',
    'EXECUTE'
  ) AS anon_denied,
  NOT pg_catalog.has_function_privilege(
    'authenticated',
    'internal.auto_enroll_backyard_safari_level_one()',
    'EXECUTE'
  ) AS authenticated_denied,
  NOT pg_catalog.has_function_privilege(
    'service_role',
    'internal.auto_enroll_backyard_safari_level_one()',
    'EXECUTE'
  ) AS service_role_denied;
```

The active-state query must also return zero. Stopped, reset, and completed rows
are intentionally outside this invariant:

```sql
SELECT COUNT(*) AS active_backyard_rows_without_one_open_period
FROM public.user_field_trips AS trip
JOIN public.field_trip_templates AS template ON template.id = trip.template_id
WHERE template.slug = 'backyard_safari'
  AND trip.hidden_at IS NULL
  AND trip.completed_at IS NULL
  AND (
    SELECT COUNT(*)
    FROM public.user_field_trip_active_periods AS period
    WHERE period.user_field_trip_id = trip.id
      AND period.stopped_at IS NULL
  ) <> 1;
```

Finally, create one new signed-in profile and one new ghost profile through the
normal account flows. Each must receive exactly one Level 1 trip and one open
period, and `capture_context` must return the two unfinished starter goals.
Confirm an older scan from the existing-account cohort remains uncredited.

The invoker ACL check must return `TRUE` in both columns. This is required in
addition to a successful owner-context call:

```sql
SELECT
  pg_catalog.has_function_privilege(
    'service_role',
    'public.get_field_trip_capture_context(uuid)',
    'EXECUTE'
  ) AS service_role_can_execute,
  pg_catalog.BOOL_AND(
    pg_catalog.has_table_privilege(
      'service_role',
      source_relation,
      'SELECT'
    )
  ) AS service_role_can_read_all_sources
FROM pg_catalog.UNNEST(ARRAY[
  'public.users',
  'public.user_field_trips',
  'public.field_trip_templates',
  'public.field_trip_levels',
  'public.user_field_trip_item_completions',
  'public.field_trip_checklist_items'
]) AS sources(source_relation);
```

Disabling enrollment is a forward-fix operation. Generate and deploy a new
migration containing the following object removal, while preserving every
previously created trip, period, and completion row:

```sql
DROP TRIGGER IF EXISTS auto_enroll_backyard_safari_level_one_on_user_insert
  ON public.users;
DROP FUNCTION IF EXISTS internal.auto_enroll_backyard_safari_level_one();
```

The confidence migration performs a forward-only data repair. Retain a
production backup and record the expected repair scope before applying it. This
repair uses a ten-second lock timeout and a five-minute statement timeout. A
timeout is a failed deployment, not permission to bypass the gate: inspect live
Field Trip/scan activity, let the blocking transaction finish, and rerun the
unchanged migration. The pre-migration query uses the policy expression directly
because the helper does not exist yet:

```sql
WITH invalid_standard AS (
  SELECT completion.id
  FROM public.user_field_trip_item_completions AS completion
  JOIN public.scans AS scan ON scan.id = completion.scan_id
  WHERE (
    scan.confirmed_species_id IS NOT NULL
    OR COALESCE(scan.user_confirmed_identification, FALSE)
    OR (
      COALESCE(scan.ai_confidence_score BETWEEN 0.0 AND 1.0, FALSE)
      AND scan.ai_confidence_score >= CASE
        WHEN LOWER(BTRIM(COALESCE(scan.inference_tier, ''))) = 'pro'
          THEN 0.65
        ELSE 0.75
      END
    )
  ) IS NOT TRUE
),
invalid_event AS (
  SELECT completion.id
  FROM public.field_trip_challenge_item_completions AS completion
  JOIN public.scans AS scan ON scan.id = completion.scan_id
  WHERE (
    scan.confirmed_species_id IS NOT NULL
    OR COALESCE(scan.user_confirmed_identification, FALSE)
    OR (
      COALESCE(scan.ai_confidence_score BETWEEN 0.0 AND 1.0, FALSE)
      AND scan.ai_confidence_score >= CASE
        WHEN LOWER(BTRIM(COALESCE(scan.inference_tier, ''))) = 'pro'
          THEN 0.65
        ELSE 0.75
      END
    )
  ) IS NOT TRUE
)
SELECT
  (SELECT COUNT(*) FROM invalid_standard) AS invalid_standard_completions,
  (SELECT COUNT(*) FROM invalid_event) AS invalid_event_completions;
```

After migration, run the following from the migration-owner/admin SQL session.
Both counts must be zero:

```sql
SELECT
  'standard' AS completion_kind,
  COUNT(*) AS invalid_completion_count
FROM public.user_field_trip_item_completions AS completion
JOIN public.scans AS scan ON scan.id = completion.scan_id
WHERE public.field_trip_scan_identification_is_eligible(
  scan.ai_confidence_score,
  scan.inference_tier,
  scan.confirmed_species_id,
  scan.user_confirmed_identification
) IS NOT TRUE
UNION ALL
SELECT
  'event' AS completion_kind,
  COUNT(*) AS invalid_completion_count
FROM public.field_trip_challenge_item_completions AS completion
JOIN public.scans AS scan ON scan.id = completion.scan_id
WHERE public.field_trip_scan_identification_is_eligible(
  scan.ai_confidence_score,
  scan.inference_tier,
  scan.confirmed_species_id,
  scan.user_confirmed_identification
) IS NOT TRUE;
```

The migration-owner/admin boundary check must return `TRUE` for every column:

```sql
SELECT
  NOT public.field_trip_scan_identification_is_eligible(
    0.749, 'flash', NULL, FALSE
  ) AS flash_below_blocked,
  public.field_trip_scan_identification_is_eligible(
    0.75, 'flash', NULL, FALSE
  ) AS flash_boundary_accepted,
  NOT public.field_trip_scan_identification_is_eligible(
    0.649, 'pro', NULL, FALSE
  ) AS pro_below_blocked,
  public.field_trip_scan_identification_is_eligible(
    0.65, 'pro', NULL, FALSE
  ) AS pro_boundary_accepted,
  NOT public.field_trip_scan_identification_is_eligible(
    0.749, NULL, NULL, FALSE
  ) AS unknown_tier_uses_flash_boundary,
  public.field_trip_scan_identification_is_eligible(
    0.25, 'flash', NULL, TRUE
  ) AS explicit_confirmation_overrides_score;
```

Do not reverse this migration by recreating deleted weak completion rows,
badges, publications, or entries. During an incident, roll back the client or
Edge surface, or deploy a forward database fix, while leaving the gate and
repaired data in place. Keep the internal eligibility and reconciliation helpers
denied to `PUBLIC`, `anon`, `authenticated`, and `service_role`.

Current client rollout (2026-08-07): standard Field trips, Outings, and Seasonal
Challenge Events are public. Events have no independent iOS feature flag, tester
allowlist, simulator bypass, or debug override. The release did not change
Supabase authorization and required no migration or Function redeploy. Follow
the current client contract in
[`25-field-trips.md`](../features-and-hardware/25-field-trips.md#rollout-state).

Each deployed function directory must also have a `[functions.<name>]` entry in
`services/supabase/config.toml` so JWT behavior is explicit. Most
anonymous-compatible app routes set `verify_jwt = false` and then perform manual
auth inside Deno; the known authenticated-only exceptions are documented in
`docs/backend-and-data/02-supabase-edge-and-database.md`.

`services/supabase/functions/deno.json` is the reviewed dependency source, not
the deploy-time parent config. `sync_function_deno_configs.ts` generates a
`deno.json` inside every function directory, and each generated config points at
the tracked frozen `services/supabase/functions/dependencies.lock`. Supabase
discovers the function-local config while bundling. Do not pass the retired
`--import-map` flag. Runtime code imports configured aliases; direct esm.sh,
deno.land, npm, and JSR specifiers are rejected from production graphs. The
fleet uses one exact `@supabase/supabase-js@2.119.2` dependency for both
`getUser` and `getClaims`. `_shared/claimsAuth.ts` remains opt-in to avoid
silently changing authentication policy for unrelated routes, not to isolate a
second SDK. `functions/dependencies.lock` is the only lockfile; do not add a
root or function-local `deno.lock` that can silently diverge from it. The root
and generated configs explicitly set `minimumDependencyAge` to `P1D`. Deno 2.9
applies a one-day default even when the field is absent, but spelling the policy
out prevents toolchain drift. A fresh CI cache may download a version already
integrity-pinned in the frozen lock; newly resolved npm/JSR versions must still
satisfy the one-day delay. Do not disable the protection with
`--minimum-dependency-age=0` to repair CI. Refresh and commit the lock through
the reviewed dependency-update flow instead.

When changing dependencies, update the root manifest, regenerate all local
configs, refresh the lockfile, regenerate the Field Chat deployment identity,
and commit all four surfaces together. A manifest-only Dependabot proposal
requires these companion artifacts before candidate validation can pass:

```bash
deno run --allow-read=services/supabase \
  --allow-write=services/supabase/functions \
  services/supabase/scripts/sync_function_deno_configs.ts

deno install --config services/supabase/functions/deno.json \
  --lock services/supabase/functions/dependencies.lock \
  --frozen=false --lockfile-only --entrypoint \
  $(rg --files services/supabase/functions services/supabase/scripts \
    | rg '\.ts$')

deno run --allow-read=services/supabase \
  --allow-write=services/supabase/functions/_shared/fieldChatDeploymentIdentity.ts \
  services/supabase/scripts/generate_field_chat_deployment_identity.ts --write

deno run --allow-read=services/supabase \
  services/supabase/scripts/validate_function_dependencies.ts
```

The workflow deploys planned names in batches of eight with four CLI jobs. If a
batch reports failure, only its members enter isolated retries, up to three
attempts each with bounded backoff. A failure can still occur after migrations
and some function versions are live; treat that as a mixed deployment. Do not
roll back an already-applied migration. Fix the graph or runtime issue, run the
full validation suite, and push a new commit. The next dependency-aware plan
will select changed functions; use manual dispatch when an operator deliberately
needs a full-fleet reconciliation. Complete the normal smoke checks before
declaring the release healthy.

## Ghost Account Merge Security Rollout

Migrations `20260723043447_secure_atomic_ghost_profile_merge.sql` and
`20260801210102_make_ghost_merge_schema_aware.sql` plus forward correction
`20260801220318_harden_ghost_merge_concurrency_and_provider_repair.sql`,
`merge-ghost-profile`, `reconcile-ghost-profile-merges`, and the proof-capable
iOS client form one security contract. The legacy client switches away from the
guest session before it can prove source consent, so the backend must never
accept its arbitrary source UUID payload.

### Release hold

Do not run the production commands in this section until all six requirements
below have implementation and test evidence in the same exact SHA:

- [ ] Merge completion creates or refreshes an immediately due destination
      RevenueCat reconciliation row even when no source queue row exists.
- [ ] `public.apply_revenuecat_reconciliation(...)` locks the user before the
      queue row and revalidates the claim under lock, matching the merge's
      parent-before-child order.
- [ ] The Community activity handler uses update/delete for actor collisions and
      leaves non-colliding rows for policy reparenting; it does not insert a
      target actor after taking actor locks.
- [ ] `user_species_scan_count_underflow` maps to the same HTTP 503
      `merge_temporarily_unavailable` signed-out-profile-data-unchanged response
      as `ghost_merge_species_ledger_mismatch`.
- [ ] Foreground and worker cleanup both preserve and verify the source Ghost's
      active RevenueCat Pro horizon on the destination before source Auth
      deletion; provider failure leaves Auth intact and retryable.
- [ ] The proof-capable iOS client calls `syncPurchases()` after durable server
      completion and before local evidence rebind or handoff removal, retaining
      the proof on any failure.

The 2026-08-01 implementation adds the four database/concurrency fixes in the
forward correction and Edge mapper. The provider-preservation module, worker
ordering, and proof-bearing iOS receipt sync add the two purchase-continuity
requirements. Static migration validation and focused Edge/iOS tests pass, and
the repository contains deterministic RevenueCat and Community two-session
schedules in `ghostProfileMergeConcurrencyDb.test.ts`. The production workflow
clears the hold only when its exact-CLI disposable replay, complete
pgTAP/catalog execution, live local-database concurrency tests, complete Edge
suite, lint, and advisors all pass in the same job. Partial or
connection-skipped evidence does not authorize production deployment.

### Guest library preservation extension

The [guest library transition contract](./21-guest-library-transitions.md)
extends the secure merge baseline with migrations
`20261003074542_protect_guest_library_transition_boundary.sql` and
`20261003080444_persist_private_library_details.sql`, the merge error mapper and
the native inventory/journal/detail-restoration client. For this extension,
apply the migrations and deploy the compatible merge function **before shipping
a client that requires the private-detail RPCs**. The original proof-capable
client-first sequence below describes the initial secure merge rollout, not this
later dependency. Preserve the existing expanded-mapper predeploy rule before
pending database revisions.

Acceptance requires disposable migration replay, all SQL catalogs, the live
two-connection retirement schedule, full affected Edge/client contracts, and the
[native transition matrix](../development-guides/08-testing-strategy.md#guest-library-transition-validation).
Required selectors include `libraryTransitionMigrationContract.test.ts`,
`ghostProfileMergeClientContract.test.ts`, `private_library_details.sql`,
`ghost_profile_merge_security.sql`, `identity_merge_scan_recovery_security.sql`
and `libraryIdentityRetirementConcurrencyDb.test.ts`. Verify rejection of
nonterminal source work with `pending_library_work` (409), refusal of
unsupported source history/evidence with `library_transfer_needs_attention`
(409), retained expired/failed proofs, operation-idempotent private-detail
updates, destination ownership and denied cross-account access. Upload
acceptance alone cannot permit source retirement. The historical
interrupted-ingestion repair fixture does not prove new work can continue across
merge. Prepared analysis-history ownership remains blocked.

Physical Apple/Google, two-device restoration, sign-out crash/relaunch,
purchase-continuity and issued-media expiry evidence remain separate. Pending
transfer still blocks destination editing; do not report that part of the plan
as shipped. These repository checks and documentation do not authorize hosted
mutation, anonymous-user cleanup, deployment or iOS distribution. Record the
exact authorized target/operation and candidate evidence under the existing
release controls.

For a separately authorized rollout, verify private-detail RPC availability and
owner/cross-account behavior before enabling its native release. If restoration
or merge fails, retain journals, immutable operations and source proofs while
repairing the dependency. Do not undo an applied migration, drop private-detail
storage, or restore a merge path that accepts unfinished source work as a
rollback shortcut. Use reviewed forward repair and the existing rollback
controls; local synthetic checks alone cannot close a hosted incident.

### Compatibility order

After the release hold is cleared:

1. Release the proof-capable iOS build first. Against the old backend its
   `prepare` request fails before the app switches sessions, preserving guest
   data.
2. Wait for the required adoption threshold or enforce the existing minimum-app
   version on the OAuth-conflict path. Do not let an old build attempt an
   existing-account conflict after the secure endpoint is live.
3. Deploy both Edge Functions from the reviewed SHA. For an initial secure
   rollout, `prepare` still fails safely until its RPC exists. For an existing
   installation, deploy the backwards-compatible expanded Edge error mapper
   before the pending database revisions; the secure baseline can already emit
   the ledger-underflow diagnostic seen in this incident. The production
   workflow detects Ghost merge migration and Function changes since the last
   successful release and enforces this predeploy before `db push`; manual
   dispatch or an unsafe baseline takes the same fail-closed path.
4. Apply every pending merge migration immediately afterward, including the
   corrective forward migration required by the release hold. The original
   secure migration activates the RPCs, revokes the legacy helper from client
   roles, and installs the five-minute cleanup schedule; the schema-aware and
   corrective migrations tighten its execution semantics without restoring a
   client-nominated UUID path.
5. Confirm both Edge Functions have the same valid `sk_`
   `REVENUECAT_SECRET_API_KEY` and the RevenueCat project uses **Transfer to new
   App User ID** restore behavior.
6. Smoke-test both the normal direct-link path and the existing-account conflict
   path, including a purchased Ghost, server access mirror, client receipt sync,
   and a later CustomerInfo/Supabase projection, before lifting the release
   gate.

Never restore client execution of `reparent_user_follows` and never add a
compatibility request field that lets the caller nominate `ghost_user_id` or
`target_user_id`.

### Preflight and local verification

Confirm Vault has `SUPABASE_URL` and an active current or legacy server key in
the compatibility-named `SUPABASE_SERVICE_ROLE_KEY` slot; the scheduled worker
reads those exact names. Confirm the function entries are:

```toml
[functions.merge-ghost-profile]
verify_jwt = true

[functions.reconcile-ghost-profile-merges]
verify_jwt = false
```

Run from the repository root:

```bash
bash services/supabase/scripts/require_supabase_cli_version.sh
make validate-supabase-migrations

deno fmt --check \
  services/supabase/functions/merge-ghost-profile \
  services/supabase/functions/reconcile-ghost-profile-merges
deno lint --config services/supabase/functions/deno.json \
  services/supabase/functions/merge-ghost-profile \
  services/supabase/functions/reconcile-ghost-profile-merges
deno check \
  --config services/supabase/functions/merge-ghost-profile/deno.json \
  services/supabase/functions/merge-ghost-profile/index.ts
deno check \
  --config services/supabase/functions/reconcile-ghost-profile-merges/deno.json \
  services/supabase/functions/reconcile-ghost-profile-merges/index.ts
deno test \
  --config services/supabase/functions/merge-ghost-profile/deno.json \
  services/supabase/functions/_tests/mergeGhostProfile.test.ts \
  services/supabase/functions/merge-ghost-profile/revenuecat_test.ts
deno test --frozen \
  --config services/supabase/functions/deno.json \
  --allow-read=services/supabase/functions,apps/ios \
  services/supabase/functions/_tests/ghostProfileMergeClientContract.test.ts
SUPABASE_DB_TEST_URL="postgresql://postgres:postgres@127.0.0.1:54322/postgres" \
  deno test \
  --config services/supabase/functions/deno.json \
  --allow-env=SUPABASE_DB_TEST_URL,PGAPPNAME,PGDATABASE,PGHOST,PGOPTIONS,PGPASSWORD,PGPORT,PGUSER \
  --allow-net=127.0.0.1:54322 \
  services/supabase/functions/_tests/ghostProfileMergeConcurrencyDb.test.ts
deno test \
  --config services/supabase/functions/reconcile-ghost-profile-merges/deno.json \
  services/supabase/functions/reconcile-ghost-profile-merges/worker_test.ts

supabase --workdir services db reset
make test-supabase-privileged-routines
supabase --workdir services db lint --local --schema public,internal \
  --level warning --fail-on warning
supabase --workdir services db advisors --local --type security \
  --level warn --fail-on error
supabase --workdir services db advisors --local --type performance \
  --level warn --fail-on error
```

The exact-version script must succeed before `db reset`; a replay under another
CLI is not release evidence. `make test-supabase-privileged-routines` runs every
checked-in catalog test after the clean replay. A direct focused invocation of
`ghost_profile_merge_security.sql`, or the static Deno migration contract alone,
does not replace that full gate.

### Required disposable-CI proof matrix

| Gate                          | Required automated proof in the production workflow                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
| ----------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Destination RevenueCat repair | pgTAP first deletes both queue rows and proves the helper creates the destination, then runs full completion with no source row and a leased/delayed target. Both paths require the permanent UUID lookup, `next_reconcile_at <= now()`, zero attempts, and null claim/error fields.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |
| Provider access handoff       | `revenuecat_test.ts` proves case-exact source/target reads, free and already-covered idempotency, finite/lifetime Pro mirroring, verified target coverage, and bounded failure. Worker tests require preservation before Auth deletion and leave a failed handoff retryable; the client contract pins `syncPurchases()` before evidence rebind/proof removal.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
| RevenueCat lock order         | The static contract pins user-lock before queue-lock plus two wall-clock claim-expiry checks. `ghostProfileMergeConcurrencyDb.test.ts` runs against the disposable Postgres instance, schedules merge while a stale apply is blocked, and requires claim loss without deadlock or state mutation.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
| Community actor lock order    | pgTAP covers colliding and non-colliding actor groups. The static contract forbids insert/upsert, and `ghostProfileMergeConcurrencyDb.test.ts` runs the historical group/actor cycle in two sessions and requires both sessions to finish with exact counts.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
| Ledger error response         | Edge unit tests pass both `ghost_merge_species_ledger_mismatch` and `user_species_scan_count_underflow` through the real mapper and require 503, `merge_temporarily_unavailable`, and the signed-out-profile-data-unchanged message. The pgTAP transaction introduces controlled drift and proves failure leaves both profiles and ownership unchanged.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
| Client proof durability       | `ghostProfileMergeClientContract.test.ts` directly reads `SupabaseManager`, the OAuth coordinator, identity-token policy, replacement workflow, and shared Supabase Auth session service/live adapter, plus the Ghost coordinator/dependencies, typed merge service/live adapter, store, policy, workflow, and focused tests. It requires manager delegation for both direct identity linking and replacement-session installation, requires the live adapter to own both Supabase Auth SDK operations, and rejects either call's reacquisition by the facade. It also reads the Consent facade, runtime, cloud-session core/live adapter, state projection, synchronization, restoration, Realtime, repository, retry, merge, and focused tests. Together those inputs pin provider-transition agreement before remote preparation; exact source validation before the request and after its response; provider-bound proof persistence before session replacement and before cancellation returns; target-and-transition-keyed completion/supersession; device-only verified storage; restored-session retry; account-work lease/session adoption; cancellation, generation, and stale-account fences; provider and local-evidence completion before proof removal; verified consent persistence before publication; pending-evidence flush before remote refetch; owner-filtered Realtime and complete synchronization/restoration/removal draining; canceled-retry rejection after attempt reuse; terminal-only proof deletion; authoritative merge before analytics application; and every exact retired Ghost helper exclusion in the aggregate manager. Any direct source or test rehome must update the contract path atomically. Retryable 503 proofs remain queued. |

After reset, run the owner-only topology assertion explicitly:

```sql
SELECT internal.assert_ghost_profile_merge_reference_policy_coverage();
```

Any `ghost_merge_unclassified_reference`, `ghost_merge_stale_reference_policy`,
`ghost_merge_schema_requires_composite_fk_policy`, or
`ghost_merge_blocked_reference` result is a release blocker. Update the reviewed
policy and any required conflict handler in a new forward migration. Never label
a relation `reparent` merely to make the assertion pass; first establish whether
it is canonical ownership, derived state, immutable attribution, or a
conflict-prone projection.

The pgTAP case must prove the attacker/provider mismatch is rejected, the same
destination replay is idempotent, every transferable source reference is
exhausted, AI usage stays append-only and attributed, client roles lack cleanup
grants, and a service-role cleanup claim can be finalized. It must also prove a
live bulk empty-ghost cleanup reservation blocks handoff issuance, an
unclassified user FK stops the merge without profile mutation, and
duplicate/overlapping species produce exact source-free ledger state and the
correct target distinct-species total. After this migration, the current audit
script must see protected handoff sources and the current cleanup script must
reserve each candidate; do not execute an older script against production.

The production workflow is the authoritative release gate. It creates a fresh
database under pinned Supabase CLI `2.109.1`, runs the complete matrix above,
and permits the Ghost Function predeploy and migration push only if every prior
step succeeds. Preserve the workflow log as the exact-SHA evidence. A dedicated
hosted staging project and operator-managed approval variable are intentionally
not part of this process.

Only after the release hold and disposable-CI proof matrix are green for the
same exact SHA, run:

```bash
supabase --workdir services db push --linked --dry-run
supabase --workdir services functions deploy merge-ghost-profile
supabase --workdir services functions deploy reconcile-ghost-profile-merges
supabase --workdir services db push --linked
supabase --workdir services migration list --linked
```

Do not deploy with `--no-verify-jwt` for `merge-ghost-profile`. The anonymous
prepare caller has a valid user JWT and receives both gateway verification and
the live-user/`auth.uid()` checks.

### Optional end-to-end smoke matrix

These checks complement the automated release gate; they do not require a
dedicated hosted staging project and do not block deployment. When running them,
use controlled disposable identities and never alter real user data:

- New Apple/Google identity: direct `linkIdentityWithIdToken` preserves the
  guest UUID and creates no handoff.
- Existing identity: prepare returns HTTP 201, `Cache-Control: no-store`, a
  43-character base64url secret, and an expiry approximately 30 days out.
- A different permanent account, including another account using the same
  provider, receives `handoff_forbidden`; source data and receipt remain
  unchanged.
- The bound destination completes once, receives HTTP 200, owns scans,
  collections, Explore/Field trip/social rows and AI attribution, and a replay
  reports `already_merged = true`.
- When both accounts contain scans of the same species, the destination's
  `total_species_discovered` remains the exact distinct count, its private
  ledger contains the combined scan counts, and no source ledger row survives.
- With the source RevenueCat queue deliberately absent, completion creates or
  refreshes one immediately due, unclaimed target queue row whose lookup is the
  permanent UUID. The normal reconciler can claim and finish it.
- A Community activity group containing both actors coalesces counts/timestamps
  once; a source-only group reparents without creating a duplicate actor.
- Controlled scan-ledger drift returns 503 `merge_temporarily_unavailable`,
  states that guest data is unchanged, leaves both profiles and ownership
  intact, and retains the Keychain proof.
- A transient 503 keeps the iOS Keychain queue item. A terminal 404/410 removes
  only that item; another queued handoff survives.
- The source public profile disappears in the merge transaction. The source Auth
  row is deleted after commit by the foreground call or, if deliberately faulted
  during a controlled test, by the scheduled worker.

### Monitoring and recovery

The **Ghost Profile Merge Health Monitor** runs at minutes 4, 19, 34, and 49 of
every hour and supports manual dispatch with bounded cleanup thresholds. It uses
one short-lived, read-only owner connection through the configured session
pooler or full database URL. The production deployment runs the same monitor
after its smoke suite. Both paths call
`services/supabase/scripts/monitor_ghost_profile_merges.ts` and emit aggregate
counts only. Before starting Deno, both paths call
`services/supabase/scripts/deno_postgres_net_scope.sh` to build a scoped
`--allow-net` value from the configured hostname, port, and current A/AAAA
answers. Deno 2.9's Node TCP compatibility path rechecks the resolved address
used by `postgres`, so allowing the hostname alone can fail with `NotCapable`
before either summary artifact exists. Keep the generated hostname-plus-address
scope; do not widen it to bare `--allow-net` or pin a pooler IP that can rotate.
Forward migration `20260802025258_index_ghost_merge_health_audits.sql` adds
predicate-matched recent-receipt and completed-destination indexes so these
rolling audits do not scan all historical handoffs:

- prepared, merged, and expired receipts created in the last 12 hours;
- the count and oldest age of committed merges awaiting Auth cleanup;
- pending cleanup error count; and
- missing, UUID-misdirected, or unrefreshed destination RevenueCat queues for
  merges completed in the last 24 hours. An unrefreshed row predates the merge
  and proves completion did not perform the required unconditional upsert.

The default warning and critical cleanup ages are 20 and 60 minutes. Any
missing, misdirected, or unrefreshed destination queue is critical. Prepared
receipts do not by themselves make the monitor unhealthy: confirm retryable
Edge/client telemetry is draining and that proof-capable clients retain and
retry their device-only Keychain queue. The JSON and Markdown artifacts must
never contain handoff IDs, user IDs, proof hashes, or provider subjects. This
automation complements the same-SHA disposable-CI matrix and does not replace
the owner-only incident investigation below.

Run these read-only queries from the SQL editor or another owner-only
operational connection:

```sql
SELECT
  status,
  COUNT(*),
  MIN(created_at) AS first_created_at,
  MAX(created_at) AS last_created_at
FROM internal.ghost_profile_merge_handoffs
WHERE created_at >= pg_catalog.NOW() - INTERVAL '12 hours'
GROUP BY status
ORDER BY status;

-- Do not select the proof hash or provider subject into an incident artifact.
SELECT id, ghost_user_id, expected_provider, created_at, expires_at
FROM internal.ghost_profile_merge_handoffs
WHERE status = 'prepared'
  AND created_at >= pg_catalog.NOW() - INTERVAL '12 hours'
ORDER BY created_at;

SELECT
  id,
  ghost_user_id,
  target_user_id,
  merged_at,
  cleanup_attempt_count,
  last_cleanup_error_code,
  cleanup_claimed_at
FROM internal.ghost_profile_merge_handoffs
WHERE status = 'merged'
  AND auth_deleted_at IS NULL
ORDER BY merged_at;

SELECT jobname, schedule, active
FROM cron.job
WHERE jobname = 'reconcile_ghost_profile_merges_every_five_minutes';

SELECT
  handoff.id,
  handoff.target_user_id,
  queue.lookup_app_user_id,
  queue.next_reconcile_at,
  queue.claim_token,
  queue.last_error_code,
  queue.updated_at
FROM internal.ghost_profile_merge_handoffs AS handoff
LEFT JOIN internal.revenuecat_reconciliation_queue AS queue
  ON queue.merian_user_id = handoff.target_user_id
WHERE handoff.status = 'merged'
  AND handoff.merged_at >= pg_catalog.NOW() - INTERVAL '24 hours'
  AND (
    queue.merian_user_id IS NULL
    OR queue.lookup_app_user_id IS DISTINCT FROM
       internal.canonical_revenuecat_app_user_id(handoff.target_user_id)
    OR queue.updated_at < handoff.merged_at
  )
ORDER BY handoff.merged_at;
```

Alert when a merged receipt remains without `auth_deleted_at` for more than 20
minutes, when cleanup attempts continue increasing, or when Edge logs repeatedly
emit `ghost_profile_merge_auth_cleanup_pending`,
`ghost_profile_merge_reconciliation_failed`, or `merge_temporarily_unavailable`.
Also alert on any row returned by the destination-queue audit above; do not wait
for a webhook to repair a missing, misdirected, or unrefreshed target queue.
Investigate the Auth Admin API and database error before manually retrying the
worker. Do not edit `secret_hash`, `target_user_id`, or receipt status by hand.

If the worker itself is faulty, unschedule only the named cron job, retain every
receipt, deploy a forward fix, invoke the worker manually with a small limit,
and restore the schedule. If the merge path is faulty, gate the existing-account
fallback in the client; normal direct identity linking can remain available. Do
not roll back the migration, recreate the arbitrary UUID API, drop receipt rows,
or reparent data manually. Database correction is a forward migration. A client
rollback must keep old conflict-capable builds blocked until they can produce a
source-issued proof.

## Empty Ghost and RevenueCat Prelaunch Cleanup

Migration `20260810034953_guard_empty_ghost_account_cleanup.sql` is required
before any new Supabase empty-Ghost batch. Release evidence must include the
static migration/tool contract, `tests/empty_ghost_cleanup_security.sql`, the
complete pgTAP catalog suite, migration replay, database lint, and a focused
RevenueCat test proving verification performs only GETs. A source-only pass is
not enough. Do not deploy or execute the cleanup when the disposable database
cannot run.

The operation itself is not part of deployment. After the stable-identity build
has stopped creating shells:

1. Retain a fresh `audit-ghost-users` JSON, RevenueCat Export all artifact, and
   a reviewed nonempty beta/team cohort. Any unread audit source is a blocker.
2. Run `cleanup-ghost-users` without `--execute`; retain its identity-bearing
   output, exact SHA-256, and candidate count.
3. Review every candidate. Do not approve an account merely because it is
   anonymous, old, duplicated by case, or absent from one system.
4. Execute at most five candidates initially using the same artifacts, exact
   digest/count, project, results path, and dedicated V2 `sk_` key supplied as
   `REVENUECAT_CLEANUP_V2_API_KEY`. The key needs Customers read/write,
   Subscriptions read, and Purchases read. The tool may issue RevenueCat GETs
   but no provider DELETE.
5. Confirm each accepted job is `storage_pending`, the public profile is gone,
   Auth remains, and the independent account-deletion health monitor stays green
   through the 25-hour verification window. Wait for `completed`.
6. Take fresh Auth/public and RevenueCat exports. Only then use the separate
   `cleanup-revenuecat-shells` dry-run/apply contract for newly orphaned
   provider shells.

Stop on any database/provider blocker, digest drift, unexpected alias,
purchase/promotion, provider customer attribute, recent session, custom
identity, activity/reference, reservation conflict, or account-deletion warning.
Preserve the row and evidence; investigate before producing a new plan. Never
directly delete `auth.users` or `public.users`, never delete the RevenueCat
customer before the Supabase job completes, and never change
`internal.entitlement_rollout_config.entitlement_mode` as part of cleanup.
`legacy_trial` and manually granted beta Pro are separate access policies.

## Audio prompt comparison activation prerequisites

The 36-slot uncertainty experiment has its own **Control identification audio
prompt comparison** workflow
(`.github/workflows/identification-audio-prompt-comparison.yml`) and
`services/supabase/scripts/control_audio_prompt_comparison.ts`. Its hosted
`IDENTIFICATION_AUDIO_PROMPT_COMPARISON_V1` setting remains unset until a named,
authorized activation. Installing this control submits no requests. The old DSP
workflow, configuration, twelve assignments, scan IDs and results stay separate.

The new workflow preserves the existing protected `Production` environment,
`supabase-production-deploy` concurrency group, exact clean current `main`,
pinned Deno/Supabase tools and fixed `qlarqavoqhkuwzmevrmf` target. `inspect` is
the default; `activate` additionally requires full candidate validation, the
`automatic-release` audit and successful production deployment evidence. The
candidate's generated bundle identity, `promptPlan.ts` and
`promptInstruction.ts` must match the deployed source. This workflow does not
deploy functions, push migrations or identify media. `inspect` and `deactivate`
remain available without a new deployment or database validation.

### Prepare the prompt experiment

1. Finish review, the complete affected gates and the exact-SHA release process.
   Obtain the named production deployment and bounded experiment authorization.
   Build the reviewed app from clean source; the execution freeze requires its
   actual source revision/fingerprint and the successful deployed revision.
   Synthetic tests and an earlier dirty simulator build are not execution
   evidence. An unchanged deployed runtime may match a later tooling-only
   control commit, but all three blocks retain one app/source/bundle pair.
2. Privately check the installed app, its foreground state, ordinary Pro access,
   current authenticated owner and fresh session-bound consent synchronization.
   The owner must match the reviewed private configuration and stay the same
   across blocks. Do not extract credentials or session data into the packet.
   Record only the strict, fresh boolean operator witness described in the
   [execution tooling guide](../../services/supabase/scripts/identification_evaluation/README.md#offline-prompt-execution-freeze-and-ledger).
   This is an operator assertion, not an authentication attestation; the backend
   still enforces authenticated ownership, consent and quota.
3. Freeze the two reviewed source packets, all six exact WAV copies, 36 fixed
   assignments, generated app/server tables, actual source/app/backend
   identities, reviewed pricing, decision-plan digest and three bounded block
   windows with `prepare_audio_prompt_execution.ts`. Use a new private directory
   outside Git. Each window is at most two hours, stays inside media retention
   and is covered by pricing no older than seven days at its end. Windows may
   overlap in time, but active configurations and submitted slots must be
   serialized. Freeze and per-slot preparation make zero provider calls. Keep
   the historical preparation and completed packets immutable.
4. Through the authorized private GitHub secret-management channel, prepare the
   **Production environment secret** `IDENTIFICATION_AUDIO_PROMPT_COMPARISON_V1`
   with exactly seven fields: `version: 1`, `block` (integer 1, 2 or 3), private
   `ownerId`, `planSha256`, `backendBundleSha256`, `startsAt` and `expiresAt`.
   Use UTC millisecond timestamps and the corresponding frozen block window.
   Never put this JSON or its digest in workflow inputs, source, messages, logs
   or experiment artifacts. The controller passes it only through the isolated
   set subprocess environment and records sanitized block/window evidence.
5. Dispatch `inspect` on exact current `main` and require verified absence
   before the first activation. Dispatch `activate` with the same candidate SHA
   and require `active` or `already_active` evidence matching the frozen block,
   plan, bundle, source and deployed revision. The approved window must still be
   open after candidate validation finishes. A different hosted value is
   preserved and rejected. Management-plane evidence does not prove runtime
   readiness or identification quality.

### Execute and close each block

Before **each** Identify tap, recheck the private owner/consent/app/foreground
facts and run `manage_audio_prompt_execution.ts claim` for the next exact slot.
The claim verifies the clean frozen local implementation, all six current asset
hashes, activation evidence, fresh operator witness and sufficient remaining
window time. It reserves an immutable local first attempt before UI submission.
Stage only its case/slot through the Debug prompt menu, start the normal
120-second observer with the frozen pricing, wait for `observer_ready`, and tap
Identify once. Admit the normally closed observation with the ledger's `admit`
operation before claiming the next slot. The app and server still validate the
actual source, request, arm, owner, first Pro attempt and fresh result proof.

An uncompleted claim blocks every later slot; a rejected admission also writes
an immutable exclusion. There is no retry, replacement, reset or skip operation.
Retain all complete unfavorable results and all failures; missing cost remains
unknown and makes the eventual cost comparison inconclusive. Keep first visible
names and bands in the separate reviewed observations, never raw provider prose
or response bodies. An uncertain tap, account change, failure, wrong identity or
incomplete observation stops the run under the
[comparison plan](../rfcs/identification-audio-uncertainty-comparison-plan-2026-09-24.md).

After each block, or immediately on a stop, dispatch `deactivate` using its
unchanged private configuration and require verified hosted absence. Then use
ledger `close` to retain that cleanup evidence after the last claim, completion
or exclusion. An incomplete block may be closed, but cannot resume in that
original ledger. The separately reviewed
[between-trial amendment](#amend-an-expired-prompt-comparison-between-completed-trials)
is available only for an expired, fully certain completed prefix. The next block
requires all prior slots admitted, prior cleanup recorded, and its new
activation after that cleanup. Only after verified absence may the private
environment secret be replaced for the next block; keep the same reviewed owner
and build.

Expiry makes a stored setting inactive; it does not prove removal. Cleanup of a
matching expired or older configuration remains available independently of a
fresh plan, bundle or deployment. The offline ledger accepts cleanup from a
different controller SHA when recovery outlives the frozen execution source.
Verify trusted workflow-artifact provenance and hosted absence separately; the
offline ledger validates the receipt shape and bindings but does not establish
Git ancestry or current-main status. Continue using the frozen checkout for
ledger admission/recovery. Do not delete claims, rewrite completed observations
or create a replacement packet to reuse consumed IDs.

The [existing recovery rules](#expiry-deactivation-and-recovery) also apply:
serialize all writers through the workflow, prohibit concurrent dashboard/API
edits, preserve detected replacements, and resolve interrupted or unverified
cleanup before proceeding. List/delete is not atomic compare-and-swap. Never
replace the private environment secret while recovery is unresolved.

Each control emits sanitized `audio_prompt_comparison_control_v1` evidence with
block, window, source/deployed revisions, plan/bundle hashes, state and cleanup;
no owner, secret value/digest, session, media or response is retained. GitHub
artifacts expire after thirty days. Retain the private ledger and observations
under the source packet's earlier retention limit. The
[API contract](./05-api-contracts.md#server-owned-audio-prompt-comparison) and
[measurement guide](../development-guides/21-identification-app-measurement.md#prompt-comparison-observation)
remain authoritative for runtime payloads and admissible evidence. No live
execution or candidate-quality conclusion follows from the local tests.

### Amend an expired prompt comparison between completed trials

Use this path only when the original stopped **between** completed trials and
its last activated partial block expired and was then deactivated. A voluntary
early closure followed by waiting for expiry is ineligible. An open claim,
excluded observation, uncertain tap, missing completion or possible unrecorded
submission is ineligible. Deactivate the original unchanged configuration and
record verified cleanup first. The original packet and its stopped-incomplete
report remain immutable. No failed or uncertain slot can be recovered through
this procedure.

The offline `manage_audio_prompt_continuation.ts` command creates one fixed
`ORIGINAL.continuation` sibling, with distinct manifest/claim/completion
versions. It hashes and revalidates the original completed prefix, all active
block cleanup and retained evidence, rechecks the six assets, and permits only
the original remaining slot IDs in their original order. It requires the
existing original lock inode without writing that packet. A second sidecar,
copied packet, reset, skip, replacement or continuation-of-continuation is not
permitted by this v1/v2 procedure. A separately versioned successor requires the
additional review and authorization described below. The original must end
inside a closed block so even the old ledger executable cannot progress past its
remaining missing slots.

Review the separate clean tooling SHA, unchanged app/runtime/plan, original
pricing validity, new remaining-block windows and explicit operator assertion
that no remaining slot has been submitted. Keep owner IDs and private
configuration out of the review and evidence. Every new window is at most two
hours, follows original cleanup/expiry and stays within pricing and media
retention. Freeze it only when the app, operator and ordinary quota are ready.
This is an explicit protocol amendment with disclosed interruption; the review
must retain the original screening rules and require all 36 unique first
attempts before evaluating them.

Obtain new bounded activation/execution authorization naming the same project,
private setting and exact remaining slot set. Follow the same protected
Production workflow and current-main candidate/deployed-runtime checks. A
tooling-only controller revision can differ from the original app revision when
the deployed plan, prompt and bundle are unchanged. A successful deployment of
tooling-only changes can also advance the resolved deployment SHA. Use the v2
continuation review to pin that exact current `deployedSha` separately from the
immutable original deployment history. Activation receipts must match the
reviewed controller SHA, current deployment SHA, original runtime bundle and new
window. Legacy v1 packets retain their original deployment binding; never
rewrite or upgrade an existing packet. Never replace a hosted configuration
before verified absence.

Before each Identify, use the sidecar claim command and a fresh private
owner/consent/app/foreground witness. The backend's existing first-attempt gate
remains authoritative: local absence and an operator assertion do not prove a
server ID is unused. A rejected or uncertain reservation stops the continuation;
never retry or choose another assignment. Retain the full passive observer
window and admit it before the next claim. No tooling operation submits media.

After every amended block, or immediately on a stop, deactivate and record
verified cleanup in the sidecar. Cleanup remains available if original evidence
later changes, while further claims and combined reporting reject that drift.
The next amended block requires every preceding completion and its cleanup. Keep
original and successor evidence distinct; report an amended run, never an
uninterrupted original execution. Missing observations, timing, score or cost
remain inconclusive, and no result authorizes production promotion. The
[tooling guide](../../services/supabase/scripts/identification_evaluation/README.md#explicit-continuation-after-an-expired-between-trial-pause)
owns exact schemas, permissions and commands.

### Continue after a second between-trial expiry

A first continuation that expired between certain, fully completed trials may
use the separately reviewed successor protocol. This is an explicit narrow
exception to the v1/v2 single-continuation procedure above. The old ledger stays
closed. A successor never reopens an earlier packet or replaces an attempt.

First deactivate the unchanged hosted configuration and record verified cleanup
in the first continuation. Require a contiguous completed prefix ending inside a
block, no pending/excluded/missing observations, no possible unrecorded
submissions, and final cleanup after expiry. Preserve both stopped reports.
`manage_audio_prompt_successor.ts inspect` revalidates both parents and returns
their combined binding. Local absence and operator assertions remain supporting
evidence, not an independent provider-dispatch audit.

Review a new `audio_prompt_successor_review_v1` using that binding and only the
untouched original assignments. The fixed sibling is
`ORIGINAL.continuation.successor`; a second preparation or further successor
fails closed. Preserve app, prompts, bundle, media, plan, pricing, IDs, order
and screening thresholds. Pin the clean controller/tooling commit and current
successful deployed SHA separately from each predecessor's history. Bind the
canonical paths and byte hashes of both retained stopped reports.

Prepare only when app, operator, ordinary quota and host are ready. Obtain new
bounded execution/activation authorization naming the same Supabase project,
private setting and exact remaining slots. Each reviewed window is at most two
hours and must fit original pricing validity and retention. Implementation,
tests, preparation and old-window authorization do not activate a new window.
Use the protected Production control workflow with its current-main candidate
and deployed-runtime checks; preserve the private configuration until verified
deactivation.

Claim each next slot exclusively, with fresh private
owner/consent/app/foreground evidence, then stage the original media and start
the passive observer before one Identify tap. Admit the complete observation
before progression. Complete and deactivate the partial block before configuring
the following block. On interruption, uncertainty, failure or expiry, deactivate
promptly and record verified absence. Cleanup remains possible if earlier
evidence/tooling drifts; further claims and reports reject that drift. Do not
weaken host lock settings or automate unlocking.

The successor report keeps all three segments and both interruptions explicit.
Missing trials or required measurements remain inconclusive. An open or excluded
trial cannot be retried, and an expired successor has no further successor path.
No result promotes the candidate to production. Exact commands, permissions and
record ownership are in the
[evaluation tooling guide](../../services/supabase/scripts/identification_evaluation/README.md#explicit-successor-after-a-closed-first-continuation).

## Audio comparison activation hold

The reusable control is **Control identification audio comparison**
(`.github/workflows/identification-audio-comparison.yml`). The control and
[native assignment/observer infrastructure](../rfcs/identification-audio-comparison-app-integration-2026-09-23.md)
remain available between experiments. Individual runs are bounded and default
off; installing or deploying the control does not activate a run or make a paid
request. Gemini and the current audio processor remain the ordinary production
path.

The workflow has three explicit operations: `inspect` (the default), `activate`,
and `deactivate`. All use the exact clean current `main` SHA, the protected
GitHub `Production` environment, pinned Supabase CLI and the same
`supabase-production-deploy` concurrency group as deployments. The target is
fixed in the controller to `qlarqavoqhkuwzmevrmf`; it accepts no arbitrary
project, secret name, provider, model or request body. Do not use local CLI or
dashboard mutations to replace this control.

Activation additionally requires the complete exact-SHA **Supabase Candidate
Validation** gate and the live `automatic-release` audit. The existing
deployment resolver must find a successful production `deploy` job with
completed migration and smoke steps; a green workflow that skipped production is
insufficient. Its GitHub Actions reads request cache revalidation so cached run
or job listings do not silently substitute older deployment evidence. The
reviewed candidate's generated identification bundle identity and comparison
plan must match that deployed revision. An unchanged runtime may therefore be
controlled after a documentation or tooling-only commit. No deployment or schema
operation is performed by this workflow. `inspect` and `deactivate` remain
available for recovery without a new database validation or deployment, while
retaining the exact-main, protected-environment and concurrency controls.

### Prepare and activate a run

1. Obtain explicit authorization for the target, account, bounded paid run and
   time window. Verify the installed app identity, source files, twelve frozen
   assignments, expectation files, observer and ordinary Pro access. Resolve the
   owner from the current authenticated simulator session, with fresh
   session-bound consent synchronization; a cached ledger UUID alone is not
   proof of the active session. Account changes stop the run.
2. Through a private, authorized GitHub secret-management channel, place the
   exact six-field JSON in the **Production environment secret**
   `IDENTIFICATION_AUDIO_COMPARISON_V1`: `version: 1`, private `ownerId`,
   reviewed `planSha256`, reviewed `backendBundleSha256`, `startsAt`, and
   `expiresAt`. Timestamps use UTC milliseconds (`YYYY-MM-DDTHH:mm:ss.sssZ`).
   The workflow limits a run to **two hours**, within the runtime plan's fixed
   eligibility and retention window. Do not place this JSON in workflow inputs,
   source, messages, logs or benchmark artifacts. Do not replace this
   environment value until the previous hosted configuration has been
   deactivated and its absence verified.
3. Dispatch `inspect` from `main`, supplying its exact `candidate_sha`. A
   missing hosted configuration reports `disabled`. A present configuration is
   compared in memory with the canonical private JSON and classified as
   `active`, `scheduled`, `expired` or `incompatible`; a different digest fails
   closed.
4. Dispatch `activate` for that same current SHA. Validation may take time, so
   the approved window must still be open when the control runs. The controller
   accepts only the checked-in plan and bundle. It refuses a different hosted
   value and passes canonical JSON only in the `set` subprocess environment. An
   isolated checked-in `config.toml` references that variable for this one
   secret; the template contains no private value. The CLI receives no private
   JSON in argv, stdin or files, and inspection/removal receive no configuration
   value. The controller verifies the remote digest without retaining either
   value or digest. Repeating activation of the exact active value reports
   `already_active`; it cannot extend expiry or reset consumed assignments.
5. Only after verified activation, submit the reviewed slots through the
   ordinary app, one attempt and one complete observer window at a time. The
   existing server gate enforces the authenticated owner, source, settings,
   reserved IDs, Pro quota and single fresh primary attempt. Configuration
   inspection is management-plane evidence, not a runtime readiness or quality
   probe. An unavailable/mismatched initial request stops the run; preserve its
   failed outcome, deactivate and investigate without selective retries.

The frozen table still contains only twelve assignments. A new experiment needs
a reviewed new plan and regenerated app/server bindings. Re-enabling a setting
does not create new slots or authorize a different provider. Synthetic tests and
control evidence do not qualify the reference corpus or measure accuracy.

### Expiry, deactivation and recovery

The backend rejects comparison requests at `expiresAt`, including reserved-ID
recovery, even if GitHub or the operator process is unavailable. An expired
setting may remain stored but is inactive; expiration does **not** prove
removal. There is no recurring workflow or paid background experiment. The
reusable control can stay installed permanently.

Use `deactivate` to stop a run early or explicitly close it after completion.
The controller compares the hosted digest with the same private configuration,
removes only the named setting and verifies absence. An already absent setting
is an idempotent success and does not require the private JSON. Cleanup of a
matching expired or older plan remains possible after the current bundle
changes. This does not remove the comparison implementation or roll back audio
processing.

All operators must use this workflow for the setting and serialize changes
through its shared deployment lock. Supabase's list/delete operations are not an
atomic conditional delete: the digest comparison can detect a replacement made
before its read, but cannot preserve a concurrent dashboard/API write made
between that read and deletion. Do not edit the hosted setting outside the
workflow during a run. `replacement_preserved` describes a detected mismatch,
not a general compare-and-swap guarantee.

Failed activation attempts cleanup, but network failure, cancellation or runner
loss may leave the bounded configuration active until expiry. Any
`cleanup: unverified`, interrupted workflow, or missing final artifact is an
unresolved state: submit no requests, run `inspect`, then `deactivate` until
absence is verified. Do not replace the private environment secret while
recovery is unresolved. A mismatch requires identifying the owning run through
the private operator channel before changing anything. Never claim cleanup from
expiry alone.

Each completed control emits a sanitized `audio_comparison_control_v1` artifact
with action, target, source/deployed revisions, reviewed hashes, window,
observed configuration state, mutation-attempt status and cleanup result. No
owner, credentials, private JSON, secret digest, media, response body or scan
identifier is retained. Artifacts have thirty-day GitHub retention. Preserve
benchmark observations separately under their existing access and retention
rules.

The diagnostic projection `failure` is null on success. On failure it contains
only a fixed controller stage and failure category, distinguishing a failed CLI
write from a subsequent digest or expiry verification failure. CLI categories
distinguish nonzero exit, timeout, spawn, I/O and an oversized buffered stdout
result; this last check is not a streaming memory bound. Validation failures
contain no rejected values. CLI stderr is discarded, and stdout and original
error messages remain suppressed. Cleanup preserves the original failure stage,
and its separate `cleanup` field reports whether absence was verified.

The CLI uses structured output. On nonzero exit, the controller maps only exact,
allowlisted error codes to fixed input, configuration, authentication, transport
or remote-rejection categories. It never retains an upstream code, message,
detail or response body; unknown or malformed output remains `nonzero_exit`.

## Identification Latency Rollout

The image-analysis latency change is a staged operational rollout, not a reason
to change Gemini configuration. Free remains `gemini-2.5-flash`; Pro remains
`gemini-2.5-pro`. Prompts, schema, thinking budgets, image resolution,
`maxOutputTokens`, and the single primary identification model call per scan are
release invariants. The original latency pass changed eligible live-camera still
orchestration only; the later owner-row durability release below applies the
server success boundary to still, gallery, audio, describe, mixed-media, and
video observations.

Release in three observable waves:

1. Deploy compatible timing instrumentation and establish pre-change p50/p95
   baselines for Gemini, non-Gemini Edge work, response-to-first-render,
   failures, missing remote scans, and stuck ingestion jobs.
2. Roll out the iOS critical-path changes: eligible live-camera still-image 150
   ms context grace, pinned-session prewarm, inline/background upload handoff,
   and first-result-before-secondary-work commit.
3. Roll out the Edge/database optimization. Within this wave, apply
   `20260715153946_reduce_identification_latency_round_trips.sql` before
   deploying `identify-multimodal`, `_shared` dependents, and
   `update-scan-context`. The identify handler has a temporary old-helper
   fallback for propagation safety; repeated fallback logs after rollout are an
   incident, not a steady state.

Advance Edge traffic through 10%, 50%, and 100% only when the observation window
meets every segmented gate:

- cache-hit non-Gemini p95 is at most 1 second (target p50 at most 300 ms);
- primary cache-miss external resolution is measured separately, remains within
  Edge/client timeouts, and does not cause a persistence-failure increase;
- response-to-first-render p95 is at most 300 ms;
- identification quality is unchanged;
- failure rate increases by less than 0.5 percentage points;
- missing remote scans and stuck ingestion jobs do not increase.

When measured Gemini p95 is at most 5 seconds, the corresponding cache-hit
end-to-end p95 goal is at most 6 seconds. If the final end-to-end p95 remains
high, segment by dictionary cache state and use `Server-Timing` to distinguish
Gemini from required post-Gemini persistence/external resolution. Record the
remaining floor; do not alter model economics or move owner-row durability back
behind the response.

Queue-backed iOS foreground Identify uses that durable owner to cap the live
request at 15 seconds—more than twice the six-second p95 goal—and suppresses
inline transport replay. A silent stall therefore hands the same scan ID to the
queue instead of holding the Insight for the direct caller's 90-second window.
Queue-less direct requests retain that reviewed 90-second window and replay.
Before release, the physical no-upstream Wi-Fi and captive-portal matrix must
prove tap-to-queue timing, same-ID eventual completion, and no duplicate
provider result; a local request-property assertion is not device evidence.

Keep automatic nearest-user Edge execution as the baseline. Compare it with a
database-region invocation using equivalent traffic, tier/model/image-count/
payload-size/network segments. Force a region only if p95 improves by at least
150 ms without a failure-rate increase. Record the experiment and rollback
decision before changing production region configuration.

Before increasing traffic, verify:

- valid anonymous and authenticated ES256 JWTs succeed;
- expired, malformed, wrong-issuer/audience, and public service-role JWTs fail;
- internal replay still requires the timing-safe service credential and explicit
  replay-user identity;
- `Server-Timing` contains `auth`, `body_read`, `tier`, `pre_gemini_db`,
  `gemini`, `dictionary`, `post_gemini`, and `edge_total` and contains no
  private identifiers;
- the latency event includes only approved aggregate tags;
- a deferred-context call updates an existing owner scan or stages against a
  claimed ingestion job, and cannot update another user;
- WeatherKit, geocoding, awards, and Field trips do not move the result
  boundary; analytics, group tags, and candidate enrichment remain optional
  background work;
- primary Wikipedia/GBIF cache-miss resolution may extend `post_gemini` and the
  server response, but cannot extend response-to-first-render or outlive the
  required owner-row success boundary;
- request failure, connectivity loss, backgrounding, termination, the two-second
  fail-safe, and duplicate live/background completion leave no missing or stuck
  scan.

The migration grants can be spot-checked after `db push`:

```sql
select routine_name, routine_type
from information_schema.routines
where routine_schema = 'public'
  and routine_name in (
    'begin_scan_ingestion',
    'hydrate_identification_dictionary',
    'apply_or_stage_scan_context'
  );

select relname, relrowsecurity
from pg_class
where relname = 'scan_deferred_context_updates';
```

Do not describe the latency targets as production-validated until all three
waves and the final observation window complete. After validation, update the
changelog and latency/AI/API/logging/offline-queue docs with the measured
p50/p95 and the chosen Edge-region policy.

## Scan Owner-Row Durability and Recovery Rollout

This release closes the false-success condition where iOS could persist an AI
result while `public.scans` was still absent, leaving Explore sharing and Field
Chat without their required owner row. Repository implementation is not
production remediation. Keep the
[July 2026 incident](../incidents/2026-07-scan-owner-row-durability-gap.md) open
until the backend and iOS exit criteria below are complete.

The joined behavioral contract and exact success boundary are in
[Scan Ingestion Reliability and Recovery](./16-scan-ingestion-reliability-and-recovery.md).

### Release unit and order

Treat these components as one compatibility release:

1. Before either media-abandonment migration can run, let the production
   workflow predeploy the exact-SHA fail-closed recovery consumers:
   `generate-upload-urls`, `check-scan-status`, and `share-scan-to-explore`.
   Their normal fresh-scan paths remain unchanged. Only a legacy repair request
   consults the hardening migration's service-only proof RPC; while that RPC is
   absent or stale in the Data API schema cache, repair returns retryable
   `503 service_unavailable` without signing, restoring, or publishing anything.
   Do not predeploy `identify-multimodal`: its structured proof writes require
   the new columns. Do not predeploy `request-community-identification` either.
   It imports the Explore publication helpers and therefore belongs in the final
   cumulative exact-SHA plan, but it does not accept `recovery_scan` or invoke
   owner-row recovery and is not a migration-gap consumer.
2. Apply the repository's current migration set. In particular, verify
   `20260727010340_fix_service_role_authorization_guard.sql` and
   `20260727013416_future_proof_server_key_boundaries.sql` before testing
   Explore publication; recovery must not disguise a stale privileged-key
   boundary. Apply `20260728220000_persist_idempotent_scan_responses.sql` before
   deploying the response-replay functions; the new bundles query
   `response_envelope` before provider work. Verify that the same migration
   registers
   `public.complete_scan_ingestion_finalization_with_response(uuid,uuid,jsonb,jsonb,text[])`
   for `service_role` in `internal.privileged_routine_grants`; a grant without
   that reviewed row must fail the disposable catalog before `db push`. Also
   apply the twelve joined incident migrations in timestamp order before any
   scan-producing bundle:

   - `20260728230000_recover_inline_scan_ingestion_completions.sql` installs the
     narrow repair for already-owned generations stranded by historical inline
     filename hints.
   - `20260728231000_make_staged_scan_media_registration_idempotent.sql`
     serializes active upload registration and marks historical compatible
     duplicates as superseded audit rows.
   - `20260728232000_ensure_scan_user_profile.sql` replaces the schema-invalid
     partial user upsert with the service-only Auth-backed profile prerequisite
     used by all four routes.
   - `20260728233000_recover_identity_merge_interrupted_scans.sql` patches the
     current catalog merge routine to fence unfinished scans before generic
     reparenting and installs target-only stranded-attempt recovery.
   - `20260729012153_fix_video_scan_canonical_finalization.sql` replaces the
     contradictory compatibility-image completeness block with strict canonical
     media projection validation and narrows the later captured-to-canonical
     check only for owner/job-declared inference frames whose projected and
     endpoint-normalized standalone-image counts agree and whose complete
     classified set exactly equals the declared frame count. Native counts
     already exclude frames; compatibility counts subtract their validated
     declared frame subset. It preserves frames as non-display thumbnail inputs
     while requiring every standalone image, playback video, and audio item as
     an exact owner-matched ready row.
   - `20260729024157_atomic_explore_scan_publication.sql` installs the
     service-role-only invoker transaction used by `share-scan-to-explore`. It
     revalidates and locks the exact owner scan, accepts only bounded media URLs
     from that scan, and replaces post metadata, media, hashtags, and
     resolved-community publication state together. It locks an existing
     community request before its scan, matching the legacy publisher’s order so
     concurrent consensus work cannot form a deadlock cycle.
   - `20260729033000_atomic_community_identification_requests.sql` installs the
     matching service-role-only invoker transaction for
     `request-community-identification`. It commits the post/media snapshot and
     hidden `needs_id` request together, resets stale consensus state on reopen,
     and adds the post-write `needs_id` race recheck.
   - `20260729044500_grant_atomic_explore_service_privileges.sql` supplies the
     explicit operation-level table allowlist required by both invoker
     transactions after the public-schema default-privilege lockdown. It grants
     only `service_role`; anon and authenticated receive no new write.
   - `20260729120000_align_explore_share_state_media_health.sql` makes owner
     share-state visibility use the same canonical media-health predicate as
     public feed projection.
   - `20260729163616_reserve_field_chat_sends_atomically.sql` installs atomic
     cross-device Field Chat admission, deterministic message identity, and
     stale reservation recovery.
   - `20260729173000_recover_media_abandoned_owned_scans.sql` admits an exact
     abandoned-media owner-row repair candidate only when the matching
     service-written post-result dead letter proves valid analysis reached
     finalization.
   - `20260729200000_harden_media_abandoned_scan_recovery_proof.sql` requires
     that dead letter to be no earlier than the latest charged exact
     normal/replay inference reservation; rejects reserved attempts, invalid
     terminal timestamps, and moderation rejection/pipeline failure; freezes a
     private legacy-evidence cutoff plus the exact IDs of unstructured dead
     letters visible in that migration transaction; requires the audited
     post-safety error lineage from historical multimodal producers; and
     requires exact quota/provider/safety identity from hardened producers. The
     immutable ID snapshot denies an older producer insert that resumes after
     DDL while retaining a pre-cutoff transaction timestamp. Its bounded
     service-only proof RPC gives restore signing and owner reconstruction one
     database authority.
   - `20260730180000_bind_field_chat_rows_to_subjects.sql` removes only
     impossible historical cross-bound private chat rows, binds every retained
     Insight conversation to its exact scan owner, validates deferred composite
     message/feedback identity for both chat families, independently binds
     conversation-optional feature feedback to its exact scan owner, and closes
     the remaining authenticated Insight-feedback Data API grants.

   Do not reorder or selectively apply these migrations. Identity-merge fencing
   must be installed at the exact pre-reparent boundary. The video migration
   must replace both known finalizer blocks exactly once. Each atomic Explore
   and Community definition must precede its Edge consumer, and the explicit
   invoker table grants must follow both definitions but precede either route.
   Share-state parity must precede owner/public visibility verification. Atomic
   Field Chat admission must precede either chat route. The media-abandonment
   fail-closed signer, status, and share consumers must already be deployed
   before the media-abandonment pair begins; the proof hardening must then
   precede the structured Identify producer and the final exact-SHA bundle
   deployment. An older producer running in that gap may write unstructured
   operational history, but the database cutoff prevents it from creating new
   automatic recovery authority. Restoring direct-mutation fallbacks, changing
   the RPCs to broader definer rights, or trusting a terminal label or dead
   letter without composite quota/media proof is not an acceptable compatibility
   repair. The later Field Chat row-binding migration is compatible with both
   chat-function generations and needs no pre-migration consumer deploy, but it
   must pass the disposable catalog before production mutation.

   These are separate migration-file transactions. The pinned Supabase CLI
   applies each pending migration file through its own implicitly transactional
   `ExecBatch`; one `db push` does not combine adjacent files into one
   transaction. Therefore
   `20260729173000_recover_media_abandoned_owned_scans.sql` and
   `20260729200000_harden_media_abandoned_scan_recovery_proof.sql` have a live
   inter-transaction boundary even in the same uninterrupted command. The
   predeployed consumers are the mandatory runtime fence around that boundary.
   See the pinned CLI
   [`ApplyMigrations`](https://github.com/supabase/cli/blob/v2.109.1/apps/cli-go/pkg/migration/apply.go)
   loop and
   [`MigrationFile.ExecBatch`](https://github.com/supabase/cli/blob/v2.109.1/apps/cli-go/pkg/migration/file.go).
   Do not pause after `20260729173000_recover_media_abandoned_owned_scans.sql`,
   invoke recovery, or begin handler smoke tests before
   `20260729200000_harden_media_abandoned_scan_recovery_proof.sql` and the
   post-migration privileged-routine catalog enforcement have both succeeded.
3. From one exact SHA, run the normal production backend workflow. The
   graph-derived plan for this repair must select `generate-upload-urls`,
   `identify-multimodal`, `identify`, `identify-describe`, `audio-spec`,
   `check-scan-status`, `reconcile-scan-media-assets`, `repair-scan-image`, and
   `share-scan-to-explore`, plus `request-community-identification`. Their
   `_shared/identify/db.ts`, `_shared/identify/completedResponse.ts`,
   `_shared/scanIngestionJobs.ts`, `_shared/scanIngestionCompatibility.ts`,
   `_shared/scanMediaAssets.ts`, and `_shared/scanRecovery.ts` dependencies
   bundle transitively. Deploy the ten affected functions in the listed order:
   signing becomes idempotent first, all scan producers stop false success next,
   then status/reconciliation and publication and Community request recovery
   consume the new states. Do not promote only the current multimodal endpoint;
   older app builds still call every compatibility route.
   `_shared/scanPersistence.ts` is also a transitive dependency of all four
   producers and must resolve from that exact SHA. The normal production helper
   enforces this order for whichever of the ten functions the graph selects,
   deploys them before unrelated parallel batches, rejects duplicate plan
   entries, and aborts before every later function when an ordered deployment
   exhausts its retries. Do not bypass that helper with a direct concurrent
   multi-function deployment.
4. Build and release iOS from the matching reviewed source. The iOS release
   carries `recovery_scan`, staged image/video/audio restoration, Field Chat
   preflight repair, and customer-facing toast translation. A backend workflow
   success is not evidence that this app build shipped.

Old clients remain compatible with the new backend. Release backend first; never
require the new app to compensate for an old false-success function. Same-UUID
duplicates may coalesce for at most 70 seconds so the winner can finalize inside
the legacy/direct iOS 90-second request bound. Current queue-backed clients hand
foreground presentation to the durable row at 15 seconds; they recover that same
UUID through status or replay instead of treating the longer server-side
coalescing window as foreground failure.

Before promotion, retain results for:

```bash
make test-supabase-tooling
make validate-supabase-migrations
make validate-ios-project
git diff --check
```

Run database integration/pgTAP gates against a disposable local or staging
catalog when Docker/database access is available. A sandbox that cannot reach
Docker is missing evidence, not a passing integration result.

### Workflow run 1552 interpretation

Run 1552 at `7e54a1ade9806f40654c937fe9eaf6f7d93439e9` is fresh-catalog replay
evidence, not deployment evidence. It applied the full then-current migration
fleet and completed 22 of 24 catalog files. Inline recovery passed 15 assertions
and then raised in the mixed-video finalizer because sampled frames were
incorrectly required as standalone images. Identity-merge recovery aborted its
outer block before TAP exposed the underlying exception. The run stopped before
production connection preparation, `db push`, secret synchronization, Edge
deployment, or smokes; it made no production mutation.

The forward video migration and diagnostic-hardened identity fixture must run on
one new exact SHA. If identity still fails, use the emitted
`identity_merge_scan_recovery phase=... sqlstate=... message=...` warning as the
root diagnostic, correct the production contract, and rerun. A failed assertion
with better diagnostics is not closure.

### Exact-SHA follow-up catalog interpretation

The next hosted catalog run exercised
`50d905f85ac536052abefa63d36c9b45e5e4ec74`. Its 30-assertion inline/video
fixture passed completely, providing disposable-catalog evidence for both the
historical mixed-video repair and the direct five-frame-plus-playback shape.

The identity diagnostic failed at `ingestion-intent setup` with SQLSTATE
`42702`: the test block's synthetic `scan_id` variable was ambiguous beside
`jobs.scan_id`. Production merge and recovery code had not run. Rename the
fixture identity to `fixture_scan_id`, retain actual ledger column names, and
pin both the declaration and the qualified comparison in the source contract. Do
not modify or weaken either production routine for this test-only error.

That run stopped after 23 of 24 catalog files, before production connection
preparation, `db push`, secret synchronization, function deployment, or smoke
tests. It made no production mutation. That revision discovered 26 files after
adding the atomic Explore and Community rollback fixtures. The present tree
discovers 27 after adding atomic Field Chat admission/recovery. Require another
exact-SHA run to pass all 27 and then continue through the normal ordered
deployment.

### Atomic rollout graph-failure interpretation

The backend workflow for `1a75179dd88f20163cb5c01bffd60478b9545009` failed
before disposable database startup or production mutation while type-checking
isolated Function graphs. Atomic Explore publication had intentionally removed
`share-scan-to-explore/db.ts`’s exported `upsertExplorePost`, while
`request-community-identification/db.ts` still imported that legacy helper. Do
not repair this by restoring the separate post/media mutation path. The
Community route must ship with
`20260729033000_atomic_community_identification_requests.sql`, invoke only its
atomic request boundary after taxonomy/moderation preparation, and pass all 89
deploy-time entrypoint configs on the final exact SHA before catalog replay or
deployment can proceed.

### Atomic invoker privilege-failure interpretation

The next attached hosted replay discovered all 26 catalog files present on that
SHA and passed 24, including the complete inline/video and corrected
identity-merge fixtures. The two failures were
`atomic_explore_scan_publication_security.sql` and
`atomic_community_identification_request_security.sql`. Both reached their
service-role-only `SECURITY INVOKER` RPC and failed on the first
`explore_community_requests ... FOR UPDATE` with SQLSTATE `42501` / permission
denied. The former 21- and 24-assertion plans stopped after four and five
assertions respectively; those bad plans were consequences of the PostgreSQL
exception, not independent TAP count defects.

The root cause is the deny-by-default public-table privilege policy introduced
before these RPC migrations. The functions had exact `EXECUTE` grants, but an
invoker routine also needs its caller’s privileges for every table operation.
Apply forward migration
`20260729044500_grant_atomic_explore_service_privileges.sql`; do not rewrite
migration history, grant browser roles, grant `ALL`, convert the functions to
`SECURITY DEFINER`, or restore split Edge mutations. The migration allowlists
only the service operations used by scan/request locks, post/media/hashtag
replacement, location projection, taxon validation, request creation, and
withdrawn-generation cleanup. The revised rollback catalogs have 22 and 25
matching assertions and verify both positive service access and negative
anon/auth writes.

This workflow stopped in disposable-catalog testing before production connection
preparation, `db push`, secret synchronization, Edge deployment, or smoke tests.
It made no production mutation. Require another reviewed exact SHA to pass all
27 current files before allowing the normal deployment to continue. The 27th,
`field_chat_reservation_security.sql`, was added after that hosted result and
must execute with the other 26.

### Workflow run 1569 formatter-failure interpretation

Run 1569 at `58b5c3e2684d334be7db02812738e52d8973a4fa` stopped at the
deployment-configured formatter gate.
`deno fmt --check supabase/functions
supabase/scripts` rejected only the
paragraph wrapping in `functions/field-trips/README.md`; the job did not start
the disposable database, prepare a production connection, push migrations,
deploy Functions, or make any production mutation.

Descendant `c30ad1a46a0c286e49cc37a1faad9006c6e96344` contains the canonical
formatter output. The current joined source passes the same check across 689
files locally. Treat that as closure for the formatting defect only. The final
committed exact SHA must still pass the hosted formatter, all 27 disposable
catalog files, ordered deployment, and production smokes.

After `db push`, use an owner connection for this bounded catalog check:

```sql
SELECT
    roles.role_name,
    routines.signature,
    pg_catalog.HAS_FUNCTION_PRIVILEGE(
        roles.role_name,
        routines.signature,
        'EXECUTE'
    ) AS can_execute
FROM (
    VALUES ('anon'), ('authenticated'), ('service_role')
) AS roles(role_name)
CROSS JOIN (
    VALUES
        ('internal.scan_canonical_media_projection_complete(uuid)'),
        ('internal.scan_media_reference_is_video_inference_frame(uuid,uuid,text)')
) AS routines(signature)
ORDER BY roles.role_name, routines.signature;

WITH definition AS (
    SELECT pg_catalog.PG_GET_FUNCTIONDEF(
        'public.complete_scan_ingestion_finalization(uuid,uuid,jsonb,text[])'
            ::pg_catalog.REGPROCEDURE
    ) AS sql
)
SELECT
    (
        SELECT pg_catalog.COUNT(*) = 1
        FROM definition
        CROSS JOIN LATERAL pg_catalog.REGEXP_MATCHES(
            definition.sql,
            'internal[.]scan_canonical_media_projection_complete[(]p_scan_id[)]',
            'g'
        )
    ) AS has_one_projection_call,
    (
        SELECT pg_catalog.COUNT(*) = 1
        FROM definition
        CROSS JOIN LATERAL pg_catalog.REGEXP_MATCHES(
            definition.sql,
            'internal[.]scan_media_reference_is_video_inference_frame[(]',
            'g'
        )
    ) AS has_one_frame_classifier_call;
```

All six privilege rows must be false; both finalizer booleans must be true. The
private invokers are called under finalizer owner authority; granting them
directly to `service_role` is not required and would widen the reviewed
boundary.

### Staging smoke matrix

Use disposable staging identities and media:

1. Submit a new known biological cache-hit still. After identify returns `200`,
   immediately call `/check-scan-status`; it must return `found` without polling
   delay. Open Field Chat, then share the same scan to Explore and verify the
   public post snapshot.
2. Repeat the immediate owner-row check for standalone audio and playback video.
   Video is successful only with its required promoted `.mp4` and ready playback
   representation. Its sampled inference-frame URLs may remain in
   `image_storage_urls`, but they must not appear as selectable standalone
   `kind = image / status = ready` media unless they are genuine standalone
   captures in the canonical timeline. Open Field Chat and publish this same
   video to Explore; the post must contain one playable clip with its poster,
   not five frame images. Inspect the ledger:
   `complete /
   media_finalization_complete` may appear only after every
   claimed storage key is promoted or explicitly deleted and every promoted
   image/video/audio URL has a ready canonical row. Also send the legacy audio
   shape containing both inline bytes and a destination-key hint. The hint must
   have no fetch, capture asset, disposition, or deletion; the audio actually
   analyzed must be retained in `audio_storage_urls` and one ready canonical
   audio asset.
3. With controlled staging fault injection, return a definite scan-insert
   rejection and let the exact-owner read-back prove absence. Identify must
   return customer-safe `503 scan_persistence_failed` with `Retry-After: 5`,
   safely fail the committed reservation, and let iOS fresh-stage retained local
   media. Then commit the insert but drop its response and fault all owner
   reads: the same 503 must preserve quota, staged lifecycle rows, and every
   promoted object. Restore reads and resend the same UUID; owner-row recovery
   must return the one committed analysis without another provider dispatch. For
   a scanless `failed_retryable / background_ingestion_failed` response, verify
   the first status observation writes one `server_retryable_failure` latch and
   count to both the queued scan and durable job. Deliberately erase the
   queue-row copy while preserving the job, then re-stage media. Upload
   claim/staging must repair both copies from the surviving marker and monotonic
   maximum. Wait the persisted delay and require the next status preflight to
   dispatch Identify exactly once. A job-only cloud-complete marker must instead
   veto retry. It must not repeat one-second signing, PUT, and status cycles.
4. Exercise a controlled moderation rejection. Identify must return generic
   `400 observation_rejected`, leave no scan row, and preserve the exact
   terminal policy fence against recovery.
5. Create eligible legacy missing-row fixtures for exact `replay_exhausted` and
   exact `media_reconciliation_abandoned` with matching composite
   dead-letter/quota/media-lifecycle proof. A single `/check-scan-status`
   request with bounded non-media `recovery_scan` must create and reload only
   the authenticated owner row. Exercise both the pre-cutoff first-committed
   normal lineage and the structured exact-ID/safety-complete lineage. The same
   reason with no charged authority, an active reservation, a dead letter older
   than later charged authority, invalid timestamps, unsnapshotted or
   post-cutoff unstructured evidence, a pre-safety user-prerequisite lineage,
   incomplete safety evidence, or a
   moderation-rejected/moderation-pipeline-failed capture row must remain
   deferred. Bulk status never accepts `recovery_scan` or writes `public.scans`;
   a missing probe may still run the narrow service-only stranded-attempt
   reconciliation for already-existing job/quota/staging state.
6. Force claim and recovery concurrently for one UUID. Exactly one generation
   may win: recovery-first makes claim return `already_complete` without a
   provider call; claim-first makes recovery return `deferred`. Verify
   processing, finalizing, retrying, and `failed_retryable` jobs defer repair.
   Verify policy, unproven media-abandonment, legacy-unknown, and arbitrary
   terminal reason codes block repair; exact `replay_exhausted` and
   composite-proven media abandonment remain recoverable. Verify media
   reconciliation never rewrites an already-terminal policy job. Repeat through
   each compatibility route. Its atomic setup must complete before the mocked
   provider is called; setup error must return `scan_ingestion_unavailable`,
   refund unused quota, and perform no provider request.
7. Attempt recovery using another owner's row UUID and a mismatched
   caller-supplied `user_id`. Neither may overwrite or reveal the other row.
8. For an eligible missing Explore row, combine `recovery_scan` with
   owner-staged image, video, and audio keys. Verify both rolling-compatible
   sequences: an older released build stages exact `scan_share_restore` media
   before inline Share recovery, while the corrected build repairs status before
   signing. Verify promotion and normal publication checks run before the post
   is visible; direct URLs, non-owner staging keys, and media-abandoned jobs
   without the exact composite proof must fail.
9. Verify Ask the Community repairs through `/check-scan-status` before image
   restoration, and that a transient Field Chat still-syncing result leaves the
   toolbar action available for retry.
10. Fault one canonical refresh or finalizer operation after scan insert. The
    fresh provider-owning multimodal request must return retryable `503`. A
    same-UUID retry may then return the exact response with
    `X-Merian-Idempotent-Replay: reconstructed`, must not call the provider
    again, and may leave the canonical ledger retryable until repair finishes. A
    compatibility producer may return an immediate unmarked `200` only when the
    exact owner row has already committed; its ledger must remain
    `failed_retryable`. In every case, reconciliation may finish only through
    `complete_scan_ingestion_finalization`, without another provider call. No
    alternate worker may directly update the ledger to `complete`.
11. Return a controlled 5xx from R2 staging deletion in current multimodal and
    compatibility audio paths. Neither path may mark the ledger complete. A 404
    is idempotent success; 5xx, timeout, and every other non-success retain
    durable retry/reconciliation state.
12. Race rolling-deployment `claim_scan_ingestion_job`, `begin_scan_ingestion`,
    and recovery against the same scan UUID. Both routines must use the same
    advisory lock; every current route must use atomic `begin_scan_ingestion`,
    and neither routine may replace a completed recovery generation.
13. Simulate an ambiguous/lost HTTP response after successful finalization, then
    resend the byte-equivalent request with the same scan UUID through each of
    the four scan-producing routes. Every retry must return `200`, the same
    `data.scan_id`, and `X-Merian-Idempotent-Replay: stored|reconstructed`;
    provider telemetry and quota evidence must prove one primary model dispatch.
    Start a second request concurrently and prove it coalesces with the winner
    rather than returning a customer-visible `409`.
14. Insert a deletion tombstone for a completed disposable scan and verify
    `response_envelope` is cleared immediately, before asynchronous R2 cleanup.
    A later request with that UUID must remain fenced and must not replay
    deleted content.
15. Begin provider work as a disposable anonymous source, then merge that source
    into a disposable target before provider completion. The source invocation
    must not recreate its profile or insert a source-owned scan. Its unfinished
    generation must be fenced as `identity_merge_interrupted`, ambiguous source
    staging retired, and committed provider usage preserved as failed without a
    quota decrement. Target recovery must require the exact merge handoff and
    produce at most one target-owned scan; active lease, deletion tombstone,
    mismatched endpoint/operation, missing handoff, or an existing scan must
    refuse recovery. Repeat endpoint/operation preservation for all four
    producers.
16. Upload a multi-file queued scan and fail one required PUT while a sibling
    callback is pending. The whole generation must be fenced before any sibling
    advances the manifest, all sibling tasks must be cancelled, and retry must
    obtain a fresh complete signing generation.
17. Exercise Explore restoration with an owner key, a cross-owner key, and a
    traversal key. Only the exact owner staging key may promote. Fault image,
    audio, and video count verification; every known partial promotion must be
    removed through status-checked deletion. Return a database update rejection
    and let an exact-owner reread prove the expected URLs absent; only then may
    newly promoted objects be removed. Separately commit the update while
    dropping its response, and make the reread unavailable: the retryable
    `503 scan_media_restore_unavailable` must preserve all objects. A subsequent
    retry must recognize the canonical durable URLs and publish without
    consuming staging twice.
18. Publish an eligible scan, then inject a failure after replacement post and
    media writes but before hashtag completion. The request must fail and the
    previous post ID, timestamp, metadata, media, and hashtags must remain
    byte-for-byte equivalent with no duplicate or partial rows. Remove the fault
    and retry the same scan; the response must explicitly report
    `publication_status = published`. Separately return a malformed HTTP `200`
    with false success, a mismatched scan ID, invalid post UUID, missing
    authoritative location, missing status, and non-published status. The iOS
    composer must reject every case, retain its draft, and remain available for
    retry.
19. Request Community Identification for an eligible unpublished scan while
    injecting a failure in the request insert or observation-projection trigger.
    The request must fail with no normal Explore post, media snapshot, or
    Community state left behind. Repeat against a previously withdrawn request
    and verify the reopen resets its publication marker, consensus cache, worker
    job/lease, and active vote generation while retaining withdrawn vote rows as
    audit history. Race two same-scan requests and require the loser’s single
    relational-only retry to return the committed request without another media
    moderation/provider call. Race a direct Explore share against request
    creation; if Community state commits first, the direct share must fail at
    the post write and the observation must remain hidden from normal Explore
    projections.

### Monitoring and incident triggers

Monitor structured Edge event `multimodal/scan_persistence_failed`, PostHog
event `scan_persistence_failed`, `multimodal/observation_rejected`, owner status
`not_found` rates, share `Scan not found` rates, and `scan_ingestion_jobs`
retry/terminal age. Segment persistence latency and failures by modality, tier,
and dictionary cache state in aggregate dashboards. Restricted structured error
logs contain owner and scan identifiers for incident correlation; keep them
access-controlled and never copy identifiers, coordinates, media keys, request
bodies, or raw error details into retained release artifacts.

Any current identify `200` followed immediately by owner status `not_found` is a
severity incident, even if recovery later succeeds. Repeated recovery on fresh
scans is also a deployment/version-skew signal, not acceptable steady state. Any
scan-route `409 ai_request_in_progress`, `ai_request_already_completed`,
`scan_already_complete`, or `scan_already_finalized` reaching a current client
indicates unresolved completion evidence or version skew and must be correlated
by scan UUID.

Alert separately on `identity_merge_interrupted` age, refused stranded-attempt
recovery, and retired-source staging retries. Never repair those states by
reparenting rows manually or decrementing committed quota. Correlate only in the
restricted incident view; do not export source/target identities, handoff
secrets, object keys, or request payloads.

Alert on structured events `explore/restored_media_persistence_unconfirmed` and
`explore/restored_media_rollback_partial_failure`. The former is expected only
during a bounded transport/database incident; the latter requires immediate
storage reconciliation. Never respond to either alert by deleting a promoted URL
until an exact owner-row read proves it is unreferenced.

### Matching iOS exact-SHA gate

The iOS workflow intentionally skips expensive macOS work for an ordinary
backend-only push. If the final scan remediation SHA has no iOS build input,
manually dispatch `iOS Build and Test` against that exact revision after the
backend gate is green. Verify the scope reason identifies manual dispatch, the
full unit-test target passes, the exact progressive-analyzing,
live-Insight-to-queue, queued-retry, and queued-scan-completion UI smokes report
four passed and zero skipped cases, and the validation-only Release archive
succeeds from the same SHA with `privacy_manifest_valid: true` and
`transport_security: "ats-default"`. A green scope job with skipped macOS jobs
proves only that changed-file classification worked; it does not satisfy the
release gate.

### Rollback and exit criteria

The backend recovery contract is backward compatible, so an iOS rollback is safe
but restores the old customer experience. Do not roll `identify-multimodal` back
to a version that can return success before owner-row read-back; deploy a
forward fix instead. Do not roll back response persistence while replay-aware
functions are deployed, and do not restore the old customer-visible `409`
contract; fix replay forward. A status/share rollback removes repair capability
and should be used only to contain a defect while keeping durable identify
success in place. Never grant direct `scans` writes or privileged RPCs to
`authenticated`, and never ship a server key in iOS.

Close the incident only after:

- production deployment records tie all affected Edge Function versions to the
  reviewed exact SHA;
- the matching iOS build is available to the intended cohort;
- new-scan immediate status, Field Chat, Explore, Ask the Community, and legacy
  recovery smoke checks pass;
- lost-response and concurrent same-UUID replay returns marked `200` through all
  four scan-producing routes with one provider dispatch;
- monitoring shows no identify-success/missing-owner-row pairs through the
  agreed observation window; and
- the incident report records deployment identifiers, timestamps, retained
  evidence, and final measured latency/failure deltas.

## Community Identify Activity Rollout

Migration `20260731050009_add_community_identification_activity.sql`, companion
actor-FK index migration
`20260731063804_index_community_identification_activity_actor_user_fk.sql`,
public-username attribution migration
`20260801145720_use_usernames_for_community_identification_activity.sql`, the
`get-community-identification-activity` Edge Function, and the matching iOS
Identify dashboard are one compatibility-ordered release unit. The change is
additive: the migration is safe for the currently live client, and Requests
remains independently usable if Activity is unavailable.

Deploy in this order:

1. Run `make test-supabase-tooling`. Require the Activity adapter unit test,
   migration source contract, and PostgreSQL-backed grouping suite to be
   discovered. A database connection skip is not relational acceptance.
2. Run `make test-supabase-privileged-routines` against a complete fresh
   disposable catalog. Confirm the migration backfill and triggers complete
   inside normal migration timeouts.
3. Push all three migrations in timestamp order. Wait for
   `NOTIFY pgrst, 'reload schema'` propagation and confirm all three release
   migrations appear at the linked-project head. Verify
   `idx_community_identification_activity_actors_user_id` exists before
   exercising deletion or identity-maintenance paths.
4. Deploy `get-community-identification-activity`. Its `verify_jwt = false`
   platform setting is intentional only because `withEdgeHandler` performs
   repository-owned JWT verification. Do not change it to an unauthenticated
   handler.
5. Run the staging/production smoke matrix below without logging response
   bodies, actor identities, request IDs, or media URLs.
6. Release the exact iOS build that shows the Community dashboard and complete
   **Identify activity** stack feed.

Database authorization checks:

- RLS is enabled on `internal.community_identification_activity_groups` and
  `internal.community_identification_activity_actors`.
- `PUBLIC`, `anon`, and `authenticated` have no direct privileges on either
  table.
- `PUBLIC`, `anon`, and `authenticated` cannot execute
  `public.get_community_identification_activity(...)`.
- `service_role` can maintain the internal tables and execute the RPC.
- The RPC remains `SECURITY INVOKER` with an empty `search_path`; do not convert
  it to `SECURITY DEFINER` to solve a schema-cache or grant problem.

Smoke matrix:

| Check                                                                                   | Expected result                                                                   |
| --------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------- |
| Missing/invalid user JWT calls the Edge route                                           | `401`; no RPC data                                                                |
| Valid user calls with `{ "limit": 10, "scope": "all", "group": "all" }`                 | At most 10 rows ordered by `(activity_at DESC, activity_id DESC)`                 |
| `scope: "mine"`                                                                         | Only requests owned by the verified caller                                        |
| Each organism `group`                                                                   | Same request classifier as `/get-community-identification-feed`                   |
| Only one Activity cursor field                                                          | `400`                                                                             |
| Two rows share one timestamp; next request uses final paired cursor                     | No duplicate or skipped UUID tie                                                  |
| User key invokes the RPC directly                                                       | Permission denied                                                                 |
| Request owner or actor is blocked/shadowbanned                                          | Request or actor contribution omitted as appropriate                              |
| Suggestion burst has visible actors                                                     | `recent_actor_names` contains their public usernames, never profile/display names |
| Post is withdrawn, unshared, moderated, tombstoned, quarantined, or has no usable media | Activity omitted                                                                  |
| Activity feed is read                                                                   | Bell unread count is unchanged                                                    |

After the iOS rollout, verify:

- root Explore shows exactly Observations, Field trips, and Identify;
- Identify shows Species/Community only, with Species selected by default;
- the Community dashboard caps previews at 12 request cards and 10 Activity
  groups under one filter;
- Requests and Activity expose independent loading/error/Retry states;
- suggestion summaries attribute contributors by public username rather than
  first and last name;
- **See all requests** and **See all activity** inherit the filter and open
  stack pages titled **Identify requests** and **Identify activity**;
- Back returns to the dashboard without exposing root chrome on the pushed page;
- species links select Identify/Species and request links select
  Identify/Community; and
- Identify/Species has no separate taxonomy visualization entry point.

Rollback is forward-only for data. Do not drop or truncate the additive
projection after deployment and do not grant its RPC to client roles. A broken
Activity presentation can be contained by shipping a forward Edge/iOS fix;
independent dashboard state keeps Requests reachable. If trigger maintenance is
suspected, stop client exposure and investigate in a restricted environment
rather than disabling the triggers while new events continue.

The canonical route contract is
[`services/supabase/functions/get-community-identification-activity/README.md`](../../services/supabase/functions/get-community-identification-activity/README.md).

## Public Web Explore Read Boundary

Migration
`20260727233841_add_public_web_explore_boundary_and_immutable_dwca_rows.sql` and
the Next.js Explore reader are one release unit. Push the migration first, then
apply `20260728001723_repair_dwca_privacy_visibility_and_snapshot_work.sql`,
then deploy `apps/web/`. The database exposes only
`get_public_web_explore_posts(...)` and
`get_public_web_explore_post_detail(...)`, plus the combined
`get_public_web_explore_post_page(...)`, to the web server credential. Direct
`anon` and `authenticated` execution is intentionally denied.

Detail independently requires `explore_projected_post_cards(NULL)` visibility.
The Next.js detail page uses the combined routine so card and detail share one
statement/MVCC snapshot; do not regress to sequential check-then-fetch calls.

Before production:

```bash
deno test --frozen --config services/supabase/functions/deno.json \
  --allow-read=services/supabase/functions,services/supabase/migrations,.github/workflows \
  services/supabase/functions/_tests/publicWebExploreCoverage.test.ts \
  services/supabase/functions/_tests/publicWebExploreMigrationContract.test.ts

npm --prefix apps/web test

supabase --workdir services db push --local
supabase --workdir services test db --local \
  services/supabase/tests/public_web_explore_security.sql
```

If this fixture reports `permission denied for table explore_posts` at its
moderation transition, do **not** grant `service_role` direct table access.
Fixture setup/mutation must run as the catalog-test owner; only the visibility
assertions run under `service_role` through the explicitly granted public-web
RPCs. A direct-write denial is the expected ACL contract.

The Vercel Production environment must contain `SUPABASE_URL` and exactly one
supported server-key source. Prefer `SUPABASE_SERVER_API_KEY` with the current
`sb_secret_...` key; retain `SUPABASE_SERVICE_ROLE_KEY` only as the documented
legacy migration fallback. Neither value may use a `NEXT_PUBLIC_` prefix.
`SUPABASE_PUBLIC_VIEWER_ID` is obsolete and must be removed: viewer identity is
fixed to `NULL` inside PostgreSQL.

The pre-production database suite directly calls detail for moderated, unshared,
tombstoned, shadowbanned, media-less, quarantined, and unpublished
community-resolved posts and receive no row. It must also cover a visibility
change against the combined routine. Testing only the normal visible web path
does not satisfy this gate.

After deployment, the backend workflow exercises the posts RPC with every real
anon/publishable project key and accepts only `401`, `403`, or `404`. It then
uses the resolved server key as the positive control and checks that the result
is a bounded JSON array with zero engagement counts and false viewer/ownership
flags. Treat a public-key `2xx`, an empty server-key result when production has
known visible posts, a raw source-table grant, or viewer-specific state as a
release blocker. Do not repair this path by granting native Explore RPCs or
their source relations to browser roles.

As a second positive/negative control, invoke the repaired card-plus-detail
boundary with the server key for one known visible post and one known
card-hidden post. The visible row must be internally consistent; the hidden post
must return no card or detail payload.

## Public Waitlist Security Rollout

Migration `20260724192124_harden_json_endpoints_and_waitlist.sql` and the
secured Next.js waitlist route are one compatibility unit. Deploy the database
boundary first. The old direct table upsert cannot work after revocation, while
the new route cannot work before `claim_beta_waitlist_challenge_attempt(...)`
and `submit_beta_waitlist_signup(...)` exist.

### One-time production setup

1. In Cloudflare Turnstile, create a **Managed** widget for `naturebook.earth`.
   Copy its public site key and secret separately. Preview domains should use a
   separate widget and an explicit preview hostname list; do not broaden the
   production allowlist with wildcards.
2. Generate a dedicated waitlist IP-HMAC secret:

   ```bash
   openssl rand -hex 32
   ```

3. Configure these Vercel Production environment values:

   | Variable                         | Production value/contract                                      |
   | -------------------------------- | -------------------------------------------------------------- |
   | `NEXT_PUBLIC_TURNSTILE_SITE_KEY` | Public key for the production widget                           |
   | `TURNSTILE_SECRET_KEY`           | Server secret for that same widget                             |
   | `TURNSTILE_ALLOWED_HOSTNAMES`    | `naturebook.earth`                                             |
   | `WAITLIST_IP_HASH_SECRET`        | Dedicated value generated above; at least 32 random characters |
   | `WAITLIST_TRUSTED_IP_HEADER`     | `x-vercel-forwarded-for`                                       |
   | `SUPABASE_URL`                   | Production project URL                                         |
   | `SUPABASE_SERVER_API_KEY`        | Preferred current server-only `sb_secret_...` key              |
   | `SUPABASE_SERVICE_ROLE_KEY`      | Legacy service-role JWT migration fallback only                |

   Vercel owns and overwrites `x-vercel-forwarded-for` at the application
   ingress. If the app moves behind another proxy, explicitly choose one
   allowlisted header and configure the trusted ingress to overwrite it; never
   accept a client-appended forwarding chain.

Do not put the Turnstile secret, waitlist HMAC secret, or either privileged
Supabase server-key format in a `NEXT_PUBLIC_` variable, source file, build log,
or support ticket. Only the Turnstile site key is public. Configure the current
key when available; do not configure a publishable key or anon/user JWT in
either privileged variable. The server resolver rejects those values.

### Verification and deployment order

From the repository root, complete the static/unit gates and disposable database
fixture before production:

```bash
deno test --frozen --config services/supabase/functions/deno.json \
  --allow-read=services/supabase/functions,services/supabase/migrations \
  services/supabase/functions/_shared/http_test.ts \
  services/supabase/functions/_tests/edgeHandler.test.ts \
  services/supabase/functions/_tests/jsonEndpointSecurityCoverage.test.ts \
  services/supabase/functions/_tests/jsonEndpointSecurityMigrationContract.test.ts

cd apps/web
npm test
npm run typecheck
npm run build
```

The production sequence is:

1. Run the normal Supabase workflow so the migration, privileged-routine catalog
   gate, and `waitlist_security.sql` pass.
2. Verify both hosted function signatures are executable by `service_role` only
   and the waitlist tables are not directly accessible by API roles.
3. Deploy the web application with all Vercel values above.
4. Submit one real browser signup so Turnstile can issue a valid, single-use
   token. Repeat the same address and confirm the response is deliberately
   indistinguishable.
5. Confirm a non-JSON request returns `415`, a body above 4 KiB returns `413`,
   and an invalid/expired challenge returns `400 invalid_challenge`. Repeated
   invalid attempts must reach the distributed pre-challenge `429` boundary,
   while repeated verified attempts must reach the tighter insertion `429`; both
   responses include `Retry-After: 600`.
6. Search server logs by `request_id`. Confirm raw emails, client IPs, Turnstile
   tokens, database messages, and provider responses are absent.

Post-deploy catalog checks:

```sql
SELECT
    pg_catalog.HAS_FUNCTION_PRIVILEGE(
        'service_role',
        'public.submit_beta_waitlist_signup(text,text,text,text)',
        'EXECUTE'
    ) AS service_role_can_execute,
    pg_catalog.HAS_FUNCTION_PRIVILEGE(
        'service_role',
        'public.claim_beta_waitlist_challenge_attempt(text)',
        'EXECUTE'
    ) AS service_role_can_claim,
    pg_catalog.HAS_FUNCTION_PRIVILEGE(
        'anon',
        'public.submit_beta_waitlist_signup(text,text,text,text)',
        'EXECUTE'
    ) AS anon_can_execute,
    pg_catalog.HAS_FUNCTION_PRIVILEGE(
        'anon',
        'public.claim_beta_waitlist_challenge_attempt(text)',
        'EXECUTE'
    ) AS anon_can_claim,
    pg_catalog.HAS_FUNCTION_PRIVILEGE(
        'authenticated',
        'public.submit_beta_waitlist_signup(text,text,text,text)',
        'EXECUTE'
    ) AS authenticated_can_execute,
    pg_catalog.HAS_FUNCTION_PRIVILEGE(
        'authenticated',
        'public.claim_beta_waitlist_challenge_attempt(text)',
        'EXECUTE'
    ) AS authenticated_can_claim;

SELECT conname, convalidated
FROM pg_catalog.pg_constraint
WHERE conrelid = 'public.beta_waitlist_signups'::pg_catalog.REGCLASS
  AND conname LIKE 'beta_waitlist_signups_%_shape_check'
ORDER BY conname;

SELECT scope_type, pg_catalog.SUM(request_count) AS bounded_requests
FROM internal.beta_waitlist_rate_counters
GROUP BY scope_type
ORDER BY scope_type;
```

Expected privileges are `true, true, false, false, false, false` in the order
selected. The counter query is aggregate only; do not export or log the HMAC
scope keys.

The three historical-row constraints begin `NOT VALID` so deployment is not
blocked by old data, while all new writes are protected immediately. After a
privacy-reviewed cleanup of any historical invalid rows, validate them:

```sql
ALTER TABLE public.beta_waitlist_signups
    VALIDATE CONSTRAINT beta_waitlist_signups_email_shape_check;
ALTER TABLE public.beta_waitlist_signups
    VALIDATE CONSTRAINT beta_waitlist_signups_source_shape_check;
ALTER TABLE public.beta_waitlist_signups
    VALIDATE CONSTRAINT beta_waitlist_signups_user_agent_shape_check;
```

If Turnstile verification or the trusted-IP, HMAC, or database boundary fails,
the route intentionally returns `503` and stores no signup. Configuration
failures detected by the preflight consume no counter. After configuration
passes, a request that reaches the distributed pre-challenge gate consumes one
bounded HMAC counter; this contains provider amplification and stores no raw
address. Recover by correcting the server configuration or temporarily disabling
the web form. Do not restore the old direct table upsert, grant table access to
`service_role`, relax CAPTCHA verification, or accept an untrusted forwarding
header as a rollback.

The route validates the Turnstile secret, hostname allowlist, trusted client
address, and HMAC secret before calling the pre-challenge RPC. A configuration
failure therefore must not increase `challenge_ip_10m` or `challenge_ip_day`.
Expired-counter maintenance is capped at 500 rows per call and uses
`FOR UPDATE SKIP LOCKED`; lock-timeout alerts should be investigated rather than
worked around by raising the public request limits.

## Security and Reliability Remediation Rollout

The joined implementation contract, evidence boundary, and monitor definitions
are in
[`19-security-and-reliability-remediation-2026-08-03.md`](./19-security-and-reliability-remediation-2026-08-03.md).
Repository tests are not proof that production has been promoted; capture the
exact deployed SHA and live smoke evidence for each phase.

1. Replay the complete migration fleet and pgTAP catalog. Apply
   `20260803180211_harden_collection_ownership_and_memberships.sql` and its
   forward execution repair
   `20260803215309_fix_collection_owner_upsert_ordinality.sql`, followed by the
   invoker-privilege repair
   `20260803215310_grant_collection_sync_invoker_privileges.sql`, and then the
   membership-conflict repair
   `20260804002819_fix_collection_membership_conflict_ambiguity.sql`, before
   deploying `sync-collections`. Verify foreign collection IDs are skipped and
   never reparented, cross-owner memberships fail through the RPC, direct
   service access, and authenticated RLS, table-wide service-role owner updates
   fail, and the reviewed Ghost merge still reparents in one transaction.
2. Apply `20260803181936_add_reservation_safe_entitlement_protocol.sql`, then
   deploy the protocol-2/3-compatible entitlement and `check-scan-status` Edge
   changes while the required protocol remains unchanged. Follow the dedicated
   entitlement sequence below before requiring protocol 3.
3. Deploy the admin callback and public-web canonical redirect helpers. Verify
   valid internal paths preserve their intended query/hash behavior, while
   absolute, protocol-relative, slash/backslash, recursively encoded separator,
   and hostile Host-header cases remain on the configured admin or canonical
   origin.
4. Deploy taxonomy checkpointing independently. Prove that a raw nonempty page
   with zero normalized taxa checkpoints and continues, a terminal raw empty
   page stops, a later failure resumes after the prior checkpoint, dry runs
   write nothing, and an all-empty run skips coverage refresh.

Upload compatibility is intentionally ordered: first distribute the iOS build
that applies every response-declared `requiredHeaders` value, then deploy exact
`Content-Length`/`Content-Type` signing and legacy-manifest rejection in
`generate-upload-urls`. Do not reverse those two steps. The release smoke must
perform an exact signed PUT, reject a changed size and MIME type, and confirm by
`HEAD` that the stored object length equals the signing-time declaration.

During rollout, monitor rejected/skipped collection IDs, R2 signature failures,
the oldest deferred-funding reservation age, `402` and `426` rates by client
protocol, and fetched taxonomy pages with a zero normalized count. A rise in any
signal is a release hold until ownership, request headers, reservation ordering,
or checkpoint progress is verified.

## Complimentary Pro Scan Entitlement Rollout

Treat the complimentary-entitlement schema, protocol-3-compatible backend,
reservation-safe protocol-3 iOS build, and atomic cutover as one ordered
release. Do not require protocol 3 when the migration is applied.

The normative product, ledger, balance, settlement, security, merge, and client
contract is [`18-complimentary-pro-scans.md`](./18-complimentary-pro-scans.md).
This section is the operator sequence; neither document independently authorizes
deployment.

1. Use the repository-pinned Supabase CLI `2.109.1`. Run
   `make validate-supabase-migrations`,
   `make test-supabase-privileged-routines`, `make test-supabase-tooling`, the
   database advisors, the complete Edge suite, DTO validation, and the full iOS
   simulator/archive gates against a disposable catalog.
2. Apply `20260802235833_three_complimentary_pro_scans.sql` and
   `20260803181936_add_reservation_safe_entitlement_protocol.sql`, deploy the
   dual-mode Edge functions, and deploy the admin aggregate/UI while
   `internal.entitlement_rollout_config` remains `legacy_trial` with
   `required_client_protocol = 0`. Verify current clients retain legacy
   behavior, supported protocol-2 and protocol-3 clients accept entitlement
   metadata, historical success envelopes without metadata still decode, and the
   private ledger/config have no direct API-role ACLs.
3. Distribute a TestFlight build that sends `X-Merian-Entitlement-Protocol: 3`
   on `identify`, `identify-describe`, `identify-multimodal`, and `audio-spec`.
   Verify all four routes, internal replay, online/offline entitlement behavior,
   cold-launch buffering of replayed historical metadata, stale-response
   rejection, local complimentary reservation/deferred ordering, relaunch
   restoration, the third-result persistence path, Flash fallback, and paid-only
   badges.
4. In one owner-authorized transaction, run
   `services/supabase/scripts/cutover_complimentary_entitlements.sql`. Confirm
   the singleton row is now `complimentary` with `required_client_protocol = 3`,
   its `mode_version` advanced, no current resolver emits `pro_trial`, and an
   obsolete public client receives `426 client_update_required` before provider
   dispatch. Authenticated internal replay must continue to bypass only the
   public protocol fence while retaining its original analysis linkage.
5. Expire older TestFlight builds only after the protocol-3 build is verified.
   This is distribution cleanup, not the compatibility boundary: Apple's
   [TestFlight guidance](https://developer.apple.com/help/app-store-connect/test-a-beta-version/stop-testing-a-build)
   describes expiration as preventing further installs, while server-side
   protocol enforcement remains authoritative.

After cutover, monitor held-credit age, settlement failures and reasons, Flash
fallback classifications, `426` rates by client protocol, provider quota/cost
counters, exhausted-credit paywalls, purchases, and exhaustion-to-paid
conversion. Alert on a growing stale-hold tail, completion-orchestrator errors,
or provider calls without preserved quota accounting. Keep consumed ledger rows
until account deletion and do not manually increment balances: the fixed grant
is always derived from ledger state. A failed or ambiguous provider attempt must
remain held until recovery proves success or terminal failure; only proven
terminal failure releases the complimentary hold.

Do not roll back the migration or edit ledger rows to recover availability.
After cutover, switching the singleton back would intentionally restore legacy
calendar-trial and obsolete-client behavior; that product/security reversal
requires explicit incident authority and one reviewed owner transaction.

## Adult, Terms, Google Gemini, and Analytics Consent Cutover

Migration `20260804033307_add_adult_and_analytics_consent.sql` adds immutable
adult-confirmation and PostHog event tables, owner-only RLS/ACLs, merge
policies, and owner-scoped analytics Realtime propagation. Forward migration
`20260804215234_bump_consent_disclosure_versions.sql` advances the retained
Gemini and analytics copy without rewriting historical evidence. It leaves
`internal.ai_consent_rollout_config.enforcement_mode` at `legacy_compatible`.
During this bounded TestFlight transition, the quota guard accepts the complete
newest bundle or an explicitly allowlisted complete prior beta bundle; it never
accepts partial evidence. The replacement app itself always requires current
adult policy `2026-08-03`, Terms `2026-08-03`, Gemini disclosure `2026-08-04.1`,
and analytics disclosure `2026-08-04`.

Forward migration `20260806024844_enforce_causal_consent_streams.sql` is an
intentional compatibility boundary, not an additive coexistence migration. It
adds server-only revisions and causal parents, replaces authenticated direct AI
and analytics inserts with locked compare-and-append RPCs, and makes revision
order authoritative. An older client can read history but cannot record a new AI
or analytics action after this migration.

Forward migration
`20260806144105_authorize_consent_from_provider_stream_heads.sql` completes that
boundary for authorization. Gemini quota admission selects the all-version head
and denies a missing or revoked head before reading rollout configuration. Edge
PostHog and iOS apply the same provider-head-first rule; only the exact head
grant may be checked against current disclosure compatibility.

> **Repository production hold (August 7, 2026):** `CONSENT-001` through
> `CONSENT-012` are closed in source in the
> [production consent readiness record](../legal/production-consent-readiness-2026-08-03.md).
> Internal test builds may continue. Do not nominate a public-production
> candidate or run strict cutover until the exact candidate SHA passes the
> hosted unit, UI-smoke, and validation-archive gates and a disposable catalog
> replay passes with the repository-required Supabase CLI 2.109.1. The final
> local pass compiled the reviewed app and test sources and passed the complete
> Deno suite; it does not replace those hosted/runtime gates.

1. From the exact candidate SHA, confirm every source-complete readiness item
   remains closed. Run migration contracts, all Edge tests, disposable-catalog
   pgTAP, the unsigned iOS simulator build/tests, and the Release archive gates
   from the candidate SHA. Confirm `legal_consent_security.sql`, all quota
   fixtures, and the full consent lifecycle matrix pass without skips or compile
   failures.
2. Archive and upload the replacement TestFlight binary, let App Store Connect
   finish processing it, and record the exact SHA/version/build. Do not
   distribute it while its causal RPCs or provider-head authorization are
   absent.
3. After separate production authorization, open a consent maintenance window.
   Suspend consent-changing access and expire every older TestFlight build that
   writes AI or analytics events directly. If the affected cohort cannot be
   stopped, do not continue with this one-step protocol.
4. Use the reviewed production workflow to apply the causal and provider-head
   authorization migrations and deploy consent-gated Edge telemetry while
   rollout mode remains `legacy_compatible`. Prove direct authenticated inserts
   and revision-sequence access fail, both RPCs take the account-row lock before
   the provider-stream lock and are authenticated/idempotent, and the
   inverse-order AI and analytics pgTAP cases reject delayed grants and rebase
   delayed revocations. Require `_tests/legalConsentConcurrencyDb.test.ts` to
   run against the disposable catalog and prove an overlapping grant/revocation
   pair ends revoked for each provider.
5. Distribute the processed replacement TestFlight build. Existing testers
   without current evidence must remain on the launch-matched neutral root until
   an authoritative merge completes, then enter directly at the **One last
   step** Ready consent screen without repeating camera or location onboarding.
   A completed account whose local ledger is cleared but whose server evidence
   is current must open the scanner without constructing the Ready consent
   screen. In the exact-SHA automated fixtures, classify an expired cached Auth
   session as awaiting refresh and retain its account on the neutral root.
   Verify refresh success reaches the workspace without a Ready frame, and
   verify an invalid refresh token must emit sign-out before Ready becomes
   eligible. Also inject both the generic non-cancellation synchronization
   boundary and the verified-ledger-write boundary. Each must retain the neutral
   root, expose **Try Again**, and preserve the 5-, 10-, and 20-second outer
   retry sequence instead of treating failure as absence. On TestFlight,
   interrupt connectivity and confirm the same user-visible behavior. Exhaustion
   must remain explicitly retryable. Repeated same-account auth must not consume
   another attempt; account replacement must cancel stale timers, and a new
   synchronization generation must not inherit an orphaned waiting state. Test
   every switch combination in the displayed required Age → Gemini/Terms group
   followed by optional Analytics: age and Gemini/Terms are required; analytics
   is optional and never blocks scanning. Exercise the inline Terms link,
   VoiceOver labels and hints, every supported Dynamic Type size, and the
   smallest supported iPhone in both orientations. On a clean install, create a
   new anonymous account, complete Ready, and retain evidence that its adult,
   Terms, and Gemini rows upload and refetch before the first Identify request.
   Its first ordinary scan must issue exactly one provider call and save a
   usable result. Then force one required row missing and require exact
   `403 ai_consent_required`, zero automatic redispatch and
   included-Pro/daily-Flash consumption, media retention across relaunch, Ready
   routing, fresh head-anchored approval, and successful retry under the
   original scan ID. See the
   [first-scan consent-policy incident](../incidents/2026-08-first-scan-consent-policy-retry-loop.md).
6. Verify adult and Terms actions create immutable owner receipts, while Gemini
   and optional analytics actions create immutable causally linked rows with
   increasing server revisions and the accepted parent returned by the RPC.
   Reproduce Device A offline grant → Device B synchronized revocation → Device
   A reconnect for both providers; the stale grants must be rejected and both
   providers must remain revoked. Then reproduce Device A offline revocation →
   Device B synchronized grant → Device A reconnect; each revocation must be
   accepted, rebased to Device B's grant, remain idempotent when retried with
   its originally observed parent, and leave the provider revoked. Repeat that
   sequence with Device A's queued revocation carrying the prior disclosure
   version and the causal parent it observed before Device B's current-version
   grant. Verify the stored accepted parent becomes Device B's grant and the
   all-version head remains revoked for both Gemini and PostHog. Verify no
   Gemini provider call occurs without all current required evidence; and no iOS
   or Edge PostHog request occurs unless the provider-wide head itself is a
   current-disclosure grant. Verify the consent rejection creates no quota
   reservation or entitlement hold and is never displayed as no scans left.
   Exercise real `402 pro_required` and `429 ai_quota_daily_exceeded` responses
   separately and verify they retain upgrade and daily-limit handling instead of
   entering consent recovery. Verify Settings withdrawal is immediate,
   account-wide, and leaves core functionality unchanged.
7. As database owner, run
   `psql "$MERIAN_DATABASE_URL" -v ON_ERROR_STOP=1 -f services/supabase/scripts/cutover_strict_ai_consent.sql`.
   Confirm the single config row reads `strict_2026_08_04`, legacy-only fixtures
   receive `403 ai_consent_required`, and current-complete accounts still reach
   Gemini. This one-way operation enables strict server enforcement.

Do not run the strict cutover before the replacement build is verified and old
builds are expired. Do not deploy the causal ACL cutover while a direct-writing
build remains active. Do not backfill, infer, or fabricate age, Terms, Gemini,
or analytics events.

### Full-public-launch external readiness

Closing repository findings does not certify the external controls below. The
owner-authorized beta exception at the top of this runbook defers their records
as backend prerequisites; it does not attest they are satisfied. The
full-public-launch checklist still requires archived evidence for both:

- App Store Connect is configured with the reviewed 18+ age-rating override,
  product pages and campaigns are not directed toward minors, and the archived
  App Store configuration identifies the app/version/build reviewed.
- A Google Cloud owner confirms that `GEMINI_PAID_API_KEY` belongs to the
  approved project with active paid billing, confirms the applicable DPA is in
  force, archives dated billing/DPA evidence in the restricted release record,
  creates a new API key after confirmation, updates the GitHub Production
  secret, runs deployment synchronization, verifies Gemini smoke tests, and
  revokes the superseded key. Billing or DPA status is **unverified** until that
  owner record exists; do not rely on the variable name as evidence.

Record the evidence locations and accountable owners in the release ticket;
never put API-key material in the ticket or repository.

If a direct-writing or consent-incapable App Store build has a public production
cohort, do not use this one-step cutover unchanged. Prepare a separately
reviewed two-phase protocol and forced-update boundary that preserves causal
ordering without accepting stale writes. A temporary ungated period is a
legal/privacy policy decision and requires explicit release and counsel
authority; never backfill acceptance or fabricate grant events.

## Public Username Reservation Policy Rollout

Migration `20260808144244_expand_reserved_public_username_policy.sql`, the
shared `update-public-username/validation.ts` policy, both username Edge routes,
and the iOS profile editor form one compatibility unit. The canonical product
and historical-mention contract is
[`21-public-usernames.md`](../features-and-hardware/21-public-usernames.md);
this section defines release order and evidence only.

The change reserves exact product namespaces, exact official/system roles, and
exact product-role combinations in both orders. It is intentionally not a broad
prefix rule. PostgreSQL is authoritative; Edge and iOS are early-feedback
mirrors, and the static migration contract fails on policy-set drift.

### Compatibility and deployment order

1. From the exact candidate SHA, require the repository-pinned Supabase CLI and
   run the static, runtime, disposable-catalog, and iOS gates:

   ```bash
   bash services/supabase/scripts/require_supabase_cli_version.sh
   make validate-supabase-migrations
   deno test --frozen --config services/supabase/functions/deno.json \
     services/supabase/functions/update-public-username/validation_test.ts \
     services/supabase/functions/_tests/updatePublicUsername.test.ts
   deno test --frozen --config services/supabase/functions/deno.json \
     --allow-read=services/supabase,apps/ios \
     services/supabase/functions/_tests/publicUsernamePolicyMigrationContract.test.ts
   make test-supabase-privileged-routines
   (cd services/supabase/functions && deno task test)
   xcodebuild -scheme Merian -project Merian.xcodeproj \
     -destination 'generic/platform=iOS Simulator' \
     CODE_SIGNING_ALLOWED=NO build
   ```

   The catalog gate must discover and execute
   `tests/public_username_policy_security.sql`. A static policy-parity test does
   not prove the migration, function volatility, validated constraints, or
   rejected database write.
2. Prefer deploying the shared Edge policy and both
   `check-public-username`/`update-public-username` routes first as a separately
   validated compatible phase. They only reject additional handles and do not
   require the new migration. Confirm the dependency planner selects both routes
   because they import the same validation module.
3. Apply the migration through the normal production workflow. It repairs only
   current profile rows whose handles are reserved under the expanded policy, in
   stable user-ID lock order, using neutral deterministic collision-safe
   aliases. It aligns `public_author_name` only for alias-source profiles,
   rebuilds and validates the profile CHECK, and installs a separately validated
   structural CHECK for historical mention snapshots.
4. A combined workflow that applies the migration before the Edge rollout is
   database-safe: the profile CHECK still rejects an old client's newly reserved
   write. The old route may temporarily surface a generic database failure
   instead of the reviewed inline message, so do not call the customer path
   complete until both Functions are live.
5. Ship the iOS mirror after the server boundary is live. Older clients remain
   protected by Edge and PostgreSQL. The iOS list improves immediate feedback;
   it is never the authorization or integrity boundary.

This migration is forward-only. Do not preserve an official-looking prefix such
as `admin_...` during repair, rewrite historical mention tokens, relax the
profile CHECK for an old client, or grant meaning to a username/display label.
Trusted status requires a separate server-owned role, claim, or badge.

### Post-deploy database evidence

Run the following as bounded read-only catalog/application checks. Do not copy
profile rows, comment bodies, or user identifiers into release logs.

```sql
SELECT
    public.is_reserved_public_username('admin') AS admin_reserved,
    public.is_reserved_public_username('security') AS security_reserved,
    public.is_reserved_public_username('naturebook_support') AS brand_role_reserved,
    public.is_reserved_public_username('support_naturebook') AS role_brand_reserved,
    NOT public.is_reserved_public_username('naturebook_fan') AS community_handle_allowed,
    NOT public.is_reserved_public_username('security_researcher') AS researcher_handle_allowed;

SELECT pg_catalog.COUNT(*) AS reserved_current_profiles
FROM public.users AS app_user
WHERE public.is_reserved_public_username(app_user.public_username);

SELECT
    constraint_row.conrelid::pg_catalog.REGCLASS AS relation_name,
    constraint_row.conname,
    constraint_row.convalidated,
    pg_catalog.PG_GET_CONSTRAINTDEF(constraint_row.oid, TRUE) AS definition
FROM pg_catalog.pg_constraint AS constraint_row
WHERE constraint_row.conrelid IN (
        'public.users'::pg_catalog.REGCLASS,
        'public.explore_comment_mentions'::pg_catalog.REGCLASS
    )
  AND constraint_row.conname IN (
        'users_public_username_valid_check',
        'explore_comment_mentions_username_valid_check'
    )
ORDER BY 1, 2;

SELECT
    pg_catalog.COUNT(*) FILTER (
        WHERE public.is_reserved_public_username(mention.mention_username)
    ) AS historical_reserved_mention_snapshots,
    pg_catalog.COUNT(*) FILTER (
        WHERE comment_row.body !~* (
            '(^|[^A-Za-z0-9_])@'
            || mention.mention_username
            || '([^A-Za-z0-9_]|$)'
        )
    ) AS body_snapshot_mismatches
FROM public.explore_comment_mentions AS mention
JOIN public.explore_post_comments AS comment_row
  ON comment_row.id = mention.comment_id;
```

All six policy booleans must be `true`, `reserved_current_profiles` must be
zero, and both named constraints must exist with `convalidated = true`. The
profile definition must call `is_valid_public_username`; the mention definition
must enforce lowercase/length/shape without calling that policy-aware helper.
`historical_reserved_mention_snapshots` is informational and may be nonzero.
`body_snapshot_mismatches` must be zero.

Complete an authenticated availability-only smoke through the shipped Profile
editor or `check-public-username`: `security`, `naturebook_support`, and
`support_naturebook` must return the reserved error, while a unique ordinary
community handle must proceed to the uniqueness result. Mutate a real username
only with an explicitly authorized test account. Confirm an old comment with a
historical token still renders that exact span as tappable and routes by the
durable mentioned user ID.

If any post-deploy invariant fails, stop rollout and prepare a reviewed forward
repair. Do not reverse the migration, edit migration history, update
`mention_username` without rewriting the immutable body, or bypass the exact
Supabase CLI pin.

## Required and Optional GitHub Secrets

This section is the GitHub Actions control-plane contract, not a Vercel
application environment template. Never copy the complete GitHub `Production`
secret set into either Vercel project.

| GitHub secret                              | Runtime destination                                                                    |
| ------------------------------------------ | -------------------------------------------------------------------------------------- |
| `APPLE_SIGN_IN_TEAM_ID`                    | Required; synchronized by the workflow to Supabase Edge only                           |
| `APPLE_SIGN_IN_KEY_ID`                     | Required; synchronized by the workflow to Supabase Edge only                           |
| `APPLE_SIGN_IN_PRIVATE_KEY`                | Required `.p8`; synchronized to Supabase Edge only                                     |
| `DWCA_PSEUDONYM_HMAC_KEY_V1`               | Synchronized by the workflow to Supabase Edge only                                     |
| `GEMINI_PAID_API_KEY`                      | Required; synchronized by the workflow to Supabase Edge only                           |
| `NATUREBOOK_OPENAI_API_KEY`                | Optional; synchronized to the same-named Supabase Edge secret with digest verification |
| `REVENUECAT_SECRET_API_KEY`                | Synchronized by the workflow to Supabase Edge only                                     |
| `REVENUECAT_WEBHOOK_SECRET`                | Synchronized by the workflow to Supabase Edge only                                     |
| `REVENUECAT_WEBHOOK_SIGNING_SECRET`        | Synchronized by the workflow to Supabase Edge only                                     |
| `R2_READ_ACCESS_KEY_ID`                    | Synchronized by the workflow to Supabase Edge only                                     |
| `R2_READ_SECRET_ACCESS_KEY`                | Synchronized by the workflow to Supabase Edge only                                     |
| `R2_EVENT_WEBHOOK_SECRET`                  | Optional; synchronized to Supabase Edge for R2 event hints                             |
| `MERIAN_GITHUB_RELEASE_AUDIT_TOKEN`        | Protected read-only GitHub control/evidence audit token                                |
| `MERIAN_PRODUCTION_RELEASE_CLEARANCE_JSON` | Legacy optional audit input; not used by automatic deploy                              |
| `SUPABASE_ACCESS_TOKEN`                    | Used by the GitHub runner to operate the Supabase CLI                                  |
| `SUPABASE_DB_URL`                          | Used by the GitHub runner for database migration/audit access                          |
| `SUPABASE_DB_PASSWORD`                     | Used only by the runner's alternative pooler connection path                           |

`NATUREBOOK_OPENAI_API_KEY` is reserved for Naturebook identification,
separately from the repository-level `OPENAI_API_KEY` used by Agent Quality. The
protected deployment workflow validates a configured value before database
mutation, then `scripts/sync_openai_edge_secret.ts` synchronizes it to the
same-named Edge secret on project `qlarqavoqhkuwzmevrmf`. Its isolated public
`openai-secret-sync/supabase/config.toml` passes the value through the child
process environment only. No plaintext is placed in arguments, temporary files,
Actions outputs or artifacts; CLI output and errors are suppressed. The pinned
CLI's stored digest must match the exact GitHub value. Logs contain only a fixed
validation, skip, verification or failure status. Digest verification proves
transfer, not OpenAI authentication, billing or model access.

The credential remains optional while catalog assignments select Gemini. OpenAI
photo activation requires a valid runtime credential. An absent GitHub value
leaves any existing Supabase copy untouched; deleting the GitHub secret does not
revoke the runtime key. A failed verification stops the release without
automatically deleting or restoring runtime credentials. Retry through the
reviewed deployment workflow after correcting the cause; credential rotation or
revocation remains a separately authorized operation.

The enabled photo composition reads this credential only after an exact OpenAI
photo assignment has been admitted. Synchronization does not change provider
assignments, collect permission or make identification requests. Deploy this
enabled Function bundle before a separate photo catalog activation migration.
The
[alternative-provider guide](../development-guides/22-alternative-identification-provider.md#credential-storage-and-future-deployment)
owns evaluation injection and runtime storage. The manual **Compare
identification providers** workflow separately maps this secret to
`OPENAI_EVALUATION_API_KEY` for protected evaluation steps. The local evaluator
uses that same evaluation variable; neither path reads the unrelated Agent
Quality key.

None of these values belongs in Vercel. The public-web Vercel contract is the
explicit table in **Public Web Waitlist Release** above and
[`apps/web/.env.example`](../../apps/web/.env.example). Do not confuse its
`SUPABASE_URL` HTTPS API endpoint with the privileged `SUPABASE_DB_URL`
PostgreSQL connection string. The separate internal-admin Vercel project
receives only the three public variables listed under **Internal Admin
Release**.

Set these in the repository's GitHub Actions secrets:

- `MERIAN_PRODUCTION_RELEASE_CLEARANCE_JSON` — legacy optional audit input, no
  longer read by automatic deployment. Do not synchronize it to Supabase or
  commit populated evidence records. The retained parser/template supports
  historical clearance audits; it does not introduce a recurring review gate.
- `MERIAN_GITHUB_RELEASE_AUDIT_TOKEN` — a fine-grained read-only token available
  only to the protected `Production` environment. Grant the minimum repository
  read permissions needed for Actions artifacts/runs, branch protection, and
  environments. Restrict repository access to `emreerdener/merian` and grant
  **Read-only** for **Actions**, **Administration** and **Contents** (Metadata
  is implicit). Actions read also permits reading environment configuration. See
  GitHub's
  [fine-grained permission reference](https://docs.github.com/en/rest/authentication/permissions-required-for-fine-grained-personal-access-tokens).
  Create the token in the owner's GitHub account, then enter it directly as this
  named environment secret under Settings → Environments → Production; do not
  paste it into a chat, issue, source file, or log. Use a bounded expiration and
  renew it before expiry. It must not have contents, Actions, administration,
  deployment, or secrets write access. The automatic release verifier uses it
  before any Supabase credential or mutation and fails closed if the token
  cannot inspect the live controls.
- `SUPABASE_ACCESS_TOKEN` — Supabase CLI access token for the deployment actor.
- `APPLE_SIGN_IN_TEAM_ID`, `APPLE_SIGN_IN_KEY_ID`, and
  `APPLE_SIGN_IN_PRIVATE_KEY` — required Apple Developer issuer/key metadata and
  PKCS#8 `.p8` key for server-side authorization-code exchange and account
  deletion revocation. The workflow rejects missing or malformed key material
  before migration and synchronizes all three to Edge. Raw or escaped newlines
  are accepted. Rotate them as one supervised operation and retire the previous
  Apple key only after exchange and revoke smokes pass. Never store the `.p8` in
  the repository or Vercel.
- `AI_QUOTA_IP_HASH_SECRET` (optional override) — at least 32 high-entropy
  characters. When present in the GitHub `Production` environment, the deploy
  workflow validates and synchronizes it before deploying functions. When
  absent, Edge uses a built-in server-only Supabase key; a weak explicit value
  blocks deployment and runtime provider work. Rotation resets only the current
  network-rate bucket identity and must be a reviewed incident or privacy
  operation.
- `DWCA_PSEUDONYM_HMAC_KEY_V1` — required Base64 value decoding to at least 32
  random bytes. GitHub `Production` is authoritative and the deploy workflow
  synchronizes it to Supabase. It is a versioned global-export HMAC key, not a
  generic application salt.
- `REVENUECAT_WEBHOOK_SECRET` — required, at least 32 random characters, and
  used as the secret portion of RevenueCat's configured
  `Authorization: Bearer <value>` credential.
- `REVENUECAT_WEBHOOK_SIGNING_SECRET` — required RevenueCat-generated HMAC
  signing secret. RevenueCat shows it once and invalidates the previous value
  immediately on rotation.
- `REVENUECAT_SECRET_API_KEY` — required `sk_` secret server API key for
  authoritative CustomerInfo reads in the same RevenueCat project. This is not
  the public iOS `REVENUECAT_API_KEY`.
- `R2_READ_ACCESS_KEY_ID` / `R2_READ_SECRET_ACCESS_KEY` — required,
  bucket-scoped Cloudflare R2 Object Read credentials. The deploy workflow
  synchronizes them to Supabase Edge; audit that the token cannot write or
  delete objects.
- `R2_EVENT_WEBHOOK_SECRET` (optional) — at least 32 high-entropy characters.
  When present, the deploy workflow validates and synchronizes it to Supabase;
  configure the identical value in only the trusted Cloudflare Queue consumer.
  Omit it to disable event acceleration safely. The five-minute scheduled
  direct-origin reconciliation remains authoritative.
- One database connection path:
  - Preferred: `SUPABASE_DB_URL` — full percent-encoded Postgres connection
    string for migration pushes. Copy the Supabase shared pooler session-mode
    connection string from the project's **Connect** panel for GitHub Actions.
  - Alternative: `SUPABASE_DB_POOLER_HOST` plus `SUPABASE_DB_PASSWORD` — the
    workflow builds
    `postgresql://postgres.<project-ref>:<encoded-password>@<pooler-host>:5432/postgres?sslmode=require`.
    Store only the exact host from the same session-pooler connection string in
    `SUPABASE_DB_POOLER_HOST`. Do not derive this host from the project region
    alone; a region screenshot confirms geography but not the specific Supavisor
    pooler tenant host. If the host is wrong, Supavisor can still accept the TCP
    connection and then fail with
    `tenant/user postgres.<project-ref> not found`. Merian production's
    confirmed session-pooler host is `aws-1-us-east-1.pooler.supabase.com`.

Optional GitHub Actions variables:

- `SUPABASE_DB_POOLER_PORT` — defaults to `5432`, Supabase shared-pooler session
  mode.
- `SUPABASE_DB_NAME` — defaults to `postgres`.

Use the shared pooler for CI because GitHub-hosted runners are IPv4-only in
common configurations. Direct `db.<project-ref>.supabase.co:5432` hosts can
resolve to IPv6 only and fail before Postgres authentication.

The production Supabase project ref is intentionally stored in the workflow as
`qlarqavoqhkuwzmevrmf`. Project refs are routing identifiers, not credentials;
the deployment authority still comes from `SUPABASE_ACCESS_TOKEN` plus the
configured database connection. Post-deploy smoke checks, manual taxonomy
imports, and scan-media monitoring resolve a server API key at runtime through
`services/supabase/scripts/resolve_project_api_keys.ts`, then mask it in GitHub
Actions logs. The resolver calls the Management API key-list endpoint with
`reveal=true`; the CLI key-list command has no equivalent reveal option and must
not be used to obtain a callable `sb_secret_...` value. Resolution prefers the
revealed current key named `default`, then another revealed current secret, and
falls back only to the exact legacy key named `service_role`. Masked values,
malformed keys, and partial name matches fail closed.

The shared resolver tolerates a short Management API incident without weakening
that classification. It makes at most five attempts for transport failures, HTTP
408/425/429, and HTTP 5xx. Delay uses capped exponential equal jitter and a
bounded numeric `Retry-After`; every individual request retains its 15-second
deadline. HTTP 401/403, other caller errors, malformed or oversized responses,
and invalid or ambiguous key lists fail immediately. Retry diagnostics contain
only `transport_error` or the HTTP status class, delay, and attempt count—never
the access token, key, response body, or raw transport message.

The deploy workflow then copies the masked selected value to the non-reserved
Edge secret `MERIAN_SUPABASE_SERVER_API_KEY` before Function deployment.
Operators do not provision a separate GitHub secret for this fallback: the
Management API result is its source of truth. Do not rename it to a `SUPABASE_*`
variable; Supabase reserves those names and rejects CLI writes to them.
Immediately after the write,
`services/supabase/scripts/verify_edge_secret_digest.ts` compares the exact
selected key's SHA-256 digest with the named digest returned by
`supabase secrets list --output json`. The gate fails before Function rollout if
the entry is missing, duplicated, malformed, or mismatched and never prints the
key or either digest. A project-key rotation is incomplete until the new key has
been added, this deploy workflow has passed with the overlap in place, all Vault
and server callers have moved, and only then the old key is revoked.

If the Supabase dashboard or Management API is unavailable, do not guess the
pooler host in production secrets. Wait for the dashboard to recover, or get the
existing shared-pooler host from another operator who already has access. The
`supabase link` command also uses the Management API, so `504` or `500`
responses during a Supabase incident can block linking even when the migration
SQL itself is fine. Using `db push --db-url` only removes the project-status
lookup from the migration step. Edge Function deploys, service-role key lookup,
and smoke tests still depend on Supabase's hosted APIs and can fail during an
active platform incident. If key resolution exhausts its five attempts on a
retryable status such as HTTP 502, leave migrations and secrets unchanged,
confirm Supabase Management API health, and rerun the same workflow SHA. Do not
replace the revealed lookup with a masked CLI result, bypass the digest gate, or
paste a project key into workflow YAML.

The workflow also inherits normal Supabase project Edge secrets at runtime. Most
live only in Supabase. The three RevenueCat credentials, required DwC-A
versioned pseudonym key, and optional AI quota override are reviewed exceptions:
GitHub `Production` is their deploy source and the workflow synchronizes them to
Supabase. The complete Edge-secret inventory is documented in
`docs/backend-and-data/02-supabase-edge-and-database.md`.

Internal routes using `_shared/serviceRoleAuth.ts` authorize locally against
`SUPABASE_SERVER_API_KEY`, the deploy-synchronized
`MERIAN_SUPABASE_SERVER_API_KEY`, named values in the hosted
`SUPABASE_SECRET_KEYS` JSON dictionary, the singular `SUPABASE_SECRET_KEY`
local/manual fallback, and the migration-only `SUPABASE_SERVICE_ROLE_KEY`
fallback; they must never probe a table to infer authority. Legacy service-role
JWT callers send the same value in Bearer Authorization and `apikey`. Named
`sb_secret_...` keys are non-JWT and are sent only in `apikey`. The deployment
smoke step retrieves every available real anon/publishable project key and
requires `community-taxonomy-status` to return `401` for each before the real
current secret key (or exact legacy service-role fallback) is used as the
positive control. Current secret keys are sent only in `apikey`; legacy JWT keys
are sent in both headers. Do not weaken that denial check when rotating API
keys.

Every source is classified independently for inbound authorization. A malformed
source contributes no candidate and cannot veto an exact request key from
another valid source. If no key matches, any malformed source still produces
`invalid_secret_key_configuration`; it is never normalized or silently accepted.
Outbound selection preserves strict priority: a malformed configured scalar
encountered at its priority point fails, while a valid higher-priority source is
not vetoed by a malformed lower migration fallback. The publishable Edge
resolver and public web server-key resolver apply equivalent source isolation
for their supported migration sources.

Positive smoke requests retry `401`, `404`, `429`, `500`, `502`, `503`, and
`504` with bounded backoff for at most six attempts so routing propagation is
not mistaken for a final release failure. A final error still fails closed. For
a `/functions/v1/*` failure, a fixed `X-Merian-Handler: 1` marker means the
request reached the handler: inspect `community_taxonomy_status_auth_denied` and
its stable reason in restricted Edge logs. If the marker was absent, inspect the
Supabase gateway, Function deployment status, and router. A `/rest/v1/*` failure
is classified as a Data API request instead; inspect the API gateway, PostgREST
RPC grants, and database logs without expecting a Function marker. Never print
the response body or `X-Request-ID` value merely to diagnose authorization.

Before credentialed smoke begins, the workflow derives the complete Function
inventory from the same dependency graph used for deployment. It sends `OPTIONS`
to every production route and requires `X-Merian-Handler: 1`; all unresolved
routes share up to 18 bounded attempts with no sleep longer than ten seconds.
This proves route recognition and Merian execution without invoking business
work. A validated legacy anon JWT is added only as the preflight execution
credential required by the routes that retain gateway `verify_jwt = true`;
publishable keys are never valid Bearer tokens. If the configuration contains
such a route but the legacy JWT is unavailable, the workflow fails closed before
route probing. Before deactivating the legacy anon key, migrate every remaining
gateway-verified route to the reviewed in-handler auth boundary or provision a
replacement short-lived user smoke identity; do not weaken this probe to accept
an unmarked gateway response. The workflow then separately probes sixteen
customer-critical routes without Authorization: `generate-upload-urls`,
`identify-multimodal`, `check-scan-status`, `share-scan-to-explore`,
`get-scan-explore-share-state`, `get-explore-composer-media`,
`get-explore-media-incidents`, `insight-chat`, `explore-post-chat`,
`species-dictionary-chat`, `species-discovery-search`,
`resolve-species-dictionary`, `request-community-identification`,
`transfer-signout-purchases`, `resolve-purchase-principal`, and `delete-scan`.
Each critical route must return `401` with the marker, additionally proving
user-scoped access fails closed. A gateway `404` with no handler marker never
counts as a missing scan and never permits the production workflow to report
success. Do not run the matching iOS smoke while either gate is still retrying.

Using the same resolved server credential, the workflow then posts exactly
`{"dry_run":true}` to `reconcile-account-deletions` and requires the exact
`{"success":true,"dry_run":true}` response. The handler authenticates before
parsing and returns before constructing a Supabase client, claiming account or
storage work, or pruning expired preparations. This proves the deployed reaper
and current service-key transport without processing a real deletion. It does
not replace the independent aggregate deletion-health monitor or prove R2,
Apple, Auth Admin, or cron execution.

The workflow next proves every critical database boundary in its workflow-owned
`critical_service_rpc_names` inventory is present in the production PostgREST
schema cache and executable only with server authority. The workflow array is
authoritative: it is positionally paired with `critical_service_rpc_payloads`,
and the documentation contract rejects duplicate names, mismatched payload
coverage, a missing server-authorized probe, or a routine that is absent from
this canonical inventory.

The current inventory is grouped as follows:

- Scan, Explore, and Field Chat: `ensure_scan_user_profile`,
  `publish_scan_to_explore_atomically`,
  `request_community_identification_atomically`, `recover_missing_owned_scan`,
  `get_media_abandoned_scan_recovery_proofs`, `reserve_field_chat_send`, and
  `recover_stale_field_chat_quota`. The bounded cutover routines are
  `get_field_chat_admission_cutover_status` and the invalid-argument no-write
  probe for `activate_field_chat_admission_cutover`.
- Legacy purchase handoff and RevenueCat reconciliation:
  `issue_signout_purchase_handoff`, `complete_signout_purchase_handoff`,
  `claim_revenuecat_reconciliation_for_user`, and
  `get_revenuecat_reconciliation_health`.
- Stable purchase identity, account grants, and reconciliation:
  `begin_purchase_principal_resolution`,
  `complete_purchase_principal_resolution`,
  `prepare_purchase_principal_signout_rotation`,
  `claim_purchase_principal_signout_rotation`,
  `cancel_purchase_principal_signout_rotation`, `record_account_access_grant`,
  `revoke_account_access_grant`, `resolve_revenuecat_identity_subjects`,
  `apply_revenuecat_identity_state`,
  `schedule_revenuecat_identity_reconciliation`,
  `claim_purchase_principal_reconciliations`,
  `apply_purchase_principal_reconciliation`,
  `fail_purchase_principal_reconciliation`, `get_purchase_principal_health`, and
  `get_purchase_principal_signout_rotation_health`.
- Account deletion and recovery: `request_account_deletion_with_recovery`,
  `recover_account_deletion`, `get_account_deletion_recovery_health`,
  `prepare_account_deletion_recovery_v2`,
  `request_account_deletion_with_recovery_v2`, `recover_account_deletion_v2`,
  `acknowledge_account_deletion_recovery_v2`,
  `prune_account_deletion_recovery_preparations`, and
  `get_account_deletion_recovery_preparation_health`.

Every mutation validation probe uses syntactically valid JSON that raises its
exact SQLSTATE `22023` message before any advisory lock, row lock, or write.
`revoke_account_access_grant` instead receives a null grant ID and must return
the literal `false`, proving the routine is reachable without identifying or
changing a real grant. Aggregate-only health routines must return their exact
bounded shapes. A successful no-write validation probe therefore requires HTTP
`400`, code `22023`, and the pinned message; an arbitrary `400` does not pass.
Missing-schema and transient statuses receive the same bounded propagation
treatment as route probes. Every retrieved anon/publishable credential must
separately receive `401`, `403`, or hidden-routine `404` from every RPC in the
workflow-owned inventory. HTTP `400` or `200` on that public path means the role
reached a service-only routine body and fails the deployment security gate.
Probe response bodies and request identifiers are never printed.

After migration `20260726212549_harden_service_role_request_authentication.sql`,
verify effective production table privileges through the reviewed read-only
database connection:

```sql
SELECT
    role_name,
    has_table_privilege(
        role_name,
        'public.taxonomy_import_runs',
        'SELECT'
    ) AS can_select,
    has_table_privilege(
        role_name,
        'public.taxonomy_import_runs',
        'INSERT'
    ) AS can_insert,
    has_table_privilege(
        role_name,
        'public.taxonomy_import_runs',
        'UPDATE'
    ) AS can_update,
    has_table_privilege(
        role_name,
        'public.taxonomy_import_runs',
        'DELETE'
    ) AS can_delete,
    has_table_privilege(
        role_name,
        'public.taxonomy_import_runs',
        'TRUNCATE'
    ) AS can_truncate,
    has_table_privilege(
        role_name,
        'public.taxonomy_import_runs',
        'REFERENCES'
    ) AS can_reference,
    has_table_privilege(
        role_name,
        'public.taxonomy_import_runs',
        'TRIGGER'
    ) AS can_trigger
FROM (
    VALUES ('anon'), ('authenticated'), ('service_role')
) AS roles(role_name);
```

`anon` and `authenticated` must be false in all seven columns. `service_role`
must be true only for select/insert/update and false for delete. Do not infer
this matrix from an empty REST response.

## WAV-Only Inference Audio Compatibility Rollout

The purpose-aware audio signer and the byte-level multimodal WAV validator form
one server compatibility change. A source- and release-history audit found no
supported iOS inference-queue producer that wrote M4A: standalone audio and
video companion tracks have queued WAV since their initial implementations.
Watch capture writes M4A, but no supported watch-to-iOS queue receiver exists.
Explore publication restore is a distinct M4A-capable path and signs only with
the exact `scan_share_restore` purpose.

Use this order, with separate explicit authorization for every external release
or production operation:

1. Prove the exact iOS candidate keeps capture admission on structurally valid
   local WAV and rejects unexpected non-WAV rows before signing. Also prove a
   surviving upload callback and staged replay quarantine those rows with the
   stable `queued_media_invalid` needs-attention state before inference.
2. Validate the exact Supabase candidate recursively. The reviewed Function unit
   contains `_shared/audioProcessing.ts`, `_shared/identify/media.ts`,
   `identify-multimodal`, and `generate-upload-urls`; do not deploy only the
   signer or copy one shared module outside the normal dependency graph.
3. In the authorized production rollout, preserve `deploy_function_batches.sh`
   compatibility order: deploy `generate-upload-urls` first and
   `identify-multimodal` immediately after it, before unrelated parallel
   batches, then verify the pair on the same exact SHA. The signer-first
   interval is deliberately fail-closed. The signer must accept ordinary
   `.wav`/`audio/wav`, reject ordinary `.m4a`/`audio/mp4`, and accept the same
   M4A pair only for exact `scan_share_restore`. A valid RIFF/WAVE request must
   reach normal inference; an M4A or extension-spoofed body must stop with
   `unsupported_audio_codec`, and a malformed RIFF/WAVE body must stop with
   `invalid_audio_content`. A mixed request fails as a unit.
4. Monitor bounded structured counts for `multimodal/unsupported_audio_codec`,
   `multimodal/wav_parse_failed`, signing validation failures, and unexpected
   client `queued_media_invalid` diagnostics. Never log filenames, object keys,
   audio bytes, scan content, or user identifiers in rollout evidence.

Rollback uses reviewed exact SHAs for both affected Functions. Relaxing only the
signer is not a functional rollback because the inference endpoint will still
reject compressed bytes after upload. Conversely, rolling back only the byte
validator reopens mislabeled-audio risk. Preserve the iOS fail-closed queue
fences in either case; they reject unsupported queue audio locally and do not
depend on the stricter server behavior. Production deployment, App Store or
TestFlight distribution, forced-update policy, and rollback each remain separate
explicitly authorized operations.

## Manual Production Deploy

First obtain non-production exact-SHA evidence:

1. Open the GitHub repository and go to **Actions**.
2. Select **Supabase Candidate Validation**.
3. Click **Run workflow** on the immutable candidate ref.
4. Confirm the summary reports the intended SHA, a clean checkout, every
   disposable database gate green, and no production mutation.

That run does not authorize or perform deployment. After separate production
authorization, use the production dispatch:

1. Open the GitHub repository.
2. Go to **Actions**.
3. Select **Deploy Merian to Supabase**.
4. Click **Run workflow** on `main`.

This keeps deploy logs, validation, migration push, and function deployment in
one auditable place.

## Taxonomy Import Automation

The **Import Community Taxonomy** workflow runs automatically every Monday at
`09:20 UTC` (`04:20 America/Chicago` during daylight saving time). Scheduled
runs use:

- `target`: `birds`
- `limit`: `100`
- `page_count`: `20`
- `dry_run`: `false`
- `retry`: `false`
- `update_checklist`: `true`

The import job has only `contents: read`, uploads JSON/Markdown summary
artifacts plus a one-day checklist artifact, and writes the GitHub job summary.
When a real import changes the checklist, a separate five-minute writer job
downloads that artifact and performs the commit with the workflow's sole scoped
`contents: write` grant. The import process cannot read a checkout credential.

## Account Deletion Health Automation

The **Account Deletion Health Monitor** runs every five minutes at minutes 2, 7,
…, 57, offset from the database reaper. It resolves the production server API
key through the Management API and calls only the aggregate
`get_account_deletion_health()` and `get_account_deletion_recovery_health()`
plus `get_account_deletion_recovery_preparation_health()` RPCs. It does not
invoke deletion work and does not read the Vault values required by the reaper,
so cron or Vault misconfiguration remains independently observable. UUIDs, claim
tokens, prefixes, cursors, and raw errors are absent from logs and artifacts.

The monitor CLI defaults to `required`. The production schedule resolves the
mode before loading Supabase credentials. During the bounded additive window,
`resolve_deployed_health_monitor_modes.ts` selects `expand-compatible` only when
it cannot find a qualifying successful production deploy. Qualification requires
a successful `deploy` job on `main`, a deploy SHA that is an ancestor of the
monitor checkout, both controlling recovery migrations in that exact source, and
both recovery-health endpoints in that source's unconditioned hosted smoke step.
Qualifying evidence selects `required` automatically. API, payload, pagination,
or Git-history ambiguity fails the workflow rather than silently downgrading. A
sole `completed/skipped` deploy job is conclusive nondeployment regardless of
why it was skipped: the resolver ignores that green run and continues to older
workflow history. A missing or duplicate deploy job, an incomplete job, or any
other conclusion remains fail-closed. The 2026-09-19 UTC hard deadline also
selects `required`, so Actions retention cannot make compatibility permanent.
While compatibility is selected, only an exact `PGRST202` for a named
zero-argument recovery RPC is accepted; the artifact reports `not_deployed` and
a null payload while baseline queue/cron/credential/erasure health remains
enforced. It never reports unavailable recovery data as a zero backlog.

Scheduled runs warn and fail on claimable work aged 10 minutes, active work aged
27 hours, backlog of 25 jobs, any retry error, or any expired lease. They become
critical at 30 minutes due age, 36 hours active age, 100 jobs, a disabled cron,
missing reaper URL/service credentials, any orphaned active storage work, any
expired unacknowledged recovery proof, or more than eight active proofs for one
job. Eight active proofs is a warning boundary. The active-age threshold allows
for the mandatory 25-hour delayed verification. The monitor request has a
15-second deadline and 64 KiB response ceiling. Configuration health follows the
reaper's Vault-first, NULL-only fallback exactly. A blank Vault entry is
therefore critical even when a legacy app setting is populated; update or remove
the blank Vault entry instead of relying on fallback. The independent monitor
may use an opaque server key through `apikey`; the database reaper supports the
same current/legacy formats through the private database header builder. A
successful manual monitor dispatch verifies the health RPC and monitoring
credential, but operators must also inspect recent reaper cron runs to confirm
the separate Vault-backed path succeeds.

A failed run means the state machine or recovery ledger is overdue, unhealthy,
misconfigured, or the monitor could not read aggregate health. Use the incident
procedure in the durable account-deletion release gate. Preserve claim fencing,
recovery hashes, and login access until verified completion; do not edit private
jobs, delete proofs, or manually delete Auth.

## RevenueCat Reconciliation Health Automation

The **RevenueCat Reconciliation Health Monitor** runs at minutes 7, 22, 37, and
52, after the quarter-hour database dispatches. It resolves the production
server API key at runtime through the revealed Management API resolver and calls
the aggregate `get_revenuecat_reconciliation_health()` and
`get_purchase_principal_health()` RPCs plus
`get_purchase_principal_signout_rotation_health()`. No subscriber identity is
written to logs or artifacts. The rotation health call atomically marks overdue
preparations expired and reports only the count newly terminalized in that pass;
it retains the terminal tombstones.

Scheduled runs warn and fail at an oldest actionable age of 30 minutes, become
critical at 60 minutes, and warn immediately on any expired lease. Those age
thresholds cover reconciliation work, bound legacy sign-out purchase handoffs,
pending purchase principals, and prepared stable sign-out rotations. An unbound
legacy prepared proof remains visible aggregate telemetry during its intentional
30-day device recovery window: no StoreKit receipt has moved, and a later
same-source preparation supersedes it. Because the legacy aggregate exposes one
combined oldest prepared-or-bound age, the monitor applies that age once any
bound proof exists; an older prepared proof may conservatively raise the bound
alert earlier but can never hide a stuck transfer. Legacy prepared-proof volume
warns at 100 rows and becomes critical at 500. Prepared stable sign-out rotation
volume uses the same defaults; manual dispatch exposes reviewed choices for the
stable thresholds and rejects a critical value that does not exceed the warning
value. Any stable preparation newly expired during the health call also warns. A
monitor request has a 15-second deadline and 64 KiB response ceiling. A failed
run therefore means the queue or an actionable purchase transition is overdue,
reservation volume is abnormal, a worker lease or reservation expired, or the
monitor could not read health. Start with the structured reconciliation and
sign-out handoff logs plus queue error codes; preserve claim fencing and device
proofs, and let idempotent recovery finish. Do not cancel or delete a bound
proof manually.

The scheduled command makes the already-deployed principal aggregate
unconditionally required; the CLI exposes no compatibility flag for that RPC.
For the additive rotation aggregate, `resolve_deployed_health_monitor_modes.ts`
selects `required` as soon as a successful `deploy` job on `main` proves an
ancestor SHA containing the protocol-3 migration and exact hosted
rotation-health smoke. Before that proof, it may select `expand-compatible` only
until the 2026-09-19 UTC hard deadline. API or Git-history ambiguity fails the
workflow. A sole `completed/skipped` deploy job is conclusive nondeployment
regardless of why it was skipped: the resolver ignores that green run and
continues to older workflow history. A missing or duplicate deploy job, an
incomplete job, or any other conclusion remains fail-closed. The deadline
selects `required` without relying on retained Actions history. In compatibility
mode, only an exact `PGRST202` naming that zero-argument rotation RPC becomes
`not_deployed`/null; the established reconciliation and principal aggregates
remain required, and malformed responses, authorization failures, timeouts, and
unrelated catalog errors remain fatal. Both aggregates must return valid health
before stable canary activation.

## DwC-A Export and Archive Health Automation

The **DwC-A Export and Archive Health Monitor** runs every five minutes, offset
from the once-per-minute database dispatcher when generation is enabled. During
the initial launch the dispatcher is intentionally absent, but this independent
monitor remains active to prove export backlog stays zero and revoked archive
cleanup converges. It resolves the production server API key through the
revealed Management API resolver and calls only the aggregate
`get_dwca_export_queue_health()` and `get_dwca_archive_cleanup_health()` RPCs.
User IDs, object keys, capability tokens, claim tokens, and work cursors are
absent from logs and artifacts. Its GitHub schedule is independent of database
cron and Vault, so it still alerts when the archive-cleanup worker never starts.

Health acquisition errors are always release-blocking, including when
`fail_on=never` suppresses queue-threshold failures. The monitor still writes
bounded JSON and Markdown evidence, sets both health payloads to `null`, marks
queue values unavailable, and emits only a stable code/component pair:

- `catalog_contract_missing` means PostgREST returned `PGRST202` for a required
  zero-argument aggregate;
- `health_read_failed` means the client, database, Data API, grant, or another
  RPC dependency failed; and
- `health_response_invalid` means an aggregate returned a malformed or
  inconsistent row.

For `catalog_contract_missing`, first verify linked migration history and
`to_regprocedure('public.get_dwca_archive_cleanup_health()')`. Do not manually
create a substitute routine or interpret the missing data as a drained queue. If
the routine and service-only grant exist but PostgREST still returns `PGRST202`,
run `NOTIFY pgrst, 'reload schema';` through a reviewed owner session and rerun
the same workflow SHA. Forward migration
`20260728144336_reload_postgrest_after_health_routines.sql` performs that reload
after normal deployment.

Scheduled runs warn and fail when the oldest due job reaches five minutes, the
outstanding backlog reaches 25 jobs, or any claim has expired. They become
critical at 15 minutes or 100 outstanding jobs. The monitor request has a
15-second deadline and 64 KiB response ceiling. An alert therefore means
continuation throughput is behind, a worker claim expired, or health could not
be read. Start with the route's structured queue-health and step events, then
verify database, R2, and Resend health. Preserve the durable state machine and
let its retries drain; do not edit private queue tables. A zero due count means
no work is currently claimable, not necessarily an empty backlog: inspect active
claims and retry deadlines before declaring the queue fully idle. Archive
cleanup warns at 25 pending rows or 15 minutes oldest-due age and becomes
critical at 100 pending rows, one hour oldest-due age, or any expired lease.
Repair cron/Vault/R2 configuration and let the fenced outbox resume; never edit
cleanup leases or rows directly.

## Scan Media Health Automation

The **Scan Media Health Monitor** workflow runs every 30 minutes and can also be
started manually from GitHub Actions. It resolves a revealed production server
key through `resolve_project_api_keys.ts` and the Management API, then calls
`/scan-media-health` with format-aware standard headers. The request has a
15-second deadline and a 2 MiB streaming response ceiling. Because this endpoint
is read-only, transient network, routing, authorization-propagation, rate-limit,
and server statuses receive at most six attempts with a bounded
2/4/6/8/10-second backoff. A final invocation failure reports only HTTP status,
bounded SDK failure class, and whether the fixed `X-Merian-Handler: 1` marker
was present; the body, request ID, variable headers, and credential remain
withheld. It writes JSON and Markdown summary artifacts and appends the Markdown
report to the job summary after a successful endpoint response. The Markdown
report includes an **Incident Actions** table that maps each issue code to an
owner, next step, runbook, and sample-field hint; use that table as the first
triage view before opening raw database rows. Job summaries and the
`scan-media-health-summary-<run_number>-attempt-<run_attempt>` artifacts are
public, so both contain only counts, codes, fixed messages, and guidance. Row
samples can include scan IDs, user-scoped storage keys, and raw errors; obtain
them from the authenticated endpoint or database, and never copy them into a
workflow. Attempt-specific names preserve evidence from workflow reruns.

Scheduled runs use:

- `limit`: `25`
- `recent_scan_limit`: `250`
- `fail_on`: `critical`

Warnings are visible in the summary but do not fail the scheduled run. A failed
run means the endpoint returned `critical` or the monitor could not reach the
service-role endpoint. Start triage from the issue code:

- `stuck_ingestion_jobs`: inspect `scan_ingestion_jobs.stage`,
  `lock_expires_at`, `retry_after`, `manifest_checksum`, `upload_session_ids`,
  and `last_error`, then check the matching `scan_ingestion_intents` row for
  `resumable`, `inline_media_redacted`, and `payload_checksum`. Retryable rows
  with resumable intents are claimed by `replay-scan-ingestion`; rows with
  redacted inline media still require client retry. If the stuck job still has
  staged `scan_media_assets`, `reconcile-scan-media-assets` will keep those rows
  pending while the lease or retry window is active, invoke the shared
  claimed-key/canonical-media finalization transaction after a successful
  repair, or mark a still-nonterminal job `failed_terminal` after the
  abandonment TTL. The worker and its database update both exclude an existing
  `failed_terminal` decision, so policy provenance cannot be overwritten. No
  worker may directly set `complete`.
- `ingestion_jobs_missing_intent` / `ingestion_intents_not_resumable`: inspect
  `scan_ingestion_jobs` plus `scan_ingestion_intents`. Missing intents mean the
  accepted job predates the durable outbox or the intent write failed; non-
  resumable intents intentionally redacted inline media bytes and depend on the
  iOS queue to retry with durable staged media.
- `retryable_ingestion_jobs_past_due`: confirm the
  `replay_scan_ingestion_every_five_minutes` cron job is scheduled, then inspect
  `/functions/v1/replay-scan-ingestion` logs for dispatch failures. Rows that
  remain past due with `inline_media_redacted = true` are expected to wait for
  the iOS queue. Rows with `status = 'failed_terminal'` and
  `stage = 'server_replay_limit_reached'` exhausted the 10-claim server replay
  ceiling and should be reviewed as terminal incidents, not rescheduled by hand
  unless the replay payload or backend bug has been fixed first. If `last_error`
  starts with `insertScan: column reference "image_url" is ambiguous`, first
  confirm migration
  `20260706193954_fix_scan_media_refresh_image_url_ambiguity.sql` has reached
  production; retrying before that migration is deployed will only re-create the
  same failed job. For a manual service-role retry after the underlying error is
  fixed, POST `{ "limit": 5, "awaitInvocations": true }` to
  `/functions/v1/replay-scan-ingestion`.
- `video_scan_missing_captured_media_video`: inspect the scan's
  `video_storage_urls`, `captured_media`, and ready playback
  `scan_media_assets`; repair should go through `reconcile-scan-media-assets` or
  the local `.mp4` restore path.
- `video_scan_missing_ready_playback_asset`: run or inspect
  `refresh_scan_media_assets(scan_id)` for the sampled scan after confirming
  `video_storage_urls` points at durable playback media. If the health sample
  also shows `captured_media_has_video = true`, the refresh should rebuild a
  ready playback row from the manifest; if it only has legacy arrays, the
  refresh falls back to `video_storage_urls` and chooses a poster thumbnail from
  `image_storage_urls`. If the refresh still leaves `ready_video_asset_count`
  below the durable video count, run `reconcile-scan-media-assets` with
  `dryRun = true` before allowing a repair.
- `audio_scan_missing_ready_audio_asset`: confirm migrations
  `20260711143348_repair_scan_media_assets_audio_constraints.sql` and
  `20260711171512_backfill_missing_ready_audio_assets.sql` reached production.
  The first permits normalized audio rows; the second makes standalone audio
  part of `refresh_scan_media_assets(...)` and backfills every scan with a
  durable `audio_storage_urls` entry. After deploy, rerun the health monitor. If
  a sample remains, call `refresh_scan_media_assets(sample_scan_id)` and compare
  the ready audio URLs to `audio_storage_urls` before touching R2; the durable
  recording must be preserved.
- `explore_video_missing_thumbnail`: inspect `explore_post_media.thumbnail_url`
  and the source scan's first safe image/poster thumbnail.
- Blank standalone-audio `explore_post_media.thumbnail_url`: deploy
  `backfill-explore-audio-spectrograms`, then invoke it with the service-role
  bearer token in bounded WAV-only batches while `generated_count` is greater
  than zero. Review `unsupported_count` separately; legacy non-WAV recordings
  intentionally keep playback plus the volume fallback rather than failing
  publication.
- `latest_reconciliation_run_not_clean`: inspect
  `scan_media_reconciliation_runs.errors` before rerunning the worker. Repeated
  `23505` errors naming `scan_media_assets_scan_id_order_index_key` indicate the
  legacy global scan/order constraint is still deployed; apply
  `20260720230648_repair_scan_media_asset_uniqueness.sql`, verify its partial
  indexes, and use a zero-error dry run before the live reconciliation.

Manual dispatch can use `fail_on = warning` for stricter validation before a
media-path release, or `fail_on = never` to collect a non-gating diagnostic
snapshot.

For one-off triage of a monitor sample, start with the scan-specific checks
below using the sampled `scan_id`:

```sql
SELECT
    s.id,
    s.user_id,
    s.image_storage_urls,
    s.video_storage_urls,
    s.captured_media,
    COUNT(*) FILTER (
        WHERE assets.status = 'ready'
          AND assets.kind = 'video'
          AND assets.role = 'playback'
    ) AS ready_video_asset_count
FROM public.scans s
LEFT JOIN public.scan_media_assets assets ON assets.scan_id = s.id
WHERE s.id = '<scan_id>'::UUID
GROUP BY s.id;

SELECT *
FROM public.scan_ingestion_jobs
WHERE scan_id = '<scan_id>'::UUID;

SELECT *
FROM public.scan_ingestion_intents
WHERE scan_id = '<scan_id>'::UUID;
```

If the scan row exists and the only drift is a missing ready playback asset,
refresh that scan and rerun the monitor with `fail_on = never`:

```sql
SELECT public.refresh_scan_media_assets('<scan_id>'::UUID);
```

If an ingestion job has no matching intent and the scan row does not exist,
there is no durable server replay payload to reconstruct; mark it as a
client-owned retry or a terminal ingestion failure after confirming there are no
staged `scan_media_assets` or upload-session objects worth repairing.

## Manual Taxonomy Import

Use **Actions > Import Community Taxonomy > Run workflow** when the deployed
Community Taxonomy endpoints are healthy and the next bounded GBIF batch should
be imported.

Recommended first production run after a deploy:

- `target`: `birds`
- `limit`: `100`
- `page_count`: `1`
- `dry_run`: `true`
- `retry`: `false`
- `update_checklist`: `true`

If that passes, run the same workflow again with `dry_run = false`. The workflow
uses `SUPABASE_ACCESS_TOKEN` to resolve a current project secret key (or the
exact legacy service-role fallback) at runtime and constructs
`https://qlarqavoqhkuwzmevrmf.supabase.co` from the project ref, so operators do
not need to paste server credentials locally.

The live call is still required when a fetched raw page is nonempty but every
row normalizes out: that page must advance the stored cursor and the worker must
continue. An all-empty run correctly performs no coverage refresh. Compare the
response `next_offset` with the coverage status cursor after each first-page
smoke; omit an explicit offset during ordinary continuation so the stored cursor
is exercised.

For routine runs after the first clean production import, `dry_run = false` is
acceptable. The workflow uploads a JSON/Markdown summary artifact for every run
and, when `update_checklist = true`, commits
`docs/backend-and-data/07-community-taxonomy-import-checklist.md` after real
imports. Use `page_count = 10...20` only after several successful smaller runs.

A final import `HTTP 500` with `X-Merian-Handler: 1` means the request reached
Merian code; it does not by itself identify a database, GBIF, annotation,
checkpoint, or coverage-refresh failure. Inspect the restricted structured Edge
event and confirm the deployed request-key binding before replaying. After a
credential-boundary correction is deployed, start with the one-page dry run
above. Do not blindly rerun the mutating 20-page schedule: the import workflow
intentionally does not automatically replay a failed live invocation.

## Local Emergency Fallback

Only use the local path when GitHub Actions is unavailable.

```bash
cd /Users/emreerdener/Developer/merian

deno fmt --check services/supabase/functions services/supabase/scripts
deno lint --config services/supabase/functions/deno.json \
  services/supabase/functions services/supabase/scripts
make test-supabase-tooling
(cd services/supabase/functions && deno task test)
make validate-supabase-migrations
make test-supabase-privileged-routines
```

For local emergency migration pushes that should avoid `supabase link`, export a
database URL first:

```bash
export SUPABASE_DB_URL='postgresql://...'
export MERIAN_DATABASE_URL="$SUPABASE_DB_URL"
deno run --frozen \
  --config services/supabase/functions/deno.json \
  --allow-env --allow-net \
  services/supabase/scripts/audit_privileged_routine_acl.ts \
  --report
make db-push
make audit-supabase-privileged-routines
deno run --frozen \
  --config services/supabase/functions/deno.json \
  --allow-env --allow-net \
  services/supabase/scripts/audit_field_trip_capture_context_acl.ts \
  --enforce
```

Or export the pooler pieces and let the shared script construct the URL:

```bash
export SUPABASE_PROJECT_ID='qlarqavoqhkuwzmevrmf'
export SUPABASE_DB_POOLER_HOST='aws-1-us-east-1.pooler.supabase.com'
export SUPABASE_DB_PASSWORD='...'
export MERIAN_DATABASE_URL="$(bash scripts/supabase-db-url.sh --require)"
deno run --frozen \
  --config services/supabase/functions/deno.json \
  --allow-env --allow-net \
  services/supabase/scripts/audit_privileged_routine_acl.ts \
  --report
make db-push
make audit-supabase-privileged-routines
deno run --frozen \
  --config services/supabase/functions/deno.json \
  --allow-env --allow-net \
  services/supabase/scripts/audit_field_trip_capture_context_acl.ts \
  --enforce
```

Only after the post-push audit passes:

```bash
make functions-deploy
```

If neither `SUPABASE_DB_URL` nor the pooler pieces are set, `make db-push` falls
back to the linked-project CLI behavior. `supabase link` reaches Supabase's
Management API to retrieve remote project status before it writes local link
metadata. A `504` at that step is a transient remote/status lookup failure, not
a migration failure. The GitHub workflow intentionally avoids that status lookup
by requiring an explicit database connection and using `db push --db-url`
instead. Direct Supabase database hosts can resolve to IPv6-only addresses; use
the pooler connection string in CI when a runner cannot reach IPv6. The local
configuration uses the current `[local_smtp]` section. It also keeps Apple Auth
enabled for integration testing, so local CLI commands need
`SUPABASE_AUTH_EXTERNAL_APPLE_SECRET` in the environment. Schema-only CI scopes
an explicit non-secret placeholder to the individual CLI steps; it never
supplies or overwrites the hosted Apple credential. For local schema-only work,
a placeholder is sufficient. Use a real development credential only when
exercising the Apple OAuth flow.

### Flag-issue compatibility release order

The changed `/flag-issue` bundle depends on
`20260831120000_submit_owned_flag_issue_atomically.sql` and the final
`20260901032158_repair_owned_flag_issue_insert_detection.sql` routine
definition. Apply and verify both migrations before deploying the Function;
deploying the caller first would turn legacy owner disputes into an
unavailable-RPC failure, while omitting the repair would leave the INSERT-only
invoker unable to execute its first owner submission. Current iOS Community
reporting is independent of this order because it already calls
`/report-explore-post` with the exact post ID.

Candidate evidence must include the static migration contract, Deno database
adapter and security coverage, and a non-skipped
`tests/flag_issue_submission_security.sql` run against the fully migrated
disposable catalog. The catalog case must prove service-only execution,
INSERT-only `flagged_reviews` access, owner/non-owner/tombstone outcomes,
review-case grouping, scan context, and rollback of the review plus case when
the scan update fails. Do not treat a database-test skip or source-only pass as
release evidence.

After the migration and Function are both present on a controlled target, use
disposable records to prove three routes: an owner dispute commits the review,
case, scan flag, and context together; an arbitrary non-owner dispute returns
`404`; and the exact older Community signature writes only
`explore_post_reports` for a viewer-visible request. Never include real report
text, account identity, scan coordinates, or response bodies in retained
evidence. Preserve the additive service-only routine during rollback and ship a
forward correction if its database contract must change.

## Internal Admin Release

The private admin system has a strict dependency order because the browser must
never receive direct table access or a service-role key:

1. Apply `20260719161112_add_internal_admin_foundation.sql` before exposing any
   admin route or deploying `/report-user`.
2. Confirm the private schema, explicit RPC grants, direct-table denial,
   moderation projection filters, usage triggers, price seeds, and historical
   backfill completed.
3. Deploy `/report-user` and every changed transitive consumer of
   `_shared/aiUsage.ts` immediately after the schema. Do not deploy a writer
   before `record_ai_usage_event` exists.
4. Deploy public-web/iOS projection consumers and the native Report user UI.
5. Deploy `apps/admin` as a separate project rooted at `apps/admin`; attach only
   `admin.naturebook.earth` and only the three public environment variables.
6. Add the exact production Auth callback, verify Google/TOTP, bootstrap the
   first owner only after their first Google sign-in, and complete the role and
   revocation smoke matrix.

Required local checks before the database push:

```bash
supabase --workdir services db reset
supabase --workdir services test db \
  services/supabase/tests/admin_foundation_security.sql \
  services/supabase/tests/admin_review_ai.sql \
  --local
supabase --workdir services db lint --local --schema public,internal
supabase --workdir services db advisors --local --type security
supabase --workdir services db advisors --local --type performance

deno test \
  --allow-read=services/supabase/migrations \
  --config services/supabase/functions/deno.json \
  services/supabase/functions/_tests/adminFoundationMigration.test.ts \
  services/supabase/functions/_shared/aiUsage_test.ts \
  services/supabase/functions/report-user/db.test.ts

cd apps/admin
npm ci
npm run audit:dependencies
npm test
npm run typecheck
npm run build
```

The `.github/workflows/admin-quality.yml` job must pass this same ordered
application sequence before the separately hosted admin deployment. It reports
for every pull request so it can be required reliably, and on affected pushes to
`main`. Its live audit fails on high/critical findings or registry failure,
while the admin dependency-security test also enforces reviewed Next.js,
PostCSS, and Sharp floors directly from the committed lockfile. A green backend
deployment workflow does not substitute for this admin gate. Main accepts direct
pushes. The separate admin Vercel project must require
`Naturebook Admin Quality / test` as a Deployment Check. Workflow YAML alone
does not block a merge, direct deployment, Force Promote, or manual deployment.
Verify Vercel is releasing the exact checked commit. The web and admin workflows
use distinct explicit job names, `Naturebook Web Quality / test` and
`Naturebook Admin Quality / test`. Import those exact names for their respective
projects; the unqualified job name `test` is ambiguous across workflows.

After the migration, query grants as a non-owner runtime role or run the pgTAP
security suite against the candidate database. `anon` must not execute admin
RPCs; `authenticated` must not select `internal`, `user_reports`, or
`ai_usage_events`; and `record_ai_usage_event` must remain service-role-only.

The admin app is a separate Next.js deployment, not part of the public web
project. Its environment allowlist is:

```text
NEXT_PUBLIC_SUPABASE_URL
NEXT_PUBLIC_SUPABASE_ANON_KEY
NEXT_PUBLIC_ADMIN_ORIGIN=https://admin.naturebook.earth
```

Fail the release if the deployment includes `SUPABASE_SERVICE_ROLE_KEY`, direct
database credentials, a Gemini key, or analytics credentials. Roll back the
frontend/DNS independently if needed; preserve the internal schema, audit rows,
review history, notes, moderation fields, and AI ledger. Database correction is
always a forward migration.

The complete owner-bootstrap, smoke-test, pricing, recovery, incident, and
rollback procedures are in
[`11-internal-admin-operations.md`](./11-internal-admin-operations.md).

## Post-Deploy Smoke Checks

After deployment:

- Confirm `supabase db push` applied the newest migration.
- For the initial launch, run the **Initial-launch disabled verification** above
  and retain the base evidence hold in
  `14-dwca-and-public-web-release-hold-2026-07-27.md`. Green unit/static suites
  or hidden iOS UI alone are not sign-off. Require the stable hosted
  `iOS Build and Test / Production readiness` result, including the full
  unit-test target, exact progressive-analyzing, live-Insight-to-queue,
  queued-retry, and queued-scan-completion UI smokes, and independent unsigned
  Release archive with `privacy_manifest_valid: true` and
  `transport_security: "ats-default"`, plus the frozen public-web
  install/audit/test/type-check/build gate for the same release SHA. Do not
  require active-export maximum-shape/provider proof for this default-off
  launch; require it before the later DwC-A feature enable.
- For an Explore media-health release, complete the structural checks and
  staging smoke matrix in **Explore media-health and reversible-quarantine
  release gate**. Require public-surface agreement, preserved author/engagement
  state, spaced direct-origin confirmation, and automatic repair recovery before
  calling the release complete.
- For `20260725045544_repair_complete_edge_database_contracts.sql`, verify a
  resolved Community request without `explore_published_at` is absent from the
  feed and species-sightings RPC, then publish it with the owner flow and verify
  it appears. Verify a withdrawn request falls back to its original observation
  and a moderated post remains absent. Confirm `service_role` can execute the
  first Field trip achievement projection while API roles cannot, and that the
  service role has `SELECT` on its three source tables without changing their
  existing client RLS policies. On staging, refresh reference images, unshare
  one promoted source, refresh again, and verify its provenance is disqualified
  rather than merely demoted.
- Run the privileged-routine audit in enforcement mode and retain its JSON.
  `PUBLIC` and `anon` must execute no public definer; authenticated and service
  execution must exactly match `internal.privileged_routine_grants`; every
  definer must have an empty search path and the expected caller check.
- For a RevenueCat release, confirm the webhook has both Authorization and HMAC
  signing enabled, send a linked-customer test event, compare the resulting
  tier/expiry with authoritative CustomerInfo, and redeliver the same event to
  prove it returns `duplicate` without advancing `entitlement_version`. Confirm
  the event and customer-state tables remain inaccessible to API roles and the
  duplicate-lookup and state-mutation RPC ACLs are exactly
  anon/authenticated/service-role = `false`/`false`/`true`. Treat elevated `401`
  as credential/signature drift and elevated `502`/`503` as RevenueCat API,
  profile, or database availability; never bypass reconciliation to clear the
  retry queue. Confirm every database-generated UUID lookup equals
  `internal.canonical_revenuecat_app_user_id(merian_user_id)`, run the offline
  customer export audit, and verify explicit **Sign out** completes with exactly
  one Supabase-anonymous/custom-RevenueCat UUID pair and no `$RCAnonymousID`
  when Supabase and RevenueCat are reachable. Use an active StoreKit subscriber,
  verify the prepared horizon on destination CustomerInfo and in Supabase, and
  verify source reconciliation reflects the provider after transfer. A
  promo-only source must not clone Pro to the anonymous destination. Force every
  prepare/persist/bootstrap/sync/complete/refresh boundary, retain the linked
  session or durable proof as appropriate, keep purchase mutations fenced,
  relaunch, and finish the same handoff. Confirm a bound proof completes after
  its pre-bind expiry, and run the guarded finite-horizon expiry fixtures for
  both natural expiry and a source renewal. Then, in separate clean cycles,
  verify both **Continue with Apple** and **Continue with Google** return
  through the reviewed provider-bound merge without losing access. For the
  beta/canonical-ID cutover, this smoke does not waive the exact operation gate:
  also require the explicit cohort checksum/count, GET `200|201` and promotional
  POST `201` coverage, zero unexplained grant failures, restored reconciliation
  schedule, healthy due-age trend, an entitled Field Chat smoke,
  provider-preserving conflict merge, and the enforced Ghost purchase/grant
  continuity policy from the RevenueCat identity incident. For shell cleanup,
  also require four fresh input hashes, the exact reviewed candidate
  digest/count, live last-seen/history/alias revalidation, and a retained
  results ledger.
- For an exact external-reference-media suppression, apply its cleanup/write
  prevention migration before deploying dependent functions. Deploy every
  transitive consumer selected for `_shared/externalImagePolicy.ts`,
  `_shared/external.ts`, and `_shared/publicSpeciesProjection.ts` changes,
  including identify/enrichment, Species Dictionary, Explore post detail, and
  `refresh-species-content` surfaces. Query normalized and legacy reference data
  to confirm the denied path is absent, attempt a service-role normalized insert
  to confirm the trigger skips it, then confirm the public first-image helper
  promotes the next permitted URL. For media `605615444`, manually open the
  pictured Brown Tabby scan and verify the European wildcat card remains
  navigable with a non-disturbing replacement or leaf placeholder in Insight,
  Explore, and Species Dictionary. Released clients that fetch GBIF directly
  still require the iOS update.
- For identification-latency releases, confirm the three service-role RPCs and
  RLS-enabled `scan_deferred_context_updates` table exist before calling
  `/update-scan-context`. Submit one free and one Pro image and verify the exact
  expected model in privacy-safe latency logs, one `generateContent` call,
  complete `Server-Timing`, a first result before awards/Field trips, and no
  duplicate foreground/background upload contention. Confirm a delayed context
  update survives both the pre-insert staged path and the completed-scan path.
- For the scan owner-row durability release, confirm production deployment
  records tie the deployed versions of `generate-upload-urls`,
  `identify-multimodal`, `identify`, `identify-describe`, `audio-spec`,
  `check-scan-status`, `reconcile-scan-media-assets`, `repair-scan-image`,
  `share-scan-to-explore`, and `request-community-identification` to the same
  reviewed SHA. Verify all twelve joined incident migrations through
  `20260729200000_harden_media_abandoned_scan_recovery_proof.sql` are present
  first. Submit a brand-new scan, require immediate owner status `found` after
  identify `200`, then open Field Chat and publish it to Explore. Force one late
  Explore relational failure and prove the previous complete post survives
  before retrying to an explicit `published` response. Run the eligible legacy
  repair, proven media-abandonment recovery, unproven-abandonment and policy
  rejection blocks, active/retryable deferral, cross-owner isolation,
  staged-media restoration, interrupted identity merge, dual-source legacy
  audio, and multi-file generation-fence cases in
  [Scan Owner-Row Durability and Recovery Rollout](#scan-owner-row-durability-and-recovery-rollout).
  Do not call backend smoke complete until the matching iOS build independently
  passes its customer-facing retry/toast checks.
- For Field trips releases, confirm `field-trips` serves `catalog`,
  `template_detail`, `capture_context`, `start`, `community_publications`,
  `recent_publications`, `challenges_catalog`, `challenge_detail`,
  `join_challenge`, `challenge_publications`, `scan_challenge_hashtags`, and
  `profile_summaries`, plus `apply_scan_progress` and `scan_contributions`,
  after the V1, V2, V3, V4, contextual-guide, and capture-context migrations
  plus the standard-preservation, Forest-retirement, completion-evidence,
  publication-status, credited-progress, first-achievement, lifecycle,
  persistent-contribution, atomic-hardening, ant-exclusion, goal-hardening, and
  confidence-gate, starter-level, and Backyard-auto-enrollment follow-ups.
  Verify a new signed-in account and ghost account each receive exactly one
  active Backyard Safari Level 1 row and one open activity period, while an
  existing stopped/reset/completed row is unchanged. At `0/2`, verify
  `profile_summaries` returns the starter's status-only row and the known
  account satisfies author-profile visibility without returning scan IDs, media,
  notes, coordinates, or location labels. Stop or reset the unfinished starter
  and verify that active profile surface disappears. Verify `capture_context`
  returns only accessible incomplete standard field trips and current-level
  unfinished targets, orders field trips by recent engagement, ignores Seasonal
  Challenge-specific completions without hiding the shared standard field trip,
  and returns no scan IDs, media, locations, field notes, species completion
  data, or other evidence. Confirm `PUBLIC`, `anon`, and `authenticated` cannot
  execute `public.get_field_trip_capture_context(uuid)` while `service_role`
  can. Confirm that invoker can `SELECT` all six reviewed source relations:
  `users`, `user_field_trips`, `field_trip_templates`, `field_trip_levels`,
  `user_field_trip_item_completions`, and `field_trip_checklist_items`. Verify
  catalog and template detail return each completed item's exact
  `user_field_trip_item_completions.scan_id`, return no media URL, and keep
  incomplete items evidence-free. Confirm `PUBLIC`, `anon`, and `authenticated`
  cannot execute `public.get_field_trip_catalog(...)` or
  `public.get_field_trip_template_detail(...)`, while `service_role` can.
  Confirm `completed_scan_id` is absent from capture context, public profile
  summaries, publication/challenge snapshots, Explore feed, and map payloads.
  Verify template detail returns `publication_id`/`published_at` only for the
  requesting owner's active non-deleted snapshot. Catalog and public/capture
  projections must remain unchanged, and direct client roles must remain unable
  to execute template detail. Start two standard outings and join one live
  Event, then submit one matching scan and confirm at most one credit in each
  experience. Verify a valid visible `preferred_goal` wins inside its standard
  outing, while missing, stale, foreign, or nonmatching hints fall back
  deterministically. Confirm a delayed upload uses the scan timestamp even after
  the activity period or Event ends. Verify Flash `0.749` is blocked and `0.75`
  is credited, while Pro `0.649` is blocked and `0.65` is credited. Submit a
  weak unconfirmed `0.25` scan with a valid preferred goal: its hint must remain
  pending in the receipt, but it must earn no standard/Event credit. Confirm the
  identification and verify the scan earns credit exactly once. Downgrade that
  scan to weak unreviewed evidence and verify its standard/Event credit is
  removed even from completed experiences, the earliest incomplete level
  reopens, derived Event badges disappear, completion publications/entries are
  hidden, the pending hint remains, and no new progress toast is announced.
  Separately correct an identification without weakening its evidence and verify
  unfinished credit moves or disappears while a completed experience remains
  frozen. Reapply the same scan concurrently and confirm the scan-first
  uniqueness constraints remain idempotent. `scan_contributions` must return
  every owned standard/Event credit with typed routing and credited-level
  counts, but no media, storage URL, coordinates, place labels, or notes.
  Confirm `PUBLIC`, `anon`, and `authenticated` cannot read
  `field_trip_scan_goal_preferences` or execute
  `public.get_field_trip_scan_contributions(uuid, uuid)`; `service_role` can.
  Confirm `PUBLIC`, `anon`, `authenticated`, and `service_role` cannot directly
  execute `field_trip_scan_identification_is_eligible(...)`,
  `remove_ineligible_field_trip_scan_progress(...)`, or
  `remove_ineligible_field_trip_challenge_scan_progress(...)`; only the
  database-owned progress wrappers may call those helpers. Enumerate every
  public-schema `SECURITY DEFINER` function whose name contains `field_trip` or
  `challenge`: `PUBLIC`, `anon`, and `authenticated` must have no execute
  privilege, while effective `service_role` execution must match the central
  allowlist exactly. Trigger-only/internal helpers remain denied. Insert a scan
  through the ingestion-intent path and confirm standard/Event updates plus
  preference, first-achievement state, and receipt commit together. Inject an
  Event RPC failure and confirm all of them roll back; retry the unchanged scan
  and confirm the stored result is returned. Publish a completed outing and
  verify its snapshot item rows reference the returned publication ID. Verify
  physical signed-in and ghost accounts plus simulator builds all see the Events
  segment, requests, badges, routes, and hashtag suggestions, then exercise the
  complete server-authorized Events flow. Rerun the Field trips iOS/Deno suites
  plus an unsigned device build. No backend deploy is implied unless a backend
  contract changed independently. Publishing a Field trip or challenge entry
  must not write `explore_posts`, map points, normal Explore post notification
  rows, APNs, widgets, public web share pages, prize rows, or leaderboard rows.
  Field trip comment/reply/followed-publication activity may appear in
  `field_trip_activity_notifications` and the in-app Explore activity feed.
- For Explore author-maintenance releases, apply
  `20260720042641_optimize_explore_author_maintenance.sql` before deploying the
  affected write and read functions, and require
  `20260727010340_fix_service_role_authorization_guard.sql` in any environment
  using the hardened service-role boundary. Confirm `PUBLIC`, `anon`, and
  `authenticated` cannot execute `refresh_public_author_identity(uuid)` or
  `repair_explore_post_ownership_for_user(uuid)`, while `service_role` can. Run
  `_tests/exploreIdentityDb.test.ts` with an explicit `SUPABASE_DB_TEST_URL`;
  verify a second converged refresh preserves the user row version. Smoke-test
  one feed/profile read and confirm it performs no maintenance RPC, then share
  from both the Scan Library and the Insight composer and confirm the public
  author projection is current. Neither share may log
  `service_role authorization required`. During ghost-merge QA, verify scans and
  Explore posts move to the target account before the identity refresh and ghost
  purge.
- For video-upload contract releases, confirm `scan_media_assets.scan_id` and
  `scan_media_assets.url` are nullable in production
  (`information_schema.columns.is_nullable = YES`) before expecting six-file
  video signing to work.
- Confirm `auto-purge-nonbio` and `delete-scan` were deployed after any
  `_shared/aws.ts` change.
- For public Explore audio, confirm both audio migrations are applied,
  `GEMINI_PAID_API_KEY` exists as an Edge secret from the approved
  billing-enabled project, and `identify-multimodal`, `share-scan-to-explore`,
  `update-explore-field-notes`, `delete-scan`,
  `backfill-explore-audio-spectrograms`, `auto-purge-nonbio`, and
  `scan-media-health` were deployed together.
- Confirm `/generate-upload-urls` was deployed after any
  `_shared/mediaBudgets.ts` or media-staging contract change.
- Confirm `update-public-avatar` was deployed after
  `20260528120000_add_custom_public_avatars.sql`.
- Inspect Cloudflare R2 lifecycle rules against `docs/r2-lifecycle.json`,
  confirm the seven-day incomplete-multipart abort rule is enabled, and confirm
  there is no enabled expiration rule for `public_uploads/free/`,
  `public_uploads/pro/`, or `avatars/`.
- After any account-deletion migration, require all five claim-definition
  booleans above to be true before trusting the scheduled reaper. Record the
  fenced-due-row audit count separately, and prove a stale storage marker for a
  live staging fixture remains unclaimable.
- Run one staging purge or safe delete and inspect Edge logs for bounded R2
  fanout, delete failures, duration spikes, and memory pressure.
- Upload a custom avatar, then run/inspect scan purge flows and confirm the
  `https://media.merian.app/avatars/{userId}/...` URL remains available.
- Confirm cron-triggered purge endpoints still receive service-role
  authorization from Supabase Vault/pg_net.
- Confirm the production smoke summary reports that every retrieved real
  anon/publishable project key received `401` from `community-taxonomy-status`.
  A `200` with an empty data set is an authorization failure, not a harmless RLS
  result.
- Confirm every server-authorized no-write validation, null-grant revocation,
  and aggregate health probe for the workflow-owned `critical_service_rpc_names`
  inventory succeeded. Confirm every retrieved anon/publishable credential
  instead received `401`, `403`, or hidden-routine `404` from every routine in
  that same inventory. Never accept a generic `400` or `200`, log a response
  body, or replace these checks with a production fixture write.
- Confirm the deploy's hash-only gate matched the stored SHA-256 digest for
  `MERIAN_SUPABASE_SERVER_API_KEY` to the exact selected production key before
  Function rollout. Never print the key or either digest. A final positive `401`
  with the fixed `X-Merian-Handler: 1` marker is a handler-owned denial; use the
  restricted structured auth event rather than bypassing the guard.
- Confirm `community-taxonomy-status` accepts a service-role request with
  `view = coverage` and returns the Birds coverage target quickly.
- Confirm `scan-media-health` accepts a service-role request and returns
  `success = true` with a status of `ok`, `warning`, or `critical`.
- Share approved and policy-violating staging audio. Confirm only approved audio
  creates/reactivates a post, web and iOS playback requires user interaction,
  widgets omit audio-only posts, and moderation logs contain no transcript or
  URL.
- Share an approved WAV and confirm its audio `explore_post_media.thumbnail_url`
  and matching `scan_media_assets.thumbnail_url` point to the same
  `spectrogram-v1-{sha256}.png` under the recording's durable R2 directory.
  Confirm the public home grid, post header, Open Graph metadata, and Twitter
  metadata use the spectrogram while native audio remains user-initiated.
- Run `backfill-explore-audio-spectrograms` on an older blank WAV snapshot and
  confirm `generated_count` advances, a second run reuses the deterministic
  object, and a legacy M4A remains playable with the speaker fallback.
- Re-share the unchanged approved clip and confirm
  `explore_audio_moderation_cache_hit` appears without a second Gemini
  classification. Replace the bytes and confirm a new decision is created. Query
  the attestation table as service role and verify it contains only checksum,
  policy/model, decision, MIME type, byte size, and timestamp.
- On a disposable legacy audio scan with a surviving local file, share once and
  confirm staging promotion populates `audio_storage_urls`, replaces the local
  `captured_media` audio reference, creates a ready normalized audio asset, and
  moderates before publication. Repeat with the local file unavailable and
  confirm no empty or phantom public post is created.
- Delete one disposable audio scan and invoke `auto-purge-nonbio` with one
  expired non-biological audio scan. Confirm the route first leaves the row
  present with a pending private deletion fence, then `reconcile-scan-deletions`
  removes its source recording and derived spectrogram before completing row
  deletion. A recent non-biological control and an expired biological control
  must remain unfenced.
- Submit or replay a short video scan and verify Edge logs do not show
  `Payload Too Large` for the normal six-file manifest or `scan_media_assets`
  nullability errors during staged row creation.
- Share one video scan with extracted audio and one without microphone/audio
  evidence, then verify composer/share payloads preserve `has_audio = true` and
  `false` respectively.
- Confirm `sync-community-taxonomy-index` accepts a tiny `dry_run = true` Birds
  request without advancing `taxonomy_coverage_targets.next_import_offset`,
  while its returned simulated `next_offset` advances. In a disposable or mocked
  staging case, also prove a raw nonempty/normalized-empty live page checkpoints
  and fetches the following page, and that an all-empty run does not refresh
  coverage.
- Smoke-test `/insight-chat` with `action: "load"` and
  `action: "suggest_prompts"` against an owned completed, resolved non-Human
  biological scan. In staging, also prove a direct Human alias, unresolved
  placeholder, and explicit non-biological row return `400 unsupported_scan`
  without provider dispatch.
- For a Field Chat admission release, first prove
  `20260729163616_reserve_field_chat_sends_atomically.sql` and
  `20260730180000_bind_field_chat_rows_to_subjects.sql` are present. For Species
  Dictionary Chat, also prove
  `20260821030027_add_species_dictionary_field_chat.sql` and
  `20260824210544_preserve_field_chat_daily_usage.sql` are present in that order
  before deploying any updated `insight-chat`, `explore-post-chat`, or
  `species-dictionary-chat` bundle from that candidate. The latter migration
  short-locks all three conversation/message families, removes historical
  message-less threads, lower-bound backfills the current UTC day from retained
  rows, and then makes its content-free user/day aggregate authoritative. In the
  same transaction it records the next PostgreSQL UTC-day boundary in
  `internal.field_chat_admission_cutover`, installs insert guards on all three
  conversation tables, and makes every novel reservation fail with
  `field_chat_admission_cutover_pending`. Exact persisted replays return before
  the gate. It also permanently revokes direct conversation `INSERT` from API
  roles; only the `SECURITY DEFINER` reservation RPC can create a thread. Before
  the boundary the state is `pending`; after it the state is `ready`, but novel
  writes remain closed until explicit activation. This database boundary blocks
  writes from already deployed Function bundles. An old create-before-reserve
  invocation can surface a raw permission or cutover failure, but it cannot
  leave an empty thread before or after activation. Reads, deletes, feedback,
  and exact replays remain available. A reviewed plan, operator intention,
  runner clock, or partial-day lower-bound seed is not release evidence.
- The
  [September 19 immediate beta decision](../release-evidence/field-chat-immediate-beta-activation-2026-09-19.md)
  supersedes the next-day wait for this pending beta cutover.
  `20260919125625_authorize_immediate_field_chat_beta_activation.sql` advances
  only an unactivated pending fence, preserving the original boundary and the
  database-observed eligibility time in private audit columns. Known usage stays
  intact; deleted pre-migration usage may be undercounted during this partial
  UTC day. Already-ready or active installations remain unchanged. The
  deployment tools require complete, matching audit evidence for a non-midnight
  boundary. This grants eligibility only: all three live bundle digests and the
  existing one-way activation remain mandatory. Do not substitute an ad-hoc
  timestamp update or clear activation evidence. The new fixture replays the
  migration against pending and active states and proves durable counts and
  admission routines are unchanged.
- The cumulative planner force-selects `insight-chat`, `explore-post-chat`, and
  `species-dictionary-chat` whenever the cutover migration enters the change
  range. After `db push`, `verify_field_chat_cutover.ts` reads the service-only
  database status before secrets or Function deployment. The separate
  `finalize_field_chat_function_plan.ts` step then treats database state as the
  authority: `ready` always adds all three routes to the final plan, even when a
  prior successful pending run made the migration the deployment baseline.
  `pending` and `active` preserve the ordinary affected-function plan. The
  regression explicitly covers pending-success → ready-rerun, so manual full
  fleet dispatch is no longer the only safe activation path.
- `generate_field_chat_deployment_identity.ts` derives a per-route SHA-256 from
  the route's transitive local runtime graph, route/global Deno configuration,
  and frozen dependency lock. It excludes only its generated identity module to
  avoid self-reference. Candidate validation rejects a stale generated map.
  Every response from the three routes carries both
  `X-Merian-Field-Chat-Contract: atomic-admission-v1` and
  `X-Merian-Field-Chat-Bundle-SHA256: <digest>`. When status is `ready`, the
  workflow computes the expected digest again from the exact clean checkout,
  deploys the final plan, and polls every live route until its compatibility and
  route-specific digest headers match. A stale bundle with the same
  compatibility marker cannot satisfy this probe.
- `activate_field_chat_cutover.ts` verifies that the final plan contains all
  three routes, recomputes their candidate-derived digests, and calls the
  service-only one-way RPC with candidate SHA, migration SHA-256, Explore
  digest, Insight digest, and Species Dictionary digest. Readback must match all
  five identities before activation succeeds. A failed deployment, stale or
  unpropagated route, digest mismatch, or rollover between verification steps
  leaves the database in `ready` and novel admissions closed. A `ready` state at
  final smoke is a failed deployment, never an open route. Do not sleep a runner
  until midnight or accept a user-supplied timestamp.
- Both cutover commands grant Deno environment reads only for
  `MERIAN_DATABASE_URL`, `GITHUB_SHA`, and `PG*`. The pinned postgres.js driver
  reads PostgreSQL option variables such as `PGSSL` during initialization, even
  when a database URL is supplied. Keep these grants on both verification and
  activation; the tooling gate initializes the actual driver with each workflow
  allowlist and network access denied.
- Activation is intentionally one-way through the public service boundary. Do
  not clear or rewrite `activated_*` fields to retry a release. A failure before
  activation leaves sends closed and is retried with a fresh exact-SHA workflow;
  a failure after activation requires a reviewed forward fix or an explicit
  maintenance migration. Retain the activation candidate, migration digest,
  database timestamp, workflow URL, three observed bundle digests, and final
  smoke result together. The database activation row is the bounded source of
  truth for the candidate, migration, and live content identities that opened
  admission.
- In staging, replay one exact UUID/text pair, reject contradictory text under
  that UUID, race different UUIDs in one conversation, cross 28/29/30 rows, and
  cross 19/20 daily sends split across Insight, Explore, and Species Dictionary.
  Delete each conversation family after admitted sends and prove those sends
  still count for the same UTC day. Prove the service-only
  `get_field_chat_daily_usage` aggregate read, the private
  `field_chat_daily_admissions` ledger, no browser-role table/RPC access,
  counter-preserving deletion, and conservative Ghost merge before clearing the
  hold. Exercise the public reservation RPC for each family and the complete
  `internal.perform_ghost_profile_merge(...)` orchestrator; a direct ledger
  update or direct helper call is not equivalent release evidence. Race Ghost
  merge against admission for both identities on the actual UTC day and prove
  the ordered per-user locks preserve the summed counter. Prove direct browser
  roles cannot access feedback, cross-bound message/feedback inserts fail, and
  the anonymous-account merge still commits with all deferred identities exact.
  Terminate after quota commit, require in-progress before ten minutes, then
  prove exact stale-row recovery starts one newly metered retry.
  Admission/recovery timeout must return retryable `503` without provider
  dispatch.
- Smoke-test `/species-dictionary-chat` with `load` and `suggest_prompts` for a
  canonical biological Species Dictionary UUID. Verify Free receives
  `pro_required`, Pro restores one private viewer/species thread, missing or
  malformed `species_id` returns `invalid_request`, a valid absent or
  nonbiological UUID returns `species_not_available`, and every success echoes
  the exact species UUID through `subject_id` and `messages[].scan_id`. Enrich a
  dictionary row between two sends and prove the second prompt uses the new
  bounded reference context. The prompt must contain no Community observation,
  chart, scan, note, user, location, media, reference URL, or attribution data.
- Confirm `species-dictionary-chat` remains in `MerianNetworkClient`'s audited
  idempotency-aware Function allowlist and the lost-response/`5xx` regression
  automatically reuses the same UUID and returns one saved pair. Run the focused
  post-authenticated handler-core suite for action, ownership, exact
  replay/conflict, refusal, provider ordering, and stale-quota recovery. The
  handler suite executes the real wrapper with deterministic accepted/refused
  authenticators; separately prove the hosted wrapper rejects an unauthenticated
  request and derives the user from a real verified token. Also prove a
  daily-limit or cutover rejection creates no conversation, message, or provider
  dispatch and refunds an uncommitted provider lease. Run shared Swift/Deno
  label-policy vectors that cover the common 64-Unicode-scalar bound, combining
  marks, non-BMP characters, ASCII hyphen, U+2013 EN DASH, U+FEFF, and U+0085.
  Both implementations must make the same normalization and accept/fallback
  decision for every vector. Both runtimes execute
  `docs/contracts/species-dictionary-prompt-label-policy.json`, which explicitly
  accepts U+2013 EN DASH, collapses U+0085 NEXT LINE to ASCII space, rejects
  U+FEFF BYTE ORDER MARK, counts Unicode scalars, and enumerates the complete
  whitespace and punctuation sets.

### Field Chat hosted authentication probe

`services/supabase/scripts/verify_field_chat_hosted_auth.ts` supplies the
missing real-token HTTP boundary probe. It is a staging-only diagnostic, not a
deployment command or a hold-clearance command. Before running it, the release
owner must identify and authorize a dedicated non-production project, deploy the
three candidate Field Chat bundles through its reviewed staging path, and obtain
a short-lived token for a dedicated staging test account. Do not create a
project, copy production data, or deploy functions merely to run this diagnostic
without that separate authorization. The known production project is explicitly
refused; this refusal does not establish that any other arbitrary project is
staging.

Use a clean checkout of the exact candidate. Supply
`FIELD_CHAT_AUTH_CANDIDATE_SHA`, `FIELD_CHAT_AUTH_STAGING_REF`,
`FIELD_CHAT_AUTH_PUBLIC_KEY`, and `FIELD_CHAT_AUTH_USER_TOKEN` through the
secure process environment. Never put tokens in command arguments, shell
tracing, checked-in environment files, chat, or retained evidence. Use a
publishable key or the staging project's legacy anon key; a service-role key is
rejected.

```bash
deno run --frozen --config services/supabase/functions/deno.json \
  --allow-read=services/supabase --allow-run=git \
  --allow-env=FIELD_CHAT_AUTH_CANDIDATE_SHA,FIELD_CHAT_AUTH_STAGING_REF,FIELD_CHAT_AUTH_PUBLIC_KEY,FIELD_CHAT_AUTH_USER_TOKEN \
  --allow-net="${FIELD_CHAT_AUTH_STAGING_REF}.supabase.co" \
  services/supabase/scripts/verify_field_chat_hosted_auth.ts
```

The probe first verifies the user token with GoTrue. It then calls all three
routes with missing authorization, a tampered signature, and the verified token.
Every request uses only `action: "load"` with the required subject UUID absent.
The first two cases must return handler-owned `401`; the verified token must
reach subject validation and return `400 invalid_request`. On the reviewed
candidate, UUID validation precedes subject database access, quota reservation,
and provider calls. No subject fixtures, Pro entitlement, conversation creation,
or Gemini invocation are needed. Each response must carry the expected handler
marker, admission contract, and freshly computed candidate bundle digest.

Retain only the success JSON alongside the exact-SHA iOS and Supabase validation
run references. Output contains route/status predicates and bundle identities,
never tokens, user IDs, request IDs, or response bodies. The test does not prove
successful thread loading, subject ownership, quotas, or provider behavior;
those remain separate database/client/handler checks. Local tests of the harness
do not constitute hosted execution evidence. Until an authorized staging
deployment and real-token execution succeed, keep the wrapper criterion and
production hold open. Failed runs emit no passing evidence.

- Supabase production is machine-held by
  `species_dictionary_chat_production_hold` in
  `services/supabase/release-holds.json`. The reusable Candidate Validation job
  remains production-isolated and may run. A separate non-Production job then
  invokes `verify_production_release_holds.ts`; while the hold is active, it
  reports a successful `held` decision with `deploy_allowed=false`. The
  downstream Production job is skipped before the GitHub `Production`
  environment, database URL, migration push, secret synchronization, Function
  deployment, or smoke probes. This keeps exact-SHA candidate validation useful
  for unrelated work without representing the backend as deployed. Such a green
  held/skipped workflow is never a deployment baseline: deployment-history
  resolution treats its sole `completed/skipped` deploy job as conclusive
  nondeployment and continues to older actual deployment history. If no safe
  actual deployment remains within the lookup bounds, production planning uses
  the full Function fleet and every predeploy fence. A missing, malformed,
  duplicate, or required-ID-absent manifest still fails closed. The hold job
  verifies an exact clean `GITHUB_SHA`, requires `GITHUB_REF` to be
  `refs/heads/main`, compares the checkout with current `origin/main`. A clean
  ancestor of a newer main reports `superseded` and `deploy_allowed=false`
  before manifest evaluation; divergent or invalid checkouts fail closed.
  Current candidates include their SHA plus the exact manifest SHA-256 in the
  hold summary. A reviewed `active: false` change clears only this source gate.
  Inside the sole GitHub `Production` job, the repository is checked out
  explicitly at `github.sha`, clean-checked and current-main-checked again, and
  then `verify_production_release_holds.ts --mode automatic-release`
  independently rejects active/malformed holds and verifies the current
  protected `main` head, direct pushes without mandatory PRs or pre-push checks,
  admin enforcement, no force pushes/deletions, and protected environment
  branches with no reviewer or waiting gates. Successful same-SHA Candidate
  Validation remains a required job dependency before production. The read-only
  `MERIAN_GITHUB_RELEASE_AUDIT_TOKEN` is required for these live checks before
  Supabase credentials are used. Missing access fails closed. There is no
  per-deployment approval or clearance-secret requirement.

  `--mode production-clearance` remains optional audit tooling for retained
  evidence. It binds the candidate SHA, manifest digest, criterion set, and
  artifact references. It downloads each uniquely assigned artifact, recomputes
  the archive digest and embedded payload digests, and checks exact-SHA
  successful workflow provenance. Evidence must be no more than 30 days old.
  These optional audits do not run on every push and are not a substitute for
  completing the hold's technical requirements.

### Species Dictionary Field Chat hold-exit criteria

The following checked-in criteria are exact release controls. Keep this list in
sync with `services/supabase/release-holds.json`; a plan or a green source-only
test does not satisfy an evidence requirement:

1. **`field_chat_database_and_ghost_merge`** (`disposable_database_run`): Ghost
   merge registers the durable-admission handler in the effective policy
   allowlist, and disposable-database coverage exercises the public reservation
   RPCs and full merge orchestrator under a corrected same-UTC-day race.
2. **`field_chat_delete_quota_and_provider`** (`disposable_database_run`):
   Insight, Explore, and Species Dictionary each pass real
   reserve-delete-fresh-reserve coverage, historical message-less threads are
   removed under the cutover locks, API roles cannot insert conversations
   outside the atomic RPC, and a quota denial creates no conversation, message,
   or provider dispatch.
3. **`field_chat_post_bundle_cutover_activation`** (`cutover_rehearsal`):
   Workflow contracts and a non-skipped disposable rehearsal prove the database
   remains closed after the UTC boundary, a ready-state rerun force-selects all
   three corrected bundles after the migration is already the deployment
   baseline, every live route exposes its candidate-derived bundle digest in
   addition to the atomic-admission compatibility marker, and one-way activation
   records the verified candidate, migration, and all three bundle digests.
4. **`field_chat_client_wrapper_and_prompt_parity`** (`hosted_test_run`): The
   iOS exact-key ambiguous retry, executable Swift-Deno Unicode prompt-label
   contract, post-authenticated handler-core and deterministic wrapper suites,
   and hosted real-token authenticated HTTP-wrapper boundary pass on the same
   immutable candidate SHA.
5. **`release_control_exact_sha_and_clearance`** (`release_control_audit`): The
   required hold ID and exact clean mutation SHA are enforced; live GitHub
   checks require current protected main, the direct-push branch policy,
   successful same-SHA Candidate Validation before mutation, and an automatic
   environment policy with protected branches only and no required reviewers or
   waiting gates. Hold-exit evidence is retained before the source hold is
   resolved; ordinary subsequent deployments do not require new manual clearance
   records.
6. **`swiftdata_v49_v50_install_over`** (`device_install_over`): The V49-to-V50
   real released-binary install-over gate passes without safe mode, store
   replacement, or data loss.
7. **`hosted_same_sha_candidate_gates`** (`hosted_test_run`): Hosted iOS Build
   and Test and Supabase Candidate Validation pass on the same immutable SHA.
8. **`external_consent_store_billing_dpa_approvals`**
   (`external_approval_record`): The production consent, App Store privacy and
   age-rating, paid Gemini billing, and DPA evidence is approved in the
   canonical readiness record.

The 2026-08-24 source implements the database/client, content-addressed bundle,
ready-rerun, artifact-verification, and live-protection controls represented by
criteria 1 through 5. That does not satisfy the hold by itself. Non-skipped
disposable PostgreSQL execution, a hosted real-token HTTP-wrapper smoke, hosted
same-SHA gates, a genuine released-V49 install-over, external approvals, and the
actual live GitHub protection configuration remain evidence/state checks. A
missing or unreachable disposable database is missing evidence, not a passing
result. Every criterion still needs retained evidence to close the full-release
checklist. The owner-authorized beta exception makes the source hold inactive
without completing that checklist. The live verifier checks repository controls;
it cannot attest that an external approval exists.

For each criterion, start from
`docs/release-evidence/release-evidence-statement-template.json`. Schema-v2
statements bind both the hold and criterion, include only redacted structured
evidence, list the required exact-SHA workflow runs from the manifest, and bind
every embedded schema-v2 payload to the same hold, criterion, evidence type, and
candidate. Compute every embedded payload digest, then base64-encode the
statement. Both statement and embedded observation timestamps must be within 30
days of verification. Every supporting workflow run's GitHub `updated_at` must
also be within that 30-day window. Dispatch
`.github/workflows/release-evidence.yml` from the current `main` head at that
exact candidate. Manual workflow values must enter Bash through step `env`
variables; never interpolate `${{ inputs.* }}` directly into a `run` script. Its
separate `Release Evidence` environment runs without required reviewers; the
workflow validates the statement and supporting runs before uploading the
uniquely named 90-day audit artifact. Record its artifact ID and GitHub-reported
SHA-256. Each positive artifact ID may satisfy exactly one criterion; never
reuse an artifact across criteria. Retention does not extend the 30-day
admission window. Follow the complete redaction, renewal, and failure procedure
in the [release-evidence operations guide](../release-evidence/README.md).

The beta decision clears the source hold through the protected PR path and
requires candidate validation for the resulting exact commit. The deployment
workflow rechecks source status and live GitHub controls automatically. Future
hold changes must use that same reviewed path. The inactive hold permits later
qualifying main pushes automatically and has no audience check or automatic
expiry. Full-public-launch readiness remains an owner checklist, not an active
backend gate.

For an optional historical clearance audit, use
`docs/release-evidence/species-dictionary-field-chat-clearance-template.json`.
`MERIAN_PRODUCTION_RELEASE_CLEARANCE_JSON` is no longer consumed by
`deploy.yml`. Never copy its contents to Supabase or treat template placeholders
as evidence.

`.github/CODEOWNERS` routes source changes. Protected main retains PRs with zero
peer approvals, strict required checks, stale-review dismissal, admin
enforcement, no bypass, and denial of force pushes/deletions. Both release
environments have no required reviewers, wait timers, or custom approval gates;
protected-branches-only and environment secrets remain. No review click is
needed for ordinary deployments or scheduled health monitors.

Retain the source PR, exact workflow URLs, migration/function plan, live bundle
identities, and post-deploy verification with the release record. Failed
required backend checks still block deployment. Deferred full-release evidence
remains open. Off-platform evidence requires judgment; automation cannot attest
to an external issuer.

- For an admin release, complete the authentication/role, security-header,
  grouped-review, hidden-content projection, feedback/user audit, and AI-ledger
  smoke matrices in `11-internal-admin-operations.md`. Confirm the deployment
  contains no service-role/direct-database/model/analytics secret.

### Saved-identification enrollment hold

`20261003152940_prepare_saved_identification_enrollment.sql` prepares the
protocol-9 owner enrollment RPC and adds `saved_import_enabled = false`. Keep it
false along with enrollment/reader/selection/dispatch gates. New enrollment
copies only the locked surviving saved identification and its exact authority;
it does not recover lost original provider evidence or migrate public images
into private storage. No backfill or app enrollment is enabled.

Native V57 retains V3/null-completion storage and reader 9. Prepared native
enrollment now validates the receipt and current state before atomic local
acknowledgment and persists an owner-bound intent before remote dispatch. The
prepared intent survives lost responses/restart and fences delayed replacement
deletion, expiry and hydration; acknowledged history remains protected after
intent removal. Explicit deletion retains a terminal identity fence against late
history pages. These are local source safeguards, not rollout authorization.
There is no ordinary caller or autonomous retry worker. Before activation,
require verified reconciliation of divergent legacy state, current
selection/authority hydration, review/community writer integration, and every
existing history activation prerequisite. Older protocol 7/8 readers refuse
histories containing V3; activation must account for those clients. Catalog and
race tests establish local preparation only. The original scan selection and
corrections must survive migration; published authority and credit
reconciliation need their separate revision guards.

### Observation state-reader hold

`20261003162801` prepares `get_owned_observation_analysis_state` and the
separate `state_reader_enabled` switch. Keep it false alongside
`reader_enabled`. Local SQL/concurrency and shared native/Deno decoding
establish the read boundary. Prepared native same-selection admission
additionally protects pending review and atomic result/review/revision
persistence. V57 adds the durable per-analysis authority cache and complete
V1/V2 display preparation. Explicit native preview and eligible device-local V3
saved-display capture are prepared, with provenance and revision fences; neither
has an ordinary app caller. Imported display is unavailable without that local
baseline. Changed server-selected state admission is prepared only when the
previous identification remains recoverable and the target has complete display
and representable authority. It does not send selection mutations or issue Undo
receipts. Enrollment, legacy-authority reconciliation, authority writers, public
selection activation and all earlier history activation controls must be
implemented and verified before rollout. This read endpoint does not authorize
restoring, enrolling, deleting or publishing an identification.

Native selection/Undo request persistence and atomic receipt/current-state
admission are prepared with a protocol-9 owner mutation adapter and durable
conflict recovery. Migration `20261003221730` adds the authenticated
`select_owned_observation_analysis` wrapper and default-false
`selection_api_enabled`. Keep that switch, `selection_enabled`,
`state_reader_enabled` and `reader_enabled` false. The private function still
has no API-role execute grants. Exact previously recorded outcomes replay under
owner/deletion locks even when admission gates close; native completion still
requires an allowed current-state read. This is a recovery rule, not activation.
Require public/credit consumers, review/community writer integration, ordinary
sync/UI integration and the existing evidence before activation. Local tests and
source preparation do not authorize deploying the migration or opening gates.
See the
[native boundary](../../apps/ios/Merian/Core/Data/AnalysisHistory/README.md#prepared-selection-and-undo).

The bounded native history sheet is now prepared as an injected consumer, with
preview, explicit selection, retry and receipt-bound Undo. Normal
`InsightShellDependencies.historyAccess` remains nil; its Debug fixture is not
activation evidence. This slice changes no SQL, HTTP shape, server gate or
provider dispatch. Ordinary enrollment/history scheduling, legacy divergence,
review/community writers, public/credit authority, privacy/deletion integration
and the complete activation matrix still gate rollout. See the
[prepared UI contract](../features-and-hardware/05-insight-sheet.md#prepared-identification-history-sheet).

### Prepared analysis execution retirement hold

`retire-observation-analysis` is authenticated prepared source, registered with
`verify_jwt=false` because `withEdgeHandler` validates JWTs. It calls only the
service-only retirement RPC introduced by migration
`20261007115940_prepare_analysis_execution_retirement.sql`. Any separately
authorized deployment must apply the reviewed migration before deploying this
function. Keep `execution_retirement_api_enabled=false` and the independently
prepared `execution_status_api_enabled=false`; registration is not activation.
The route is included in the future authenticated-denial smoke list, which must
not create a retirement request or open a gate.

A configured endpoint enters ordinary function discovery on a future authorized
deployment; default-off runtime controls do not exclude it from that inventory.
No deployment, scheduling or gate change is authorized by implementation or
local tests. Native retained retirement delivery and explicit status actions are
prepared behind the disabled App installation gate. Unknown-admission sealing
and remaining device/hosted/privacy qualifications remain separate. A timeout or
absent status cannot authorize a successor or refund; only exact permanent
retirement proof can establish this admitted-only terminal outcome.

## Prepared mixed-media cleanup cutover

The local `20261114214815_integrate_composition_evidence_cleanup.sql` and
`erase-observation-evidence` successor add composition retirement and strict V3
worker receipts. This is not yet deployed. Before changing either component,
obtain explicit operation/target approval, pause the existing worker and prove
that its current invocation and capable SQL transactions have drained. Preserve
any held unknown request; neither timeout nor the migration authorizes clearing
it. Apply the reviewed SQL/Edge candidate while paused. Confirm V3 validator,
composition dispatch facade, worker version and aggregate health generation,
then resume only within the approved operation and observe a correlated V3
receipt. V2 receipts remain compatible after migration, but do not certify
composition cleanup. An old database cannot consume the new V3 worker receipt,
so worker-first rollout with active dispatch is not supported. No schedule,
credential, gate or held request is changed by this migration itself.

The request/claim/storage budgets remain 90/60/25 seconds, with a 50-second
pre-claim reserve and at most one permanent marker per invocation. Three
retirement opportunities each have a 12-second deadline; lack of remaining
budget declines a new claim. Do not use V2 heartbeat success as mixed-media
qualification. The prior rollout below records the deployed predecessor.

## Private cleanup dispatch correlation rollout

**November 12 status:** Both the UUID receipt correlation and legacy-acquisition
fence are deployed on beta `qlarqavoqhkuwzmevrmf` at
`c435ea80f5bace1d28b6fc383f290c264c73d3d9` by successful
[deployment1869](https://github.com/emreerdener/merian/actions/runs/43261123588),
reusing CI537. The original-cutoff drain observation passed independent
verification. The separately authorized exact-slot recovery/resumption then
completed with acknowledged commits and a new UUID-matched receipt followed by
exact owner settlement. Cleanup is enabled; the other 51 History gates remain
closed. Actual-byte qualification and the attended phone flow remain pending.
Neither deployment nor this observation enables History or installs the phone
app. Earlier local/frozen-candidate descriptions below record the prior stages;
current execution evidence is in the History continuation/acceptance records.

The
[correlation incident](../incidents/2026-11-private-evidence-dispatch-correlation.md)
requires the compatible `erase-observation-evidence` worker and forward
migration `20261111200839_correlate_private_evidence_dispatch.sql`. This is a
local successor, not part of successful cancellation deployment1866. Bind both
to the same reviewed exact candidate before requesting deployment approval.

The old scheduler receives its legacy six-counter response from the new worker.
The new scheduler requires the matching durable UUID in a strict v2 receipt; an
old worker response remains held unknown. Prefer worker-before-new-dispatch
ordering. Existing held legacy slots are not backfilled or cleared by migration.
Do not dispatch a replacement, reset the sequence, modify timestamps or use TTL
expiry as evidence of completion. Recovery of the original held request needs
separately reviewed exact-identity maintenance and explicit target approval.

Readiness must verify both version compatibility and actual correlated worker
progress. Function ACTIVE status or an empty historical heartbeat is
insufficient. Preserve the original request and conservative response age during
reconciliation. The read-only health RPC/monitor exposes no UUID and cannot
repair the slot. No additional bucket, credential, user API or native build is
needed for this correlation fix.

### Local legacy-acquisition fence successor (not deployed)

Migration `20261112003746_fence_legacy_private_cleanup_acquisition.sql` and the
matching worker are local work in progress. They permanently deny original
no-argument acquisition OIDs and use mandatory-UUID versioned facades. They do
not repair the current held request. Deployment1867 remains frozen7c.

Cutover preparation must retain closed producer/cleanup gates and paused
scheduling, commit permanent old-entry denial, and then positively drain every
pre-cutoff transaction capable of running an old body. The cutoff is sampled
from the same server after denial commits. Include idle-in-transaction,
background/cron/parallel backends as applicable, prepared transactions and
unclassifiable/disabled/redacted activity. A long-lived transaction is a
blocker; no termination is implied. Require fresh activity snapshots and full
visibility. Retain identity privately and recheck denial definitions/grants and
no prior claim/external-effect assumptions before activation. DDL, schema-cache
reload, a function-level timeout and one empty activity sample are not a drain
proof.

Exact-token settlement stays callable after pause or dispatch rotation. A late
legacy HTTP call must remain unable to acquire newly created work after
admission opens. Same-dispatch retries are not claimed to be exactly-once. The
operation packet, live barrier, maintenance and activation still require
independent verification and explicit target authorization; no new deployment is
started by this preparation.
