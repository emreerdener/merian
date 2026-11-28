# Hosted private-evidence recovery observation

This preparation moves the four-hour recovery observation off the developer Mac.
It uses the existing GitHub `Production` `SUPABASE_ACCESS_TOKEN` and ephemeral
`github.token`. No credentials, browser session, Keychain entry, signing
identity or local artifact path is transferred. Publication and execution
require the reviewed exact-source release packet; these sources do not activate
anything.

The separate observation workflow is manual, main-only, first-attempt-only, and
holds `supabase-production-deploy` across the observer and guardian. It leaves
the ordinary aggregate health monitor unchanged. The observer source SHA is
distinct from the deployed backend SHA in `runtime-contract.json`. It verifies
the live function metadata/bundle, deployed workflow, routine catalog and
migration inventory without writing response bodies to evidence.

## Recorded authority and read-only readiness

`Private Evidence Observer Readiness` is a separate, ten-minute, read-only
workflow. It verifies the GitHub-hosted credential, exact source, current paused
controls and deployed runtime, then retains an intent artifact. It has no
guardian or mutation route and does not consume the observation workflow's first
dispatch. It proves hosted access, not four hours of cleanup operation.

The observation workflow has **no public authorization input**. Its guardian
requires the administrator-recorded effective configuration variable
`EVIDENCE_RECOVERY_APPROVAL`. This is non-secret approval metadata, not a new
credential. The variable itself is the human approval trust anchor: the code
verifies its source/run/intent/SQL bindings but cannot authenticate a human
approval independently. GitHub may resolve `vars` from environment, repository
or organization scope; before execution the operator must inspect those scopes
and record the intended value on `Production`, without a conflicting fallback.
No value is installed by this change. Its exact JSON schema is validated in
`approval.py`: source SHA, returned observation run ID/attempt, guardian job
name, beta target, SQL and original intent digests, complete source manifest
(including both workflows and their security contract),
test/review/proposal/user-approval reference hashes, ordered timestamps,
exclusive maintenance and local protection delegation. Those four reference
hashes and timestamps are administrator attestations, not independently fetched
or verified artifacts. The review packet must retain the referenced records and
verify their exact bytes before recording the variable. The actual guardian job
ID is then resolved within that exact run and bound into the reservation.
Missing, stale, mismatched or unrecorded authority prevents even a pause
reservation. A verified successful observation or already-paused readback is a
read-only no-op and needs no mutation approval. A fixed string or an ordinary
workflow-dispatch input cannot substitute for that record. Anyone authorized to
change the effective variable remains inside this human trust boundary.

The release operator records this variable only after the user authorizes the
exact target/operation and the returned observation run and intent have been
verified. Before restart, the separately reviewed restart packet must validate
the same record and remove its local protection path. The existing unapproved
Mac packet remains blocked and must not be enabled or reused.

## One execution and two owners

The reviewed successor generation binds `recovery-predecessor.json` before
readiness. It requires the earlier observation and guardian to be terminal and
verifies the retained artifact IDs, digests, repository and source identities.
The record's private attempt hashes and descriptions are reviewed attestations;
the local restart packet must additionally verify those original files. A
different commit alone cannot create another attempt: the first successor
dispatch after the bound predecessor owns this generation across source SHAs.
Neither this record nor a successful readiness check grants restart authority.

The restart operator must finish remote source, runtime, observer, artifact and
approval checks before its final positive-drain wait. Those reads consume the
same nonadvancing 90-second checkpoint. After a positive drain, only local
rendering, source/approval verification and durable reservation may precede the
single SQL send; check the deadline again before reservation and transport. Do
not reset the budget or change the SQL's transaction-time drain predicates. This
reduces the stale-read interval; it does not guarantee success if database
activity changes between the final read and SQL execution. A rejected or
ambiguous attempt remains consumed and must never be replayed.

1. Resolve any held request under its separately approved recovery packet while
   cleanup remains paused. The read-only readiness check may inspect a held
   pair, but observation preparation refuses one; reconciliation must finish
   before arming the observer. It is not permitted during the armed wait.
2. The approved first dispatch for the exact workflow source prepares while
   worker, admission and cron are paused. Its immutable readiness artifact binds
   the run ID, source, deployed runtime and accounting/control digests. A later
   dispatch of the same source, or rerun attempt, refuses. A replacement
   requires a separately reviewed source and authority; concurrency alone is not
   the once-only mechanism.
3. A separately approved restart packet must bind that exact hosted run, confirm
   its observation step is running, and record the post-observer guardian as the
   sole authorized protection sender. This is an ownership assignment, not a
   running guardian or pre-send reservation: the guardian starts only after the
   observer terminates. Before restart, the old local `restart_operator.monitor`
   and local protective-pause path must be disabled in the reviewed successor to
   prevent competing senders. Neither the workflow nor `hosted.py` clears or
   restarts anything.
4. The hosted observer allows 15 minutes for that separate operation. It first
   allows the unchanged 300-second bootstrap window for a new canonical V4
   settlement; only that bootstrap permits the stale pre-restart success age. It
   then requires four hours of correlated V4 responses and matching canonical
   database settlement, unchanged accounting/catalog, zero failures and the
   existing 180-second heartbeat bound. A strict response alone is not
   settlement.
5. The read-only primary never sends a pause. Its sole guardian is a dependent
   job: it is eligible to start on another hosted runner only AFTER the observer
   terminates. It checks the original run's intent and terminal result. On
   failure or uncertainty it may prepare one protective pause, provided the
   target/source/runtime still match the approved scope. Before sending, it
   uploads an immutable reservation with source, target, run, guardian job, SQL
   and intent digests. Upload failure prevents SQL. The send is never retried.
6. Protection changes only worker enabled, cleanup admission and cron active. It
   preserves the pending pair, counters, timestamps and media and verifies
   paused controls plus a fresh positive drain. Protection success does not turn
   a failed observation into a pass. Already-paused state causes no send and
   remains unqualified. Ambiguous send requires manual read-only reconciliation.

## Limits and interruptions

The unchanged 90-second dual-clock rule is an **observation acceptance bound**,
not a guaranteed time to protective pause. The guardian is best effort under
GitHub availability. It is not a live concurrent watchdog: a hung observer may
block it until the 285-minute job timeout. No restart packet may describe it as
already running or promise a pause during that hang. Whole-workflow
cancellation, runner/platform loss, queued or missing guardian, and artifact
failure can prevent it from running. A durable reservation means **may have
sent**, not proof of a send or non-send. No replacement guardian or automatic
retry is allowed. A missing terminal result is always **unverified/manual
recovery required**; never assume the worker paused. This preserves the earlier
reactive protection contract and does not claim a new database lease or
independent server-side watchdog.

The observer credential can technically mutate production. Read-only behavior is
enforced by reviewed code and fixed query allowlists, not by a reduced-privilege
credential. The guardian is the only reviewed mutation caller. The exact
external approval must name the beta target, observer source/run and protective
pause. It must also reserve an exclusive maintenance window without deployment,
comparison or taxonomy operations.

GitHub's
[cancellation semantics](https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-cancellation)
and [job limits](https://docs.github.com/en/actions/reference/limits) do not
promise execution after loss of the platform. The 275-minute observation step
allows the 15-minute restart wait, five-minute bootstrap, four-hour steady
window and up to 15 minutes for bounded final verification/overhead. The
285-minute observer job additionally reserves ten minutes for checkout, paused
readiness and artifact transfers; it is not a timer that can qualify missing
observations.

## Evidence and validation

Artifacts retain safe projections, counters, timestamps, source/query hashes,
strict receipt digests and canonical-settlement verdicts. They contain no raw
response bodies, request IDs, dispatch UUIDs, claim tokens or credentials. The
primary's final artifact is mandatory for success; partial logs and an intent
alone never qualify the four-hour window.

Run `make test-supabase-tooling`. Its workflow-contract test invokes the offline
Python suites, including simulated four-hour success, interrupted clocks,
unknown exception redaction, wrong source/run/attempt, later dispatch, failed
reservation upload and ambiguous send without retry. The protected SQL is
byte-identical to the reviewed local packet; its disposable SQL evidence must
remain source-bound in the release packet. No new migration or grant is
included.

A first hosted readback and successful artifact transfer remain required before
this route can be called operational. Keep cleanup paused until the separate
host-bound restart packet is reviewed and approved. Both Naturebook sites remain
unpromoted; signed TestFlight archive/upload/distribution remain user-owned.
