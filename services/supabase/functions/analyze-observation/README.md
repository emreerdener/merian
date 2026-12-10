# Analyze observation

Prepared authenticated child-analysis orchestration. `withEdgeHandler` supplies
the verified owner; the server computes the existing quota IP HMAC. The strict
V1 description / V2 private-photo admission body freezes the actual client
protocol and processor claims. No caller-supplied owner, model, provider, object
key, or URL is accepted. Photos must meet the existing provider limit of five
JPEG/PNG images and 5 MiB combined, plus 32,000 UTF-16 code units of description
context, before admission. HEIC remains valid stored history but is rejected for
execution before any hold; transcoding is not implicit.

The response is exactly
`{schema_version:1, observation_id, analysis_id, state}`, with 200 for
`complete`/`failed_terminal`, otherwise 202. It is private/no-store. Native
callers persist a one-time analyze boundary before sending. Once consumed or
uncertain, they use non-dispatching exact outcome recovery; reopening, absence
or explicit retry cannot authorize another provider invocation. Earlier bound
native requests without that evidence are recovery-only. Completed results come
from the owner history reader. A fresh analysis ID is a separate user request,
never automatic recovery of uncertain execution. Legacy child completion appends
the result and preserves the selection. Schema 5/6 composition completion
appends and selects the new result atomically. An exact replay preserves any
later user selection.

Immutable request-identity conflicts during admission return HTTP 409 with
`analysis_history_operation_conflict`. The caller must recover the original
request; retrying conflicting input is not a transient recovery strategy. Later
worker-claim conflicts remain sanitized 503 responses because replay can recover
saved work after a claim expires. Internal database diagnostics remain private
in both cases.

The service-only RPCs retain all quota tokens, claims, evidence receipts, saved
provider outcomes, and funding receipts internally. Received canonical output is
saved before taxonomy resolution. A 120-second work claim serializes preparation
and completion; the SQL dispatch decision separately prevents repeated
inference. Private photos are downloaded with bounded length, content type, and
SHA-256 verification, and their bytes are sent directly to the admitted
provider.

SQL dispatch is the external-processing authorization point. It checks current
owner/deletion fencing, consent, pinned evidence, and completion gates. The
provider call follows immediately. Deletion after that authorization cannot
reliably retract in-flight external processing, but blocks every late result,
replay, and private delivery. A live worker whose dispatch acknowledgement fails
can prove it has not entered `invoke()` and request claim-fenced cancellation. A
crash or expired claim supplies no such proof: ambiguous executions stay held,
are never automatically redispatched, and are excluded from completion recovery.

All rollout gates remain false. No endpoint deployment, enrollment, provider
execution, private bucket provisioning, or activation is authorized by this
source change. See the
[canonical contract](../../../../docs/backend-and-data/05-api-contracts.md#prepared-child-analysis-orchestration-and-recovery)
and [recovery worker](../recover-observation-analyses/README.md).

The separate authenticated `get_owned_observation_reanalysis_preflight` RPC
checks owner, parent, immutable source and proposed child before previewing the
current photo recipient. Existing exact intents are recovery-only; legacy
identity collisions cannot start another analysis. This read reserves neither
quota nor complimentary funding. Native callers persist the qualified child and
request, then let this endpoint own atomic funding/admission; a legacy child
credit preclaim would conflict. See the canonical contract above for its exact
3/6/8 request and eight-field response. The RPC remains behind the existing
closed execution gates.

## Non-dispatching execution status

The separate authenticated reader-9 `get_owned_observation_analysis_execution`
RPC reads the exact original parent/child/source/digest under owner/deletion
locks. Its default-false `execution_status_api_enabled` gate is independent of
provider admission. The response echoes identity and only `absent`, `admitted`,
`dispatched`, `draft`, `complete` or `failed_terminal`. It is not an analyze
replay: there is no quota, claim, provider call, refund or selection mutation.
Absence is not a retirement or no-admission proof. Complete state still requires
exact stored-result recovery; unknown dispatch remains non-dispatching.
Retirement and user action integration require separate durable authority.
