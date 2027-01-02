## Preparation geometry reader

The fixed prepare and complete RPC adapters advertise reader18, matching the
native action transports and V9 initial-evidence preparation geometry. This
retains exact saved receipt replay and the existing authorization gates. It adds
no provider, publication, original-file release or deployment authority. The
older reader11 checkpoint below records its historical qualification.

# Confirm observation analysis

Prepared authenticated POST endpoint for confirming an exact private history
result. `confirmation_api_enabled` defaults false, and there is no ordinary
native caller. The
[canonical API contract](../../../../docs/backend-and-data/05-api-contracts.md#prepared-analysis-bound-confirmation)
owns request fields, transitions, outcomes and remaining rollout requirements.

`index.ts` authenticates through the shared handler, validates the exact
request, persists admission before verification, skips external work for a
completed receipt, and returns a private uncached outcome. `db.ts` owns the two
service-only RPC adapters and redacts persistence diagnostics.
`_shared/analysisHistory/confirmation.ts` owns the executable wire contract;
`_shared/identify/speciesVerification.ts` owns the shared name validator and
dictionary-rate admission. Existing GBIF verification owns canonical proof.

Prepare freezes operation identity and query. Complete rechecks both revisions
and deletion before updating only the named child's authority. Applied,
stale-revision and definitive-negative receipts are immutable; infrastructure
failure leaves an intent retryable. A completed retry uses no further lookup
budget; unfinished lookup attempts use the existing dictionary limiter. No AI
provider dispatch or complimentary scan credit is involved. `confirm_primary`
also accepts an ordinary result without an explicit primary, using its frozen
scientific name. Community authority and imported legacy evidence without an
explicit primary remain unsupported.

`handler_test.ts` covers orchestration, exact parsing, proof/query binding,
completed recovery, negative outcomes, authentication, rate refusal,
cancellation and sanitized errors. `tests/observation_analysis_confirmation.sql`
checks actual roles, immutable admission, dual revisions, authority isolation
and deletion. `_tests/observationAnalysisConfirmationConcurrencyDb.test.ts` uses
separate database sessions for duplicate/competing completion, selection,
rejection, deletion/account erasure and pending operation rebinding.

The prepared native `ObservationAnalysisReviewRequest`/receipt boundary now
mirrors these exact fields and limits. Its closed typed transport disables
automatic transient replay and 401 recovery and never treats a receipt as
current authority. Durable native delivery and ordinary UI remain separate; this
adds no activation or deployment.

The versioned candidate checkpoint accepts schema-2 `confirm_name` with an exact
analysis-bound `stored_species_candidates_v1` reference. Preparation and
completion validate raw immutable membership; receipt replay retains the whole
reference. The private SQL resolver rejects rankless/imported or unsupported
candidate evidence, and confirmation Undo recognizes the same correction.
Schema-1 requests remain unchanged. Native candidate controls are a separate
checkpoint; this adds no ordinary producer or UI layout change.

Both fixed database calls advertise reader 11 for compatible V1–V5 histories.
Reader 9 still refuses completed audio history, and readers9/10 refuse completed
video history before receipt replay. Reader11 preserves exact receipt replay
before fresh gates through the existing authority owners. Native V4/V5 review
uses strictly decoded immutable tickets with confirmation and both Undo
contracts. This does not extend candidate membership, historical-source reuse,
selected chat or photo publication to video. The completion271 candidate has
focused local real-owner V5 confirmation/replay/Undo coverage; deployment and
installed qualification remain open. Explicit native selection uses its separate
receipt/projection owner; ordinary access and activation gates remain disabled.
