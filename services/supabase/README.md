## Prepared mixed-media cleanup successor

The local `20261114214815` migration and worker add dispatch-bound composition
retirement and strict V3 receipts with seven counters. V2 receipts remain
readable but cannot certify mixed cleanup. Before this SQL/Edge cutover, pause
and positively drain the existing worker; preserve any unknown request. Resume
requires explicit target authorization and verified V3 compatibility. This
preparation changes no hosted state. See the
[worker contract](functions/erase-observation-evidence/README.md) and
[release procedure](../../docs/backend-and-data/06-supabase-deployment-runbook.md#prepared-mixed-media-cleanup-cutover).

## Private cleanup dispatch correlation

The local `20261111200839` migration and compatible worker bind each new
transport request to a durable random UUID and strict v2 terminal receipt.
Legacy in-flight slots remain held without backfill. pg_net transaction-start
timestamps are conservative ages, not HTTP completion clocks. See the
[worker contract](functions/erase-observation-evidence/README.md#prepared-operations-and-unknown-outcomes)
and
[incident](../../docs/incidents/2026-11-private-evidence-dispatch-correlation.md).
The migration changes no gates, schedules or credentials. Deploy the compatible
worker before allowing new dispatch where practical; an old worker response to
the new scheduler safely holds. Original-slot recovery requires separate exact
maintenance approval. The cleanup SQL catalog and worker receipt tests own
regression coverage; no Swift/client wire boundary changes.

## Private qualified-context parse reuse

The local `20261111030135` migration reuses already validated candidate/profile
values within one qualified-context invocation. Direct entry points retain full
parsing, and new semantic helpers remain private with no live-row authority. The
[database contract](../../docs/backend-and-data/04-database-schema.md#private-qualified-context-parse-reuse)
owns these boundaries; `tests/initial_qualified_codecs.sql` covers independent
historical context and direct-entry parity, intended denials and privileges. No
deadline, callback, rollout gate or hosted state changes. Full successor
qualification is pending.

## Local CPM admission bridge qualification

For a hosted migration-version inventory using existing Production secrets, see
the
[manual read-only inspection](../../docs/backend-and-data/06-supabase-deployment-runbook.md#manual-read-only-migration-inspection).
It has its own manual workflow and does not deploy or require a local password.

`initial_cpm_admission_bridge_races.py` uses the existing atomic-admission
qualification/session owners and requires a fresh owned disposable replay for
each `--peer recovery|admission|cancellation|account-erasure|scan-deletion` and
`--first admission|peer` pair. Supply `--container`, `--evidence-directory` and
`--replay-manifest` from the managed local replay. It verifies migration/source
identity,132 unskipped fixture assertions with fresh service-role begin, three
distinct sessions, an observed lock wait, committed order and original funding
invariants. It retains metadata-only receipts and disables the synthetic fixture
gate before exit. Dispose the owned replay after each run, including failures;
never point this runner at hosted data or reuse a populated replay.

The `scan-deletion` peer calls the real service-only
`request_scan_deletion(scan, owner)` in both commit orders. Before a scan row
exists, that API deliberately returns `not_found` without a tombstone; C1 owns
pending cancellation. This lane verifies observed serialization, exact no-op
images, one original admitted receipt/lifecycle/capacity, reserved zero-refund
funding and absence of result/completion/execution. It does not manufacture a
scan or directly insert a tombstone to claim positive public deletion.

`initial_cpm_admission_bridge_contract.py` accepts the same required container,
evidence-directory and replay-manifest arguments and requires its own fresh
replay. It reuses the fixture/session and cancellation owners to test exact
saved identity and role denial before/after admission, atomic rollback,
committed policy revocation with unchanged retained receipt/funding, C1 and
cancellation fences. Its current local receipt reports132 fixture assertions
and69 checks. Add `--current-verification` on a fresh replay to include exact
current-start acknowledgements, role/identity denials, eligibility revocation,
unchanged row images and denial after admission. The extended lane has85 checks.
The independent `--partial-recovery` lane injects two missing-row images after
admission: missing admission or missing retained receipt. Only its disposable
transaction disables user triggers for the deletion, then reenables them before
service-role read/begin/admit. Each call must reject55000 from the actual bridge
reader; transaction rollback must restore the23-relation projection and original
funding image. Its separate fresh508 run passes132 fixture assertions and89
checks. These privileged fault fixtures are not evidence that normal writes can
produce partial states. Contradictory persisted values, other partial images and
HTTP timeout behavior remain outside this lane; do not weaken production guards
or run these faults against hosted data.

Use the separate `--contradictory-recovery` lane on a fresh replay for three
schema-valid contradictions: capacity returned to pending, retained-byte count
changed by one, or saved verification snapshot digest changed. Each is injected
in a disposable rollback-bound transaction with user guards restored before the
service call. All nine read/begin/admit denials must reach both the bridge
reader and retained-cohort validator; projection/funding images must remain
exact after rollback. Its fresh508 receipt records132 fixture assertions and98
checks. No live storage mutation or naturally reachable corruption is implied.

`initial_cpm_runtime_contract.py` accepts the same three managed replay
arguments and also requires a fresh owned local database. Its child
`initial_cpm_runtime_probe.ts` runs the actual verifier/adapters with two photos
(six tiny synthetic JPEG roles). The loopback-only HTTP shim invokes allowlisted
service SQL and serves the exact declared bytes. Normal mode checks admission
and recovery; `--lost-ack` withholds the HTTP response for six seconds **after
SQL commit**, exceeding the unchanged five-second adapter budget. It verifies
one original quota/receipt, no invocation, six reads and one admission. It does
not qualify PostgREST authentication, actual signing/R2, SQL still running at
timeout, maximum-byte memory/cancellation or representative network latency.
Synthetic identities/replies remain in memory; retained output is counts, hashes
and timing. The child clears inherited credential values and allows only the
existing credential resolver's environment names. Never expose the shim beyond
loopback.

Use `--request-journey` on its own fresh disposable replay to continue from
admission through an original dispatch, result and completion. For example:

```sh
python3 -B services/supabase/scripts/initial_cpm_runtime_contract.py \
  --container "$owned_container" --replay-manifest "$owned_replay_manifest" \
  --evidence-directory "$new_evidence_dir" --request-journey
```

The fixture sends six distinct synthetic JPEGs through verification. Only the
two assigned AI images enter the private English Gemini request. The parent
keeps the request in memory, commits the original database reservation, and
passes the fresh invocation to a network-denied fixture receiver. That receiver
checks the same model, AI-image digests and ordered descriptions before
producing its synthetic reply and usage. The preparer's actual SDK wire
serialization is exercised separately inside its Deno test. The real private SQL
owners record usage, retain the result, recover its exact bytes, verify all six
terminal objects, and complete the original scan. The fixture compares replay
with the original two-photo completion. Original status reads exercise the
pre-dispatch refusal, the same pending bytes after dispatch and result storage,
and the exact found result after completion. Its temporary service-role adapters
exist only in that owned database. The installed executable, actual provider,
hosted charging and native presentation each require their own evidence.

For troubleshooting, distinguish a refusal before dispatch from a failure after
the original grant. Compare the saved model/profile first. Once dispatch
commits, use the original invocation and receipt for recovery. A terminal object
response requires its original path, declared type and length, and
`Cache-Control: private, no-store`. The evidence records counts, hashes and
failure stages.

The mutually exclusive `--pending-commit` mode keeps the actual admission
transaction open after its SELECT until the client's timed-out HTTP call starts
recovery. Three existing Session connections observe recovery blocked by that
admission with `pg_blocking_pids` before COMMIT. The recovered receipt must
match exactly, and the existing FUNDING row image must remain unchanged.
Evidence-file writes are serialized; concurrent record mutations are not atomic
intermediate snapshots. Database work remains concurrent; the final successful
record is collected after request completion. Run
`PYTHONDONTWRITEBYTECODE=1 python3 services/supabase/scripts/test_initial_cpm_runtime_cleanup.py`
from repository root to check that admission cleanup is attempted even if
observer cleanup throws. This qualifies an uncommitted transaction across
timeout, not a function body running beyond its SQL timeout.

The earlier bridge-race runner tests database serialization; the runtime runner
adds the specifically described local HTTP cases. `cpmPhotoAdmissionDb_test.ts`
owns injected transport checks; `initialCpmAdmissionBridgeMigration.test.ts`
checks executable response parity and restricted surface. Full aggregate CI and
app integration coverage are separately required. The
[API contract](../../docs/backend-and-data/05-api-contracts.md#dormant-service-only-cpm-admission-bridge--november-2)
owns wire semantics; the
[CPM contract](../../docs/rfcs/client-prepared-photo-content-contract-2026-10-27.md)
records applicable evidence and remaining acceptance gaps. No activation or
external operation is authorized by these tests.

The
[CPM contract](../../docs/rfcs/client-prepared-photo-content-contract-2026-10-27.md)
now records a populated505→508 upgrade with both allocated/unstarted and
accepted verification-start cohorts. Its retained local upgrade receipt proves
exact row preservation and one-time start behavior; it complements the legacy
admission upgrade and separate effective-privilege catalog. It does not qualify
native migration, expired cohorts or concurrent upgrade traffic.

## Current native CPM binding — October 30

The inactive native v3 composition now reserves and durably saves backend
identity with the complete allocation projection through existing owners. See
the
[current scan contract](../../docs/backend-and-data/16-scan-ingestion-reliability-and-recovery.md#october-30--native-backend-identity-reservation-candidate)
for qualification and remaining trusted-destination/ticket integration. No
ordinary factory, provider, feature or deployment activation is installed. The
backend-only checkpoint below predates this native increment.

## Inactive CPM v3 backend metadata

The
[database projection contract](../../docs/backend-and-data/04-database-schema.md#inactive-cpm-backend-projection--october-30)
owns the service-only wrappers, saved backend provenance and local
qualification. They reuse existing allocation/recovery owners and preserve
private v1 replies. No native v3 caller, storage destination or capability is
installed.

## Dormant CPM status recovery

The
[database status contract](../../docs/backend-and-data/04-database-schema.md#dormant-cpm-write-status-projection--october-29)
owns the service-only projection, denial fences and qualification status.
`tests/initial_cpm_photo_intents.sql` checks the closed shape and unchanged
liability; `test_initial_cpm_photo_fresh_issuance.py` also covers status
ordering against commit, rollback and cancellation on a fresh owned disposable
replay. No route or native consumer is installed.

## Inactive CPM durable closure candidate

The
[database contract](../../docs/backend-and-data/04-database-schema.md#inactive-cpm-durable-write-closure--october-29)
owns policy binding, permanent live/marker receipts, exact replay and the
next-role gate. This extends the historical write-hold checkpoint below. No
installed policy, API grant, trusted observation coordinator, signer or capacity
release is added. `test_initial_cpm_photo_write_closure.py` adds local
transaction schedules using the same owned-replay arguments as the existing
write-hold runner. Qualification status and retained failures live in the
canonical contract.

## Inactive CPM outstanding-write hold candidate

The
[database schema contract](../../docs/backend-and-data/04-database-schema.md#inactive-cpm-outstanding-write-accounting--october-29)
owns the new database-owner-only role attempts and capacity retained through
cancellation/deletion. That checkpoint installed no signer, API grant, closure
settlement or activation. Source review, 100 focused assertions and five
concurrency schedules passed. The subsequent private canonical encoder
optimization passed all 176 catalogs / 7,130 assertions and the five write-hold
concurrency schedules on its exact local replay. The canonical contract retains
the earlier expiry failures, 170 differential assertions and unchanged-deadline
cost comparison. `test_initial_cpm_photo_write_holds.py` accepts `--container`,
`--evidence-directory` and `--replay-manifest` for an exact fresh owned local
replay. Run catalogs first, then this committing concurrency suite; always
dispose its database and retain evidence. This does not qualify storage IO or
native app journeys.

## Inactive initial-photo CPM allocation checkpoint

The October 27 SQL candidate extends existing preparation/recovery and
cancellation/erasure owners for closed `client_prepared_photo` metadata. All
profile/selection catalogs remain unseeded and private; allocation grants no
upload, verification, funding or execution authority. See the
[canonical contract](../../docs/rfcs/client-prepared-photo-content-contract-2026-10-27.md)
for exact role mapping, fixed deadline, capacity and never-issued release rules.
Local tests are synthetic and do not qualify native journeys or installed IO.

`tests/initial_cpm_photo_intents.sql` covers allocation, exact recovery,
capacity rollback, service-role deferred checks, expiry and erasure. The
separate `test_initial_cpm_photo_capacity.py` runner requires a fresh owned
disposable replay and proves cross-owner last-slot contention. It never
provisions or resets a database; dispose its named database after success or
failure while retaining evidence. It does not replace the complete catalog or
legacy concurrency gates. Its failure cleanup attempts every owned connection
closure and bounded gate restoration while preserving the original error;
`python3 -B services/supabase/scripts/test_initial_cpm_photo_capacity_cleanup.py`
runs the three local fault-injection cases without a database.

The legacy atomic-admission catalog gives its cleanup/seal subgroup a distinct
fresh operation and synthetic owner, preserving the earlier operation, its
allowance and unchanged deadlines. Historical artifact-only `seal_lock_peer`
runners must target fixture scan `00000000-0000-4000-8000-000000005556`; the
namespace peer remains `…005566`. Old peer evidence does not qualify the changed
fixture. See the retained candidate receipts before reusing a historical runner.

# Merian Supabase Backend

> **Beta policy update — September 18, 2026:** The owner authorized the existing
> beta backend rollout under the
> [Field Chat beta release decision](../../docs/release-evidence/field-chat-beta-release-decision-2026-09-18.md).
> `species_dictionary_chat_production_hold` is inactive by explicit exception,
> not because every full-release criterion passed. Statements below requiring
> all external/device/hosted-token evidence before backend rollout describe the
> full-release policy; that evidence remains open. Exact-SHA backend validation,
> live repository controls, runtime security/consent, and audited cutover
> activation remain required. This exception does not authorize iOS
> distribution.

The Supabase backend for Merian. This directory contains the PostgreSQL database
migrations, Deno Edge Functions, and related configuration.

## Verified dictionary resolution

The authenticated
[`resolve-species-dictionary`](functions/resolve-species-dictionary/README.md)
route upgrades name-only pages to canonical GBIF-verified records. Its separate
request budgets do not consume AI or scan allowances. Apply the service-only
admission/materialization migration before deploying the endpoint and shipping
its iOS caller. The public dictionary read stays read-only.

The separate prepared
[`confirm-scan-species`](functions/confirm-scan-species/README.md) endpoint
obtains fresh proof before attaching an independent, revisioned species
selection to a reserved explicit-primary observation. It keeps original AI
metadata immutable and backs replacement/clear with the owner ingestion job.
Native acknowledgements and shared consumers now use that authority while
preserving original AI evidence. Public labels expose only rank/source/names;
Field Trip replacement/clear reconciles cached credit, and new export snapshots
preserve rank without rewriting prior jobs. The native reader source now
advertises capability 5. Legacy results, provider assignments and binding minima
remain unchanged. See the
[reader checkpoint](../../docs/rfcs/identification-primary-resolution-contract-2026-09-29.md#capability-5-reader-preparation--2026-09-29).

## Structure

The private
[observation analysis history foundation](functions/_shared/analysisHistory/README.md)
prepares immutable results, revisioned selection, reconciliation obligations and
legacy deletion/retention protection. Enrollment and selection remain disabled;
the separate owner reader is prepared behind `reader_enabled = false`, with no
live producer or normal app sync call site. A private description-only append
primitive and canonical builder are prepared behind `append_enabled = false`;
they provide no provider/funding completion or protected media delivery. The
[schema contract](../../docs/backend-and-data/04-database-schema.md#prepared-observation-analysis-history)
owns current storage, the
[RFC](../../docs/rfcs/reversible-reanalysis-and-identification-history-2026-10-02.md)
owns the complete target design, and the
[activation hold](../../docs/backend-and-data/06-supabase-deployment-runbook.md#observation-analysis-history-activation-hold)
owns the remaining release prerequisites.

The [Function directory guide](functions/README.md) groups endpoint entrypoints
and shared owners by product area. The
[organization audit](../../docs/rfcs/supabase-functions-organization.md) records
the current dependency map and proposed follow-up slices.

The prepared
[Gemini photo return](../../docs/rfcs/identification-gemini-photo-return-2026-10-03.md)
restores the existing Gemini tier policy for new still photos only. It is not
deployed; the source migration preserves saved OpenAI results and every other
modality.

The identification provider boundary is documented in
[`functions/_shared/ai/`](functions/_shared/ai/README.md). The beta catalog
assigns still photos to `openai_photo_v1` / `gpt-6-sol` and retains Gemini for
other complete-input profiles. Deploy the enabled adapter before the activation
migration; the forward beta correction defers all OpenAI-specific enforcement
regardless of historical choices, while preserving ordinary required consent and
immutable receipt history. Native beta builds suppress OpenAI collection and let
owned legacy pauses retry explicitly. The
[local verification record](../../docs/rfcs/identification-foundation-verification.md)
and [future-provider procedure](functions/_shared/ai/ADDING_PROVIDERS.md)
distinguish completed source/local checks from candidate and production
activation. The deployment-only `scripts/sync_openai_edge_secret.ts` copies a
configured GitHub Naturebook key through an isolated env-backed CLI template and
verifies its stored digest; it does not enable OpenAI. See the
[credential synchronization contract](../../docs/backend-and-data/06-supabase-deployment-runbook.md#required-and-optional-github-secrets).

The reusable **Control identification audio comparison** workflow uses
`scripts/control_audio_comparison.ts` to inspect, activate or deactivate a
reviewed private run. It preserves Production controls, limits each run to two
hours and makes no identification requests. Expiry leaves the infrastructure
installed while making that run inactive; deactivation separately verifies
removal of its hosted setting. See the
[canonical activation and recovery procedure](../../docs/backend-and-data/06-supabase-deployment-runbook.md#audio-comparison-activation-hold).
The separate default-off prompt comparison uses a new 36-slot plan and
`IDENTIFICATION_AUDIO_PROMPT_COMPARISON_V1`. Its own **Control identification
audio prompt comparison** workflow and
`scripts/control_audio_prompt_comparison.ts` preserve the same release/recovery
controls and select one twelve-slot block. The offline execution freeze/ledger
rechecks source assets, binds the reviewed app/backend and requires admitted
first-attempt observations plus verified cleanup before progression. Follow its
[activation prerequisites](../../docs/backend-and-data/06-supabase-deployment-runbook.md#audio-prompt-comparison-activation-prerequisites);
local implementation does not activate or execute an experiment. For an expired
pause strictly between completed trials, the separately reviewed
`scripts/manage_audio_prompt_continuation.ts` can prepare one offline sidecar
for only untouched assignments. It preserves the original packet and requires
new bounded authorization before any activation. See the
[amendment procedure](../../docs/backend-and-data/06-supabase-deployment-runbook.md#amend-an-expired-prompt-comparison-between-completed-trials).
A closed first continuation has a separate, explicitly reviewed
`manage_audio_prompt_successor.ts` path for one fixed successor. It binds both
prior segments and their stopped reports, preserves all original assignments,
and requires new bounded authorization. See the
[successor procedure](../../docs/backend-and-data/06-supabase-deployment-runbook.md#continue-after-a-second-between-trial-expiry).

```text
services/supabase/
  config.toml      # Supabase CLI and Edge Function configuration
  functions/       # Deno Edge Functions (e.g., identify-multimodal)
  migrations/      # PostgreSQL database migrations
  scripts/         # Helper scripts for backend tasks
  tests/           # pgTAP database authorization/behavior contracts
```

Do not add ad-hoc production probes, copied dashboard SQL, or credential-bearing
debug files to the service root. Reusable diagnostics belong in `scripts/` with
bounded transport, strict environment validation, tests, and documented output;
database assertions belong in disposable `tests/` fixtures.

## 2026-08-03 Joined Remediation Contract

The current collection-ownership, exact staging-upload, protocol-3
complimentary-admission, redirect, and taxonomy-checkpoint changes are one
reviewed security and reliability set. Their normative behavior, rollout order,
evidence boundary, and monitors are documented in the
[`joined remediation record`](../../docs/backend-and-data/19-security-and-reliability-remediation-2026-08-03.md).
Route-specific READMEs remain authoritative for payload examples; the
[`API contract`](../../docs/backend-and-data/05-api-contracts.md),
[`database schema`](../../docs/backend-and-data/04-database-schema.md), and
[`deployment runbook`](../../docs/backend-and-data/06-supabase-deployment-runbook.md)
define the cross-route boundary. Repository success never substitutes for an
exact-SHA fresh-catalog replay and deployed integration smokes.

## Field Chat hosted authentication evidence

The staging-only
[`verify_field_chat_hosted_auth.ts`](scripts/verify_field_chat_hosted_auth.ts)
probe checks real GoTrue authentication and the candidate bundle identity for
all three Field Chat routes, without subject reads, chat writes, or provider
calls. Its deterministic tests are discovered by `make test-supabase-tooling`.
Execution requires a separately authorized non-production project and test
token; it is not part of automatic candidate validation and does not clear a
hold. Follow the
[canonical probe procedure](../../docs/backend-and-data/06-supabase-deployment-runbook.md#field-chat-hosted-authentication-probe).

## Local atomic admission and cancellation qualification

The preparation execution contention fixture keeps exact errors for raw writer
competition. Invocation inserts encounter the dispatch-authority trigger first
after the operation fence commits, including after cancellation. The fixture
also directly proves the preparation helper rejects that same identity, its
permanent source barrier stays blocked, and no invocation row was written.
In-flight allocation still requires the preparation scope-busy error; stale
snapshots still require the isolation error. Production trigger order and guards
remain intact.

The same-identity quota probe rejects a repeatable-read lease-token update and
verifies that rollback preserves the token. It then performs the same update
under read committed, verifies the committed token change, and retains both
concurrent and post-commit preparation-allocation denials. This follows the
current-snapshot guard without weakening durable identity exclusion.

`test_initial_atomic_admission_c1.py` prepares a synthetic complete committed
admission and exercises actual service-role C1 cancellation, proof/role
boundaries and terminal replay. Its `explicit`, `terminal`, `terminal-held`,
`session-authority`, `explicit-edges`, `cross-owner`, `recovery-order`,
`counter-images`, `counter-order`, `scan-delete-order`, `account-order`,
`registry-order`, `ghost-order`, `account-batch`, `admitted-expiry`,
`legacy-media-expiry`, `historical-no-media-expiry` and `resource` suites each
require a fresh local migration replay. The candidate workflow resets only its
disposable database between suites and retains sanitized JSON receipts on
success or failure. Run it with `--disposable-container`,
`--evidence-directory`, `--replay-manifest` and `--suite`; no hosted DSN is
supported. The replay owner must supply a ready container/project/migration-byte
manifest; the harness verifies it against the current files and live versions.
Dispose or reset the named database after each run, including failures.

The transaction-authority suite uses two trusted PostgreSQL owner sessions with
service claims and a third lock observer. It verifies that another transaction
cannot borrow captured or advanced quota/credit authority, observes actual
blocking, rolls the actor back, and checks unchanged accounting/evidence. This
is not a service-role public endpoint test. Persistent sessions have bounded
statement/lock/marker waits and retain sanitized failures; closing only their
own connections rolls back unfinished transactions.

The absent-credit `explicit-edges` suite retains reviewed proof-drift, injected
failure, original-owner seam and precedence checks. Every case restores the
original 21-relation projection plus accounting events. Deliberately invalid
corruption fixtures roll back; they do not establish deferred integrity of the
injected state. Authentic completion and partial-stage checks retain their
original constraint flushes.

The `cross-owner` suite exercises actual public service-role cancellation in
both valid/foreign caller orders. It observes blocking, requires exact foreign
owner denial without mutation and verifies one original refund and held-credit
release. A trusted scheduler locks only the selected admitted scan. Sanitized
backend labels and structural deadlock edges are retained on failure; these two
schedules do not qualify all current or future concurrency.

The `recovery-order` suite creates eight successive held admissions using one
persistent trusted fixture connection. Each returns an explicit immutable
owner/scan/receipt identity; setup rows are installed once, and earlier terminal
records remain for peer-preservation assertions. Only the trusted fixture
connection uses a 45-second SQL timeout and 55-second marker wait; competing
actors retain 12/20 seconds and all lock waits remain 10 seconds. These harness
limits do not alter saved application phase deadlines. Status, finalize, create
and execution-status wrappers run against cancellation in both observed lock
orders, with exact original recovery/terminal denial and accounting checks.

The `counter-images` suite retains three complete held admissions: two share an
owner and IP identity, while a third uses the other installed synthetic owner
and a different IP identity. Its fixture rebinds only the connection-local media
helper. Actual service-role cancellation checks independently derived
quota-counter postimages, 19-relation peer preservation and exact replay. This
is sequential accounting coverage; contention remains a separate suite. Before
the first admission it establishes the bounded same-window precondition
described below, shared with `counter-order` through
`initial_atomic_admission_counter_window.py`. Precondition failure closes the
fixture without admitting any scan. All three admissions and the original
counter-topology/postimage assertions must still pass.

The `counter-order` suite runs public C1 cancellation against the trusted
synthetic admission actor in both orders. The fixture installs at most four
validated synthetic owners and forbids rebinding while an admission is pending.
It verifies that admission's exact receipt identity before committing. Only this
trusted composer uses 45/55-second SQL/marker limits; public C1 and observers
retain 12/20, with 10-second lock waits everywhere. Independent expected
counters and peer images stay in memory. Observed transaction-ID waits, counter
relation access and actual same-IP key/window equality provide bounded wait
attribution; no third lock scheduler is used. This does not qualify public
admission, production timing or all possible lock graphs.

Before the first admission in `counter-images`, and before either admission in
each `counter-order` order, the fixture reads the selected complimentary policy
and verifies its 60-second user/IP windows and daily counter. A fresh database
clock sample must leave at least 50 seconds in the minute/day; at most one wait
and one resample are allowed, with a 55-second total wait budget. Sample calls
use at most five seconds of the remaining budget and a two-second SQL statement
limit; their measured latency is deducted from the available runway. A planned
sleep that exceeds the remaining budget is rejected. This establishes the
same-window scheduling precondition without retrying admissions or changing
clocks, policies or execution deadlines. The original exact counter assertions
and the `counter-order` observed shared-counter lock dependency remain
mandatory; a fixture that crosses the boundary still fails. Sanitized counter
diagnostics retain only scope/owner labels, window/count/timestamp metadata,
equality and staging count before asserting. Full counter and peer images remain
in memory. The deterministic precondition tests run through
`initial_counter_window_test.sh` in the normal tooling gate. A forced rollover
reproduced the old assertion's susceptibility; it does not establish the cause
of the original CI515 failure, whose counter images were not retained.

The `scan-delete-order` suite exercises the public scan-deletion `not_found`
path against C1 in both observed orders. It proves no scan or deletion tombstone
is created, preserves accounting and peer rows, and verifies the original
cancellation. It does not exercise successful scan erasure or external storage
deletion.

The `account-order` suite runs public account tombstoning against C1 in both
orders. Temporary test observers verify accounting immediately before user
deletion and verify the exact rows removed by its cascades. Private cancellation
receipts follow the user cascade; global operation fences and retired media
registries survive. The account-first path retains unknown dispatch accounting
and requires later C1 to reject the unavailable owner, without a new refund.
These local SQL observations do not establish external erasure.

The `registry-order` suite checks empty source/media erasure claims before and
during uncommitted C1, then each registry family's lease, failed finish,
reclaim, stale-token and acknowledgment behavior after commit. Empty results
establish visibility and return ordering; they do not prove lock skipping. SQL
marker acknowledgment does not prove an external worker deleted stored media.

The `ghost-order` suite uses a dedicated synthetic identity/handoff fixture.
Authenticated handoff consumption must reject preserved references before and
after C1. The Ghost-first order uses a trusted relation-lock scheduler and
observes C1 waiting on the Ghost actor. A caught denial releases subtransaction
locks; no outer-transaction lock-retention claim follows. Identity/handoff
values remain in memory and the disposable database. The 24-relation projection
excludes purchase-principal tables; the fixture proves those tables are empty,
so principal contention, successful merge and Auth API behavior remain untested.

The `account-batch` suite uses two committed held admissions for one synthetic
owner. An enabled BEFORE DELETE observer runs before the production owner fence
and verifies both unknown cancellations plus the original protected accounting
projection. A second observer runs after that fence, verifies private erasure
and unchanged accounting, and requires the first observation. The suite checks
the effective trigger order/function and requires both observations exactly
once. Original quota/credit/link cascade observers, second-cancellation
rollback, partial-evidence isolation, deferred constraints and final committed
cleanup remain. The owner fence erases private cancellation receipts before the
user-row cascade; global cancellation fences survive. No Auth API or worker is
exercised.

The `admitted-expiry` suite seeds two complete held v3 admissions and waits at
most 360 seconds for their original deadlines, with bounded read-only clock
observations and no timeline edits. After actual expiry, create/status/finalize
must retain the admitted binding with no authority; the five legacy execution
wrappers must return their held response. The preserved eight-relation
accounting projection, cancellation/invocation absence and inactive gate checks
remain. This is local SQL expiry/recovery qualification, not provider execution
or production timing qualification.

The `legacy-media-expiry` suite reconstructs the synthetic catalog in each
rollback-only transaction, creates an unadmitted media intent and applies the
reviewed historical v2 codec/timeline projection with its storage guard
restored. Seven actual service wrappers must preserve the historical expiry/held
behavior, remove the expired intent without funding and record prevented
dispatch. This is historical compatibility coverage, not a fresh legacy writer
or product route. The synthetic setup gate is transaction-local in effect and
rolls back each time.

The `historical-no-media-expiry` suite loads exact historical v2 vectors from
the checked-in saved-assignment catalog. A dedicated trusted fixture inserts
three already-expired intents with activation false; it never requests a new
text-only admission. Actual service create/status/finalize calls expire those
records, preserve accounting and other intents, flush deferred constraints under
write tripwires, then commit. Fresh connections replay only the original
cancellation. The vector source is included in the exact candidate manifest.

The `resource` suite retains the distinct synthetic 140,000 ms admission and
210,000 ms total profile, preserving the other seven phases and the original
expiry envelope. Its dedicated 240-second observer drains sanitized errors and
budget/phase/counter notices while measuring five-source cohorts and valid
plain, control-character and non-BMP one-MiB inputs. Actual service C1 uses
independent counter postimages and peer preservation, followed by original
replay. Fourth frames and cap-plus-one inputs deny without business mutation.
Before/after backend context samples are not peak memory, and measured wall time
includes fixture and transport overhead. Neither this budget nor its timing
qualifies production workers, providers, HTTP or media blob processing.

The fixture uses the checked-in stage catalog's explicit composer marker and
performs original funding, materialization, ledger freeze and completion of
admission before testing public cancellation. Authorized terminal fixtures
commit the existing synthetic dispatch owner in a separate transaction for the
exact selected scan, preserving its invocation and committed funding before
testing cancellation. They require unchanged funding, exact invocation
retirement and one unknown accounting event matched against the original
invocation identity, owner, scan and provenance. Late-fault and replay
projections include accounting events. Unknown-lifecycle fixtures remain
explicitly synthetic conservative recovery; an authorized flag without an
invocation must deny. The completed receipt precedence fixture remains
privileged and rollback-only, including its required projection object; it does
not qualify completion construction. Full runtime/concurrency packaging,
production timing and installed qualification remain separate acceptance
requirements. Activation stays disabled outside synthetic setup; receipts
contain source hashes and bounded results, never SQL, input descriptions or
response bodies. Migration version checks alone do not prove SQL byte identity:
bind receipts to the caller's exact fresh-replay manifest.

## Private handoff runtime qualification

The state fixture asserts the exact current 32-member snapshot inventory,
including an empty CPM photo mapping on legacy media, and seven parented
deletion frames with one empty CPM mapping frame. The shared transfer/C1 test
catalog contains all 20 cancellation members, including CPM mapping in
terminal-state digests. Keep these explicit expectations aligned with forward
catalog migrations; do not replace exact equality with a relaxed minimum count.
Historical CI512 and local pre-correction failures remain in the qualification
findings record.

`python3 services/supabase/scripts/run_initial_media_handoff_qualification.py
--suite all`
(from the repository root) runs the 22 closed local SQL, bridge, coordinator and
synthetic-resource suites. Select one named `--suite` for focused verification;
`--evidence-directory` selects a new output directory only. The runner reserves
the checkout's fixed ignored ownership receipt before creating a unique
temporary project, copies and hashes the exact migration bytes, verifies the
pinned CLI and local Unix Docker context, then checks a fresh inactive catalog
before admission. macOS uses `/private/tmp`; Linux uses `/tmp`. It requires 24
GiB free before provisioning and preserves the 20 GiB floor.

The legacy admission fixtures run inside `Qualification.run_historical_cases`.
Only the owned disposable database's Gemini dispatch clock is fixed immediately
before the November 30 cutoff; the real model/revision predicate, handoff phase
deadlines, and all admission guards remain in force. Every suite restores the
exact routine definition and privileges and verifies live cutoff rejection
before recording success. Failure retains its original evidence and ownership;
it does not authorize a retry. This fixture clock never changes hosted routing
or extends the production Gemini 2.5 deadline.

Every Docker and Supabase child is pinned to the verified Unix endpoint. The
bridge compares the endpoint in the ownership receipt with the current context
and rejects drift, unsupported platforms, non-ready receipts and mismatched
project labels. Ports 57630–57639 are reserved for this sequential
qualification; occupied ports fail without stopping another database. Each
passing suite is followed by an inactive/invocation-free check and disposal of
only its owned project. Before stopping, it checks exact fixture-specific
residual counts: state and pruning retain one receipt and intent; expiry and
public-deletion retain one receipt and no intent. The other 18 suites require
zero of both. These four intentional synthetic residuals are destroyed with the
disposable database; this does not claim per-row erasure. The runner persists
`disposing` before stopping and the stop result immediately afterward so a
partial cleanup failure cannot masquerade as a still-ready database. Exact
replay, result, source hashes and disposal evidence are retained. Every
lifecycle transition also writes an allowlisted `ownership.json` mirror in that
suite's output directory, including reservation, starting, failed startup and
disposal. The `--snapshot-ownership --evidence-directory <output>` mode reads
only the fixed receipt and saves its sanitized current metadata; it never calls
Docker, provisions, retries or cleans up. Unknown future fields are excluded.

A reconciled failed suite has a separate explicit local teardown mode:
`--dispose-reconciled-failure <reconciliation.json> --evidence-directory <new-directory>`.
It never runs from the failure handler and does not weaken the passing-suite
residual expectations. The reconciliation must bind version 1,
`qualificationPassed: false`, the exact retained ownership SHA-256,
suite/project/ container/workdir/Unix endpoint identity, original failure
directory and failure/ replay hashes, and the observed failed-state counts. The
failure and replay must carry the original matching migration and runner-source
manifests. An OS-held nonblocking exclusive lock is acquired before reading the
fixed ownership/proof and held through disposition. Never unlink its file:
process death releases the lock, while durable non-ready ownership still denies
a blind repeat. Before stop, the runner rechecks project labels and copied
configuration/migration bytes, inactive rollout, zero invocations and client
sessions, absence of rows in the three checked staging tables (handoff,
preparation admission and admitted cancellation), exact observed residuals and
unchanged evidence. A changed or missing fact denies teardown.

This mode preserves original failed receipts and emits `failed-disposition.json`
with `qualificationPassed: false`, original hashes, a separate recovery-tool
hash, observed residuals and durable disposing/stopped/disposal_failed/disposed
states. It clears the fixed receipt only after verifying container absence and
removing its exact owned temporary project; it never emits a passing
`result.json`, executes cancellation/refunds or automatically starts another
test. Interruption retains ownership and disposition evidence for read-only
reconciliation; do not repeat stop or remove the receipt to work around an
incomplete disposition.

Failure stops the sequence and retains the live ownership receipt. Before
disposal, the original database is retained for read-only outcome
reconciliation; a partial disposal failure instead requires inspection of the
remaining owned resources. Do not delete the receipt to rerun, retry a writer,
reset, invoke a provider or refund. Raw CLI output, SQL rows and credentials are
never written to the runner's evidence. A hosted CI runner cannot promise
persistence of its database after the job; only sanitized uploaded evidence is
durable. The candidate workflow prepares this validation step after its ordinary
database is stopped, then attempts a read-only ownership snapshot and evidence
upload with `always()` conditions. The qualification step has a 115-minute limit
within the existing 120-minute job. Retention on cancellation or job timeout is
best-effort; the complete 22-suite duration and fit within that job limit remain
unqualified until measured. This configuration does not authorize dispatch,
publication, activation or installed storage qualification. Synthetic byte
transport does not establish media decoding, physical backend behavior or robust
performance headroom.

## Migration Replay

Every migration must survive a complete fresh-catalog replay, not only an
incremental linked-project push. Schema-qualified PostgreSQL functions use
ordinary comma-separated invocation. In particular, write
`pg_catalog.SUBSTRING(value, pattern)`, not
`pg_catalog.SUBSTRING(value FROM pattern)`: the `FROM`, `FOR`, and `SIMILAR`
forms are unqualified SQL expressions. The migration execution contract scans
the complete migration fleet for this parser seam and rejects schema-qualified
`EXTRACT(field FROM source)` expressions for the same reason. Static checks are
not deployment evidence. **Supabase Candidate Validation** must still use the
pinned CLI to build the disposable database and run every `tests/*.sql` catalog
fixture on the exact candidate SHA. That validation-only run has no production
access or mutation. The separate production job requires it before `db push`.

Production migration pushes use `scripts/plan_database_migration_push.ts` to
reject unknown history gaps. Its digest-pinned exceptions recover the missing
`20260927220537_hide_reported_explore_posts.sql` after remote tip
`20260927230801_account_identification_invocations.sql`, and the eight history
migrations from `20261002213257` through `20261003063309` after the deployed
Gemini tip `20261003063950`. Interrupted recovery accepts only an ordered
applied prefix with the remaining reviewed suffix missing, and every candidate
SQL digest must remain intact. Failure logs expose closed reason codes without
driver errors or credentials. The separate
`scripts/test_migration_recovery_replay.sh` exercises both delayed orders on
private disposable databases before the ordinary candidate replay. The Explore
catalog wrapper verifies its owned local container and suspends only its
accounting cron, checks it is idle, runs all three unchanged catalogs, then
restores and verifies the original active state even on fixture failure. Busy or
ambiguous cron state fails before fixtures; it never cancels a running job or
accepts a hosted connection. Follow the
[reviewed recovery contract](../../docs/backend-and-data/06-supabase-deployment-runbook.md#reviewed-out-of-order-migration-recovery);
this is not a general authorization to use `--include-all` or repair history.

### Validation-Only Candidate Workflow

The liked-feed invoker requires the forward repair
`20260912045555_restore_explore_liked_feed_source_reads.sql` after its creation
migration. It grants the service caller only the missing reads on
`explore_post_likes`, `explore_observation_projection`, and `user_blocks`. The
subsequent `20260912141817_restore_explore_liked_feed_reference_reads.sql`
grants `SELECT` on `species_reference_images` for the nested invoker thumbnail
helper. Both repairs add only reads and preserve existing privileges, including
the service writes needed by the separate block-user flow. The static migration
contracts enforce that exact change; they do not impose a global write ban on
shared tables. `tests/explore_liked_feed.sql` reports missing source/helper
permissions by name and checks RLS, client RPC denials, and a populated filtered
service-role result with reference imagery and media. It also checks viewer
membership, category exclusion, and unshared-post denial. An empty feed alone
does not exercise its nested thumbnail helper.

`.github/workflows/supabase-candidate-validation.yml` is the reusable backend
evidence gate. It reports a stable **Candidate readiness** result on every pull
request, supports manual dispatch, and is required by
`.github/workflows/deploy.yml` before the Production job. Deployment first
checks whether the latest standalone same-SHA run can be reused: successful
current attempt within 24 hours, all required jobs/steps passed, and retained
C1/handoff artifact provenance. An active run stops duplicate execution; missing
or unverifiable evidence falls back to the full reusable workflow. See the
[deployment contract](../../docs/backend-and-data/06-supabase-deployment-runbook.md#production-path).
Downstream jobs explicitly reject cancellation and require successful validation
and release prerequisites while permitting the intentional fresh-gate skip. An
overall green run with a skipped `deploy` job is not a deployment. The resolver
grants no production authority. Its full-history scope detector treats
`.github`, `apps`, `docs`, `scripts`, `services/supabase`, and the maintained
root contract files as inputs because the executable suite reads or scans them.
Resolution failure and unclassified new roots force complete validation; manual,
merge-queue, and reusable non-PR invocations are never scoped out. It checks an
exact clean checkout, pins Deno `2.9.4` and Supabase CLI `2.109.1`, validates
the complete Function dependency graph and tooling contracts, replays every
migration into a disposable database, discovers every pgTAP catalog, executes
the complete Edge/database-concurrency suite, and runs database lint plus
security/performance advisors. The repository-local Deno setup action retries
the immutable reviewed installer at most three times for transient GitHub
release-download failures, verifies the installed runtime is exactly `2.9.4`,
and fails closed after the final attempt.

The local initial-History routine repair preserves final replayed definitions
and private ACLs while correcting volatility, casts and unused declarations. See
[the schema contract](../../docs/backend-and-data/04-database-schema.md#initial-history-routine-lint-repair-local-candidate)
for its exact migration and passing local checks. Successor CI remains pending;
no deployment or rollout is implied.

After validating the pinned Supabase CLI, candidate validation clears the image
registry override exported by `supabase/setup-cli`. CLI `2.109.1` then uses its
built-in ECR → GHCR → Docker Hub fallback with the same pinned image tags for
disposable database and advisor commands. A throttled registry does not force
the entire run to use that one mirror. If every registry fails, validation still
fails; migration, catalog and runtime checks are never skipped.

The candidate workflow declares no Production environment, receives no
production secrets, and contains no database push, Function deployment, or
production smoke. Its green summary is exact-SHA database/runtime evidence; it
is not evidence that production changed and does not authorize deployment. The
production workflow next runs a non-Production source hold gate that requires an
exact, clean `refs/heads/main` checkout. If that SHA is an ancestor of a newer
`origin/main`, it reports `release_status=superseded` and `deploy_allowed=false`
as a successful no-op before Production access. A diverged, mismatched, or dirty
candidate still fails closed. Only the current main head evaluates source holds.
A valid active hold reports `release_status=held` and `deploy_allowed=false`, so
the validated workflow remains green while the downstream Production job is
skipped before environment secrets or mutation. A missing, malformed, duplicate,
or required-ID-absent manifest still fails the workflow. When the source status
is clear, the Production job pins and clean-checks the current main SHA and runs
the automated repository-control gate. It requires
`MERIAN_GITHUB_RELEASE_AUDIT_TOKEN` for live branch/environment checks, but no
per-commit clearance secret or environment approval. Both environments permit
protected branches only with no reviewers or waiting gates. Scheduled monitors
sharing Production run automatically. The Field Chat hold is inactive under the
owner-authorized beta decision above; the unfinished full-release checklist is
not an automatic backend blocker. The
[release-evidence operations guide](../../docs/release-evidence/README.md) owns
optional retained-evidence publication and audit procedures.

Catalog fixtures preserve production signup behavior. An `auth.users` insert
fires `on_auth_user_created` and can create `public.users` synchronously; a
fixture that customizes the profile must use a constraint-valid
`ON CONFLICT (id) DO UPDATE` or update the created row, not follow with another
plain insert. Conflict handling does not bypass immediate username or identity
CHECKs. Keep fixture identities deterministic, catalog-wide unique, and inside
`BEGIN` / `ROLLBACK`.

The same real-role rule applies to private backend state. A fixture running as
`service_role` must reach an `internal` table only through its reviewed guarded
RPC; it must not grant itself or assume direct table access merely to inspect an
expected value. Persist expected inputs in a granted temporary fixture before
switching roles, then return to the catalog owner for private-state assertions.
Every single-column foreign key to `public.users` or `auth.users` also needs a
valid, ready, non-partial leading index. A partial operational index remains
useful for active rows, but it cannot support the complete parent-delete/update
domain by itself.

A multi-phase fixture must not hide its PostgreSQL exception behind a pgTAP
`Bad plan`. Catch the outer exception, emit a bounded deterministic warning
containing phase, SQLSTATE, message, detail, and hint, and emit every planned
TAP result. Workflow run 1552 showed why: inline recovery completed 15
assertions before its video call raised, while the single-block identity-merge
fixture exposed only `planned 1, ran 0`. The identity fixture now follows this
diagnostic contract. The warning must never include credentials, raw media,
provider bodies, or nondeterministic private user data.

If the aggregate pg_prove run still aborts a fixture, the catalog runner reruns
only the failed repository fixtures against the same disposable database and
prints their isolated PostgreSQL diagnostics before exiting nonzero. An isolated
pass is reported as ordering/shared-state dependence and never converts the
failed aggregate run into passing evidence.

The next exact-SHA catalog run localized that identity failure to fixture setup:
a PL/pgSQL variable named `scan_id` was ambiguous beside `jobs.scan_id` in an
`INSERT ... SELECT`. Use a role-prefixed name such as `fixture_scan_id` for
synthetic identities and qualify real columns. The source contract rejects the
ambiguous declaration. Do not change production merge/recovery logic when the
phase proves it was never invoked.

The following 26-file catalog replay proved that rename: identity-merge recovery
passed, as did 23 other files. The two new atomic Explore/Community fixtures
then stopped at their first real service-role request lock because the
`SECURITY INVOKER` routines had `EXECUTE` but the hardened public-schema
defaults supplied no corresponding table privilege. Do not convert these
routines to `SECURITY DEFINER` or restore separate Data API mutations. Migration
`20260729044500_grant_atomic_explore_service_privileges.sql` grants only the
service-role operations used by the two transactions. The fixtures assert that
anon and authenticated retain no Community-table writes. Repeat all 27
rollback-only catalog files before any linked `db push`; source-contract success
alone is not relational authorization evidence.

## RevenueCat Identity Operations

RevenueCat App User IDs are case-sensitive, and `GET /v1/subscribers/{id}` is a
get-or-create operation. The legacy lane's database-generated customer ID is the
uppercase Supabase UUID returned by
`internal.canonical_revenuecat_app_user_id(...)`, matching legacy iOS. Stable
mode uses the immutable server-owned ID returned by the additive
`resolve-purchase-principal` route and resolves it before UUID fallback in the
webhook and reconciliation paths. Never repair entitlement drift by editing
`public.users.subscription_tier`; authoritative reconciliation correctly
overwrites it. Provider shell cleanup is a separate, exact operation and never
mutates Supabase.

Migration `20260812144948_introduce_stable_purchase_principals.sql` separates
three authorities: disposable Supabase authentication, a device-capability-
bound StoreKit purchase principal, and account-owned beta/promotion/support
grants. Raw installation capabilities never enter Postgres. Stable customers
receive no account PII attributes, ordinary Auth rotation uses the same provider
ID without receipt sync or customer transfer, and the two private reconciliation
queues remain claim-fenced. The rollout row defaults to `legacy` / `dual_read`;
deploying this source does not authorize a mode change. Returning to `legacy`
stops new adoption but deliberately keeps every active capability on its exact
stable provider ID. Old clients and the unchanged `/transfer-signout-purchases`
contract remain supported through the reviewed rollback window.

Migration `20260816033107_add_stable_purchase_principal_signout_rotations.sql`
replaces the stable lane's client-only sign-out marker with a private protocol-3
reservation. The exact linked permanent source prepares a one-use proof hash and
binding generation before local sign-out; only a different anonymous Auth
identity created after preparation may claim the binding. A prepared rotation
blocks generic resolution and every other binding writer. It also snapshots the
latest two-phase resolver intent, so a completion begun before preparation stays
stale after claim, cancellation, or expiry and cannot overwrite the terminal
binding. Exact claim replay is limited to its recorded destination, and the
restored source alone may cancel. The authorization lasts 30 days. Terminal rows
remain private, retain principal/proof-hash replay evidence, and scrub deleted
Auth references. The migration refuses an already-stable rollout below protocol
3, and its rollout trigger plus owner tool prevent later stable activation
below 3. Land it while `principal_mode = legacy`, deploy protocol-3 Edge/iOS
support, and activate only through the separately authorized exact-plan
workflow. The service-only rotation-health aggregate atomically terminalizes
expired preparations, reports the newly expired count for that health pass, and
returns the remaining prepared count, oldest prepared age, and terminal
throughput. The scheduled RevenueCat/purchase-principal monitor requires that
RPC after deployment. During the additive pre-deploy window, the already-hosted
principal aggregate remains unconditionally required and exposes no
compatibility flag. The schedule calls
`resolve_deployed_health_monitor_modes.ts` before loading Supabase credentials.
During the bounded pre-deploy window it selects `expand-compatible` only when no
qualifying production deploy exists. A qualifying deploy is a successful
`deploy` job on `main`, from an ancestor of the monitor checkout, whose exact
source contains the controlling migration and hosted rotation-health smoke. That
proof selects `required` immediately. A sole `completed/skipped` deploy job is
conclusive nondeployment regardless of why it was skipped: the resolver ignores
that green run and continues to older workflow history. A missing or duplicate
deploy job, an incomplete job, or any other conclusion remains fail-closed.
GitHub API or Git-history ambiguity fails the workflow, and the 2026-09-19 UTC
compatibility deadline selects `required` even if historical Actions evidence is
unavailable. The narrow compatibility mode accepts only the exact named
zero-argument `PGRST202`, records `not_deployed` with a null payload, and leaves
every established backlog check active. Rotation health applies the same
warning/critical age thresholds as the other identity backlogs and warns at 100
prepared rotations or becomes critical at 500 by default.

Forward migration
`20260819194315_repair_stable_signout_rotation_routine_definitions.sql`
reinstalls the reviewed final prepare, claim, and cancel bodies for both fresh
replay and persistent catalogs. It preserves the exact service-only ACLs,
removes the original preparation timestamp ambiguity, and keeps claim/cancel
expiry receipts proof-bound when the aggregate health pass terminalized the row
first. Do not repair an already-recorded catalog by editing or repairing
migration history; deploy the forward migration through the exact-SHA candidate
path.

Migration `20260813040000_add_purchase_identity_rollout_control.sql` adds the
private `purchase_identity_rollout_operations` exact-SHA ledger and the
database-owner-only `apply_purchase_identity_rollout_operation(...)` routine.
Mode changes use `scripts/control_purchase_identity_rollout.ts`: first run a
read-only dry run against the named environment and evidence JSON, review the
generated digest, then—only after **separate explicit authorization** naming the
operation and target—rerun with `--apply`, the exact `--approved-plan-sha256`,
the exact saved dry-run JSON through `--approved-plan-json`, and the matching
environment confirmation. The tool verifies the clean checkout SHA, checked-in
production project reference, live database system identifier, and 24-hour
evidence freshness; external artifact URLs and statuses remain trusted-operator
attestations. Stable principal and account-grant authority are separate
operations; rollbacks point to the one unused enabling operation they reverse.
Candidate and deploy workflows validate this control but never invoke its
mutation path.

The evidence JSON is exact schema version 2. Rotation-specific database
concurrency, device recovery, unrelated-session rejection, entitlement-gate
retention, live-rotation rollback support, required rotation health, and
expiry/count-threshold statuses are mandatory; a generic green database, iOS, or
monitor field does not replace them. Version-1 evidence is rejected.

Stable StoreKit state also persists a signed-event-controlled detached-pass
policy. First adoption requires an exact locked projection match, and a refund
remains revoked through unrelated webhooks and scheduled reconciliation even
when RevenueCat retains the old non-renewing transaction.

The stable migration preserves expand/migrate compatibility with the immediately
previous webhook bundle. Its old `apply_revenuecat_customer_state(...)` and
`schedule_revenuecat_reconciliation(...)` RPCs are not independent writers: they
validate the legacy payload and delegate into the identity ledger and scheduler.
Both share the stable-completion cutover advisory lock before the
principal-before-user row-lock sequence and recheck under lock, so concurrent
stable activation wins before any later legacy state or queue write. The
scheduler preserves the old bundle's verified RevenueCat lookup alias; it must
not replace an alias with the resolved Supabase UUID. Forward migration
`20260813012852_fence_empty_legacy_revenuecat_queue_after_stable_binding.sql`
also removes the ordinary target-UUID queue when a stable binding is created
without durable legacy-provider state. A queue trigger suppresses later
identity-update or scheduler re-enqueue for that evidence-free UUID, preventing
RevenueCat's get-or-create subscriber read from manufacturing a second customer.
Users with a real `legacy_revenuecat_entitlement_state` keep that input and its
periodic reconciliation during the compatibility window. An already-claimed
legacy job may complete its in-flight provider read, but the shared
user-before-queue order ensures that only the binding cleanup or a completed
durable legacy snapshot can win the database transition. All purchase-principal
advisory locks call the exact PostgreSQL `hashtextextended(text,bigint)`
overload with an explicit `0::BIGINT` seed.

The scheduled Ghost-merge health monitor can execute repository code before a
blocked candidate migration reaches production. Its read-only queue comparison
therefore mirrors the helper's immutable `UPPER(uuid::TEXT)` result inline so it
remains compatible with the immediately preceding catalog. Database writers
continue to use the private helper; the monitor fallback is not a second
customer-ID policy.

The subscriber GET returns `200` when the customer exists and `201` when the
request creates it. Both are successful CustomerInfo responses. A RevenueCat
developer account on Pro enables project integrations; it does not grant app
users Pro. Store trials activate through receipts without manual per-customer
RevenueCat approval, while beta access is an explicit finite promotional `pro`
grant. Once authoritative state is projected to Supabase, it includes Field Chat
for the active period.

Legacy-mode explicit linked-account sign-out uses the separate
`transfer-signout-purchases` protocol. The authenticated source prepares a
server-issued hashed capability before local sign-out; one fresh anonymous
destination binds it, iOS synchronizes the App Store receipt under RevenueCat's
**Transfer to new App User ID** behavior, and the server verifies and projects
the prepared StoreKit horizon before the device removes its proof. If a finite
horizon expires while synchronization is pending, the server rechecks the source
and safely completes with the destination's current StoreKit state only after
ruling out a missing renewal. Store purchases follow the signed-out identity.
Promotional/beta access stays on the linked source, and the protocol never moves
profile data or deletes that source. Deploy migration
`20260812011914_add_signout_purchase_handoffs.sql` and the Edge Function before
releasing a client that invokes it. Repository preparation does not authorize
either deployment or a RevenueCat project mutation.

Use the export-only comparison first:

```bash
make audit-revenuecat-customers ARGS='--supabase-users-csv /path/users.csv --revenuecat-customers-csv /path/revenuecat.csv.gz --summary-json /tmp/revenuecat-summary.json --review-csv /tmp/revenuecat-review.csv'
```

The default console and JSON output contain counts only. `--review-csv` is an
explicit identity-bearing local artifact and must be handled accordingly.

After the stable-identity build has stopped creating accidental shells outside
explicit user sign-out, generate an exact cleanup plan from a fresh users
export, full Auth audit, RevenueCat export, and nonempty reviewed protected
cohort:

```bash
make cleanup-revenuecat-shells ARGS='--supabase-users-csv /secure/users.csv --auth-audit-csv /secure/ghost-audit.csv --revenuecat-customers-csv /secure/revenuecat-customers.csv.gz --protected-cohort-csv /secure/protected-cohort.csv --inactive-days 7 --summary-json /tmp/revenuecat-cleanup-plan.json --review-csv /secure/revenuecat-cleanup-review.csv'
```

Dry-run performs zero network requests and prints the exact candidate SHA-256
and count. It protects current canonical Supabase customers by default, all
active Auth identities (Ghost or linked), the reviewed cohort, purchase/promo
history, customer attributes, linked aliases, recent/unknown recency, and
ambiguous rows. Apply must repeat the same inputs and add
`--apply --confirm-delete-empty-revenuecat-shells --approved-plan-sha256 <sha> --confirm-count <count> --project-id <proj...> --results-csv /secure/revenuecat-cleanup-results.csv`.
It revalidates live last-seen state, active entitlements, requires an empty
customer-attribute list, checks complete aliases, and checks the complete V2
subscription, purchase, and customer-event lists before each exact V2 delete. It
never calls the V1 get-or-create subscriber endpoint. A changed or ambiguous
customer is protected. The dedicated V2 key needs Customers read/write,
Subscriptions read, and Purchases read; no broader configuration permissions are
required. Do not use `--include-current-supabase-shells` for
historical-duplicate cleanup. That separate flag can include an inactive
orphaned public profile only when the full audit says `auth_exists=false`; an
active Auth UUID is always protected.

`make grant-beta-pro` is retained only as a dry-run compatibility audit. Its
RevenueCat promotional apply path is permanently retired. New beta, promotion,
and support access uses `make grant-account-access`, backed by
`grant_account_access_entitlements.ts`, and the private Supabase account-grant
ledger. Both tools consume three independent operator artifacts:

- `--cohort-csv`: an exact one-column CSV with header `id`; this is the only
  beta-membership authority;
- `--users-csv`: a `public.users` export used only to report aggregate current
  free/timed-Pro/permanent-Pro projections; and
- `--auth-audit-csv`: the CSV from `make audit-ghost-users ... --snapshot-csv`,
  used to require a live Supabase Auth account for every member and report
  anonymous (`auth_is_anonymous=true`) and linked counts separately.

It canonicalizes and validates the reviewed cohort, reports its SHA-256 digest,
and keeps both the plan and console output identity-free. The retired audit
performs zero network requests and rejects `--apply`. The account-ledger tool
also binds the clean source SHA, live production project/system identity,
approval digest, exact input-artifact hashes, sorted candidate-set digest,
rollout modes, finite expiration, and operation UUID into one canonical dry-run
plan. Apply requires that unchanged plan and an exact environment confirmation;
it atomically records every grant plus one immutable aggregate receipt. A lost
response can replay that receipt, while a reused operation ID with different
inputs fails closed. It never calls RevenueCat or writes account IDs to its
summary artifacts. Apply additionally requires
`MERIAN_ACCOUNT_ACCESS_GRANT_APPLY_CONFIRMATION` to bind the target, source SHA,
operation ID, and approved plan SHA-256 exactly.

```bash
make grant-account-access ARGS='--target production --source-sha <reviewed-40-hex-sha> --operation-id <new-uuid> --approval-sha256 <approval-artifact-sha256> --users-csv /secure/users.csv --cohort-csv /secure/beta-cohort.csv --auth-audit-csv /secure/anonymous-auth-audit.csv --grant-kind beta --expires-at <beta-end-iso8601> --summary-json /tmp/account-grant-plan.json --summary-markdown /tmp/account-grant-plan.md'
```

> **Operation evidence (2026-08-09):** The P1 source defects are repaired and
> beta cleanup is authorized in principle. Do not apply an account grant or
> customer cleanup without the exact current exports/audit, reviewed cohort,
> approved dry-run digest/count, project/expiration, and retained operator
> approval required by the incident and rollout contracts. No source change or
> successful dry run authorizes the production database operation.

The complete authority model, guest-account constraint, supervised cutover, and
exit criteria are in the
[RevenueCat customer identity incident](../../docs/incidents/2026-08-revenuecat-customer-identity-drift.md)
and
[RevenueCat Webhook Release Gate](../../docs/backend-and-data/06-supabase-deployment-runbook.md#revenuecat-webhook-release-gate).

## Edge Functions

Edge Functions are written in TypeScript and run on Deno. They handle logic like
AI inference (`identify-multimodal`), gamification telemetry, public user
profile updates, and Explore feed projections.

- **Configuration**: Every new Edge Function MUST have a `[functions.<name>]`
  entry in `config.toml`. Keep `verify_jwt = true` for routes called only with a
  Supabase user JWT (anonymous sessions also carry user JWTs). Use `false` only
  for deliberately public routes, service-key workers, webhooks, or a documented
  custom in-handler verification policy. A `false` route must enforce that
  replacement boundary in code. CI compares the complete configured-name set
  with the complete discoverable graph-name set; it does not maintain a
  hard-coded function count.
- **Dependencies**: `functions/deno.json` is the reviewed source manifest for
  exact dependency pins, and every deployable function has a generated local
  `deno.json` that points at the shared frozen `functions/dependencies.lock`.
  Runtime imports use those aliases instead of direct `esm.sh`, `deno.land`,
  npm, or JSR specifiers. The whole fleet uses one exact
  `@supabase/supabase-js@2.119.2` graph; `_shared/claimsAuth.ts` remains the
  opt-in authentication policy boundary for cached-JWKS claims verification, not
  a second SDK dependency. Generated configs explicitly retain Deno's one-day
  minimum dependency age; reviewed versions already present in the frozen lock
  install reproducibly, while future unlocked resolutions must age before
  adoption.

### JSON Ingress and Public Error Boundary

All production Edge JSON requests use the bounded primitives in
`functions/_shared/http.ts`; direct `req.json()` and `req.text()` calls are
prohibited. Most routes call `parseJsonBody(...)`. Signed webhooks retain exact
raw bytes through `readRequestBodyWithinLimit(...)`, and media adapters delegate
to `readBoundedJsonBody(...)`. The shared readers accept JSON media types,
validate decimal `Content-Length`, stream through the actual byte ceiling,
reject truncated or overlong bodies and invalid UTF-8, then parse the reviewed
JSON shape. Routes must pick the smallest reviewed class that fits their schema:

| Class      | Ceiling | Typical use                      |
| ---------- | ------: | -------------------------------- |
| `small`    |  16 KiB | IDs, actions, preference updates |
| `standard` |  64 KiB | ordinary structured API payloads |
| `bulk`     |   1 MiB | reviewed bounded batches         |

Media-bearing routes retain explicit larger budgets through
`_shared/mediaBudgets.ts`, whose JSON adapter delegates to the same streaming
reader. The canonical byte accumulator grows geometrically instead of retaining
one object per transport chunk, keeping memory proportional to accepted bytes.
Byte bounds do not replace field-level schema, count, or string-length
validation. Request compression is not part of the contract; clients send
uncompressed JSON so declared and actual sizes can be compared exactly.

`functions/_shared/edgeHandler.ts` assigns a server UUID to every request and
returns it in `X-Request-ID`. Authenticated handlers use `withEdgeHandler`;
public, webhook, and service-authenticated entrypoints register through
`serveEdge` so they cannot bypass the same response boundary. Expected thrown
failures use `PublicHttpError`, and explicit safe response contracts use the
validated `publicErrorResponse(...)` helper. Existing returned `4xx` application
contracts remain supported only for audited validation or caller state; the
boundary validates/adds a stable code and request ID. Arbitrary thrown objects
cannot select an HTTP status or leak a message. Unexpected exceptions become
`500 internal_error`; ordinary returned `5xx` responses keep their status but
receive a generic status-derived public envelope. Keep operational details,
provider responses, schema names, SQL text, and secrets out of public bodies.

Static coverage in `functions/_tests/jsonEndpointSecurityCoverage.test.ts`
prevents unbounded request readers and unwrapped custom entrypoints from
returning to deployable routes, and locks the shared raw-exception sanitization
boundary.

### Outbound Provider Boundary

Production HTTP calls use `functions/_shared/outbound.ts`.
`fetchWithDeadline(...)` combines caller cancellation with a hard timeout;
bounded text and JSON readers reject both declared and streamed oversized
responses before decoding or parsing. Global and injected fetch transports are
not called directly from production modules. Supabase SDK traffic is bounded at
the transport layer as well: privileged clients use a 30-second hard deadline,
authenticated user/claims lookups use 15 seconds, and the single shared Google
GenAI client uses the SDK's 90-second HTTP timeout.

`functions/_tests/outboundDeadlineCoverage.test.ts` enforces this architecture
and inventories the only remaining direct client transports: signed R2 calls in
the reviewed R2 SigV4, inference-media, and export-storage adapters. The legacy
`_shared/aws.ts` filename and `aws4fetch` dependency refer only to R2’s
S3-compatible signing protocol; no Amazon AWS service is used. Each such call
must receive `r2RequestWithDeadline(...)` or the export worker's bounded
`r2Request(...)`.

### Durable Account Deletion Boundary

Migration `20260725030308_durable_account_deletion.sql` establishes durable
deletion intake. Migration `20260725052337_enforce_account_storage_erasure.sql`
completes the private `pending → storage_pending → auth_pending → completed`
state machine. Migration `20260726041109_fence_storage_erasure_claims.sql` makes
that private state machine the sole authority for destructive storage claims.
Migration `20260806203700_durable_apple_provider_revocation.sql` adds a durable
provider substage inside `auth_pending`: a stored Sign in with Apple refresh
token must be successfully revoked and destroyed before Supabase Auth removal.
Migration `20260813053000_add_account_deletion_recovery_capabilities.sql` adds a
private hash-only recovery ledger so termination or a lost intake response
cannot strand local cleanup after the server accepts deletion. `/safe-delete`
persists intent before destructive work, then a five-minute claim-fenced
transaction writes the idempotent storage job, tombstones relational data, and
verifies that the public profile and original scan ownership are gone. Auth
Admin deletion is forbidden until R2 erasure is durably verified.

Migration `20260813142638_prepare_account_deletion_recovery_v2.sql` adds a
non-destructive two-proof preparation before destructive intake. Recovery and
acknowledgement hashes are domain-separated from each other and legacy v1.

Migration `20260725035737_repair_tombstone_profile_seed.sql` is an intentional
no-op compatibility bridge for production run 1461, where the attempted
public-only tombstone profile correctly failed the existing
`public.users.id → auth.users.id` foreign key. The immediately following
`20260725041308_ownerless_account_deletion_tombstones.sql` removes that invalid
sentinel design. Retained scans become ownerless tombstones and a validated
check permits `NULL user_id` only when `is_tombstoned = true`. Migration
`20260731154139_retain_scientific_coordinates_after_account_deletion.sql`
replaces the old clearing routine with the mandatory scientific-retention
contract: exact coordinates/elevation and every other scientific fact are left
unchanged while free-form intervention notes and account context are cleared.
`replay-scan-ingestion` treats that state as terminal and cannot dispatch
another AI request for a deleted account's scan.

Prepared migration `20261005151359_retain_acknowledged_observation_science.sql`
adds an explicit scientific allowlist for enrolled observations only. It
preserves original AI facts and materializes the selected acknowledged
interpretation as a separate, closed scalar `scans.retained_identification`
before private-history cascade. Raw review state, private payloads and media
clear; owner-first locks serialize selection/review/deletion, and detached
enrolled rows are immutable. All gates remain off and no client response
changes.

The complete retained-versus-cleared field boundary, visibility rules, change
procedure, and verification requirements are canonicalized in
[`docs/backend-and-data/17-scientific-observation-retention.md`](../../docs/backend-and-data/17-scientific-observation-retention.md).

The same migration declares the production Auth/profile relationship with
`ON DELETE RESTRICT`, so an Auth Admin call cannot bypass verified relational
cleanup. It also excludes tombstones from the broad anonymous scan-read policy
and prevents the catalog-driven Ghost merge from trying to rewrite the public
profile's own Auth foreign key. Account deletion never creates a synthetic
`auth.users` or `public.users` principal.

The storage job owns five canonical prefixes: durable free and Pro uploads,
staging objects, avatars, and exports. A worker claims no more than four rows
per Edge invocation, deletes at most one 50-key keyset page from one prefix per
claim, persists its cursor, and moves through all prefixes. The invocation
ceiling keeps worst-case provider timeout waves inside the Edge wall-clock
budget. It then waits at least 25 hours—longer than generated export URL
lifetimes—and performs a second complete sweep. Only an empty delayed
verification pass marks storage complete and transactionally wakes the account
job. Listing and deletion have explicit deadlines and bounded response bodies;
claims, progress, and failures are token-fenced and retryable.

The authenticated `register-apple-revocation-token` route captures Apple's
one-use authorization code immediately after iOS installs an Apple session. It
verifies the presented and exchanged identity tokens, requires the same Apple
subject, binds that subject to `auth.identities`, and atomically stores the
refresh token in Supabase Vault with a token-free idempotency receipt. A failed
Vault write triggers immediate compensating revocation, and iOS clears the new
local session if registration cannot be confirmed. On iOS, the provider-neutral
registration service strictly validates the success receipt, its `+Live` adapter
alone owns this route's private DTOs and Function invocation, and
`SupabaseManager` supplies only the surrounding exact-session assembly. The
adapter performs exactly one authenticated Function invocation per service call.
It owns neither retry policy nor asynchronous task state; `OAuthSignInWorkflow`
remains the retry owner.

The supporting iOS auth lifecycle also treats Apple's credential-revoked
notification as a revalidation signal, not authoritative revocation by itself. A
focused live provider owns `getCredentialState`; its provider-neutral retained
coordinator defers across Auth transitions, coalesces overlap, and validates the
captured session, provider-specific Apple identity, and Auth-context generation
after suspension. It preserves an authoritative `.authorized` session and
otherwise clears only the still-matching local session. The retained task keeps
the coordinator weak and captures only the provider across lookup suspension;
owner release does not wait for the callback, and a late result cannot apply.
This client transition never marks the durable server provider stage complete.

The SQL claim itself inner-joins the corresponding private job at
`storage_pending`, requires completed relational cleanup and incomplete storage,
and vetoes any target that still has a live public profile or owned scan. A
historical, orphaned, reset, or manually due `pending_storage_deletions` row is
inert. Worker code must not weaken or replace this database authorization
boundary.

Every retry repeats the idempotent relational cleanup before considering Auth
deletion. After verified storage, a job with a stored Apple credential reads it
only under the active UUID claim, calls Apple's idempotent `/auth/revoke`, then
transactionally destroys the Vault secret before Auth becomes reachable.
Provider failure retains both the credential and Auth identity with bounded
backoff. Apple-linked accounts that predate token capture are marked
`manual_required`; deletion proceeds and the API tells iOS to persist Apple's
manual removal instructions across sign-out and relaunch. That delivery claim
applies only to supporting iOS binaries. Older binaries ignore the new field, so
production promotion remains blocked until a minimum-supported-build control or
independent server-delivered fallback covers them. Cleanup also clears
compatibility media URLs, structured captured-media references, semantic
location and its public label, device locale/time-zone context, free-form notes,
and custom tags from retained tombstones. Exact coordinates, elevation, time,
taxonomy, identification, environmental, quality, and provenance fields are
retained unchanged. An internal insert trigger rejects recreation of
`public.users` while a deletion is active, so Auth metadata synchronization
cannot restore a profile before the terminal Auth step. New upload signing also
fails closed with `409 account_deletion_in_progress`.

Supporting clients generate and verify device-only recovery capability material
before `/safe-delete`; protocol v2 uses independent 256-bit recovery and
acknowledgement proofs plus a non-destructive server preparation. If Auth
disappears before the receipt arrives, `/recover-account-deletion` derives state
from a proof alone and returns no identity. iOS signs out and purges locally
only after a positive receipt or a positive match to an actual committed
capability whose 180-day window elapsed, acknowledges after cleanup, then
read-after-delete verifies proof retirement before clearing its durable marker.
When the native Auth listener observes the accepted-cleanup barrier, it first
clears published Auth, purchase-principal readiness, and its local server-
verified entitlement projection. That client-side invalidation does not mutate
the entitlement ledger or advance server deletion state. Legacy unknown proofs
and ambiguous transport failures remain fenced. A v2 `not_committed` or
genuinely unknown proof retires only the unused intent, then re-adopts the exact
cached unexpired session before reopening account work. The raw proofs are never
stored server-side, logged, or reused as authentication or purchase identity.

`reconcile-account-deletions` is a scheduled service-role worker that resumes
due account and R2 work. It performs one bounded account pass, bounded storage
pages, and—when storage verification completes—a final account pass that can
revoke Apple and remove Auth in the same invocation. Auth `404` /
`user_not_found` is success, transient failures receive database-calculated
backoff, and expired workers cannot finish a newer claim. Terminal jobs clear
their direct user UUID. The worker accepts no target UUID from HTTP. Recovery
hashes remain as permanent idempotency receipts because acknowledgement
responses can be lost; issuance is capped at eight total hashes per job so this
cannot grow without bound per deletion.

Protocol-v2 preparations have a separate 24-hour authority window. A forward
migration records expired recovery and acknowledgement hashes in a private,
identity-free tombstone ledger before pruning them; only still-live preparations
can become 180-day capabilities. Tombstones cannot be reused. A proof that
expired without a commit remains `not_committed`, while a proof retired during a
different device's deletion commit returns the distinct non-authorizing
`account_deletion_recovery_preparation_expired` state.

The checked-in v2 prepare response is represented by the dedicated native
`AccountDeletionPreparationReceipt`; provider disposition remains mandatory only
on accepted deletion and public recovery receipts. The handler and native
DTO/decoder suites consume one identity-free four-field fixture, proving the
checked-in source contract without changing the response. See the
[preparation receipt contract](../../apps/ios/Merian/Core/Network/README.md#preparation-receipt-contract).
Promotion and live deletion verification still require the authorized staging
evidence below.

Production deployment validates the reaper with one authenticated exact
`{"dry_run":true}` request. It returns before creating a client, claiming work,
touching R2, or pruning preparations. The probe proves the handler and
server-key transport only; the scheduled aggregate health monitor remains
authoritative for cron and backlog health.

Migration `20260727001630_monitor_account_deletion_health.sql` adds partial
indexes for active age, retry errors, and expired storage leases plus the
aggregate service-only `get_account_deletion_health()` RPC. It reports queue
depth, phase counts, oldest active/due ages, retry-error and expired-lease
counts, orphaned storage work, and booleans for the cron and its credentials. It
never returns a user UUID or raw error value. Credential readiness uses the same
Vault-first, NULL-only fallback as the reaper, so a blank Vault value cannot be
masked by a legacy app setting. The readiness boolean proves only that the
effective URL and key are nonblank. A post-deploy monitor smoke test validates
the independent health-RPC path; recent successful reaper cron requests validate
the separate URL and key-format-aware credential transport.

Migration `20260727013416_future_proof_server_key_boundaries.sql` gives every
installed database `pg_net` routine and persisted HTTP cron command the same
transport policy as Deno. Callers read the server key from the existing reviewed
Vault slot: an opaque `sb_secret_...` value is sent only as `apikey`, while a
legacy service-role JWT is sent in both `apikey` and Bearer Authorization. The
migration rewrites deployed catalog state transactionally and fails if any
active Bearer-only caller remains. Rotate the Vault value and project key
together; a present but blank Vault row still fails health checks rather than
falling through.

`.github/workflows/account-deletion-health-monitor.yml` queries that RPC every
five minutes together with `get_account_deletion_recovery_health()` and
`get_account_deletion_recovery_preparation_health()`, offset from the database
reaper. It resolves a server API key through the existing Supabase Management
API token, so a missing Vault configuration cannot also disable the alert.
Default warning/critical thresholds are 10/30 minutes for claimable work, 27/36
hours end to end, and 25/100 active jobs. Missing reaper configuration, a
disabled cron, orphaned storage work, or a critical age/backlog breach is
critical; retry errors or expired leases are warnings. Any expired
unacknowledged proof, any expired non-destructive preparation, or more than
eight active proofs for one job is critical, while eight is a warning. Active
preparations participate in the same backlog/age thresholds. The workflow fails
on warning by default and retains JSON and Markdown evidence.

The monitor CLI defaults to `--recovery-health-mode required`. The scheduled
workflow calls `resolve_deployed_health_monitor_modes.ts` before loading
Supabase credentials. During the bounded recovery-ledger pre-deploy window it
selects `expand-compatible` only when no qualifying production deploy exists. A
successful `deploy` job on `main` qualifies only when its SHA is an ancestor of
the monitor checkout and its exact source contains both recovery migrations and
both hosted RPC smokes. That proof selects `required` immediately. GitHub API or
Git-history ambiguity fails the workflow. A sole `completed/skipped` deploy job
is conclusive nondeployment regardless of why it was skipped: the resolver
ignores that green run and continues to older workflow history. A missing or
duplicate deploy job, an incomplete job, or any other conclusion remains
fail-closed. The 2026-09-19 UTC compatibility deadline selects `required`
without depending on retained Actions history. In compatibility mode, only an
exact PostgREST `PGRST202` for either named zero-argument recovery-health RPC is
accepted. The summaries record that aggregate as `not_deployed` with a `null`
payload while established deletion queue, cron, credential, storage, and lease
checks remain active. The monitor never substitutes zero counts, and
authorization, transport, response-shape, or unrelated catalog errors remain
fatal.

Coverage lives in `_shared/appleSignIn_test.ts`,
`register-apple-revocation-token/handler_test.ts`,
`safe-delete/manualRevocationEmail_test.ts`, `safe-delete/protocol_test.ts`,
`safe-delete/db_recovery_test.ts`, `recover-account-deletion/handler_test.ts`,
`_tests/safeDelete.test.ts`, `_tests/accountDeletionCoverage.test.ts`,
`_tests/accountDeletionMigrationContract.test.ts`, and
`_tests/accountDeletionRecoveryConcurrencyDb.test.ts`, and
`tests/account_deletion_security.sql`, with R2 worker coverage in
`functions/safe-delete/storageWorker_test.ts` and monitor policy coverage in
`scripts/monitor_account_deletion_health_test.ts`. Deployment-evidence and hard
deadline promotion coverage lives in
`scripts/resolve_deployed_health_monitor_modes_test.ts`.

The cross-language `accountDeletionCoverage.test.ts` guard reads the native
fresh/recovery deletion coordinators and `AccountDeletionWorkflow` together with
`Core/Security/AccountDeletion`'s recovery-state model, durable phase store, and
capability store. It also reads `AppleOAuthAuthorizationLiveProvider`,
`OAuthProviderSignInCoordinator`, both `AppleOAuthCredentialRegistrationService`
owners, the `SupabaseManager` exact-session assembly, `OAuthSignInCoordinator`,
and `OAuthSignInWorkflow` to pin one-use Apple credential capture and mapping
before authenticated registration, strict receipt handling, sole Function DTO
ownership, exactly one live invocation per service call, no adapter-owned retry
policy, asynchronous task, facade, or alternate transport, fail-closed
provider/transition and Apple-required/Google-forbidden wiring, mutation-aware
recovery, one credential-owned identity-token source, and bounded
same-registration retry. A native ownership move must update every executable
source path and rerun that focused six-test contract.

The complete Apple authorization, provider-stage, legacy fallback, hosted
secret, rotation, rollout, and smoke-test contract is
[`docs/backend-and-data/20-sign-in-with-apple-account-deletion.md`](../../docs/backend-and-data/20-sign-in-with-apple-account-deletion.md).

### Owned Scan Image Recovery Boundary

Cloud media has two layers: Supabase Postgres stores owner/scan/post metadata
and public URLs, while Cloudflare R2 stores the referenced bytes. A surviving
URL does not imply that its object exists.

Migration `20260726041338_repair_owned_scan_image_references.sql` and
`repair-scan-image` restore a missing durable image from a surviving local owner
copy:

- shared authentication derives the user from the JWT and fails closed while
  account deletion is active;
- inspection requires an active scan owned by that user to reference the exact
  canonical source URL;
- R2 `HEAD` distinguishes healthy from missing media before any upload is
  promoted;
- a restored key must be a direct image child of the same user's staging prefix;
- promotion creates a new durable key under the user's current free/Pro prefix;
- one service-only transaction replaces the exact URL in scan arrays, recursive
  captured-media JSON, normalized media assets, and matching owner-post Explore
  snapshots; and
- a lost atomic-write response is reconciled from exact owner source and
  replacement references before cleanup.

The promoted replacement is deleted only after the database returned a rejection
and owner evidence proves the source still referenced and the replacement
unreferenced. Any lost response, unreadable owner state, concurrent repair, or
contradictory topology preserves the object and returns retryable
`scan_image_repair_persistence_unknown`; deleting it could break a repair that
committed.

The endpoint returns `healthy`, `missing`, or `not_referenced` for inspection
and `healthy` or `repaired` for a repair request. It is not a general media
replacement API and cannot select a target user from HTTP.

Coverage lives in `functions/repair-scan-image/worker_test.ts`,
`functions/repair-scan-image/validation_test.ts`,
`_tests/migrationMediaContract.test.ts`, `tests/scan_image_repair_security.sql`,
and the iOS `ScanImageCloudEndpointTests`, `LocalImageLoaderTests`,
`CloudScanImageRepairActorTests`, and `ImageLoadingArchitectureTests` suites.
Operational deployment and incident exit criteria are in
[`docs/backend-and-data/06-supabase-deployment-runbook.md`](../../docs/backend-and-data/06-supabase-deployment-runbook.md)
and the
[July 2026 incident report](../../docs/incidents/2026-07-account-scoped-r2-image-loss.md).

### Explore Media Health and Reversible Quarantine

Migrations `20260726144647`, `20260726144754`, `20260726174555`, and
`20260729120000` preserve published posts when primary media is unexpectedly
absent and keep author profile count/preview/grid and owner share-state
visibility aligned:

- `reconcile-explore-media-health` leases bounded active rows and performs
  signed direct R2-origin `HEAD` with required, bucket-scoped read-only
  `R2_READ_ACCESS_KEY_ID` / `R2_READ_SECRET_ACCESS_KEY`;
- one primary `404` is only suspected; a second at least five minutes later
  confirms missing;
- confirmed-missing items are omitted, while an all-missing post becomes system
  `quarantined` without changing author or moderation state;
- `get-explore-media-incidents` returns only the verified owner's active
  recovery queue in the canonical `{"data":[...]}` envelope; corrected iOS
  clients also accept the exact legacy direct array during rollout and reject
  all other successful-response shapes;
- optional `ingest-r2-media-events` batches make rows due under
  `R2_EVENT_WEBHOOK_SECRET` but never confirm state;
- owner repair atomically resets item health and restores ordinary projection;
- `get_scan_explore_share_state` preserves repairable owner publication identity
  but reports quarantined or moderated posts as not feed-visible; and
- one incident push/in-app row is replaced by an in-app-only restore row after
  full recovery.

`get_owned_explore_publication_summary(self_id)` gives only the authenticated
owner separate preserved-publication, canonical-visible, and recovery totals.
`get_explore_publication_health_summary()` is service-only and reports aggregate
affected-author/post/item scope without identities or object keys. The deploy
workflow calls the latter after function smoke tests.

The private continuity ledger preserves health across the existing DELETE+INSERT
snapshot refresh. The worker never deletes R2 objects, posts, likes, or
comments.

Coverage lives in `functions/reconcile-explore-media-health/worker_test.ts`,
`functions/ingest-r2-media-events/validation_test.ts`,
`_tests/exploreMediaQuarantineMigrationContract.test.ts`,
`tests/explore_media_quarantine_security.sql`, and
`tests/scan_image_repair_security.sql`.

The canonical product, architecture, API, security, monitoring, and deployment
contract is
[Explore Media Health and Quarantine](../../docs/backend-and-data/12-explore-media-health-and-quarantine.md).

### Community Identify Activity Boundary

Migration `20260731050009_add_community_identification_activity.sql` adds an
internal service-only projection for the Activity summary below Identify
Requests.
`20260731063804_index_community_identification_activity_actor_user_fk.sql` adds
the actor `user_id` reverse index required for bounded foreign-key enforcement
during account deletion and identity maintenance. The projection groups adjacent
suggestions on one request generation at an inclusive 60-minute boundary, stores
normalized actor IDs/counts without names, folds submission-caused consensus
metadata into the burst, and preserves standalone consensus changes plus
immutable resolution milestones. Backfill includes only each request's current
`requested_at` generation.

`get-community-identification-activity` requires a user JWT through
`withEdgeHandler` and calls `get_community_identification_activity(...)` with a
service-role client. The internal tables have RLS enabled; table and RPC access
is revoked from `PUBLIC`, `anon`, and `authenticated`. Every read reapplies
request ownership scope/group filters, withdrawal, unshare, moderation,
shadowban, blocking, tombstone, media quarantine, and usable-media rules.
Visible actors are attributed by `public_username` at read time rather than by
profile/display name. Migration
`20260801145720_use_usernames_for_community_identification_activity.sql` owns
that read-RPC behavior. This feed never reads or changes Explore notification
unread state.

The route-local request/response, grouping, security, tests, and compatibility
deployment contract is in
[`functions/get-community-identification-activity/README.md`](functions/get-community-identification-activity/README.md).

### Darwin Core Export Boundary

Migration `20260728133835_disable_dwca_exports_for_launch.sql` is the current
production posture: a private, no-API-grant singleton defaults DwC-A off. A
BEFORE INSERT trigger rejects old bundles and unexpected service-role inserts;
the authenticated route uses
`request_dwca_export_job(user_id, scope, precision)` to hold a shared lock on
the release singleton and serialize the rolling 24-hour account window plus
insertion in one transaction. Reviewed state changes take the conflicting row
lock, so intake commits before the change or observes the new state. The
continuation cron is unscheduled, every pending/processing job becomes terminal
`feature_disabled`, download grants are revoked, and known final archives are
durably queued for deletion. `reconcile-dwca-archive-cleanup` and its
independent monitor remain active. Re-enable through a reviewed forward
migration only after the separate export release gate passes; changing the iOS
flag alone is never sufficient.

Migration `20260724230849_harden_dwca_export_jobs.sql` makes the database queue
authoritative. API roles cannot insert jobs directly, and the hardened worker
consumes only the webhook `job_id`. Deprecated canonical row hints exist only
for jobs created inside a private two-hour migration-before-bundle cohort; after
that deadline new webhook bodies contain `job_id` only and direct unclaimed
processing is rejected. Service-only definer RPCs atomically claim the row under
a private two-minute initial UUID lease, return immutable
user/scope/precision/key-version state, and fence renewal, staging, completion,
and failure to the current unexpired token. Long archive assembly renews the
same token before expiry. All routines have empty search paths, explicit
allowlist entries, and no public/authenticated execution.

Migration `20260725052339_bound_dwca_export_work.sql` makes generation resumable
and enforces canonical per-job limits of 5,000 CSV rows and an 8 MiB archive,
with hard schema ceilings of 20,000 rows and 16 MiB. Public callers can queue
only personal exports; global exports require a reviewed internal administrative
workflow.

Ordered migrations `20260725175312_bound_dwca_export_source_bytes.sql` and
`20260725180321_validate_dwca_export_source_bounds.sql` bound the source before
it reaches an Edge isolate. The first transaction installs new-write checks and
releases its `ALTER TABLE` lock; the second validates legacy rows before
activating reads. Scan rows may contain at most 24 exportable image URLs of
4,096 UTF-8 bytes each and 10 ecological interactions of 2,048 bytes each;
selected taxonomy fields are finite too. The service-only
`get_dwca_export_scan_batch(...)` RPC validates the active claim and canonical
cursor, then caps each keyset response at 100 scans and 256 KiB of serialized
source payload.

Migration
`20260727233841_add_public_web_explore_boundary_and_immutable_dwca_rows.sql`
upgrades the creation-time source snapshot to version 2. Forward migration
`20260728001723_repair_dwca_privacy_visibility_and_snapshot_work.sql` keeps the
same creation-statement MVCC boundary while streaming occurrence and multimedia
JSON DTOs one at a time into private `internal.export_job_source_rows`, records
their exact aggregate UTF-8 bytes in `internal.export_job_source_state`, and
rejects a source that exceeds four times the job archive budget (hard-capped at
64 MiB). Both CSV phases traverse those same immutable DTOs, so a later scan or
edit cannot mix taxonomy, media, or privacy revisions. Confirmed species
identity is authoritative; the original AI `species_id` remains audit history.
Exact GPS keys are retained only by an opted-in, snapshot-unprotected personal
job; global and non-precise personal DTOs omit them before persistence.

Snapshot construction first counts only UUIDs to the row lookahead, then uses a
parameterized lateral cursor to project, measure, and persist one DTO at a time.
It stops at the first per-row or aggregate violation and removes partial rows,
so the source ceiling also bounds JSON DTO memory and temporary-sort
amplification during rejection.

A full-member scope-aware eligibility fence covers deletion, tombstoning,
owner/live/ecology changes, global geoprivacy changes, taxonomy identity
changes, and protected-species coordinate-policy changes. Durable invalidation
triggers mark affected nonterminal jobs. A second monotonic trigger path fences
every affected unpurged snapshot without trusting a concurrently changing job
status, revokes any already-present grant, and enqueues the current archive. The
worker checks every member before assembly, before and after recipient lookup,
and before email; staging and completion repeat the check transactionally. A
mismatch becomes terminal `source_snapshot_changed`, revokes any application
capability, and durably enqueues the uploaded/staged object for deletion.
Processing jobs retain the opaque capability only in private work state; the
owner-visible application URL and completed status appear atomically after the
final fence. Failed snapshots purge immediately; completed snapshots remain only
until grant cleanup. If a revocation commits while Resend is already accepting
the request, completion still fails; the email can exist, but its capability is
revoked rather than publishing storage authority. Exact-SHA deployment evidence
is tracked in the
[release assurance record](../../docs/backend-and-data/14-dwca-and-public-web-release-hold-2026-07-27.md).

When the release gate is enabled, `functions/export-dwca` executes one short
durable phase at a time—occurrence page, multimedia page, assembly, or
delivery—but a scheduled invocation now deadline-drains several phases
sequentially. An explicit insertion webhook attempts only its canonical job once
and returns, which bounds insert-burst fan-out. Empty-body cron wake-ups request
five-job oldest-due waves until a 40-second soft cutoff or a 40-step hard
ceiling. Successful work is requeued behind older due jobs; failed/contended
jobs are not retried in a hot loop. The two data phases use row-and-byte-aware
keyset reads over immutable job DTO rows and a narrow live privacy-revocation
fence. A fixed 512 KiB encoder appends one CSV row at a time, so page strings
and media rows are never expanded into an unbounded intermediate array. Each
page becomes a claim-token-fenced R2 CSV chunk and is committed to a durable
manifest with its cursor and cumulative budgets and unsigned CRC-32 in one
transaction. A late expired worker can neither overwrite the replacement
worker's chunk nor add it to the manifest.

Migration `20260726230837_scale_dwca_export_continuations.sql` adds an
outstanding-job partial index, the service-only aggregate
`get_dwca_export_queue_health()` RPC, and response-timeout headroom for the
minute pg_net wake-up. Dispatcher logs and the five-minute
`dwca-export-health-monitor.yml` automation alert on oldest due age, backlog
depth, and expired claims without exposing user IDs or private queue rows. The
monitor now also reads archive-cleanup health independently of the database
worker, detecting absent cron/Vault configuration and stuck deletion leases. An
unreadable aggregate never becomes a zero-count result. The monitor fails
closed, writes a bounded artifact with health payloads `null`, and emits only a
stable error code/component. Persistent `PGRST202` maps to
`catalog_contract_missing`; forward migration
`20260728144336_reload_postgrest_after_health_routines.sql` explicitly requests
a PostgREST schema reload after the routines are installed.

Assembly lazily reads manifest chunks into a streaming ZIP32 writer and bounded
R2 multipart upload; neither complete SQL results nor a complete CSV/ZIP is
buffered. Ordered chunk CRCs are composed algebraically during assembly, so the
final Edge invocation does not run a JavaScript checksum loop over every archive
byte. Emitted entry lengths must still exactly match the durable manifest, and
ZIP readers validate the composed CRC against extracted content. R2
create/complete XML and Resend replies are byte-capped; multipart completion
rejects an embedded S3 `<Error>` even under HTTP 200. Final archive keys also
include the claim UUID. Staged archives are reused after lease recovery, and
Resend delivery uses one job-scoped idempotency key.

Migration `20260728035237_harden_dwca_downloads_and_scan_finalization.sql`
replaces one-day direct R2 URLs with random application capabilities.
`download-dwca` applies a distributed IP-hash rate limit and rechecks the entire
immutable source fence on every click before issuing a no-store, read-only R2
signature valid for at most 30 seconds. Expired/revoked/terminal/legacy archives
enter a leased deletion outbox. `reconcile-dwca-archive-cleanup` deadline-drains
it every five minutes, retries provider failures, purges retained completed
snapshots after exact-current deletion, and emits aggregate
oldest-due/backlog/expired-lease health. Cleanup completion compares the leased
object key with the job's current attempt key, so an older cleanup generation
cannot revoke a replacement grant or purge active source state. Deterministic
Resend 4xx rejection is terminal; ambiguous or transient provider, storage, and
database failures remain retryable.

Every transition touching both the canonical job and source/grant/cleanup state
takes the job row `FOR UPDATE`, then a transaction-scoped per-job advisory lock,
then child rows. The migration retires the earlier source-state-first
invalidation triggers before installing the parent-first replacements; leaving
both active would invert delivery lock order. `TRUNCATE` is the deliberate
exception: because PostgreSQL has already taken `ACCESS EXCLUSIVE` on the source
table, its statement trigger performs only a monotonic source-state
invalidation. Download authorization fails closed immediately after commit; the
cleanup claimant then discovers the invalidated state and performs grant
revocation/archive enqueue under the canonical parent-first lock. Partial
indexes cover revoked grants and invalidated source states so this recovery path
does not degrade into an unbounded catalog scan.

Scan-ingestion completion is also enforced in the catalog.
`enforce_scan_ingestion_completion_fence` accepts a transition to `complete`
only when the atomic recovery/finalization transaction publishes the exact
owner-and-scan fence. Completed status and scan identity cannot be rewritten.
The sole owner-transition exception is the atomic ghost-profile merge, bound to
its exact `internal.ai_usage_reparenting`, source, and target transaction-local
markers; a generic service-key update cannot use the exception.

Canonical media completeness follows the app-facing media projection, not every
compatibility URL. `image_storage_urls` may retain five sampled inference frames
per video, but `refresh_scan_visual_media_assets` intentionally creates one
playback row and no standalone image rows for those frames. Forward migration
`20260729012153_fix_video_scan_canonical_finalization.sql` installs private
`internal.scan_canonical_media_projection_complete(scan_id)` and
`internal.scan_media_reference_is_video_inference_frame(scan_id, user_id, url)`
and rewires only the two exact contradictory finalizer blocks. Structured
`captured_media` wins when it contains a valid visual timeline; legacy rows use
standalone image count `images - (videos × 5)`, plus every playback video and
standalone audio. The second validator requires exact owner/job evidence, a
positive declared frame count, agreement between projected and
endpoint-normalized standalone-image counts, exact agreement between the
complete classified-frame set and the declared frame count, compatibility-array
membership, and exclusion from the canonical image set before a promoted image
capture can omit a ready display row. Native `identify-multimodal` jobs already
declare standalone `image_count`; compatibility jobs declare all inference
images, so the validator subtracts their separately validated frame count.
Unknown endpoint or malformed count contracts fail closed. The projection
validator also requires its image and video counts to equal the job's normalized
standalone-image and validated playback-video counts. Finalization still
requires exact scan/owner/kind/URL ready rows after refresh and retains all
storage-manifest checks, captured-promotion proof for every non-frame item,
completion fencing, and complete-last updates. Do not “fix” video scans by
hydrating inference frames as display images or by skipping image checks for all
mixed media.

Initial Explore publication has a matching catalog boundary. Forward migration
`20260729024157_atomic_explore_scan_publication.sql` installs
`public.publish_scan_to_explore_atomically(...)` as a service-role-only
`SECURITY INVOKER` RPC. After restoration, thumbnail generation, and audio
moderation, `share-scan-to-explore` calls that one final mutation. It locks and
revalidates the exact owner scan, checks every bounded media URL against the
scan's durable arrays, and upserts post metadata while replacing media,
hashtags, and resolved-community publication state in one transaction. An
omitted privacy default is resolved from the locked scan rather than a stale
Edge read. Any late constraint or trigger failure restores the prior complete
snapshot; the Edge route contains no separate table-mutation fallback.

Forward migration `20260729033000_atomic_community_identification_requests.sql`
applies the same boundary to Ask the Community. After taxonomy and moderation
preparation, `request-community-identification` makes one final RPC call that
commits the post/media snapshot and hidden `needs_id` request together.
Reopening withdrawn state clears stale publication and consensus generations
while retaining withdrawn vote history. A post trigger rechecks `needs_id` at
the actual `shared_at` update, closing the concurrent explicit-share race.

Forward migration `20260729044500_grant_atomic_explore_service_privileges.sql`
supplies the explicit table allowlist required by both `SECURITY INVOKER` RPCs
under the deny-by-default public-schema ACLs. It grants `service_role` only the
operation classes exercised by owner locking, snapshot replacement, request
creation, location projection, taxonomy validation, and withdrawn-request
consensus cleanup. It grants no browser-facing write, broad `ALL`, destructive
schema capability, or sequence access.

The export route's resource contract follows the current
[hosted Edge Function limits](https://supabase.com/docs/guides/functions/limits)
but does not consume the published CPU ceiling as a work budget. Keep
preparation bounded to one source page/chunk and assembly free of archive-sized
JavaScript loops. Validate maximum-shape exports against hosted function metrics
and 546/`CPU Time exceeded` logs before changing database or worker ceilings;
see `functions/export-dwca/README.md` and the deployment runbook for the
versioned limit note and release procedure.

Global attribution requires versioned `DWCA_PSEUDONYM_HMAC_KEY_V{n}` secrets.
Version 1 is required Base64 decoding to at least 32 random bytes, sourced from
GitHub `Production`, and has no fallback to a JWT/service credential or literal
salt. See the function README and deployment runbook before provisioning or
rotating a key.

Regression coverage lives in `functions/_tests/dwcaLaunchGateCoverage.test.ts`,
`functions/_tests/exportDwcaSecurityCoverage.test.ts`,
`functions/_tests/exportDwcaMigrationContract.test.ts`, the route-local export
tests, `tests/export_dwca_security.sql`, and
`tests/export_dwca_snapshot_security.sql`, plus
`tests/dwca_export_launch_gate_security.sql`,
`tests/dwca_export_queue_security.sql` and
`tests/dwca_download_and_scan_finalization_security.sql`. The latter migration
contract also keeps those disposable-catalog fixtures on the current
parent-first privacy trigger routines, requires explicit enum casts at
scan-recovery writes, and prevents reuse of a UUID after the fixture creates a
durable deletion tombstone.

### Public Web Explore Boundary

The public Next.js application does not execute native Explore RPCs with an
anonymous browser key and cannot provide a synthetic viewer ID. Migration
`20260727233841_add_public_web_explore_boundary_and_immutable_dwca_rows.sql`
adds two fixed-anonymous projections:

- `get_public_web_explore_posts(target_post_id, max_limit)`
- `get_public_web_explore_post_detail(target_post_id)`

Both routines have empty search paths and service-role caller checks and are
revoked from `PUBLIC`, `anon`, and `authenticated`. Only the server-rendered web
helper may invoke them with the validated current or legacy server key. The card
routine reuses `explore_projected_post_cards(NULL)`, forces engagement counts to
zero, and forces all viewer/ownership flags to false. Forward migration
`20260728001723_repair_dwca_privacy_visibility_and_snapshot_work.sql` makes the
detail routine independently inner-join that canonical card projection and adds
`get_public_web_explore_post_page(target_post_id)`, which returns card plus
detail from one statement/MVCC snapshot. The web helper uses the combined
routine. No routine widens grants on Explore, scan, user, or taxonomy source
relations.

`functions/_tests/publicWebExploreMigrationContract.test.ts`,
`functions/_tests/publicWebExploreCoverage.test.ts`,
`tests/public_web_explore_security.sql`, the web source-boundary test, and the
production deploy smoke prove that browser roles are denied and that the server
credential can obtain the tested visible projection. Database coverage also
proves direct detail and atomic page reads return no row after canonical
moderation exclusion. The complete production negative-state matrix and
exact-SHA evidence are tracked in the
[release assurance record](../../docs/backend-and-data/14-dwca-and-public-web-release-hold-2026-07-27.md).

The additive `20261113222833_public_web_explore_pagination.sql` migration adds
`get_public_web_explore_posts_page(integer,timestamptz,uuid)` for the public
Explore canvas. It keeps the canonical anonymous projection, paired keyset
cursor, limit 1–48 plus one lookahead row, service-role guard and
exact-signature allowlist. Existing post/detail/page readers are unchanged. The
catalog `tests/public_web_explore_pagination.sql` covers role denial, tied
timestamps, lookahead, end-of-feed and withdrawn/moderated posts. Deploy the
reviewed migration before the corresponding web bundle; preparation is not
deployment.

### Public Web Waitlist Boundary

Migration `20260724192124_harden_json_endpoints_and_waitlist.sql` revokes direct
API and service-role table access to `public.beta_waitlist_signups`, adds
new-row email/source/user-agent constraints, and creates the RLS-protected
`internal.beta_waitlist_rate_counters` table. The only write path is
`submit_beta_waitlist_signup(...)`, an empty-search-path, service-role-only
definer RPC with an explicit privileged-routine allowlist entry.

The Next.js route derives a daily, purpose-separated IP HMAC and calls
`claim_beta_waitlist_challenge_attempt(...)` before any Cloudflare request.
PostgreSQL permits at most 20 challenge checks per IP/10 minutes and 100/day.
The route validates its trusted-IP, HMAC, hostname, and Turnstile-secret
configuration before claiming a counter. Expired counter pruning is capped,
indexed, and uses `FOR UPDATE SKIP LOCKED` so concurrent public requests do not
wait on the same maintenance rows. After Turnstile succeeds, the insertion RPC
applies the tighter verified limits of 5 attempts per IP/10 minutes, 20 per
IP/day, and 2,000 new unique rows globally/day. Duplicate emails consume a
verified IP attempt but not global growth. Raw IPs and CAPTCHA tokens never
reach PostgreSQL.

Static migration coverage lives in
`functions/_tests/jsonEndpointSecurityMigrationContract.test.ts`; executable
ACL, constraint, uniqueness, and rate-limit coverage lives in
`tests/waitlist_security.sql`. Deploy the migration before enabling the secured
web form and follow the production rollout in the Supabase deployment runbook.

### Critical Scan Ingestion Reliability Boundary

All current scan-producing routes—`identify-multimodal`, `identify`,
`identify-describe`, and `audio-spec`—share one durable contract. They:

1. validate the authenticated owner and establish a valid Auth-backed public
   profile through service-only `ensure_scan_user_profile(uuid)`;
2. atomically establish `scan_ingestion_jobs` plus a sanitized
   `scan_ingestion_intents` row before provider dispatch;
3. commit the database quota reservation immediately before the provider call;
4. await moderation, required media promotion, primary species state,
   duplicate-safe scan insertion, and exact-owner read-back; and
5. synchronously invoke and await the database finalizer that proves every
   claimed key disposition and canonical ready media representation before it
   writes completion last.

Only analytics and optional enrichment may continue in Edge background work.
Provider success without an owned durable scan is a retryable failure, never an
HTTP success.

All four producers derive their routing profile from the complete normalized
input before quota admission. A private catalog selects the provider and its
recipient permission, independently of user preference; every current row still
selects Gemini. Missing routes and denied permission roll back quota/holds. See
the
[routing contract](../../docs/rfcs/identification-provider-input-routing-2026-09-26.md).

All four producers also save immutable, content-free identification
configuration with new scan rows. The same transaction copies it into the exact
ingestion job for server-authorized recovery. Historical missing configuration
stays unknown; client recovery JSON cannot supply it. This does not change
Identify responses, Gemini routing or confidence scores. See the
[provenance contract](../../docs/rfcs/identification-provider-result-provenance-2026-09-26.md).

Ordinary producer-owned `failed_retryable` transitions obtain their deadline
from `functions/_shared/scanIngestionRetry.ts`. The helper returns a
deterministic 30-second value for `identify-multimodal` and for the
compatibility ingestion path shared by `identify`, `identify-describe`, and
`audio-spec`. Explicit server-directed retry values remain separate and
authoritative. This timing policy changes no request/response shape, ledger
schema, lease, replay cadence, or stored historical deadline.

A fresh, provider-owning `identify-multimodal` invocation requires successful
completion-last finalization before its initial HTTP 200. If that finalizer
fails after owner-row commit, the invocation returns retryable 503. A later
same-UUID request may return `X-Merian-Idempotent-Replay: reconstructed` from
the exact owner row while the ledger remains retryable; that replay performs no
second provider call and canonical reconciliation still uses the completion-last
finalizer.

A compatibility producer has an additional narrower immediate fallback only
after its exact owner scan row was inserted and reread: if finalization or
bookkeeping then fails, it may return the already validated response while
leaving the ledger `failed_retryable` for same-UUID canonical reconciliation. No
producer returns success without the owner row, and required insertion never
continues in `EdgeRuntime.waitUntil`.

Foreground inline images carry no staged source keys. A historical filename hint
sent beside inline bytes is not an uploaded object and is excluded from
job/intent manifests, owner checks, promotion, capture-asset updates, and
finalization. Real offline image/audio/video sources must retain their exact
server-issued staging keys and upload sessions.

Audio signing is purpose-aware. An ordinary inference upload must be named
`.wav` with `audio/wav`; `.m4a` with `audio/mp4` is accepted only for exact
`scan_share_restore` playback recovery. The signer validates declared size,
kind, extension, MIME type, owner path, and purpose, but it does not claim to
identify the file body. `identify-multimodal` separately validates the raw
request transport, fetches or decodes every bounded clip, requires a RIFF/WAVE
container, and runs the complete shared WAV parser before invoking the provider.
Malformed WAV returns `invalid_audio_content`; a non-WAV container returns
`unsupported_audio_codec`. Either error rejects the whole mixed-media request,
so audio cannot be silently discarded or promoted under a misleading suffix.

Historical inline completion recovery keeps its public service-only wrapper. Its
ledger, durable-media, and staged-asset checks live in three bounded `internal`
`SECURITY INVOKER` helpers with an empty search path and execution revoked from
all API roles, including `service_role`. They are not callable recovery APIs and
must not receive grants; the wrapper alone holds the required locks, rewrites
the exact ledgers, and invokes canonical finalization.

`functions/_shared/scanPersistence.ts` classifies every scan write using bounded
exact-owner read-back. A returned rejection plus proven owner-row absence may
authorize pre-insert rollback. A lost response, unreadable owner row,
success-without-visible-row anomaly, or contradictory topology is outcome
unknown: quota, lifecycle rows, and promoted objects are preserved for same-UUID
replay and reconciliation.

Scan signing registration is idempotent per authenticated owner, client scan
UUID, and deterministic object key. Requested media subsets compose with
existing unrequested rows for the same scan; their active staged/processing set
remains capped at six. Historical promoted rows remain audit evidence and do not
consume a later restore budget. A partial unique index serializes identical
active keys, while an owner-advisory-locked trigger enforces the staged-row cap
across concurrent disjoint-key requests. Completed ingestion rejects ordinary
signing. Only an exact `scan_share_restore` request with deterministic
scan/category identity may register repair media for a completed job. A fresh
unrestricted scan lookup must confirm an active authenticated-owner row or prove
the row absent for the later guarded reconstruction; any tombstoned or foreign
row fails closed. A failed-terminal job additionally requires exact
`replay_exhausted`, or exact `media_reconciliation_abandoned` with its matching
composite service proof: a post-result dead letter no earlier than the latest
charged normal/server-replay attempt, producer-generation-appropriate evidence,
no active reservation or invalid timestamp lineage, and no moderation-rejected
or moderation-pipeline-failed capture lifecycle row. Policy, later-policy, and
unproven abandonment remain closed. Do not remove failed
`superseded_staging_registration` rows: they are historical audit evidence used
by the narrow recovery contract.

The twelve joined incident migrations and the ten affected Edge Functions are
one ordered release unit. The last migration is
`20260729200000_harden_media_abandoned_scan_recovery_proof.sql`; both
media-abandonment files are separate migration-file transactions, even inside
one `supabase db push`. Before either can run, the production workflow
predeploys exact-SHA fail-closed `generate-upload-urls`, `check-scan-status`,
and `share-scan-to-explore` consumers. They require the final proof RPC only
when legacy repair is requested, so a missing or stale boundary returns
retryable `503` before signing or publication. Both migrations then land before
the structured Identify producer and final signer/status/share bundle
deployment. The final migration records its private legacy cutoff before that
producer, so an old producer in the gap remains fail-closed for automatic
recovery. Do not selectively deploy only the multimodal route, because older app
builds still use compatibility producers. The production batch helper extracts
selected members of that unit from the graph plan, deploys them in compatibility
order before unrelated parallel batches, and stops on the first exhausted
ordered deployment. The normative joined state, recovery, security, deployment,
monitoring, and test contract is
[`docs/backend-and-data/16-scan-ingestion-reliability-and-recovery.md`](../../docs/backend-and-data/16-scan-ingestion-reliability-and-recovery.md).

### Identification Latency Contract

`identify-multimodal` remains the single production inference request for a
scan. Free uses `gemini-2.5-flash`; Pro uses `gemini-2.5-pro`. Latency changes
must not alter prompts, response schema, thinking budgets, media resolution,
output-token limits, or the one-`generateContent`-call invariant.

The latency-sensitive path uses cached ES256 JWKS verification through
`auth.getClaims`, injected only by the two latency-sensitive routes so unrelated
functions retain their existing `getUser` behavior; `begin_scan_ingestion` for
atomic pre-Gemini setup; and `hydrate_identification_dictionary` for post-Gemini
cache hydration. Moderation, required media promotion, primary external
cache-miss species resolution, duplicate-safe scan creation, and owner-scoped
read-back complete before HTTP success. One per-scan-locked finalization routine
verifies every claimed staging-key disposition and ready canonical
image/video/audio row before marking the ingestion ledger complete last. Every
current scan-producing route, including compatibility identify/audio/describe,
uses the same atomic setup before provider dispatch. The rolling-deployment
claim routine and owner-row recovery serialize on that same per-scan transaction
lock. Setup errors or malformed RPC output fail closed and refund unused quota;
there is no split-write fallback. Compatibility routes also use the shared
finalization routine. A failed finalization becomes durable retryable work; only
a compatibility invocation whose exact owner row already committed may still
return its validated owner-row response. The strict multimodal route returns
retryable 503 to that fresh invocation; a later same-UUID request may return a
marked reconstructed replay from the exact owner row while repair remains
retryable, with no second provider dispatch. Inference-only storage deletion
must receive R2 2xx or idempotent 404 before completion. Analytics, group tags,
and candidate enrichment remain optional Edge background tasks.
`/update-scan-context` applies or stages late owner weather/location fields
without rerunning inference. See the function-local READMEs and
`docs/system-architecture/04-ai-engineering.md` for the full contract.

Migration `20260728220000_persist_idempotent_scan_responses.sql` extends that
same finalization transaction with the validated Identify success envelope.
Every scan-producing route checks for a stored completion or an exact
reconstructible owner row before resolving staged media or reserving quota. A
retry after a lost HTTP response therefore returns `200` with
`X-Merian-Idempotent-Replay: stored|reconstructed` and never dispatches Gemini
again. Reconstruction covers both older completed rows from before response
persistence and exact durable owner rows whose canonical ledger is still
retryable. A duplicate that arrives before the original invocation creates that
row coalesces for at most 70 seconds, within the iOS 90-second request bound.

The response-aware finalization RPC is `SECURITY DEFINER` but deny-by-default:
the migration revokes every API role, grants only `service_role`, requires
`internal.require_service_role()` in the body, and registers the exact signature
in `internal.privileged_routine_grants`. The disposable catalog must reject any
grant/allowlist drift before production `db push`.

For older/interrupted missing rows, `_shared/scanRecovery.ts` delegates to one
atomic service-only non-media compatibility repair used only by single status
and Explore share requests. It shares the claim's advisory lock, writes the scan
and completed recovery ledger in one transaction, defers every active or unknown
state, and permits recovery from explicit `replay_exhausted`, or exact
`media_reconciliation_abandoned` with matching composite
dead-letter/quota/media-lifecycle proof. A reserved attempt, dead letter older
than the latest charged attempt, invalid terminal timestamps, moderation
rejection/pipeline failure, or unproven abandonment remains deferred.
Pre-rollout unstructured evidence must belong to the immutable exact
dead-letter-ID snapshot captured by the migration, precede the private database
cutoff, and satisfy a narrow first-normal-attempt rule. The ID snapshot prevents
a DDL-blocked producer insert from gaining legacy authority through an earlier
transaction-start timestamp. Post-rollout evidence binds the exact quota IDs and
completed safety evaluation. A bounded service-only proof RPC supplies the same
decision to restore signing, and both RPC signatures are recorded in the
privileged-routine grant ledger. Every exact failed/committed normal and replay
reservation remains exempt from ordinary quota pruning while the terminal job is
unresolved; refunded and unrelated terminal states retain normal retention. The
pruner conditionally casts legacy text scan IDs only after an in-expression
UUID-shape guard, so malformed historical rows cannot abort hourly cleanup.
Media remains accepted only through separate owner-scoped staging keys.

Owner deletion takes the same generation lock first. `/delete-scan` commits an
`internal.scan_deletion_tombstones` row before touching R2, terminal-marks
noncomplete ingestion, then removes the canonical row only after every storage
delete is confirmed. The private tombstone remains after completion, and claim,
scan mutation, finalization, replay, and recovery all reject that UUID. The
client's persistent `PendingCloudDeletionTask` can safely resume a lost response
without allowing cross-device resurrection. `reconcile-scan-deletions` is the
independent server completion path: every five minutes it deadline-drains
oldest-due UUID leases, reloads fenced media, and compare-before-releases
failures with bounded backoff. Successful completion clears the owner UUID from
the permanent fence. `scan-media-health` exposes only aggregate
oldest-pending/backlog/expired-lease state to its independent GitHub schedule,
so missing cron/Vault dispatch cannot silently strand erasure.

The daily `auto-purge-nonbio` route is only a retention intake. Its service-only
`request_nonbiological_scan_retention_deletions(integer)` RPC selects bounded
oldest-first candidates, acquires the canonical scan-generation locks in UUID
order, and rechecks age, `is_biological_subject = false`,
`is_tombstoned = false`, non-null/non-reserved ownership, and deletion-fence
absence under each row lock. It writes the same permanent deletion tombstone
used by owner deletion and performs no R2 or direct scan-row deletion. The
independent reaper reloads canonical media after fencing, preventing a delayed
finalizer from appending an object between URL capture and row removal.

Storage deletion is also owner-bound. A URL is eligible only when it is an exact
HTTPS `media.merian.app` key with the flat shape
`public_uploads/{free|pro}/{canonical-owner-uuid}/{safe-filename}`. The helper
rejects foreign owners, nested/dot paths, queries, fragments, credentials, and
other prefixes before signing and reports only aggregate rejection counts.
Authenticated API roles cannot insert/delete scans or update ownership, media,
privacy, ingestion, or model-result columns. Current iOS writes custom tags and
identification review through owner-derived fixed-search-path RPCs. A temporary
five-column UPDATE grant is retained solely for already-installed clients and
must be removed after the minimum supported release uses those RPCs. Database
checks bound the URL arrays, tags, and override text before service-role work.
`20260728151927_declare_scan_data_api_privileges.sql` removes historical table
and column ACL drift, grants RLS-governed scan reads to `anon` and
`authenticated`, and grants only canonical `SELECT`/`INSERT`/`UPDATE`/`DELETE`
to `service_role`. This explicit declaration is required even though
`service_role` bypasses RLS; no launch path may depend on Supabase's changing
automatic-exposure defaults.

### Incremental Species-Count Boundary

Migration `20260724222838_optimize_species_count_trigger.sql` replaces the
historical per-row full-history recount on `public.scans`. It creates the
private `internal.user_species_scan_counts` ledger keyed by
`(user_id, species_id)`, backfills it once while scan writes are locked, repairs
the public projection, and installs separate statement-level insert, delete,
update, and truncate triggers. The file opens an explicit transaction before
`LOCK TABLE` and commits only after the final trigger is installed, as required
by PostgreSQL for a table lock that spans the complete cutover. This is an
immutable historical migration contract, not a pattern for new files; new
migrations leave transaction and history ownership to the CLI.

Insert/delete transition tables aggregate each pair once. The update trigger
combines complete OLD and NEW transition sets and drops zero-net pairs, so
ordinary weather, media, moderation, and ingestion-state updates do not touch
species-count state. Owner or species changes debit the old pair and credit the
new pair in the same transaction. The private helper locks affected user rows in
UUID order and changes `users.total_species_discovered` only when a ledger row
is created or removed. A live-owner underflow fails the scan statement instead
of silently accepting drift. Ownerless tombstones, the legacy all-zero owner,
and null species remain excluded, preserving the previous metric definition.

The ledger and all helper functions deny direct execution or table access to
`PUBLIC`, `anon`, `authenticated`, and `service_role`; authenticated scan writes
reach them only through PostgreSQL triggers. Static coverage lives in
`functions/_tests/speciesCountTriggerMigrationContract.test.ts`. Executable
catalog and behavior coverage lives in
`tests/species_count_trigger_security.sql` and is included in
`make test-supabase-privileged-routines`.

### Public Species Contract

`species-dictionary` is an intentionally public, read-only Edge Function with
`verify_jwt = false`. Detail requests do not read viewer identity and return
only the versioned species-level projection built by
`functions/_shared/publicSpeciesProjection.ts`. Do not add scan, user, Explore
post, location, field-note, comment, local-media, AI-reasoning, or
preferred-name fields to that response.

Migration `20260901180000_add_public_biological_species_eligibility.sql` makes
public eligibility a stored generated database value. Catalog keysets, overview
row ranges, and country-summary counts filter `is_public_biological` before any
limit/aggregation; the Deno projection trusts the selected value and retains its
matching fallback predicate only for compatibility fixtures. A dual UUID/name
detail lookup may recover a stale UUID only to an exact local normalized-name
match and never reaches external providers. Only a name-only local miss may use
bounded GBIF/Wikipedia enrichment. Handler tests lock retired-mode rejection
before service access, a static migration contract locks source shape, and
`tests/species_dictionary_public_eligibility.sql` exercises the generated value
in a disposable catalog.

The iOS Species Dictionary and the server-rendered
`https://naturebook.earth/species/{speciesId}/{slug}` route share this contract.
The web server invokes the function with `species_id`; the readable slug is
derived from response names and is never sent to Supabase or used for lookup.
UUID-only and stale-slug browser routes redirect to the current canonical path
after a successful response. The web server does not query broad tables. Before
rendering or choosing social metadata imagery, the web mapper runs
`publicWebReferenceImageAttributionIssues(...)` and omits incomplete rights
rows. Similar-species thumbnails stay hidden until their payload carries
equivalent license and attribution fields.

Contract coverage lives in `functions/_shared/publicSpeciesProjection_test.ts`
and `apps/web/lib/species.test.ts`. The former locks privacy, schema, content
quality, and attribution auditing; the latter locks UUID validation, public
mapping, slug generation and compatibility redirects, 404/transient error
semantics, metadata helpers, native URLs, and the exact AASA path list.

`species-dictionary-chat` is a separate authenticated Pro Function for the iOS
dictionary detail surface. It never extends the public projection or web page.
Every send selects only bounded canonical names, taxonomy, overview, habitat,
hazard, conservation, group tags, and nonrejected lookalikes, with source text
fenced as untrusted data. Sightings, charts, scans, notes, users, locations,
media, URLs, and attribution identities are not selected for chat context. This
route is a release-held source candidate; the Field Chat admission section and
deployment runbook own its unresolved release gates.

### Internal Admin Boundary

Migration `20260719161112_add_internal_admin_foundation.sql` owns the private
membership/session/audit/review/feedback/pricing schema, service-owned user
report intake, reversible Explore moderation, and append-only AI usage ledger.
The browser admin has no service-role key and reaches this state only through
the explicitly granted authenticated RPCs.

`functions/report-user/` is the authenticated visible-profile intake endpoint;
`functions/_shared/aiUsage.ts` normalizes Gemini usage for durable or bounded
best-effort ledger writes. Database authorization and behavior coverage lives in
`tests/admin_foundation_security.sql` and `tests/admin_review_ai.sql`.

Public-content and identification intake remain separate. Current native
**Report post** actions, including Community Identification detail, call
`functions/report-explore-post/` with the exact post ID and write only
`public.explore_post_reports`. `functions/flag-issue/` has no current iOS
caller; it retains an owner-only identification-dispute path backed by the
service-only `public.submit_owned_flag_issue` transaction and an exact
old-Community-client compatibility signature that is rerouted to the canonical
post-report helper. The owner path atomically creates `public.flagged_reviews`,
lets its trigger attach the private review case, and updates `public.scans`; the
final invoker detects that conditional insert through `ROW_COUNT` and retains
INSERT-only access to `flagged_reviews`. The compatibility path never changes
scan review state. The source, ACL, rollback, and bridge contracts are locked by
`functions/flag-issue/db_test.ts`,
`functions/_tests/flagIssueMigrationContract.test.ts`,
`functions/_tests/jsonEndpointSecurityCoverage.test.ts`, and
`tests/flag_issue_submission_security.sql`.

See
[`docs/backend-and-data/10-internal-admin.md`](../../docs/backend-and-data/10-internal-admin.md)
and the
[`docs/backend-and-data/11-internal-admin-operations.md`](../../docs/backend-and-data/11-internal-admin-operations.md)
runbook before changing grants, roles, sessions, review transitions, visibility,
pricing, or auditing.

### Privileged Routine Execution Boundary

Migration `20260723144640_harden_privileged_routine_execution.sql` makes
public-schema `SECURITY DEFINER` functions deny-by-default even though `public`
remains a Data API schema. It revokes PostgreSQL's default function execution
from `PUBLIC` and the Supabase API roles for the repository migration owner,
removes historical execution from every public definer function, fixes every
definer to `search_path = ''`, and then reapplies only the reviewed entries in
`internal.privileged_routine_grants`.

The resulting contract is:

- `PUBLIC` and `anon` execute no public-schema definer function.
- `authenticated` receives only caller-bound admin and ghost-upgrade RPCs. Each
  authorized body must derive the caller from `auth.uid()`/`auth.jwt()` or call
  `internal.require_admin(...)`.
- `service_role` receives only an Edge worker or documented operator RPC. Every
  such body calls `internal.require_service_role()`; SQL-language functions are
  wrapped as PL/pgSQL so this check cannot be omitted.
- Trigger and implementation helpers receive no API-role grant.
- An application definer routine must be owned by `postgres`, use an empty fixed
  search path, and fully qualify application objects, types, and extension
  operators.

Never grant a definer function ad hoc. Add its exact identity signature and
purpose to the migration-owned allowlist, document its caller boundary, and run
both the static and catalog tests. If a public definer appears under another
owner (including a Supabase-managed owner), the audit fails; resolve ownership
or the creator's default privileges explicitly rather than weakening the test.

Migration `20260727010340_fix_service_role_authorization_guard.sql` keeps that
in-function boundary compatible with both server-key generations. Legacy
service-role JWTs are recognized through `auth.role()`; opaque `sb_secret_...`
keys are recognized through PostgREST's protected standard `role` setting.
Direct `postgres`/`service_role` sessions remain available for migrations and
incident repair. This migration changes the guard body only; it does not broaden
the exact RPC allowlist. Do not replace the standard-role check with a
caller-controlled header or custom GUC.

Catalog validation is semantic, not just migration-syntax validation.
`supabase db push --local` can succeed while SQL inside a PL/pgSQL routine still
contains an unresolved catalog function or overload. The pgTAP catalog gate runs
`plpgsql_check` and reports the exact routine signature, source line, SQLSTATE,
statement, query, detail, and hint. Treat that first PostgreSQL exception as the
root cause; pg_prove's later `Dubious`, `Bad plan`, and `planned 1 but ran 0`
messages are consequences of the aborted test.

Schema qualification does not compensate for a misspelled catalog routine or an
incorrect argument type. Verify the exact `pg_proc` identity and explicitly cast
overloaded arguments. The quota reservation lock, for example, deliberately uses
`pg_catalog.HASHTEXTEXTENDED(..., 0::BIGINT)`, and the migration contract locks
that signature.

PostgreSQL conditional and keyword expressions are not ordinary catalog routines
and must not be schema-qualified. In particular, do not write
`pg_catalog.COALESCE(...)` or `pg_catalog.EXTRACT(EPOCH FROM observed_at)`. When
an `INSERT ... ON CONFLICT DO NOTHING RETURNING TRUE INTO event_inserted`
statement returns no row, PL/pgSQL leaves `event_inserted` null; branch on
`event_inserted IS NOT TRUE` so both null and false take the durable-duplicate
path. The catalog gate validates this routine body after migration replay.

When a later migration replaces a previously repaired routine, it owns the
installed final definition and must carry every intervening repair forward. In
particular, the legacy RevenueCat reconciler uses a lock-only
`PERFORM 1 ... FOR
UPDATE`, maps a missing or expired lease to stable SQLSTATE
`55000`, and records its zero-subject synthetic seed as `ignored`. Reintroducing
an unread row holder, `INTO STRICT`, or the constraint-invalid `applied` outcome
breaks the lint, retry, or event-ledger contracts even though the replacement
DDL parses. The stable identity ledger likewise relies on its integer `FOR`
loop's implicit index, and stable-principal reconciliation uses a lock-only
`PERFORM 1 ... FOR
UPDATE` plus explicit `55000` claim-loss mapping. Migration
`20260813020636_repair_stable_purchase_principal_lint_warnings.sql` restores
those final installed definitions after the stable-principal replacement.

```bash
make validate-supabase-migrations
make test-supabase-privileged-routines

# Read-only hosted-database verification. The URL is never printed.
MERIAN_DATABASE_URL='postgresql://...' \
  make audit-supabase-privileged-routines
```

Production CI runs the same catalog audit in report mode before `db push` and in
enforcement mode immediately afterward. See the deployment runbook for the
incident and forward-repair procedure.

### Authoritative AI Entitlement and Quota Boundary

Migration `20260723160229_enforce_server_ai_quotas.sql` makes paid-model access
a database decision. Forward migration
`20260802235833_three_complimentary_pro_scans.sql` extends that boundary with a
private three-result lifetime ledger, original-analysis linkage, protocol fence,
and server-classified Flash fallback. Public Edge routes use
`_shared/aiQuota.ts` to call the current eight-argument `reserve_ai_quota(...)`
before provider work. That single transaction locks the user first, resolves
paid Pro → complimentary Pro → free, locks the selected policy, chooses an
allowlisted model, applies a daily safety ceiling plus shared per-user/IP rate
limits, and records an idempotent provider reservation. Legacy rollout mode can
still resolve `pro_trial`; complimentary mode cannot create new trial rows. The
Edge route commits immediately before provider dispatch. Only a proven
pre-provider no-op, such as a moderation cache hit or rejected empty multimodal
request, may refund. Every attempt carries a ten-minute database lease and a
fresh fencing token; expired pre-provider reservations are refunded
automatically, and a late settlement from an older attempt cannot mutate a
retry. A provider failure transitions `committed` to `failed`: counters remain
charged, but the same request key can make a newly metered retry.

Migration `20260809155517_add_scan_admission_preview.sql` adds
`get_my_scan_admission_preview(boolean)` for pre-capture UX. The authenticated
caller can read only their prospective paid → complimentary → Flash decision and
remaining UTC-day allowance; `anon`, `service_role`, and direct internal table
access remain denied. The boolean describes whether the pending media shape is
eligible for Flash fallback. This function never inserts, updates, or reserves
quota, so `reserve_ai_quota(...)` remains the only provider-dispatch
authorization boundary and may still reject a race after the preview. The iOS
image-import entry path calls this preview before presenting the native photo
picker and before decoding a durable external Photos/Files receipt. A known
denial therefore opens the paywall before selection, preparation, or crop; the
client repeats admission at submission because the preview creates no
reservation and cannot eliminate a concurrent-device race. Deploy this migration
before releasing an iOS build that calls the RPC: online Capture intentionally
blocks new processing when the preview is unavailable, except that a bounded iOS
request ending in a classified URL transport failure may use local eligibility
only to save the observation onto the durable queue. That route creates no
foreground provider attempt; replay still requires the authoritative
`reserve_ai_quota(...)` transaction. Missing/malformed rows, authentication/TLS
failures, server failures, and valid plan/quota denials remain fail-closed
rather than being relabeled as offline.

Migrations `20260804020351_record_legal_consent_receipts.sql` and
`20260804033307_add_adult_and_analytics_consent.sql` add the legal prerequisite
to both quota overloads. Forward migration
`20260804215234_bump_consent_disclosure_versions.sql` advances the retained
Gemini copy to `2026-08-04.1` without rewriting evidence. Forward migration
`20260806024844_enforce_causal_consent_streams.sql` replaces receipt-time
authority for AI and analytics with server-issued causal revisions. Forward
migration `20260806144105_authorize_consent_from_provider_stream_heads.sql` then
requires authorization consumers to resolve the all-version provider head before
disclosure compatibility or rollout configuration.
`user_adult_eligibility_receipts` stores versioned 18+ self-attestation without
a birth date or exact age; `user_terms_acceptance_receipts` stores immutable
current-version Terms evidence; `user_ai_consent_events` stores immutable,
versioned Google Gemini grants and revocations; and
`user_analytics_consent_events` stores optional, account-wide PostHog grants and
revocations. Absence of an analytics grant means off and never blocks provider
or core app functionality.

All four tables use owner-only RLS and explicit authenticated `SELECT` grants.
Adult and Terms receipts retain narrow column-level inserts. AI and analytics
deny authenticated direct inserts and sequence access: clients call
`append_user_ai_consent_event(...)` or
`append_user_analytics_consent_event(...)` with the provider-stream event they
observed. Each `SECURITY DEFINER` RPC authenticates the caller, locks the
account row against ghost-profile merge, then transaction-locks the provider
stream. A grant is inserted only when its observed parent is still current; a
revocation is always accepted and causally rebased to that locked head so
permission fails closed. Accepted rows return their actual parent and receive
the only authoritative monotonic `consent_revision`; stale grants return the
authoritative head without a row. Event-ID retries must match every immutable
payload field; a rebased revocation may repeat its originally observed parent,
and iOS validates any fetch-after-error row before treating the append as
recovered. Device `occurred_at` and server `recorded_at` remain evidence and
never order authorization. No client has an update/delete path. User foreign
keys are registered as conflict-free `reparent` rows in the ghost-merge policy
manifest. Analytics events are published to owner-scoped Realtime. The iOS wire
and mapping owners live in `Core/Security/Consent/Services`: only
`ConsentRemoteService+Live.swift` performs these PostgREST/RPC calls, while
`ConsentSynchronizationCoordinator` owns synchronization task identity,
generation/account fences, pending-push/fetch/merge order, and retention and
exact cancellation drain of every outstanding handle, including superseded and
previously invalidated work, through the injected remote service and ledger
repository. `ConsentManager` retains current-account authority, durable
transition timing, the observable restoration projection, and SDK application.
`RequiredConsentRestorationCoordinator` owns the account- and generation-fenced
restoration state, retry budget, UUID-keyed task retention, and cancellation
snapshot/drain; canceled handles remain registered through exact completion, and
caller cancellation independently prevents an old timer from regaining admission
after manual attempt-number reuse. `ConsentManager` combines this snapshot with
the synchronization snapshot before Auth replacement. The restoration
coordinator has no backend client dependency. `ConsentRealtimeCoordinator` owns
channel, listener, generation, and retry state through injected effects; only
`ConsentRealtimeCoordinator+Live.swift` constructs or removes the owner-filtered
analytics-consent Supabase channel. Explicit stop, listener completion, and
coordinator deinitialization converge on one coalesced removal operation;
deinitialization starts cleanup independently of listener cancellation.
`ConsentLedgerRepository` independently owns verified local ledger/journal
writes, recovery, and account rebinding over the raw store. The executable
`legalConsentMigrationContract.test.ts` reads the split wire and policy owners
directly and pins the exact table/RPC names, projections, filters, ordering,
limits, six-read concurrency, retry mapping, and policy versions. During the
replacement-build window, `internal.ai_consent_rollout_config` remains
`legacy_compatible` and accepts only the newest complete bundle or an explicitly
allowlisted complete prior beta bundle. After old builds are expired, the
owner-only cutover script selects `strict_2026_08_04`; current adult, Terms, and
the all-version Gemini stream head must then form the current granted bundle
before `reserve_ai_quota(...)` proceeds. The gate always reads the provider-wide
greatest `consent_revision` first: a head revocation under any disclosure
version denies before rollout configuration is read, while an older head grant
is considered only when the rollout mode explicitly permits its complete bundle.
Edge PostHog authorization uses the same provider-head rule and additionally
requires that exact head grant to carry the current analytics disclosure.
Missing or revoked evidence raises `ai_consent_required`, which
`_shared/aiQuota.ts` exposes as HTTP 403 before provider dispatch. The helper
runs before entitlement selection and reservation, so this response creates no
included-Pro hold, consumes no daily Flash or provider counter, and must never
be described as a no-scans-left result. A first-time iOS account must upload and
freshly refetch its evidence before the first Identify request; a local
onboarding flag or `syncedUserId` is not cloud authority. Never infer or
backfill acceptance. The sanitized failure sequence and release closure gates
are recorded in the
[first-scan consent-policy incident](../../docs/incidents/2026-08-first-scan-consent-policy-retry-loop.md).

Keep Swift policy versions, causal RPC payload/result shapes, the SQL gate,
migration contracts, quota fixtures, and `legal_consent_security.sql`
synchronized. The three Ready-step switch labels omit terminal periods, and new
immutable evidence plus current-copy fixtures use those exact strings without
changing the policy versions. The pgTAP fixture must retain both inverse
cross-device cases: an older offline AI/analytics grant reconnects after another
device's revocation and is rejected; an older offline revocation reconnects
after a newer grant and is accepted, rebased, and remains idempotent on retry.
The latter fixture must also cover a revocation created under a prior disclosure
version so no version-filtered permission read can hide the provider head. Model
the real upgrade race: append a prior-version grant, append the current-version
grant from that parent, then submit the queued prior-version revocation with the
old observed parent. Assert that the RPC accepts it, rewrites its accepted
parent to the current grant for both providers, and leaves each all-version head
revoked. Static contracts lock the account-row-before-stream lock order, and
`legalConsentConcurrencyDb.test.ts` releases overlapping grant/revocation
callers for both providers and requires the final head to remain revoked. Static
backend contracts pass, and all tracked iOS lifecycle findings are closed in
source. The existing beta backend is eligible for the owner-authorized exception
above, with exact-SHA backend validation still required. Full-public-launch
approval still needs the runtime/rollout and external release evidence in the
[production consent readiness record](../../docs/legal/production-consent-readiness-2026-08-03.md).

Terminal quota reservations ordinarily prune after 30 days.
`20260729200000_harden_media_abandoned_scan_recovery_proof.sql` retains only
exact failed and committed normal/replay scan-identification reservations while
the matching job remains unresolved
`failed_terminal / media_reconciliation_abandoned`. These rows preserve the
complete chronological recovery/security authority; the latest row may support
or veto recovery depending on matching dead-letter lineage. Recovery or explicit
operator resolution returns them to ordinary pruning. Refunded attempts are not
retained by this exception.

The current policy matrix distinguishes `free`, `pro_complimentary`, and
`pro_paid`; `pro_trial` remains valid for pre-cutover behavior and historical
rows. Current post-cutover UTC-day provider safety ceilings are:

| Operation bucket                                   |   Free | Complimentary Pro | Paid Pro |
| -------------------------------------------------- | -----: | ----------------: | -------: |
| Primary image/description/audio scans              |      1 |                50 |      500 |
| Cache-miss overview/lookalike/group-tag enrichment |      4 |               100 |      500 |
| Explore/Community audio moderation                 |      3 |                25 |      100 |
| Insight/Explore model chat work                    | denied |                60 |      120 |

These are abuse and cost ceilings, not client entitlements. Change them only in
a reviewed forward migration, increment the policy version, and keep every
operation in `AIQuotaOperation`, `aiQuotaMigrationContract.test.ts`,
`aiQuotaCoverage.test.ts`, and `tests/ai_quota_security.sql` aligned.

Complimentary holds settle separately from these counters. Attempted provider
calls remain charged even if a proven terminal scan failure releases the user's
hold. Retryable or ambiguous scan/media outcomes stay held. Only
`complete_scan_ingestion_with_entitlement(...)` can consume after durable scan
and required-media completion, and only `fail_scan_ingestion_terminal(...)` can
release during terminalization after cutover; both lock the user before the
existing ingestion/scan locks. Direct lower-level terminal/completion writes are
fenced.

Authenticated clients read their own versioned balance through
`get_my_entitlement()`. After atomic cutover, `/identify`, `/identify-describe`,
`/identify-multimodal`, and `/audio-spec` require
`X-Merian-Entitlement-Protocol: 3`; obsolete public callers receive
`426 client_update_required`, while authenticated replay bypasses only that
protocol comparison and reuses the original analysis linkage. The full contract
and change procedure are
[`docs/backend-and-data/18-complimentary-pro-scans.md`](../../docs/backend-and-data/18-complimentary-pro-scans.md).

#### Atomic Field Chat Admission

Migration `20260729163616_reserve_field_chat_sends_atomically.sql` must apply
before the original `insight-chat` and `explore-post-chat` functions. Its
service-only `reserve_field_chat_send(...)` RPC takes the per-user advisory lock
before the per-conversation lock, validates the exact subject and owner, and
atomically performs same-key replay/conflict handling, cross-table UTC-day
accounting, two-row conversation-cap admission, unanswered-request fencing, and
the user-row insert. Direct `anon` and `authenticated` chat-table privileges are
revoked, so clients cannot bypass this transaction with Data API writes.

If a worker terminates after quota commit but before assistant persistence,
`recover_stale_field_chat_quota(...)` fails closed for ten minutes. It can then
transition only the exact committed Field Chat reservation after proving its
subject-bound user row exists and UUID-bound assistant is absent. The route
re-reads the pair and makes any retry newly metered. Validate runtime behavior
with `tests/field_chat_reservation_security.sql`; source-contract success alone
does not prove PostgreSQL execution.

Migration `20260730180000_bind_field_chat_rows_to_subjects.sql` is a
compatibility-safe structural follow-up. It removes only impossible
cross-conversation private rows, binds every retained Insight conversation to
its exact scan owner, then makes message and copied-feedback identity a
validated deferred composite foreign key for both chat families. Deferred checks
preserve the existing all-in-one anonymous-account merge while requiring every
conversation, scan/post, user, message, and feedback identity to agree at
commit. Conversation-optional Insight feature feedback is independently bound to
its exact scan owner. The migration also revokes the legacy authenticated Data
API privileges from Insight answer/feature feedback and retains exact RLS joins
as defense in depth.

Migration `20260821030027_add_species_dictionary_field_chat.sql` adds the
Edge-only Species Dictionary conversation, message, and feedback tables, their
validated deferred composite bindings, the `species_dictionary_chat_reply` quota
policies, and anonymous-account merge references. It compatibly replaces the
shared RPCs so subject type `species_dictionary` joins the same user-first
admission, 30-row conversation cap, 20-send UTC-day limit across all three
families, and exact ten-minute stale recovery. Because the updated Insight and
Explore bundles also import the three-table daily-usage helper, apply it before
deploying any updated `insight-chat`, `explore-post-chat`, or
`species-dictionary-chat` bundle from this candidate.

Migration `20260824210544_preserve_field_chat_daily_usage.sql` makes the daily
allowance independent of conversation retention. The content-free
`internal.field_chat_daily_admissions` row is keyed by user and UTC day,
increments atomically with each new admission, survives all three conversation
cascades, and defines conservative Ghost coalescing. The coalescing handler
acquires both identities' admission locks in UUID order before moving the
counter, while admission takes its parent-user key lock first to match the merge
orchestrator's parent-row lock order. The migration short-locks all three
conversation/message families, removes historical message-less threads, and
lower-bound backfills the current day from retained rows; future counts come
only from the durable ledger. It registers the handler in the effective Ghost
policy allowlist and runs the complete policy-coverage assertion before commit.
The concurrency fixture derives its day from PostgreSQL, calls the public
reservation RPC and full merge orchestrator, and asserts the conservative sum.
The pgTAP fixture executes real Insight, Explore, and Dictionary
reserve-delete-fresh-reserve branches.

Because the retained-row seed cannot reconstruct messages deleted earlier that
day, the migration records the next PostgreSQL-observed UTC boundary and blocks
every novel reservation and direct conversation insert before and after that
boundary until explicit activation. Direct conversation `INSERT` is also
permanently revoked from API roles, so only the atomic reservation RPC can
create a thread after activation. Exact persisted replays remain available.
Conversation creation and the first user row now occur atomically after the
daily slot is secured, so cutover, quota, and cap denials create no thread. The
service-only `get_field_chat_daily_usage(uuid)` RPC remains the authoritative
read-side allowance projection, while the
`get_field_chat_admission_cutover_status()` RPC exposes only bounded server-time
evidence. The production workflow pins the exact candidate SHA and records the
migration digest and database status. Crossing the UTC boundary yields `ready`,
not open. The current fixed `atomic-admission-v1` route header proves compatible
admission behavior. Each route also exposes a generated
`X-Merian-Field-Chat-Bundle-SHA256` derived from its transitive runtime graph,
Deno configuration, and frozen lock. A `ready` rerun force-selects all three
bundles; activation persists candidate, migration, and all three live digests.
These source controls still require non-skipped disposable PostgreSQL and hosted
exact-SHA evidence before the hold may be cleared.

The
[September 19 immediate-beta decision](../../docs/release-evidence/field-chat-immediate-beta-activation-2026-09-19.md)
supersedes only the initial next-day wait. Its forward migration advances a
still-pending fence to database time and preserves the original boundary in
private audit columns. Recorded daily counts stay intact, with a documented
partial-day lower-bound exception for deleted pre-migration messages. The
workflow still requires all three live bundle digests and explicit activation;
ready and active installations are unchanged.

Executable security fixtures insert test profiles directly instead of running
the Auth signup trigger. Any such owner-only fixture must first insert the
matching transactional `auth.users` row, then insert `public.users` with a
deterministic, unique `public_username` accepted by
`public.is_valid_public_username(...)`, a non-empty `public_author_name`, and a
CHECK-valid `public_identity_source`; all three columns are `NOT NULL`.
Usernames are currently 3–24 lowercase characters, must start with a letter and
end with an alphanumeric character, cannot contain `__`, and cannot be reserved.
Fix a stale fixture rather than weakening the Auth FK or production identity
constraints.

The current reserved-name groups are mirrored in PostgreSQL, the shared
`update-public-username/validation.ts` Edge module, and
`apps/ios/Merian/Features/Profile/UserProfile/Views/Identity/PublicUsernameEditSheet.swift`.
`_tests/publicUsernamePolicyMigrationContract.test.ts` parses all three sources
and also locks stable profile-repair order and historical mention preservation.
`tests/public_username_policy_security.sql` verifies the final immutable
function, validated profile/snapshot constraints, allowed community handles, and
rejected profile write against a fully migrated catalog. A `mention_username`
fixture may intentionally contain a now-reserved historical token only when the
corresponding plain-text comment contains that token; the durable
`mentioned_user_id` remains the routing identity. Do not make mention snapshots
policy-aware or rewrite them independently of comment text.

`users.entitlement_version` advances whenever tier, timed expiry, or the
protected complimentary mutation epoch changes; the rollout mode version is
folded into returned snapshots so cutover supersedes legacy responses.
`_shared/entitlement.ts` performs durable reads for non-provider checks; it
never caches authorization in an Edge isolate. A query error or missing user row
fails closed with `503 ai_entitlement_unavailable`. Authenticated clients cannot
insert/delete `public.users` rows or update tier, expiry, or entitlement
version; only the two reviewed preference columns remain directly writable.

IP buckets store a daily-rotating, domain-separated HMAC, never a raw address.
`AI_QUOTA_IP_HASH_SECRET` is an optional dedicated override. When it is absent,
Edge code uses the canonically resolved current or legacy server key; an
explicit override shorter than 32 characters still fails closed. The deploy
workflow validates and synchronizes the override only when configured.

### RevenueCat delivery boundary

`revenuecat-webhook` requires a constant-time Authorization credential and
RevenueCat's timestamped raw-body HMAC. After verification it fetches
authoritative CustomerInfo with `REVENUECAT_SECRET_API_KEY`; webhook event types
alone never grant or revoke access. All three credentials are required GitHub
`Production` secrets synchronized to Supabase by the deploy workflow.

Migration `20260723201500_secure_revenuecat_webhook_delivery.sql` records
RevenueCat event IDs under a unique constraint and keeps a per-user ordering
watermark. Migration `20260725052338_reconcile_revenuecat_subscribers.sql` makes
authoritative CustomerInfo snapshot time the primary monotonic version; provider
event time and event ID break only exact snapshot ties. The event ledger has
child subject rows so `TRANSFER` can reconcile and commit both its source and
destination under one event ID; all affected user rows are locked in
deterministic UUID order. Duplicate or delayed events cannot overwrite newer
access. Reuse of an event ID with a different payload digest is rejected. The
service-only `get_revenuecat_webhook_event_result(...)` lookup prevents durable
duplicates from causing another provider API call. Both RPCs use an empty search
path and caller check; the internal ledger tables have RLS enabled and no direct
API-role grants. Billing does not create missing users and rejects an identity
set that ambiguously maps to multiple live profiles.

Recurring and grace-period entitlement expirations are persisted in
`users.subscription_expires_at`; `NULL` is reserved for an explicitly
non-expiring lifetime entitlement. The expiry worker can therefore remove access
even if RevenueCat never delivers the final expiration webhook.

The service-only `reconcile-revenuecat-subscribers` route is invoked every 15
minutes. A durable queue leases six-record `FOR UPDATE SKIP LOCKED` waves and
keeps draining until empty or the 60-second start-work cutoff. Provider
concurrency remains three, and only newer CustomerInfo snapshots apply under the
claim token. A claimed-row partial index supports expired-lease cleanup. Pro
users reconcile every six hours and free users every 24 hours; webhook
processing also advances the due time for affected subjects. This authoritative
sweep repairs missed deliveries without granting a historical seven-day pass
after a refund.

The service-only `get_revenuecat_reconciliation_health()` RPC reports due and
expired-claim counts, oldest queue age, unexpired prepared and all bound
sign-out purchase handoffs, and oldest pending-handoff age. A separate
pinned-action GitHub monitor checks both durable paths every 15 minutes, fails
on a 30-minute actionable-backlog warning by default, and marks 60 minutes
critical. An unbound legacy prepared proof remains aggregate telemetry rather
than actionable backlog during its 30-day device recovery window; no receipt has
moved, and a later same-source preparation supersedes it. Bound legacy handoffs,
stable rotations, pending principals, and reconciliation work retain the age
thresholds. Legacy prepared-proof volume still warns at 100 and becomes critical
at 500. The monitor uses the existing Production `SUPABASE_ACCESS_TOKEN` to
resolve the service-role key; no additional monitor secret is required.

Keep `revenueCatWebhookCoverage.test.ts`,
`revenueCatWebhookMigrationContract.test.ts`, the route's focused unit tests,
and `tests/revenuecat_webhook_security.sql` in the deploy gate. See
[`functions/revenuecat-webhook/README.md`](./functions/revenuecat-webhook/README.md)
and
[`functions/reconcile-revenuecat-subscribers/README.md`](./functions/reconcile-revenuecat-subscribers/README.md)
for the protocol, repair cadence, rollout, and rotation contracts.

### Explore Author Maintenance

Explore read functions are projection-only. They must not refresh public author
identity or repair post ownership while serving feeds, profiles, comments,
notifications, maps, mentions, hashtags, species pages, or post detail. Public
author maintenance belongs on the write paths that can make the projection
observable: Explore sharing, Explore and Field trip comment creation, Community
requests, auth metadata triggers, and ghost-profile merge.

Migration `20260720042641_optimize_explore_author_maintenance.sql` keeps
`refresh_public_author_identity(uuid)` idempotent, hardens both maintenance
functions with `SECURITY DEFINER SET search_path = ''`, and grants execution
only to `service_role`. The refresh returns without writing when the safe public
projection already matches, preventing repeated row-version churn. Never grant
either maintenance RPC to `PUBLIC`, `anon`, or `authenticated`, and never move
them back into a read endpoint to repair data opportunistically. This follows
Supabase's
[database-function security guidance](https://supabase.com/docs/guides/database/functions)
for fixed search paths and explicit execute privileges.

### Internal Service Credential Boundary

`functions/_shared/serviceRoleAuth.ts` protects every internal worker and status
route that uses the common service-key policy. The static coverage catalog
currently inventories twenty such boundaries, including taxonomy maintenance,
media and account reconciliation, RevenueCat reconciliation, replay, push
delivery, and DwC-A continuation work. Authorization is a local exact comparison
against the explicit `SUPABASE_SERVER_API_KEY`, the deploy-synchronized
non-reserved Edge fallback `MERIAN_SUPABASE_SERVER_API_KEY`, a named
`sb_secret_...` value supplied by the platform in the JSON
`SUPABASE_SECRET_KEYS` dictionary, the singular `SUPABASE_SECRET_KEY`
local/manual fallback, or the migration-only `SUPABASE_SERVICE_ROLE_KEY` legacy
fallback. Successful empty reads, RLS behavior, JWT shape, and other capability
probes are never evidence of authority. A raw or JSON-string value in the plural
variable is malformed and never contributes a candidate. Every source is
classified independently for inbound authorization: a malformed source cannot
veto an exact request key from another valid source, but an unmatched request
still fails as invalid configuration. Do not compensate with a transport
workaround.

Configuration is classified before comparison: a current key must have the
platform `sb_secret_` prefix and a URL-safe opaque suffix of at least 20
characters, while a legacy fallback must be an HS256 JWT whose role is exactly
`service_role` and whose 43-character base64url signature is complete. A
publishable key, anon/user JWT, truncated placeholder, or malformed value in a
privileged variable fails closed. The server-only web client applies the same
classification.

Legacy service-role JWTs may use Bearer transport; named non-JWT secret keys
must use `apikey` only. Mixed Authorization/apikey values are rejected. After
authorization, the route creates its database client and internal calls with the
exact matching server-managed environment value, not the caller-owned header
string or an unrelated preferred fallback. Public and webhook routes that need
admin access have no inbound service credential, so they resolve the environment
key through `serviceRoleClient.ts` using the documented precedence; production
modules may not construct a legacy-key admin client directly. The shared fetch
boundary supports PostgREST, Storage, Functions, and Auth Admin while keeping
opaque keys out of Bearer transport. The deploy smoke, Community Taxonomy
import, and scan-media health workflows use
`scripts/resolve_project_api_keys.ts` to request revealed values from the
Management API, prefer the current `default` secret key, fall back only to the
exact legacy `service_role` key, and use the same shared transport rule. The
shared resolver makes at most five attempts for transport failures, HTTP
408/425/429, and HTTP 5xx with capped jitter/`Retry-After`; credentials, other
caller errors, malformed responses, and invalid or ambiguous key lists fail
immediately. Retry diagnostics expose no key, token, response body, or raw
transport message.

Before Function deployment, the production workflow masks and copies that exact
value to `MERIAN_SUPABASE_SERVER_API_KEY`; Supabase reserves built-in
`SUPABASE_*` names, so the fallback must not use one. The workflow then verifies
the stored secret's SHA-256 digest against the exact selected key and stops
before rollout on a missing, malformed, duplicate, or mismatched entry without
printing the key or digest. Positive deployment smoke requests make six bounded
propagation attempts. Before credentialed smoke, the workflow derives every
entrypoint from the reviewed dependency graph and sends an unbilled `OPTIONS`
probe to each route. Because the platform checks `verify_jwt` before executing
code, preflight includes the validated legacy anon JWT whenever any configured
route retains `verify_jwt = true`; a publishable key is never sent as Bearer.
The rollout fails closed if that execution credential is unavailable. Every
response must carry fixed `X-Merian-Handler: 1` execution evidence. Missing
routes retry together under one bounded propagation window and fail the rollout
without printing bodies or request identifiers. Before deactivating the legacy
anon key, either migrate every remaining gateway-verified route to the reviewed
in-handler auth boundary or provide a replacement short-lived user smoke
identity. Final Function failures report only HTTP status plus handler-marker
presence; Data API failures instead identify the PostgREST/RPC diagnostic path
without expecting a Function header. The production gate additionally calls all
sixteen customer-critical scan, signing, share-state, Explore, Field Chat,
Community, identity-handoff, and deletion routes without Authorization until
each returns fail-closed `401` with the fixed handler marker:
`generate-upload-urls`, `identify-multimodal`, `check-scan-status`,
`share-scan-to-explore`, `get-scan-explore-share-state`,
`get-explore-composer-media`, `get-explore-media-incidents`, `insight-chat`,
`explore-post-chat`, `species-dictionary-chat`, `species-discovery-search`,
`request-community-identification`, `transfer-signout-purchases`,
`resolve-purchase-principal`, and `delete-scan`. A platform `404` therefore
cannot be mistaken for an application-level missing scan or a successful
rollout. The RevenueCat reconciliation-health monitor uses that resolver and
transport too. Do not replace the resolver with the CLI API-key listing: its
hidden secret-key representation cannot pass the exact request boundary.
Migration `20260726212549_harden_service_role_request_authentication.sql`
separately revokes all `taxonomy_import_runs` table access from `PUBLIC`,
`anon`, and `authenticated`, then grants `service_role` only `SELECT`, `INSERT`,
and `UPDATE`.

No custom server credential header is supported. Diagnostics never expose a key
prefix, suffix, length, partial fingerprint, accepted candidate, or failed
internal response body. The complete environment/header matrix and production
exit gate are in the
[server credential and database release safety
contract](../../docs/backend-and-data/13-server-credentials-and-database-release-safety.md).

User-scoped clients use the separate `functions/_shared/publishableKey.ts`
resolver. Hosted functions strictly parse the JSON `SUPABASE_PUBLISHABLE_KEYS`
dictionary and prefer its named `default` key; local and migration-overlap
environments may fall back to a complete legacy HS256 `SUPABASE_ANON_KEY`.
Authentication, claims, ghost-profile merge, and optional species-stats
authentication may not read either variable directly. Provider diagnostics are
logged server-side while public 401 bodies remain generic.

Migrations `20260727190637_secure_explore_comment_reactions_and_defaults.sql`
and `20260727190804_index_user_foreign_keys_for_identity_lifecycle.sql` close
the remaining exposed-table RLS gap, revoke direct reaction access from
unprivileged API roles, clear both global and public-schema default
table/sequence grants (including Postgres 17 `MAINTAIN`), and create any missing
leading indexes for owned single-column user foreign keys. The index migration
refuses to build against a relation larger than 32 MiB while holding a blocking
migration lock and never recursively builds a missing index on a partitioned
parent; use the deployment runbook's supervised concurrent procedure first. The
static migration contract and `tests/public_schema_security.sql` enforce the
same effective-schema invariants.

### Ghost Account Upgrade Boundary

The
[guest library transition contract](../../docs/backend-and-data/21-guest-library-transitions.md)
adds a source-retirement fence: nonterminal ingestion and resumable orphan
intents return `pending_library_work`; prepared source-owned history/evidence
returns `library_transfer_needs_attention`. Both preserve source ownership and
merge proof. Private notes/Favorites follow stable scan ownership through the
owner-only detail RPCs; same-operation replay never overwrites newer accepted
values. Apply the migrations and compatible merge mapper before distributing a
client that requires these RPCs, following the
[extension rollout](../../docs/backend-and-data/06-supabase-deployment-runbook.md#guest-library-preservation-extension).

Direct Apple/Google identity linking remains the primary anonymous upgrade path.
Only the exact Auth error `identity_already_exists` may enter
`functions/merge-ghost-profile/`. The anonymous source issues a hashed,
provider-subject-bound 30-day handoff; the permanent destination consumes it in
one serialized database transaction. The caller cannot nominate either user
UUID.

After commit, the foreground endpoint reads source/destination RevenueCat state,
mirrors and verifies any active finite/lifetime Pro horizon, and only then
deletes the obsolete anonymous Auth row. The proof-bearing client synchronizes
the real store receipt before it may remove its durable handoff. On iOS,
`GhostProfileMergeCoordinator` owns durable preparation with exact
source/provider-transition admission and target-and-transition-keyed completion
through injected dependencies, while `GhostProfileMergeRemoteService+Live` is
the sole native owner of this Function's prepare, complete, and identity-refresh
DTOs, calls, and error mapping. `SupabaseManager` remains the live Auth
composition facade; the live OAuth install boundary records both the mutation
and exact target transition expectation before post-install cancellation can
escape. The provider-neutral coordinator fences every later suspended phase and
sends an already-mutated cancelled session through exact-target, fail-closed
local cleanup without treating that recovery expectation as successful account
publication. `functions/reconcile-ghost-profile-merges/` is the five-minute,
service-only recovery worker for interrupted provider preservation and Auth
cleanup; it also preserves access before deletion. It has `verify_jwt = false`
solely for `pg_net` compatibility and uses the shared exact environment-backed
request policy, accepting an opaque key only in `apikey`. Neither path deletes
the source RevenueCat customer. See the two function READMEs and the deployment
runbook before changing this protocol. `tests/ghost_profile_merge_security.sql`
runs in the disposable catalog through `make test-supabase-privileged-routines`.
Ownership transfer is driven by the private, source-controlled
`internal.ghost_profile_merge_reference_policies` manifest; runtime catalog
discovery verifies complete coverage but never invents merge semantics for a new
foreign key. The pgTAP suite protects that fail-closed topology boundary and
exact scan/species-ledger behavior. The static
`ghostProfileMergeMigrationContract.test.ts` enters
`make validate-supabase-migrations` automatically.

Forward migration
`20260801220318_harden_ghost_merge_concurrency_and_provider_repair.sql` and the
Edge mapper implement the four release-hold fixes: unconditional permanent
RevenueCat queue repair, user-before-queue claim fencing, collision-only
Community actor handling, and retryable mapping for both ledger diagnostics. The
release hold remains until **Supabase Candidate Validation** passes its clean
disposable replay, every catalog test, automated two-session schedules, complete
Edge suite, strict lint, and advisors from the exact SHA with Supabase CLI
`2.109.1`; static contracts or a focused SQL test are not release-equivalent
evidence. After separate production authorization, the dependent Production job
detects Ghost migration or Function deltas since the last successful actual
deploy and predeploys the expanded mapper plus cleanup worker before `db push`;
manual dispatch and an unsafe baseline take the same fail-closed path. No hosted
staging project or operator-managed SHA attestation is required. A privacy-safe
scheduled monitor and the production post-deploy gate report aggregate recent
prepared receipts, overdue Auth cleanup, and destination RevenueCat queue
anomalies without exporting receipt, user, proof, or provider identifiers.
Migration `20260802025258_index_ghost_merge_health_audits.sql` keeps both
rolling audit windows index-backed as handoff history grows. Both CI paths use
`scripts/deno_postgres_net_scope.sh` to allow only the configured database
hostname and its current resolved addresses at the configured port. This is
required because Deno 2.9's Node TCP compatibility path rechecks the resolved
address used by `postgres`; a hostname-only `--allow-net` scope fails before the
aggregate report is written. Do not replace the generated scope with a bare
`--allow-net` grant or a static pooler IP. The function README and
`docs/backend-and-data/06-supabase-deployment-runbook.md` contain the canonical
proof matrix.

### Public Species-Stats Resource Boundary

Migration `20260724170709_harden_species_observation_stats.sql` bounds the
intentionally public `/species-observation-stats` route. The request must bind a
dictionary UUID to its canonical name. Atomic database counters enforce request
user/IP limits and colder user/IP/global provider-work limits. Exact taxon
misses and provider failures receive status-aware negative cache TTLs. Provider
failures with no useful buckets become `unavailable`, never empty `partial`
results.

Cold population uses a 90-second database row lease. The final cache write
compares the lease UUID in the same transaction, so another Edge isolate cannot
stampede the same species and a delayed generation cannot overwrite newer work.
The four public-schema wrappers preflight IP use, authorize canonical species,
claim work, and finalize cache state. Each is `SECURITY DEFINER`, uses an empty
search path, calls `internal.require_service_role()`, and is executable only by
`service_role`; their tables have no direct API-role grants. Provider fetches
also have explicit per-call/operation deadlines and streaming response caps. See
the function README and deployment runbook before changing these limits.

An unavailable refresh cannot erase positive data still inside the 37-day
retention ceiling. Fenced finalization preserves the payload and original
`fetched_at`, marks it `stale`, records the current row-level cache error, and
sets a five-minute retry backoff. The iOS memo cache similarly admits only
schema-v2 or newer responses whose canonical UUID/name matches its request.
Successful public responses do not vary by Authorization, preserving shared
cache reuse instead of creating per-token origin traffic.

### Testing Supabase Functions and Tooling

Before opening a PR targeting `services/supabase`, gate both deployable
functions and repository tooling:

```bash
deno fmt --check services/supabase/functions services/supabase/scripts
deno lint --config services/supabase/functions/deno.json \
  services/supabase/functions services/supabase/scripts
make test-supabase-tooling
make validate-edge-dto-contract
(cd services/supabase/functions && deno task test)

deno run --allow-read=services/supabase \
  services/supabase/scripts/sync_function_deno_configs.ts --check
deno run --allow-read=services/supabase \
  services/supabase/scripts/validate_function_dependencies.ts
deno check --frozen \
  --config services/supabase/functions/<function>/deno.json \
  services/supabase/functions/<function>/index.ts
```

Every main push must pass the reusable **Supabase Candidate Validation /
Candidate readiness** check before backend release. PRs are optional and retain
their existing checks. The production job consumes this one exact-SHA validation
pass and selects mutations from the undeployed production-source range; see the
[direct-main policy](../../docs/release-evidence/README.md#direct-main-development-policy--september-22-2026).
A local source/unit pass cannot substitute for its exact-SHA migration replay,
database concurrency fixtures, pgTAP catalogs, lint, and advisors when the
fail-closed scope requires the complete gate.

`test_supabase_tooling.sh` dynamically type-checks every standard script and
runs every standard `*_test.ts`, including the ghost-user suites, both Supabase
skill contracts, and the static Function-caller contract. The project contract
locks its root `AGENTS.md` routing, valid package metadata, conditional
references, hosted-target safety, imperative migration mode, and indirection
through the exact CLI version gate. The user-skill contract validates the two
version-pinned packages under `skills/user`, their safety eval manifest, and the
recoverable installer; its shell test proves stale current and legacy copies are
backed up, symlinked, checked, and updated idempotently. The Function-caller
contract requires exact config/entrypoint parity and rejects literal calls from
any application target, workflow, worker, operator script, or migration to
missing routes; the one historical retired domesticated-purge schedule is
accepted only while its later unschedule evidence remains exact. The tooling
gate then tests and executes the isolated executable Identify and Captured Media
contracts and their Swift generators under the frozen tooling config,
syntax-checks every shell script, and runs every `*_test.sh`. It also rejects
complete secret-shaped `sb_secret_…` literals across repository files before
deployment. Tests must construct format-valid fake keys from separate fragments,
and the gate reports filenames rather than matching values. New conventionally
named tooling tests therefore enter the gate without editing CI.

`validate_edge_dto_contract.sh` is the shared isolated entrypoint used by both
the backend deployment workflow and the lightweight iOS project guardrail. It
runs the Identify and Captured Media validators. Consequently, an extension-only
decoder change anywhere under `apps/ios` or a stale generated historical-media
DTO is checked immediately without causing a production backend deployment.

`functions/_shared/identify/contract.ts` is the one source of truth for the
model output and final `{ success, data }` response. Its typed descriptor
generates both Vision and Describe provider schemas, infers deployed TypeScript
payload types, and executes recursive runtime validation for nested fields,
arrays, requiredness, nullability, enums, string/cardinality limits, safe
integers, and numeric bounds. Provider output is validated immediately after
JSON extraction. `functions/_shared/identify/googleSchema.ts` translates the
dependency-free projection into the pinned Google SDK through a structurally
typed adapter, so SDK schema-field changes fail Deno checking without loading
SDK runtime code into contract tooling. The complete payload is validated again
after cache hydration and server enrichment, before persistence or HTTP success;
invalid responses expose only the stable `identify_response_invalid` public
code. The successful envelope literal must be `success=true`; every route must
emit `blur_score`, `colors`, `candidates` (which may be `null`),
`estimated_size_cm` (which may be `null`), `image_quality`, and
`pet_identification` (which may be `null`), while biological-only enrichment
remains optional or nullable.

Audio-only prompt/schema/confidence references are versioned V2. The executable
`AUDIO_CONFIDENCE_DESCRIPTION` defines taxon, unresolved-presence, Human
identity, and non-biological classification confidence by result state. Both
audio-only routes share it; models, generation settings, thresholds and public
DTO shape are unchanged. Stored scores and earlier benchmark artifacts remain
immutable.

Provider field descriptions and system instructions are classification guidance;
the executable parser validates structure rather than the truth of visual
prominence. The processed-material normalizer can deterministically demote a
manufactured or processed object, but it cannot determine that a real organism
was merely incidental background content. Image-only `/identify` and
`/identify-multimodal` use the whole-frame primary-subject instruction. Mixed
image+audio requests use a separate blended instruction and do not currently
include that complete policy. The base `is_biological_subject` description also
flows into blended generation and is inherited by Describe, where its current
visual-only wording is a known semantic mismatch.

Changing `_shared/identify/contract.ts` or the shared schema can affect multiple
deployment graphs. For the current primary-subject change, the checked-in
planner selects `audio-spec`, `identify`, `identify-describe`, and
`identify-multimodal`; passing validation does not authorize deployment.

The same descriptor generates the marked Identify block in
`InferenceEdgeDTOs.swift`, including the full nested response graph, explicit
`CodingKeys`, and explicit `init(from:)` implementations. This makes custom
decoder replacement a Swift redeclaration error, while the fast contract gate
also rejects direct or aliased extensions and top-level redeclarations across
the complete `apps/ios` graph. Root Swift fields remain optional for
backward-compatible rollout, but the server runtime contract is strict before
delivery. `ai_reasoning` and `extracted_visual_traits` are intentionally
server-only because iOS receives reasoning through `insight_data` and does not
decode retained visual traits.

Every numeric contract node has finite bounds and is checked at runtime before
Swift decoding. Integers must also be JavaScript-safe; generated JSON integers
use signed Swift `Int` and JSON numbers use `Double`, avoiding implicit `UInt8`,
`Float`, or `CGFloat` narrowing. The validator has no compiler/parser dependency
and cannot accidentally resolve a shadow declaration: it imports the same
frozen, dependency-free contract code that the Edge runtime executes. Run
`make generate-edge-dto-contract` after an intentional contract change, review
the generated Swift diff, then run `make validate-edge-dto-contract`.

`functions/_shared/capturedMediaContract.ts` separately owns Captured Media Wire
V1 for `public.scans.captured_media`. It preserves the deployed Swift
outer-key/`_0` union while strictly bounding new HTTPS-only writes. Its
compatibility reader accepts legacy key aliases, description timestamps,
device-local references, nested video audio, and `[]`; canonical rewrites
discard retired/device-only fields and store `null` when no durable item
survives. The focused `validate_captured_media_dtos.ts` generator owns
`CapturedMediaWireDTOs.swift` and remains independent of the Gemini provider
schema. After an intentional media-wire change, run
`make generate-captured-media-dto-contract`, review the Swift diff, then run
`make validate-edge-dto-contract`.

The reviewed maintenance graph pins `@std/encoding` to 1.0.11 and the JSZip
archive-test dependency to 3.10.2. Supabase JS uses the reviewed 2.119.2 version
across the Edge fleet. Public web and internal admin own their pins in their
package manifests. JOSE 6.2.18 uses the Deno WebCrypto runtime for Apple RS256
identity verification and ES256 Apple client-secret/APNs signing. Real-crypto
tests retain fixed algorithm, issuer, audience, signature, expiry, and
safe-error behavior using only generated keys and synthetic JWKS responses.
Google Gen AI 3.6.1 explicitly selects `v1beta` and retains
`models.generateContent` with the existing model choices, schemas, thinking
budgets, 90-second HTTP timeout, and no SDK retry options. The explicit API
version preserves the existing route despite SDK 3 defaulting to `v1`; upgrading
the SDK does not activate a new API or model. The real-SDK tests in
`_shared/gemini_test.ts` intercept HTTP using synthetic input to check Field
Chat JSON, image/audio parts, schema constraints, thought exclusion, safety,
token usage, paid-key denial, single-attempt errors, and timeout cancellation.
These tests do not make paid provider calls or establish live model quality.
Hosted provider-comparison specifications accept the reviewed 2.23.0 and 2.24.0
SDKs, but staging, checking, and preparation require the complete exact source
identity, including its SDK. A historical bundle therefore requires its original
checkout and dependency graph; a new SDK requires a new reviewed bundle. The
frozen audio-prompt execution, continuation, and successor protocols remain
bound to their original 2.23.0 tooling. Use their original reviewed checkout;
2.24.0 audio trials require a separately versioned and reviewed protocol.
Dependency validation does not authorize any paid run or requalify old evidence.
See the
[dependency maintenance policy](../../docs/CONTRIBUTING.md#dependency-maintenance).

After changing a pin in `functions/deno.json`, regenerate the function-local
configs with `sync_function_deno_configs.ts`, refresh
`functions/dependencies.lock`, then regenerate the Field Chat bundle identities
with `generate_field_chat_deployment_identity.ts --write`. Commit the manifest,
lockfile, local configs, and generated identities together. CI rejects stale
generated configs, unlocked packages, direct runtime specifiers, and any missing
or stale `config.toml` function entry. When the fleet changes, fix the reported
name mismatch; never update a numeric expected-function count.

The checked-in `deno task test` is the canonical complete function source and
unit suite. Its read allowlist includes the function tree plus migrations,
monitor scripts, the complete pgTAP fixture directory, Supabase config,
repository workflows, iOS contract surfaces, and the waitlist route inspected by
security contract tests. Deployment CI runs it after migrating the disposable
database so database-backed cases cannot silently skip. Do not replace it in CI
with a selected test subset.

Selected source-inspection lanes retain narrow permissions, but their
`--allow-read` lists must include every transitive filesystem root they inspect.
The focused DwC-A lane therefore grants the complete `supabase/tests` fixture
root and `../apps/ios` source root from the workflow's `services` working
directory. `scripts/tooling_gate_test.ts` rejects removal of either root while
the scan-finalization/DwC-A contract remains selected. Passing tests before a
later permission denial does not constitute a successful lane or release
evidence.

Operational workflows run Deno with frozen dependencies and explicit
Supabase-host, environment-variable, and output-path permissions. The taxonomy
import runs with `contents: read` and cannot read a checkout credential; its
checklist artifact is committed by a separate five-minute writer. There are no
other reviewed `contents: write` paths; Xcode Organizer owns iOS distribution
without repository write access. Account deletion, DwC-A, and RevenueCat health
clients additionally enforce a 15-second deadline and streaming 64 KiB response
ceiling beneath `supabase-js`; the detailed scan-media monitor uses the same
deadline with a 2 MiB ceiling for its bounded sample report.

Run it directly:

```bash
cd services/supabase/functions
deno task test
```

### Testing Database Migrations

Media durability migrations have an additional static contract test that runs
without a local Postgres instance. It checks the normalized scan-media lifecycle
schema, the scan-ingestion job ledger, the drift-repair SQL that must run before
media reconciliation indexes are created, and the source-aware uniqueness repair
for generated versus promoted capture-upload rows. The canonical-order repair
contract additionally requires temporary allocation across every generated
lifecycle state, deterministic non-ready compaction after ready media, and a
pgTAP fixture where non-ready rows occupy both the canonical destination and the
former temporary destination.

The same migration contract suite covers the identification-latency migration:
service-role-only RPC grants, the atomic ingestion setup function, combined
dictionary hydration, and the RLS-protected deferred-context table/trigger. It
also guards the APNs device-token repair so PostgreSQL format validation and
32...512 character length validation remain separate. The executable pgTAP
coverage in `tests/push_device_registration.sql` accepts a normal 64-character
hex token and rejects short, oversized, and non-hex tokens.

Species-count projection has paired tests:

- `_tests/speciesCountTriggerMigrationContract.test.ts` rejects restoration of
  `COUNT(DISTINCT ...)`, row-level triggers, missing transition tables, unsafe
  ACLs/search paths, removal of deterministic user locking, or a table lock
  outside the explicit whole-cutover transaction.
- `tests/species_count_trigger_security.sql` checks the live catalog plus bulk
  insert, unrelated update, owner transfer, species replacement, duplicate, scan
  deletion, and dictionary `SET NULL` behavior. It deliberately corrupts one
  projected total before an unrelated update to prove no hidden full-history
  recount still runs.

The suite also locks the Explore current-scan reference exclusion helper and the
unchanged `get_explore_post_detail` response projection. Run the static contract
plus the executable DB case after changing species-reference ordering,
blocked-media handling, legacy fallback, or scan media fields:

Public species stats have both static and executable security contracts:

- `_tests/speciesObservationStatsCoverage.test.ts` prevents removal of
  dictionary binding, deadlines, body limits, or fenced RPC calls.
- `_tests/speciesObservationStatsMigrationContract.test.ts` locks rates, ACLs,
  lease duration, negative TTLs, and finalization fencing.
- `tests/species_observation_stats_security.sql` executes canonical denial,
  persistent rate accounting, cross-isolate claim suppression, expired-token
  fencing, cache-race closure, and API-role ACL checks.

`_tests/migrationExecutionContract.test.ts` lexically masks comments and
inspects executable direct and dynamic SQL before rejecting concurrent
`CREATE INDEX`, `DROP INDEX`, or `REINDEX`. The public-schema migration contract
separately rejects top-level transaction-control aliases in new migrations after
masking quoted values and routine bodies. Supabase CLI `2.109.1` owns the
migration transaction and history boundary. Its normal apply path wraps
pipeline-compatible statements with the history insert, but fresh replay also
passes immutable historical compatibility artifacts. Top-level timeout guards
therefore use session `SET` plus matching `RESET`, never `SET LOCAL`, so they
work in either execution mode.

`_tests/publicSchemaSecurityMigrationContract.test.ts` also locks effective RLS
for every migration-created public table, final reaction-table grants, global
and schema default ACLs, and catalog-driven user-FK index rules.
`tests/public_schema_security.sql` verifies those behaviors in a fully migrated
PostgreSQL 17 catalog. For a large production table, create the index in a
separately supervised owner session outside `db push`, verify both
`pg_index.indisvalid` and `indisready`, and retry the unchanged size-gated
migration. A partitioned parent requires valid leaf indexes and a reviewed
metadata-only parent operation.

Preferred species-name storage has a focused pair of contracts for migration
`20260904190000_harden_user_species_preferences_rls.sql`:

- `_tests/speciesPreferenceRLSMigrationContract.test.ts` locks effective RLS,
  the authenticated-only owner policy, init-plan `auth.uid()` predicates, and
  the exact least-privilege grant set.
- `tests/species_preference_rls_security.sql` runs against a fully migrated
  disposable catalog and proves owner CRUD, cross-account and anonymous denial,
  absence of authenticated `TRUNCATE`, and rejection above the existing
  200-character preferred-name bound.

The iOS client reaches this table directly through PostgREST under RLS; there is
no species-preference Edge Function to deploy. The local account partition,
tombstone convergence, and V50→V51 migration boundary are documented in the
[canonical database guide](../../docs/backend-and-data/02-supabase-edge-and-database.md#species-preferred-name-sync)
and
[schema contract](../../docs/backend-and-data/04-database-schema.md#user_species_preferences).

```bash
deno test --allow-read \
  services/supabase/functions/_tests/migrationMediaContract.test.ts
SUPABASE_DB_TEST_URL="postgresql://postgres:postgres@127.0.0.1:54322/postgres" \
  deno test --allow-env --allow-net \
  --filter "excludes only the current scan media" \
  services/supabase/functions/_tests/explorePostDetailDb.test.ts
```

Run the focused checks from the repository root after the local Supabase stack
is available:

```bash
make validate-supabase-migrations
make test-supabase-privileged-routines
bash services/supabase/scripts/test_database_catalogs.sh
```

Keep the pgTAP fixture local; do not substitute `--linked`. Before deploying a
database repair, run `supabase --workdir services db push --linked --dry-run`
and confirm only the reviewed migrations appear. After deployment, run
`supabase --workdir services migration list --linked`, then inspect
`pg_constraint` read-only. For the APNs repair, both
`user_push_devices_device_token_format_check` and
`user_push_devices_device_token_length_check` must exist with
`convalidated = true`. The migration is database-only; the existing
`register-push-device` Edge Function does not need redeployment.

For the scan-media uniqueness repair, the legacy
`scan_media_assets_scan_id_order_index_key` constraint must be absent. The
`idx_scan_media_assets_generated_unique` partial unique index must cover
`(scan_id, source, role, order_index)` only for `scan_refresh` and `backfill`,
and `idx_scan_media_assets_upload_session_unique` must cover
`(upload_session_id, order_index)` only when the upload session is present. This
allows a promoted `capture_upload` audit row to coexist with its generated ready
row while still rejecting duplicate positions within either writer contract.

Field trips migrations also have static contract coverage. The current chain is
V1 template/progress/publication storage, V2 guided detail/start/pins, V3
Community/activity, and V4 curated Seasonal Challenges with explicit joins,
challenge progress, badges, challenge entries, and optional Explore hashtag
suggestions. The contextual objective-guide migration supplies structured Tips,
`20260717195751_active_outing_capture_context.sql` adds the private service-role
capture read model.
`20260717213641_preserve_standard_outings_in_capture_context.sql` keeps the
underlying standard field trip visible after a Seasonal Challenge join while
still ignoring challenge-specific progress.
`20260717224544_retire_forest_edges_outing.sql` deactivates the Forest Edges
placeholder without deleting historical user data.
`20260718043218_expose_field_trip_completion_scan_ids.sql` adds the completing
scan ID to the private catalog/detail projections while restricting both RPCs to
`service_role`. `20260718051748_expose_field_trip_publication_status.sql` adds
the owner's active non-deleted publication ID/timestamp to private template
detail only. `20260718150932_add_credited_field_trip_progress.sql` extends both
standard and Seasonal Challenge scan-progress responses with the level
number/title and completed/target counts credited by the scan. It preserves the
existing RPC signatures, permissions, and response fields; the added fields let
a level-completion toast show the completed level rather than the newly active
level. `20260718162409_scope_credited_progress_to_current_attempt.sql` scopes
those credited counts to checklist items matched by the current application
attempt, so re-identifying an older scan cannot duplicate a destination or reuse
a previous level's ring.
`20260722025411_persistent_field_trip_scan_contributions.sql` adds the private
selected-goal preference, deterministic one-credit ranking, correction support,
and scan contribution projection.
`20260722064704_harden_atomic_field_trip_progress.sql` moves standard progress,
Event progress, preference persistence, first-outing achievement evaluation, and
the scan-revision receipt into one transaction. Scan insertion/correction
triggers call that boundary from the ingestion pipeline. The migration also
repairs completed-outing publication item materialization, removes the pin RPC's
temporary-table dependency, and revokes all Field trip/Event `SECURITY DEFINER`
functions from `PUBLIC`, `anon`, and `authenticated`; only `service_role` may
execute them. `20260722195453_exclude_ants_from_bee_wasp_goal.sql` first
excludes `Formicidae` from Park Pollinators' Hymenoptera goal and repairs
ant-backed progress. `20260722211636_tighten_field_trip_goal_matching.sql` adds
conjunctive taxonomy-plus-signal matching, finalizes **Bee or wasp** as
Hymenoptera plus `bee|wasp`, narrows active Spider/Butterfly/plant/animal goals,
aligns unverifiable Park prompt copy with saved-scan evidence, and repairs
progress credited by the former broader rules.
`20260730023042_gate_field_trip_progress_by_confidence.sql` then requires an
unreviewed AI identification to meet its inference tier's Possible-match
boundary (`Flash >= 0.75`, `Pro >= 0.65`), while explicit confirmations and
confirmed corrections/resolutions remain eligible. It repairs prior weak-match
credit without discarding the pending selected-goal preference. The forward
repair has a ten-second lock timeout and five-minute statement timeout; either
timeout fails deployment and must be investigated rather than weakened.
Confidence, inference tier, confirmation, and the pending preference are carried
in the atomic receipt revision. A later downgrade to weak unreviewed evidence
removes standard/Event credit even after completion, reopens progress, clears
derived Event badges, and soft-deletes invalid completion publications/entries.
`20260924062640_gate_field_trip_progress_by_subject.sql` also requires resolved
non-Human taxonomy, excludes Human overrides and unresolved/non-biological
subjects, and makes override-only edits invalidate the atomic receipt. The
existing confidence helper and thresholds stay unchanged. Its bounded repair
reuses atomic reconciliation for affected historical credit/receipts, retaining
valid receipts and pending goals.

`20260802053044_simplify_backyard_and_pollinator_levels.sql` preserves checklist
identities while changing both starter outings to 2/4/4 progressions.
`20260803015025_auto_enroll_backyard_safari_level_one.sql` then backfills an
active Level 1 trip/activity window for accounts without Backyard Safari state
and installs a database-only `public.users` insert trigger for future signed-in
and ghost accounts. Conflict handling is insert-only so stopped, reset, and
completed state is never resumed. The active row retains the existing
profile-visible status-only contract but exposes no scan evidence. The contract
suite verifies caller identity, role grants, ordering/filtering clauses, private
completion links/status, credited progress in both RPCs, and the absence of
evidence from public/capture projections. The `field-trips` Edge layer
additionally decorates template-detail and lifecycle detail responses with a
bounded public species-reference projection. Its reviewed goal catalog maps
broad objectives to illustrative scientific names without changing SQL matching,
batches `species_dictionary` and `species_reference_images`, and emits at most
one Naturebook, Wikipedia, and GBIF candidate per goal. A normalized-cache miss
for one of the six carousel-eligible current-level goals uses the shared bounded
external enrichment helper with at most three lookups in flight; provider
failure does not fail template detail. Catalog, capture, Event, profile,
publication, and Explore responses remain unchanged.
`fieldTripCaptureContextDb.test.ts` additionally executes the
filtering/order/privacy contract, while `fieldTripProgressDb.test.ts` exercises
standard/challenge credited counts, level advancement, exact tier boundaries,
pending-preference retention, weak-match confirmation, evidence-downgrade
reopening, re-identification, idempotent reapplication, and representative
positive/negative cases for every narrowed active goal.
`fieldTripAtomicProgressDb.test.ts` proves rollback when the Event half fails,
`fieldTripSecurityDb.test.ts` enumerates runtime execute privileges, and
`fieldTripPublicationDb.test.ts` executes publication materialization. These
require the local Postgres stack; a connection skip is not database validation.

Explore identity integration coverage in `_tests/exploreIdentityDb.test.ts`
executes the public projection and ownership-repair functions against Postgres.
It verifies custom-avatar precedence, no row rewrite after identity convergence,
ownership repair, and service-role-only execution. Database helpers use the
standard local URL when `SUPABASE_DB_TEST_URL` is absent and may report a skip
when that default stack is unavailable. When `SUPABASE_DB_TEST_URL` is set
explicitly, a connection failure fails the test; this is the required mode for
CI and release validation.

The shared Explore fixture snapshots scan media by calling
`public.refresh_explore_post_media(...)` after inserting a post. Pass
`refreshMedia: false` only when a test intentionally models a partial post write
or supplies its own deterministic `explore_post_media` rows. Public Explore
reads are post-media based: changing scan geoprivacy or clearing
`scans.image_storage_urls` does not retroactively remove an existing public
snapshot. Tests for media removal must exercise the cleanup contract by removing
the post-owned media. Expected database errors inside the helper's transaction
must use a savepoint and roll back to it before making subsequent assertions.

```bash
SUPABASE_DB_TEST_URL="postgresql://postgres:postgres@127.0.0.1:54322/postgres" \
  deno test --allow-env --allow-net \
  services/supabase/functions/_tests/exploreIdentityDb.test.ts
```

From the repo root:

```bash
make validate-supabase-migrations
```

## Local Development

Use Supabase CLI `2.109.1` for release-equivalent local verification because CI
pins that exact reviewed version and the migration execution/replay contract is
tested against it. Treat another version as an intentional pin upgrade that
requires rerunning and reviewing all migration contracts. The discovery-based
`validate_migration_contracts.sh` entrypoint is shared by the Make target and
deploy workflow, so a new conventionally named contract cannot fall out through
list drift. The repository keeps every migration compatible with fresh-schema
replay rather than depending on CLI-specific concurrent-index handling. The
local email catcher uses the current `[local_smtp]` configuration section.
Confirm the local version before database verification:

```bash
supabase --version
```

The shared catalog gate and mutation-capable Make targets enforce this exact pin
before touching a database or deploying a Function. A version mismatch fails
before config parsing, migration replay, or network mutation; upgrade or switch
the local CLI instead of rewriting `config.toml` for an older parser.

From the repo root, point the Supabase CLI at the backend service directory:

```bash
# Start local Supabase stack
supabase --workdir services start

# Serve edge functions locally
FUNCTION_NAME=your-function-name
supabase --workdir services functions serve "$FUNCTION_NAME"
```

### Ghost User Audit

Use the read-only audit before considering any anonymous-user cleanup. It reads
Auth Admin users plus public activity tables, classifies likely empty ghost
profiles, and writes reviewable JSON/CSV/Markdown snapshots. The audit also
calls the service-role-only protected-source RPC; prepared handoffs and merged
receipts awaiting Auth cleanup count as activity and can never become deletion
candidates. The automatically created, untouched Backyard Safari Level 1 trip
does not count as activity; the execute-time database guard recognizes only that
exact trip/period baseline and blocks any progress or lifecycle change. It does
not delete or mutate data.

```bash
SUPABASE_URL="https://<project>.supabase.co" \
SUPABASE_SECRET_KEY="<sb_secret_...>" \
make audit-ghost-users ARGS="--snapshot-json /tmp/ghost-users.json --snapshot-csv /tmp/ghost-users.csv --summary-md /tmp/ghost-users.md"
```

`SUPABASE_SERVICE_ROLE_KEY` is still accepted for older projects, but new
Supabase projects should use a secret key from Settings > API Keys.

Create a one-column `id` or `user_id` CSV containing every beta tester, team
member, or other account that must survive even if it currently appears empty.
Then review cleanup candidates using a fresh RevenueCat **Export all** file. The
dry-run is offline and performs no Supabase or RevenueCat mutations.

```bash
make cleanup-ghost-users ARGS='--snapshot-json /secure/ghost-users.json --revenuecat-customers-csv /secure/revenuecat-customers.csv.gz --protected-cohort-csv /secure/protected-cohort.csv --threshold-days 30 --limit 10 --output-json /secure/ghost-cleanup-plan.json'
```

The plan excludes every protected cohort member and any account with an email,
non-anonymous identity, paid/pass projection, custom identity, audited activity,
RevenueCat purchase/promotion, alias/case variant, multiple linked customers, or
customer-attribute evidence or recent/unknown provider use. Execute also refuses
an audit with an unread activity source or an older audit contract version.
Review the identity-bearing JSON, retain its exact `candidate_sha256` and
`selected_count`, and start with a tiny batch:

```bash
SUPABASE_URL="https://<project>.supabase.co" \
SUPABASE_SECRET_KEY="<sb_secret_...>" \
REVENUECAT_CLEANUP_V2_API_KEY="<sk_...>" \
make cleanup-ghost-users ARGS='--snapshot-json /secure/ghost-users.json --revenuecat-customers-csv /secure/revenuecat-customers.csv.gz --protected-cohort-csv /secure/protected-cohort.csv --threshold-days 30 --limit 5 --execute --confirm-delete-likely-empty-ghosts --approved-plan-sha256 <sha> --confirm-count 5 --project-id <proj...> --output-json /secure/ghost-cleanup-results.json'
```

Execute first calls the database inspector, then reserves the identity and
performs **GET-only** live RevenueCat V2 customer, alias, subscription,
purchase, and event checks. It does not call the V1 get-or-create endpoint and
does not delete the RevenueCat customer. If provider state is absent or proven
empty, `request_empty_ghost_account_deletion(...)` reruns the exhaustive
database guard and atomically enters the existing relational → R2 storage →
provider → Auth deletion state machine. Auth remains until the 25-hour delayed
storage verification completes. The reservation and Ghost-login handoff share an
advisory lock, so upgrades and cleanup cannot cross.

After all accepted Supabase jobs reach `completed`, take a new Auth audit and
RevenueCat export. Only then run the separate `cleanup-revenuecat-shells`
dry-run/apply workflow to erase newly orphaned provider shells that still pass
its live checks. Never reverse these steps, never directly delete Auth or
`public.users`, and never infer that two UUID Ghosts are duplicates. An account
is removable only because every required source proves it is an empty shell.

## Deployment

Run **Supabase Candidate Validation** when the goal is release evidence without
production access. Do not dispatch the production workflow merely to prove a
candidate. `.github/workflows/deploy.yml` first reuses the same validation gate;
only its dependent `deploy` job enters GitHub `Production`, receives secrets,
pushes migrations, deploys Functions, and performs production smokes.

### Database Migrations

```bash
supabase --workdir services db push
```

Do not bypass the privileged-routine gate for a manual push. Run
`make test-supabase-privileged-routines` against the fully migrated local
catalog, capture a hosted `--report` audit before the push, and require a clean
`make audit-supabase-privileged-routines` result after it.

### Edge Functions

```bash
supabase --workdir services functions deploy
```

That command is the emergency/manual full-fleet path. Production CI computes the
affected functions from the transitive runtime import graph, excludes erased
explicit type-only edges, deploys bounded batches, and isolates retries to
members of a failed batch. Local bundling uses one job so each Function retains
Deno config discovery and access to the mounted shared frozen lock. The helper
requires Docker and CLI `2.109.1`, prepares its `edge-runtime:v1.74.2` image via
Supabase's ECR → GHCR → Docker Hub mirrors, and tags the selected mirror as the
CLI's canonical ECR image. All mirrors failing stops deployment. API bundling is
excluded because its source upload omits the referenced shared lock. Whole-tree
Deno checks still validate compile-only imports. A manual workflow dispatch
intentionally selects the full fleet. Every deployment finishes with a
graph-derived all-route handler-marker probe, followed by stricter fail-closed
authorization probes for fifteen customer-critical scan, signing, share-state,
Explore media-incident, Field Chat, dictionary search, Community,
identity-handoff, and deletion routes. It then reaches the exact no-write
SQLSTATE `22023` boundary in `ensure_scan_user_profile`,
`publish_scan_to_explore_atomically`,
`request_community_identification_atomically`, `recover_missing_owned_scan`,
`get_media_abandoned_scan_recovery_proofs`, `reserve_field_chat_send`, and
`recover_stale_field_chat_quota` with server authority. It also reaches the
no-write validation boundaries for `issue_signout_purchase_handoff`,
`complete_signout_purchase_handoff`, and
`claim_revenuecat_reconciliation_for_user`, validates the aggregate-only
`get_revenuecat_reconciliation_health` response, then reaches the exact
`begin_purchase_principal_resolution`, `complete_purchase_principal_resolution`,
`prepare_purchase_principal_signout_rotation`,
`claim_purchase_principal_signout_rotation`, and
`cancel_purchase_principal_signout_rotation` validation boundaries and validates
both `get_purchase_principal_health` and
`get_purchase_principal_signout_rotation_health`. The workflow-owned
`critical_service_rpc_names` array is the authoritative complete inventory; the
documentation contract requires every entry to retain both a server-authorized
non-mutating probe and its public-credential denial. The
`revoke_account_access_grant` probe uses a null grant ID and requires the
literal `false`, so it proves reachability without changing a real grant. The
workflow proves every real anon/publishable project credential remains denied
from every routine in the workflow-owned `critical_service_rpc_names` inventory.

This verifies PostgREST schema-cache readiness and production grants without
creating a fixture or logging a response body. Database migrations still run
before function deployment, so same-release schema changes must follow
expand/migrate/contract compatibility: the migration must remain safe for the
currently live function version, and destructive cleanup ships only after the
new readers/writers are proven live.

For identification-latency releases, apply migrations before deploying function
code that calls the new RPCs, then stage the client and Edge rollout using the
gates in `docs/backend-and-data/06-supabase-deployment-runbook.md`. Do not force
an Edge region without the documented A/B evidence.

For Field Chat reliability releases, apply
`20260729163616_reserve_field_chat_sends_atomically.sql` before either chat
function and include `20260730180000_bind_field_chat_rows_to_subjects.sql`
before release acceptance. For Dictionary Field Chat, additionally apply
`20260821030027_add_species_dictionary_field_chat.sql` before any updated chat
Function, not only the new route, followed by
`20260824210544_preserve_field_chat_daily_usage.sql`. Deploy `insight-chat`,
`explore-post-chat`, and `species-dictionary-chat` from the same exact SHA, then
stage same-key replay/conflict, different-key concurrency in one conversation,
28/29/30-row boundaries, a 19-to-20 send transition split across all three chat
families, deletion without daily-allowance restoration, cross-bound-row
rejection, feedback ACLs, and the ten-minute stale-quota path before releasing
iOS. An RPC timeout, malformed admission row, or missing migration must remain a
retryable `503` without provider dispatch.

Those are ordered rollout steps only after explicit production authorization and
every checked-in hold criterion passes. The current candidate must not apply the
migration or deploy any of the three updated bundles to production.

Automatic iOS ambiguous replay uses the stable send UUID, and refusals are
Dictionary-specific. Conversation creation is owned by the atomic reservation
RPC after daily and conversation admission succeeds; all three route-local
pre-create helpers have been removed. Swift and Deno execute the same 64-scalar
label fixture, including U+2013 EN DASH, U+0085 whitespace normalization, and
U+FEFF rejection. Database time advances the cutover only to closed `ready`. The
current route probe observes the shared `atomic-admission-v1` compatibility
marker plus each route's candidate-derived bundle digest, and activation stores
all three live identities. Database `ready` force-selects the full Field Chat
fleet even after the migration becomes the deployment baseline. The current
handler test executes the post-authenticated core, not a hosted real-token HTTP
request. The checked-in `species_dictionary_chat_production_hold` is inactive
under the owner-authorized beta decision above. Candidate Validation and the
source-status job still precede the GitHub `Production` environment. The
exact-SHA Production job verifies live branch/environment controls
automatically, without a renewed manual clearance record on every commit.
Non-skipped backend tests remain required. Hosted real-token, complete same-SHA
iOS, released-V49 install-over, and external approval records remain incomplete
full-release checklist items, not active backend deployment prerequisites.

For the Field trip Scan indicator and starter enrollment, apply the complete
ordered Field trip chain through
`20260803015025_auto_enroll_backyard_safari_level_one.sql`, followed by
`20260808215410_restore_field_trip_capture_entitlement_helper_access.sql`, then
`20260808230028_restore_field_trip_capture_context_source_reads.sql`, before
deploying `field-trips`. The first repair preserves the capture projection as
`SECURITY INVOKER` and grants `service_role` only the private
`user_has_effective_pro(uuid)` execute dependency introduced by the functional
entitlement rewrite. The second grants that invoker `SELECT` on only the six
relations its projection reads: `users`, `user_field_trips`,
`field_trip_templates`, `field_trip_levels`, `user_field_trip_item_completions`,
and `field_trip_checklist_items`. It adds no mutation privilege; `anon` and
`authenticated` remain denied. Smoke-test the authenticated `capture_context`
action before releasing the iOS client. A new signed-in account and ghost
account must each receive exactly one Backyard Safari Level 1 row and one open
period. Direct API roles cannot execute the capture RPC or internal enrollment
function; only the verified Edge action invokes the RPC with `service_role`. The
long-term client/source boundary and extension rules are recorded in
`docs/rfcs/active-capture-goal-context.md`.

The production workflow runs `audit_field_trip_capture_context_acl.ts --enforce`
in a read-only transaction immediately after migrations. It fails closed on
capture/helper execution drift, an unsafe security mode or search path, a
changed qualified dependency shape, or any missing `service_role` read among
those six relations, without reading user rows.

To disable future enrollment, ship a new forward migration that drops
`auto_enroll_backyard_safari_level_one_on_user_insert` from `public.users`, then
drops `internal.auto_enroll_backyard_safari_level_one()`. Preserve all existing
trip, period, and completion rows.

For completed-goal thumbnails, also apply
`20260718043218_expose_field_trip_completion_scan_ids.sql` before releasing the
iOS client. Smoke-test that catalog/detail return the exact completion
`scan_id`, direct client roles cannot execute those RPCs, and public profile,
publication, challenge, Explore, and capture-context payloads remain
evidence-free.

For the Private/Published detail badge, apply
`20260718051748_expose_field_trip_publication_status.sql` before releasing the
iOS surface. Verify only private template detail receives the requesting owner's
active publication ID/timestamp and that direct client roles remain unable to
execute the RPC.

For credited scan-progress notifications, apply
`20260718150932_add_credited_field_trip_progress.sql` and then
`20260718162409_scope_credited_progress_to_current_attempt.sql` before releasing
the iOS toast surface. Verify partial progress, level advancement, final
completion, multiple standard/challenge destinations, re-identification after
level advancement, and idempotent reapplication. Those two migrations add only
response fields; legacy clients ignore them and newer clients fall back to
current counts until the migrations are live. The later persistent-contribution
release adds optional `preferred_goal` to the request.

For persistent Insight contribution cards and selected-goal preference, apply
`20260719045306_first_field_trip_achievement.sql`,
`20260719160750_field_trip_lifecycle_controls.sql`,
`20260720014446_update_backyard_safari_copy.sql`,
`20260722025411_persistent_field_trip_scan_contributions.sql`,
`20260722064704_harden_atomic_field_trip_progress.sql`,
`20260722195453_exclude_ants_from_bee_wasp_goal.sql`, and
`20260722211636_tighten_field_trip_goal_matching.sql`, followed by
`20260730023042_gate_field_trip_progress_by_confidence.sql`,
`20260802053044_simplify_backyard_and_pollinator_levels.sql`, and
`20260803015025_auto_enroll_backyard_safari_level_one.sql`, in order. Then
deploy the scan-ingestion functions and `field-trips` before the iOS client.
Smoke-test optional `preferred_goal`, Possible-match boundaries, weak-match
confirmation and downgrade reopening, pending-hint retention, one credit per
outing/Event, deterministic fallback, correction removal/move, bee/wasp
acceptance with ant and sawfly rejection, the representative negative-match
matrix, transactional rollback, receipt replay, publication, and
`scan_contributions`. Direct client roles must not read either private progress
table or execute any Field trip/Event `SECURITY DEFINER` RPC; contribution
payloads must contain no media, coordinates, place labels, notes, or public
evidence. Older clients omit the preference and remain compatible.

## Explore Unicode emoji reactions

The observation post/comment reaction implementation uses the pinned Unicode
17.0 catalog, idempotent setters, bounded summary pages, and capability-safe
activity/push delivery. New native clients use `set-explore-post-reaction`,
`set-explore-comment-reaction`, and `get-explore-reactions`; the comment-toggle
route remains for older clients. Reaction storage and notification RPCs are
service-only behind authenticated handlers.

Read the
[API and rollout contract](../../docs/backend-and-data/05-api-contracts.md#explore-emoji-reactions-2026-09-18),
[database contract](../../docs/backend-and-data/04-database-schema.md#explore-unicode-reactions-2026-09-18),
[catalog maintenance guide](../../resources/emoji/README.md), and
[verification matrix](../../docs/development-guides/08-testing-strategy.md#explore-emoji-reaction-verification).
The enum migration precedes the dependent reaction migration; prepare the
affected Edge bundles before the native app. Local verification is not hosted
deployment authorization.

Detail reactor identities use `get-explore-post-reactors` and its guarded
`get_explore_post_reactors` RPC. Native ownership is
`ExplorePostReactorsViewModel` plus the typed detail sheet; see the
[people API](../../docs/backend-and-data/05-api-contracts.md#post-reaction-people).

## Reported content projection

`20260927220537_hide_reported_explore_posts.sql` filters the reporter out of
canonical/independent post readers and reused reference media without changing
moderation statuses. The authenticated `species-dictionary-for-viewer` endpoint
complements the preserved anonymous dictionary route.

Current composition integration uses input5/result6 and reader14 for native
page/state, selection, review/Undo and enrollment reconciliation. The dedicated
analyze/recovery routes and native retained owners are connected locally; all
new runtime gates remain default-off and undeployed. Completion selects the new
version atomically, with immutable private operation proof and replay safety.
See the
[composition contract](../../docs/backend-and-data/05-api-contracts.md#prepared-shared-toolbar-composition-contract--november-14).
The following earlier-generation notes describe their original preparation
boundary, not the current reader14 implementation.

The prepared history owner now also contains private-bucket evidence storage,
owner receipt resolution and an erasure worker seam. Its media gates remain
closed; read adapter/endpoint source is prepared, with no deployed route or
worker schedule, and result V1 append still accepts descriptions only. The
separate gated V2 photo binder now joins ready receipts to funded completion;
native page/state reader 11 accepts V1–V5 while private photo resolution remains
V2-only on protocol 8. The separate default-off backend audio path binds input 3
to immutable WAV receipts and emits result 4 for reader 10. Action RPCs accept
readers 9/10 with whole-audio-history refusal for reader 9. Native V4 review and
receipt-bound confirmation/rejection Undo use strict reader-10 tickets. Explicit
V4 selection/selection Undo use the existing retained projection and receipt
transaction. Candidate selection, publication and selected chat remain
unavailable for V4; prepared audio execution remains default-off. V5 history is
read-only: selection, review, source reuse, publication and selected chat remain
unavailable. Queue-level video execution does not install a video editor route.
No activation is authorized. See the canonical
[protected evidence lifecycle](../../docs/backend-and-data/05-api-contracts.md#prepared-protected-evidence-lifecycle).

The prepared `analysisHistory/intent.ts` owner and funded-child migration now
freeze description-only input, account one provider invocation and atomically
append a result with shared complimentary settlement. Admission/dispatch gates
remain closed; there is no live provider or recovery caller. See the
[private lifecycle contract](../../docs/backend-and-data/05-api-contracts.md#prepared-funded-child-analysis-lifecycle).

The original prepared protocol-8 read slice added mixed immutable V1/V2 owner
pages, `resolve-history-photo` authenticated temporary photo delivery, and
native `ObservationHistoryPhotoReference` / `ObservationHistoryPhotoLoader`
validation. All gates and ordinary app access remain closed; explicit injected
qualification UI exists. The canonical contract is
[protocol-8 owner reads](../../docs/backend-and-data/05-api-contracts.md#prepared-protocol-8-reads-and-private-photo-resolution).

### Prepared analysis orchestration — 2026-10-03

`analyze-observation` owns authenticated V1/V2 child-analysis submission;
`recover-observation-analyses` completes received outcomes/drafts without
another AI dispatch. Migration `20261003074429` introduces exclusive work
claims, immutable canonical checkpoints and service-only lifecycle wrappers. All
gates remain false and no route/schedule is deployed. Enrollment, normal native
presentation, public/chat snapshots and explicit erasure delivery remain
activation requirements. See the function READMEs and canonical API contract.

The prepared history backend additionally includes protocol-9
saved-identification enrollment, held by `saved_import_enabled` and existing
rollout gates. It preserves current server corrections/reviews and explicitly
marks unavailable original execution evidence. The original V56 reader added
protocol-9 saved imports with unknown completion dates; current native
page/state reads use reader 11, while enrollment retains reader 9. Ordinary
installation remains held. See the
[owner enrollment contract](../../docs/backend-and-data/05-api-contracts.md#prepared-saved-identification-enrollment-and-protocol-9)
before extending or enabling this path.

The separate `get_owned_observation_analysis_state` RPC and Deno/native state
decoders now bind one selected or preview result to its current authority and
observation revision. Its independent `state_reader_enabled` gate remains false.
No local authority persistence or restore caller is connected. See the
[state contract](../../docs/backend-and-data/05-api-contracts.md#prepared-owner-observation-state-read).

Prepared reader-9/10 selection now has an authenticated owner RPC,
`select_owned_observation_analysis`, and native live adapter. The new
`selection_api_enabled` gate remains false. Exact durable success and
revision-conflict outcomes share one immutable ledger and replay after admission
gates close, subject to owner/deletion fences. Native acknowledgment still needs
a current-state read. No ordinary Restore/Undo caller or reconciliation worker
is enabled. See the
[selection contract](../../docs/backend-and-data/05-api-contracts.md#prepared-native-selection-requests-and-undo-receipts).

Prepared reader-9/10 owner review now includes
`review_owned_observation_analysis` for Reject/Undo, a private immutable outcome
ledger, and a separate default-false `rejection_api_enabled` gate. Legacy review
and community writers refuse enrolled observations rather than transferring
scan-row authority to the selected result. `analysisHistory/review.ts` owns the
wire contract and `identify/legacyReview.ts` owns Edge preflight; SQL commit
checks remain authoritative. See the
[analysis-bound review contract](../../docs/backend-and-data/05-api-contracts.md#prepared-analysis-bound-reject-and-undo).
Native review admission, community/publication integration and ordinary history
activation remain outstanding. Confirmation is separately prepared below.

The prepared rejection recovery lookup shares mutation-time target/receipt
eligibility while exposing no receipt body. Its existing rejection/reader gates
remain disabled; cross-device native admission is a separate checkpoint. See the
[rejection recovery contract](../../docs/backend-and-data/05-api-contracts.md#prepared-cross-device-rejection-undo-discovery).

## Prepared analysis-bound confirmation

[`confirm-observation-analysis`](functions/confirm-observation-analysis/README.md)
adds default-off confirmation of a named history result. Immutable admission
precedes dictionary verification; completion rechecks observation and review
revisions and stores a replayable outcome. Confirmation never selects a result
or transfers authority between results. The
[canonical API contract](../../docs/backend-and-data/05-api-contracts.md#prepared-analysis-bound-confirmation)
owns held legacy/community behavior, retry semantics and remaining native and
rollout work. This source preparation authorizes no deployment or activation.

The candidate-provenance backend checkpoint adds schema-2 `confirm_name` with an
analysis-scoped raw ordinal and fixed representation. Both phases validate
membership in the immutable species-candidate array; receipts preserve the
reference, and confirmation Undo validates the same association. Schema-1
requests replay unchanged. Rankless legacy and opaque imported candidates stay
unsupported. The native producer and existing alternatives-control wiring are
separate checkpoints; this changes no card layout or activation gate.

## Private community authority foundation

The database-only community binding and reconciliation layer now preserves an
explicit analysis subject and a durable source revision. No endpoint, public
publisher, scheduler or API execution grant is enabled. Existing community
requests are not migrated; new registration requires same-transaction insertion
proof. See the
[canonical contract](../../docs/backend-and-data/05-api-contracts.md#private-analysis-bound-community-authority-preparation)
for lock contention, superseded review and request-deletion revocation behavior.

## Prepared public publication snapshots

Private, default-off publication registration and sanitized Explore projections
now pin original labels/media to a named result and remove public species
authority transactionally on revocation. No new sharing endpoint or API writer
is exposed. Existing privacy/moderation guards remain authoritative; legacy
media refresh cannot replace a bound cohort. See the
[publication contract](../../docs/backend-and-data/05-api-contracts.md#prepared-analysis-publication-snapshots-and-public-reads)
for consumer coverage, reference-cache retirement and remaining integration.

## Prepared community request admission

The private atomic admission owner now creates one fresh analysis-bound request,
freezes approved public evidence, and records an immutable operation receipt.
Exact retries recover without replacing a discussion or reapplying authority. No
API writer, moderated endpoint or native caller is enabled. See the
[canonical contract](../../docs/backend-and-data/05-api-contracts.md#prepared-atomic-community-request-admission)
for the default-off gate, insertion proof, public-reader privacy and remaining
publisher integration.

## Prepared protected publication intent

Private pre-I/O preparation now freezes a caller operation, named-result
revisions and exact owned V2 photo receipt tuples. Historical retry and fresh
revalidation are separate; neither permits media publication. The new gate
defaults false and preparation helpers remain private. The separate
authenticated consent preflight exposes only descriptive metadata under the same
locked eligibility. The prepared moderation and copy workers below consume this
intent behind closed gates. Native consent/UI integration and authorized runtime
qualification remain required. See the
[intent contract](../../docs/backend-and-data/05-api-contracts.md#prepared-protected-photo-publication-intent).

## Prepared photo moderation lifecycle

Private source-bound photo jobs now own explicit provider attempts, one-time
dispatch permits, terminal decision receipts and stale-ambiguity recovery. They
consume provider quota only, never complimentary scan credits. All new gates,
quota policies and API access remain closed. The classifier adapter is prepared
below, with scoped execution, copy cleanup and binding connected through the
prepared service owners. Activation remains held; see the
[attempt contract](../../docs/backend-and-data/05-api-contracts.md#prepared-photo-moderation-attempt-lifecycle).

## Prepared protected-photo classifier

The source-bound photo classifier adapter verifies private bytes and freezes the
exact request before a one-shot bounded Gemini transport. Synthetic tests cover
strict approval and unknown outcomes. The prepared moderation worker and scoped
repository now call this adapter behind closed gates. Live model qualification
remains required. SQL proof binding and the prepared execution owner are
described below. Gates remain false; public copying still requires its own
ownership and cleanup. See the
[classifier contract](../../docs/backend-and-data/05-api-contracts.md#prepared-source-bound-photo-classifier-adapter).

## Prepared photo execution binding

Immutable request proofs now precede private moderation dispatch. Canonical
classifier facts and usage commit atomically with decisions, and exact retries
cannot alter either proof or output. The prepared TypeScript owner uses one
frozen invocation and retries only completion writes. The prepared service
worker and scoped moderation repository now connect this owner. Recovery
scheduling remains held; the prepared copy owner below supplies separate
public-copy ownership. See the
[execution contract](../../docs/backend-and-data/05-api-contracts.md#prepared-durable-photo-execution-binding).

## Prepared public-photo transport

The dedicated history-photo transport prepares conditional exact-byte writes and
permanent erasure markers in a new public namespace. A bounded JPEG/PNG filter
rejects known out-of-band metadata. The transport itself supplies no SQL copy
ledger, cleanup scheduler or publication transaction; the prepared owners below
supply separate lifecycle boundaries. Cache-bypass evidence and durable
ownership remain activation requirements. See the
[storage contract](../../docs/backend-and-data/05-api-contracts.md#prepared-public-photo-storage-boundary).

## Prepared public-photo staging ledger

Private staging now reserves opaque keys and permanent cleanup obligations
before external I/O. Approval/source revalidation and exact leases gate
completion; abandonment, fixed expiry and parent deletion prevent reuse. Ready
copies remain unbound until the private atomic binder commits. No API grants,
live publisher or erasure scheduler is enabled. See the
[staging contract](../../docs/backend-and-data/05-api-contracts.md#prepared-public-photo-staging-lifecycle).

The subsequent private ordered-cohort binder commits fresh community admission,
photo ownership and an immutable operation receipt together. Bound photos
survive the staging deadline; actual removal queues permanent erasure, while
reversible health quarantine keeps recovery possible. See the
[atomic binding contract](../../docs/backend-and-data/05-api-contracts.md#prepared-atomic-public-photo-binding).

## Prepared private-evidence erasure worker

`erase-observation-evidence` connects one locked expired-cohort retirement and
one opaque private outbox claim to permanent marker PUT/HEAD and exact-token
settlement. Its independent gate defaults false. One 90-second request respects
the original 60-second claim, reserves completion time and propagates storage
cancellation. It accepts no caller object keys, emits aggregate counts only, and
never dispatches inference or charges credits. No schedule or activation is
included; configured source participates in normal future main deployment. See
the [worker README](functions/erase-observation-evidence/README.md) and
[canonical contract](../../docs/backend-and-data/05-api-contracts.md#prepared-private-evidence-cleanup-rpcs).

## Prepared public-photo erasure worker

`erase-publication-photos` performs one service-authenticated registry claim,
permanent origin marker write/verification and fenced acknowledgement. It
requires no surviving owner/history row and cannot erase valid bound
publications. `publication_erasure_enabled` defaults false; no scheduler is
included. The configured route participates in normal main-branch deployment,
and runtime-off is not a deployment hold. The
[worker README](functions/erase-publication-photos/README.md) and
[canonical contract](../../docs/backend-and-data/05-api-contracts.md#prepared-public-photo-erasure-worker)
define retry counts, credentials and cache-bypass prerequisites.

The prepared `photoCopyExecution.ts` owner now connects reservation, verified
private bytes, conditional writes and bounded completion recovery through
explicitly scoped repository callbacks. Failed writes/completions attempt
targeted registry cleanup even after deletion, without erasing a valid bound
publication. The scoped copy repository and service worker now connect this
owner beneath authenticated durable intake; activation remains disabled. See the
[copy execution contract](../../docs/backend-and-data/05-api-contracts.md#prepared-public-photo-copy-execution).

## Prepared durable publication intake

`request-observation-publication` now authenticates and persists exact ordered
consent before external work, returning an immutable acceptance receipt.
`publicationOperation.ts` owns strict parsing; the default-off service RPC and
private records preserve replay, original hash and deletion fences. Acceptance
never authorizes copying or means publication completed. Prepared
moderation/copy workers, owner status and native durable delivery are connected
behind closed activation gates; ordinary UI admission remains separate. See the
[intake contract](../../docs/backend-and-data/05-api-contracts.md#prepared-authenticated-publication-operation-intake).

## Prepared publication worker ownership

Separate private work records now provide bounded discovery, scoped expiring
claims and gate-independent release/status beneath immutable intake. Only a
durable cohort receipt establishes historical admission; orchestration leases
confer no provider or public-copy authority. The execution gate remains false,
and prepared moderation/copy workers, owner status and native durable delivery
are connected; ordinary UI admission remains separate. Optional public notes
still require their own moderation boundary. See the
[worker contract](../../docs/backend-and-data/05-api-contracts.md#prepared-publication-operation-worker-ownership).

## Scoped moderation recovery and preflight

`publicationModerationRepository.ts` now binds service calls to an accepted
operation, live work for fresh execution, and original provider tokens for late
completion. Ordered recovery never manufactures a successor. Terminal results
are consumed directly using `isActivePhotoWork` to distinguish execution
capabilities. `photoCohortPreflight.ts` prepares every verified
metadata-filtered JPEG/PNG before any future quota admission. Only a complete
cohort returns a handle; it retains bounded raw bytes and releases unselected
buffers before preparing one classifier per pass. The prepared moderation worker
now uses this path; gates stay false. See the
[repository contract](../../docs/backend-and-data/05-api-contracts.md#prepared-scoped-publication-moderation-repository).

## Prepared photo moderation settlement

Durable provider outcomes now remove completed or refused operations from
moderation discovery. `photos_approved` is historical provider state only;
`needs_action` never schedules a successor or refunds unknown dispatch. Prepared
copy execution and native durable delivery consume these outcomes; exact-note
moderation and ordinary UI admission remain separate. All activation gates
remain false.

See the
[outcome contract](../../docs/backend-and-data/05-api-contracts.md#prepared-durable-photo-moderation-outcomes).

## October 4: prepared bounded photo moderation worker

`moderate-publication-photos` now connects service authentication, durable
claims, recovery, finalization and one verified provider execution. Gates stay
false and no scheduler is added. Shared request/provider deadlines preserve
completion time and never turn uncertainty into a retry or refund. Copy/binding,
exact-note moderation and native operations remain separate. Worker
handler/repository and classifier deadline tests cover recovery-first ordering,
preflight before quota, lost dispatch/completion, stalled response cancellation
and scoped denial.

## Prepared separate copy recovery stage

Approved photo outcomes now seed private copy work with a distinct token and
exact ordered causal-leaf cohort. The four service-only recovery RPCs add no
storage, provider or binding authority. Gates remain false. The prepared copy
owner below consumes current-authority checks and fixed staging deadlines,
performs targeted cohort cleanup and settles nonnull notes as needs-action. See
the
[canonical copy recovery contract](../../docs/backend-and-data/05-api-contracts.md#prepared-publication-copy-recovery-ownership).

## Prepared atomic copy cohort reservation

A separate default-false reservation gate now protects atomic allocation of the
exact approved no-note cohort under one immutable expiry. Scoped completion
rechecks current authority; historical publication recovery precedes cleanup,
and abandonment queues all unbound siblings without itself granting erasure.
Private receipts cascade on deletion while registry cleanup survives. The
prepared copy worker and scoped binder below consume this reservation behind
closed gates. See the
[canonical reservation contract](../../docs/backend-and-data/05-api-contracts.md#prepared-atomic-publication-copy-reservation).

## Prepared scoped copy repository

`publicationCopyRepository.ts` now binds the SQL reservation, recovery,
completion and abandonment boundary to the existing copy executor through the
dedicated `publicationCopyExecution.ts` coordinator. It freezes the exact
cohort, validates common expiry and private lease identities, propagates shared
deadlines and checks historical publication before cleanup. The prepared copy
worker and scoped binder below consume this coordinator; activation remains
held. See the
[repository contract](../../docs/backend-and-data/05-api-contracts.md#prepared-scoped-publication-copy-repository).

## Prepared reserved-cohort binding

A new service facade fences publication to the exact approved ordered
reservation and revalidates current authority. Historical receipt recovery
precedes work/gate checks and still verifies the reservation. Mismatches roll
back every publication write. The independent binding gate stays false; no Edge
worker or activation is added. See the
[binding contract](../../docs/backend-and-data/05-api-contracts.md#prepared-exact-reserved-cohort-binding).

## Prepared bounded copy operation

The prepared operation controller connects whole-cohort private verification,
sequential scoped copies, exact binding and targeted cleanup under one shared
110-second deadline, reserving time for recovery. It spends no provider quota
and does not infer terminal failure from transport uncertainty. HTTP worker
admission, durable copy outcomes and activation remain pending. See the
[controller contract](../../docs/backend-and-data/05-api-contracts.md#prepared-bounded-copy-operation-controller).

## Prepared durable copy outcomes

A separate private immutable outcome now records unapproved notes or original
staging expiry, retires copy work and preserves provider approval. Historical
publication wins; private cleanup IDs still require registry claims. Owner
status exposes only the existing needs-action state. Settlement has its own
closed gate; no worker or activation is added. See the
[copy outcome contract](../../docs/backend-and-data/05-api-contracts.md#prepared-durable-copy-needs-action-outcomes).

## Prepared unsupported-source settlement

The existing moderation worker can consume durable `unsupported_source_type`
needs-action outcomes before external preflight or quota. SQL derives them from
immutable source metadata under a separate default-false gate and only with zero
existing provider attempts. Provider decisions, copy outcomes and source
remediation remain distinct; verified container rejection uses the separate
attestation boundary below. See the
[API contract](../../docs/backend-and-data/05-api-contracts.md#prepared-unsupported-publication-source-settlement).

## Prepared verified-container remediation

A deliberate container-policy rejection after exact byte/digest verification can
now retire a zero-attempt publication operation through a private immutable
attestation. Generic parser, read, storage, digest and cancellation failures
remain recoverable. The service-only finalizer and worker integration are behind
an independent default-false gate; this is conservative publication remediation,
not invalidation of private evidence. See the
[API contract](../../docs/backend-and-data/05-api-contracts.md#prepared-verified-container-rejection-attestation).

## Prepared publication copy service owner

`copy-publication-photos` connects strict original claims and durable copy
outcomes to full-cohort verification, exact binding and targeted erasure. It
reserves cleanup/release time inside a 135-second request and skips new copying
after slow setup. Gates stay false. Activation requires verified recurring
independent erasure, backlog monitoring and CDN bypass because terminal expiry
retires copy work before best-effort cleanup. See its
[README](functions/copy-publication-photos/README.md).

## Prepared owner publication status

`get-observation-publication-status` now exposes only the existing five-field
owner status for an exact saved operation. Auth-derived ownership, deletion
fences, strict decoding, bounded reads and private no-store apply. Historical
admission is not current visibility. No private reason, media or post ID is
returned. Native durable delivery recovers this status before exact admission
and remains status-only after acknowledgement. Ordinary UI admission and
activation remain separate. See the
[status contract](../../docs/backend-and-data/05-api-contracts.md#owner-publication-operation-status).

## Prepared owner consent preflight

`prepare-observation-publication-consent` reads one explicit analysis with owner
and deletion fences, returning exact revisions, active taxonomy, a fixed-null
initial taxon and ordered V2 photo candidates. It creates no operation and
confers no ready-media authority; final 1–6 selection still passes exact intent
admission. Default-false gates remain closed. Native consent/UI integration is
next. See the
[canonical contract](../../docs/backend-and-data/05-api-contracts.md#owner-publication-consent-preflight).

### Private reanalysis photo ingress

The prepared owner-authenticated
[`upload-observation-evidence`](functions/upload-observation-evidence/README.md)
accepts a bounded raw-byte cohort, computes digests, atomically freezes ordered
receipts and their deadline, then verifies conditional private writes. Immutable
cohort metadata prevents analysis identity reuse after abandoned-object cleanup.
It returns only V2 content references. Native append-only capture/queue wiring
and private storage/erasure qualification remain outstanding; all activation
controls remain disabled.

## Prepared owner publication target recovery

`get-observation-publication-target` resolves observation-wide occupancy under
authenticated owner/deletion fences. It returns literal null only for a valid
owned vacant observation, one original sanitized status, or a conflict for
legacy duplicates. It never selects the latest operation, exposes consent or
creates work. Native target transport remains unconnected and all gates stay
false. See the
[target recovery contract](../../docs/backend-and-data/05-api-contracts.md#owner-publication-target-recovery).

### Prepared public website quarantine

`20261113222835_quarantine_public_web_explore.sql` adds website-only
pending-review filtering to existing public readers and a service-only 128-ID
eligibility RPC. Open website pages consume scoped visibility snapshots without
accessing report records. Apply this migration through the separately authorized
infrastructure release before the frontend. See the
[API contract](../../docs/backend-and-data/05-api-contracts.md#website-review-quarantine)
and `tests/public_web_explore_quarantine.sql`. No hosted application or
deployment is performed by local implementation/validation.
