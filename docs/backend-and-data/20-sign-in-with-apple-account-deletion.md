# Sign in with Apple Account-Deletion Revocation

**Status:** Apple credential capture and provider revocation were implemented in
source on 2026-08-06. The protocol-v2 preparation producer/consumer contract was
aligned in source on 2026-09-03 through an operation-specific native receipt and
a shared Deno/Swift fixture. Production promotion remains gated on authorized
real-session verification, hosted secrets, fresh-catalog replay, an Apple
staging smoke, and an enforceable minimum-supported-build gate or an independent
server-delivered manual-revocation fallback for older iOS binaries.

This is the normative engineering and rollout contract for revoking Sign in with
Apple authorization during Naturebook account deletion. It implements the
server-side token handling described by
[Apple TN3194](https://developer.apple.com/documentation/technotes/tn3194-handling-account-deletions-and-revoking-tokens-for-sign-in-with-apple)
and Apple's
[token revocation endpoint](https://developer.apple.com/documentation/signinwithapplerestapi/revoke-tokens).
It complements, but does not replace, the
[scientific-observation retention contract](./17-scientific-observation-retention.md).

## Required outcome

For every new or returning Apple authorization completed by the supporting iOS
build, Naturebook must obtain a server-held Apple refresh token. An account
deletion with that credential cannot delete Supabase Auth until Apple accepts
the revocation and the database transaction destroys the stored credential.

Accounts authorized before this capability have no recoverable server token.
Their deletion must still proceed. The deletion receipt identifies that legacy
condition, and iOS persists Apple's manual revocation instructions before local
sign-out so the notice survives relaunch and foreground transitions. Apple's
customer-facing manual path is documented at
[How to use Sign in with Apple](https://support.apple.com/en-us/102571).

No authorization code, identity token, refresh token, Apple client secret, or
Apple response body may enter application logs, telemetry, a public table, or a
client deletion receipt.

Deletion acceptance must also survive termination after the server commits but
before iOS receives the receipt. Supporting builds bind a separate random
deletion-recovery proof during authenticated intake. That proof carries no Apple
or account identity and cannot initiate deletion by itself.

## Authorization capture

1. `ASAuthorizationAppleIDCredential` must contain both `identityToken` and
   `authorizationCode`. Missing either value fails the sign-in attempt.
2. iOS installs the Supabase Apple session, then immediately calls the
   authenticated `register-apple-revocation-token` function with both Apple
   values and one client-generated registration UUID.
3. The function checks the registration UUID before consuming the one-use code,
   verifies the presented identity token against Apple's JWKS, and pins issuer,
   audience, and algorithm.
4. The function signs a fresh five-minute ES256 Apple client secret and
   exchanges the code at `/auth/token`. It verifies the returned identity token
   and requires the same Apple subject as the presented token.
5. `store_apple_revocation_credential(...)` locks the permanent Auth user,
   rejects active deletion, and requires the verified Apple subject to match
   that user's `auth.identities` row. It creates or updates the refresh token in
   [Supabase Vault](https://supabase.com/docs/guides/database/vault) and writes
   the idempotency receipt in the same database transaction.
6. A lost HTTP response can repeat the exact registration UUID without a second
   code exchange. Receipts contain no token and are pruned after 24 hours.

On iOS, `OAuthSignInCoordinator` owns the provider-neutral ordering from the
installed exact session through required credential registration, optional
profile metadata, purchase identity, entitlement, and final publication. It
fails closed before session mutation unless the owned transition names the
credential provider, Apple supplies that registration effect, and Google omits
it. Cancellation is fenced after session replacement, credential registration,
metadata, publication, purchase/telemetry work, entitlement, session readback,
and public-author refresh. The live install boundary records the mutation and
exact installed identity as the transition expectation before its post-install
cancellation check. This recovery-only adoption lets the same transition clear
that exact target without finalizing it as the signed-in account and still
rejects cleanup of a later unrelated identity. `OAuthSignInWorkflow` owns the
bounded same-registration retry and never retries cancellation.
`AppleOAuthAuthorizationLiveProvider` retains the Apple delegate/controller,
extracts the raw credential, and maps the one-use authorization code into an
identity-token-free provider-neutral registration value. The OAuth credentials
remain the single native identity-token source, and the live registration
adapter forwards that same token after installing the session.
`AppleOAuthCredentialRegistrationService+Live` alone owns the private
request/response DTOs, lowercased registration UUID, and authenticated Function
invocation; the provider-neutral service accepts only the exact registered
receipt. The adapter performs exactly one authenticated Function invocation per
service call. It owns neither retry policy nor asynchronous task state;
`OAuthSignInWorkflow` remains the retry owner. `OAuthProviderSignInCoordinator`
admits that callback and owns the completion task. `SupabaseManager` retains
exact-session completion and brackets the injected registration service with
pre/post transition-session checks; it never owns or retains the raw Apple
credential.

If exchange succeeds but Vault persistence returns an error, the function first
rechecks the token-free registration receipt. A committed receipt resolves a
lost database response without revoking a credential that is already durable. If
the receipt is absent or cannot be read, the function attempts `/auth/revoke` as
fail-closed compensation. iOS clears the newly installed local session on any
registration failure and requires the user to start a fresh Apple authorization.
A new Apple sign-in is not presented as complete unless the server can later
revoke its authorization.

`AppleCredentialRevocationLiveProvider` observes Apple's credential-revoked
notification and maps `getCredentialState` into provider-neutral outcomes. The
retained Auth coordinator defers while another Auth transition owns the session,
coalesces overlapping notifications, and snapshots the active session, provider-
specific Apple subject, and Auth-context generation. It rejects a cancelled or
stale callback if any part of that context changed. Its live clear boundary
repeats the exact identity and no-active-transition checks, and Auth recovery
repeats the expected/current session after account-work quiescence before
clearing anything. The typed result distinguishes completed cleanup, context
rejection, and purchase-handoff deferral. A context rejection is revalidated in
the next stable Auth context; a purchase-handoff block retains the signal
without a hot lookup loop and resumes when the aggregate handoff fence becomes
false. If the Auth generation changed while clear was suspended, the stale
attempt replays after the deferred result rather than losing the earlier
lifecycle wakeup. A clearing diagnostic is emitted only after local cleanup
completes. Apple authoritatively reporting `.authorized` preserves the session.
The task keeps its coordinator weak and captures only the live provider across
SDK suspension; owner release does not wait for the callback, and a late result
cannot apply.

## Durable deletion stage

Migration `20260806203700_durable_apple_provider_revocation.sql` adds a provider
substage to `internal.account_deletion_jobs` without weakening the existing
`pending → storage_pending → auth_pending → completed` state machine.

`request_account_deletion(user_id)` locks the Auth user and records exactly one
provider disposition:

| Condition at intake                            | `provider_revocation_status` | Deletion receipt                              |
| ---------------------------------------------- | ---------------------------- | --------------------------------------------- |
| Vault credential exists                        | `pending`                    | `manual_provider_revocation_required = false` |
| Apple identity exists but no credential exists | `manual_required`            | `manual_provider_revocation_required = true`  |
| No Apple credential or identity exists         | `not_required`               | `manual_provider_revocation_required = false` |

After delayed R2 verification advances the job to `auth_pending`, the worker
performs this order:

1. read the Vault refresh token only through the active job and UUID claim;
2. call Apple's `/auth/revoke` with `token_type_hint=refresh_token`;
3. accept only Apple's HTTP `200` idempotent success;
4. transactionally delete the private token mapping, registration receipts, and
   Vault secret, then mark the provider stage `completed`;
5. call Supabase Auth Admin deletion; and
6. commit terminal account-deletion completion.

Provider timeout, configuration, decoding, or non-200 failures release the claim
with bounded backoff and retain both the Supabase Auth identity and Vault
credential. A restrictive foreign key from the credential row to `auth.users`
hard-fences direct Auth deletion, while `finish_account_deletion_attempt(...)`
independently rejects terminal completion if provider work or a credential
remains. A lost provider-success response is safe because Apple documents HTTP
`200` for both newly revoked and previously invalid tokens; the next claimed
attempt repeats revocation before advancing.

`manual_required` is a resolved server disposition, not a claim that Apple was
revoked automatically. It permits privacy deletion to finish while preserving
the manual-instruction bit in the response. The updated iOS client stores that
bit before sign-out and keeps showing **Finish Sign in with Apple Cleanup**
until the user explicitly confirms that they removed Naturebook in Apple
settings.

### Client crash recovery

Before Auth bootstrap, a normal app launch rechecks a previously recorded
`capability_lookup_pending` marker. A successful Keychain read proving no
recovery capability exists may durably clear that lookup-only marker without
requiring a cached session. A present or unreadable proof retains the barrier;
every other current, legacy, or unknown deletion phase continues through its
existing recovery workflow. Removal failure reasserts the lookup barrier. This
pre-bootstrap operation emits no runtime event, initializes no Auth dependency,
removes no Keychain item and performs no account-data cleanup. App-hosted test
processes skip the live probe because synthetic test Keychain storage cannot
establish absence of a real recovery proof. See the
[local simulator incident](../incidents/2026-09-simulator-signing-recovery-loop.md)
for the missing-session deadlock that motivated this correction.

Migration `20260813053000_add_account_deletion_recovery_capabilities.sql` keeps
the legacy one-proof contract. Migration
`20260813142638_prepare_account_deletion_recovery_v2.sql` adds the supporting
two-stage protocol: iOS atomically persists distinct recovery and
acknowledgement proofs, authenticated prepare records only their SHA-256 hashes
without creating a deletion job, and later authenticated commit requires that
preparation. Recovery and acknowledgement use distinct protocol-v2 hash domains,
separate from legacy v1. Forward repair
`20260813162506_reject_expired_account_deletion_preparation_promotion.sql` locks
and converts only still-live device preparations. Expired proof hashes move
first to a permanent identity-free ledger and can never be reused or promoted
into 180-day recovery capabilities. A deletion-job insert records expired proofs
as committed before retiring them, so a second device cannot misclassify its
stale proof as unknown after deletion has started. Forward migration
`20260813190637_serialize_account_deletion_preparation_pruning.sql` gives the
bounded pruner the same Auth-user-first row-lock order and skips locked
accounts, closing the reciprocal cleanup-first race without making a batch wait
behind active deletion or recovery.

After Auth is gone, `/recover-account-deletion` uses only the proof to return
the already-recorded manual Apple disposition and pending/completed state. It
does not reauthenticate the deleted account or accept a user, Apple subject,
job, or provider identifier. The native decoder requires the explicit
acknowledgement state and exact legacy/v2 operation status set; the cleanup
workflow then rechecks a successful pending/completed receipt before its first
effect. When the Auth listener observes accepted cleanup, it first clears the
published Auth session, purchase-principal binding/readiness, and local server-
verified entitlement projection. This local fail-closed reset does not mutate
server entitlement, acknowledge deletion, or retire either proof or marker. iOS
must persist the manual notice before local sign-out, purge, and proof
retirement. The purge explicitly removes every current SwiftData model and
read-back verifies the classified account-derived preferences while retaining
device settings, consent, this recovery marker, and the manual notice. It then
resets process-local settings, gamification, badge, and image projections; badge
requests admitted before deletion are generation-fenced from restoring stale
state. That synchronous cleanup does not claim whole-store-file replacement or
unreferenced app-container traversal; broader file erasure requires an explicit
storage-owner inventory. It acknowledges only after local cleanup succeeds and
only with the independent acknowledgement proof. A legacy unknown proof leaves
cleanup blocked because intake may still be committing.

The app records `capability_intake_pending` before it sends a v2 commit. If a
fresh deletion fails before that point, this device has not asked the server to
delete anything. The app then retires the unused proof, clears the barrier, and
reports the error without waiting for a server answer. After relaunch, recovery
still asks the server, because another device may have committed. If the server
already ruled out a commit and no cached session remains, the app clears only
the barrier; library ownership still protects the saved library. Once the commit
may have been sent, a lost response keeps the barrier and the proof.

If local cleanup keeps failing after the server accepted the deletion, the app
requests a [device reset](21-guest-library-transitions.md#device-reset) and asks
the person to reopen it. The next launch erases the device and retires the
proof. That device then sends no acknowledgement; the server proof expires by
itself.

A v2 `not_committed` or an unknown v2 proof admitted outside the installed
mixed-domain compatibility state below retires only the unused local intent
because commit cannot run without a server preparation. After that definitive
cancellation, the transition owner retires the unused proof, adopts only the
same unexpired cached Supabase session while the durable barrier remains, then
clears the barrier before republishing that exact UUID and anonymous/account
kind or reopening ordinary account work. An expired preparation retired during a
different device's commit returns the distinct non-authorizing
`account_deletion_recovery_preparation_expired` response and keeps cleanup
blocked. Only a retained committed capability matched after its 180-day window
returns `account_deletion_recovery_expired` and authorizes conservative local
cleanup while forcing the manual Apple notice. This acknowledgement never claims
automatic Apple-provider revocation.

Local cleanup sequencing revalidates the owned transition/session and exact
accepted-cleanup marker before sign-out and after each awaited sign-out, purge,
and acknowledgement. Installed retirement and legacy cleanup use their exact
respective markers. Cleanup also compares the exact durable recovery and
acknowledgement proof values and protocol; creation metadata is not proof
identity. Verified proof absence is supported for installed retirement, but
unreadable storage is never absence. Prepared/committed intake and recovered
receipts recheck their captured marker and proof before classification or phase
advancement. If that context changes, later effects stop and remaining
proof/markers stay available for recovery.

The local cleanup marker now stores a strict version-2 dictionary containing
phase and a durable operation UUID. Phase changes preserve the UUID, including
`capabilityRetirementPending` after the recovery capability has been removed.
Accepted legacy string/Boolean markers are explicitly upgraded with verified
write/readback before native cleanup; reads never mint an identity. Malformed or
unknown dictionaries remain pending and cannot grant purge authority. Resolution
removes the entire marker together. These are local bookkeeping changes; server
protocol versions and recovery/acknowledgement capability bytes are unchanged.
Native39 passed marker-storage checks but exposed accepted cleanup scopes
captured before the phase transition. The successor records and verifies the
accepted phase before constructing the exact marker scope; native40 passed that
correction. Native42 also passed same-phase replacement-operation denial across
server response awaits. Aggregate native erasure is still not implemented or
enabled.

`AccountDeletionLocalCleanupStore.RecoveryScope` carries the exact marker, stage
and proof plus an owned-session predicate and the original library-container
predicate captured by App composition before suspension. `AuthRecoveryAuthority`
preserves separate library-sign-out and deletion variants through the nested
drain and SDK sign-out checks. Intake may join active runtime work despite
retained storage, but cannot authorize purge. Only accepted cleanup, installed
retirement and supported legacy accepted cleanup permit erasure of the captured
container. Unknown/rejection-only states do not grant this authority.

Settings and launch recovery pass that scope into the repository's required
purge validator. Full success and fresh context are required before the exact
terminal host acknowledges storage removal; acknowledgement precedes remote
recovery acknowledgement and proof/marker retirement, and never reopens the
host. A changed container or failed purge/host acknowledgement preserves
recovery state. The focused nested integration passed native247 with independent
review: the first run's 142 passing methods were retained, its obsolete
source-test failure was corrected, and all 52 affected rerun methods passed. The
review-discovered remote-response container gap received a concrete fix and
deterministic tests; HQ252/HQ253 are closed only within this component. Live
SDK, pre-stable-Auth startup, later lifetime renewal and cumulative all-media
acceptance remain open.

Native ownership is intentionally split.
`Core/Network/Auth/Policies/AccountDeletionTransitionPolicy.swift` classifies
definitive intake rejection, matched-expired or unknown recovery, and exact
cached-session restoration eligibility.
`Core/Network/Auth/Coordinators/AccountDeletionWorkflow.swift` sequences
durable/prepared intake, accepted cleanup, proof retirement, deferred
restoration, and pending cleanup through injected closures.
`AccountDeletionCoordinator` owns fresh authenticated intake and cleanup;
`AccountDeletionRecoveryCoordinator` routes every durable recovery phase and
legacy/v2 proof through their shared local-state and exact-session dependency
package. `SupabaseManager` retains and injects the live Auth, SDK, endpoint,
Keychain, sign-out, purge, diagnostics, and lifecycle effects.
`Core/Security/AccountDeletion/` owns the device-local recovery models, phase
and notice stores, and proof store; `Core/Preferences/UserDefaultsKeys.swift`
and `Core/Security/KeychainKeys.swift` own the exact installed key strings.
`AppDIContainer` and the Settings adapter supply the account-local purge
boundary.

Installed pre-capability `intake_pending` recovery remains protocol v1 end to
end. If its proof is absent while the exact cached Auth session still exists,
iOS creates and read-verifies one raw 32-byte v1 Keychain proof before replaying
legacy intake. It never stores a two-proof v2 envelope for that v1 request, so a
lost or ambiguous response cannot relaunch against the separate v2 recovery hash
domain. A `capability_prepared_pending` marker with no proof cancels the unused
preparation and restores only the exact cached session; the later
`capability_intake_pending` marker proves destructive commit was allowed to
start.

Earlier binaries could create a v2 envelope while upgrading a proofless legacy
marker and then submit its recovery value through v1 intake. Therefore a v2
`account_deletion_recovery_invalid` result at an installed
`capability_intake_pending` or `capability_cleanup_pending` phase is not, by
itself, authority to restore. iOS checks the legacy recovery domain with the
same proof. A positive v1 match continues accepted cleanup and v1
acknowledgement; an unknown or unavailable result retains the proof and global
barrier for retry or operator resolution.

The native intake owner rejects cancellation before any durable marker write. It
checks again after the legacy marker, immediately before and after
non-destructive v2 preparation, and after the prepared/intake marker pair.
Cancellation at those later points preserves the already-durable recovery
evidence but stops before the first destructive legacy request or v2 commit. A
synchronous persistence adapter therefore cannot turn a cancelled task into
deletion dispatch.

Every native preparation, commit, legacy intake, recovery, and acknowledgement
result that can advance or retire the durable journal is revalidated against the
transition's exact UUID, anonymous/account kind, and Auth generation. This
includes thrown endpoint results: a definitive rejection from a stale request
cannot remove a current deletion fence, and a stale prepared-v2 failure cannot
enter outer recovery classification. Token ownership without exact-session
validation is not an authorization boundary.

For a proven noncommit, native recovery adopts and revalidates the exact cached
source before marker removal, verifies that removal synchronously, and only then
publishes the same session. Marker removal is the last failable recovery stage;
telemetry linking and entitlement readiness are retried by ordinary foreground
lifecycle handling afterward. This prevents task cancellation or an optional
provider failure from turning a committed barrier removal into a reported
recovery failure.

The non-destructive v2 preparation response is decoded through the dedicated
`AccountDeletionPreparationReceipt`, which contains its exact four fields and no
provider disposition. Accepted deletion and public recovery retain the stricter
`AccountDeletionReceipt` with a required `manual_provider_revocation_required`
field. The handler test and native DTO/decoder suites consume one identity-free
fixture; the
[native preparation contract and integration checklist](../../apps/ios/Merian/Core/Network/README.md#preparation-receipt-contract)
separate that source-level proof from authorized real-session execution.

## Private data and authorization boundary

- `internal.apple_sign_in_revocation_credentials` maps one Auth user to one
  Vault secret UUID. It has RLS enabled, no Data API privileges, and an
  `ON DELETE RESTRICT` Auth foreign key.
- `internal.apple_sign_in_credential_registrations` contains only registration
  UUIDs, user UUIDs, and timestamps. It has RLS enabled and no direct API
  privileges.
- `apple_revocation_registration_exists`, `store_apple_revocation_credential`,
  `get_account_deletion_provider_token`, and
  `complete_account_deletion_provider_revocation` are service-role-only, in-body
  authorized, empty-search-path routines on the privileged-routine allowlist.
- The authenticated Edge handler derives the caller from the verified JWT. No
  caller can nominate another user or read a stored token.
- `internal.account_deletion_recovery_capabilities` stores only a unique SHA-256
  proof hash, deletion-job reference, expiry, and recovery/acknowledgement
  times. Direct access is revoked. Its issue, recover, and health routines are
  service-only and no public response contains a user or Apple identity.
- `internal.account_deletion_expired_preparation_proofs` permanently stores only
  an expired proof hash, its recovery/acknowledgement kind, expiry, record time,
  and whether deletion had committed. Direct access is revoked; it contains no
  user, job, Apple, device, provider, or purchase identity and never authorizes
  deletion by itself.

## Hosted configuration

The production GitHub `Production` environment must provide:

- `APPLE_SIGN_IN_TEAM_ID`
- `APPLE_SIGN_IN_KEY_ID`
- `APPLE_SIGN_IN_PRIVATE_KEY` — the PKCS#8 `.p8` key, with either raw newlines
  or escaped `\n`

The deployment workflow validates all three before database mutation and
synchronizes them as Edge Function secrets before deploying the affected
functions. The native Apple client ID is pinned to `app.merian.Merian`, matching
the iOS bundle and `services/supabase/config.toml`.

Key rotation is one release operation: provision a new Apple key, update the
three GitHub secrets, run the production deployment so Edge receives the new
values, complete exchange and revoke smokes, and only then retire the prior key
in Apple Developer. Do not commit the `.p8` file or reuse a generated Apple
client-secret JWT as `APPLE_SIGN_IN_PRIVATE_KEY`.

## Rollout and production exit gate

The migration and these runtime consumers form one release unit:

- `register-apple-revocation-token`
- `safe-delete`
- `recover-account-deletion`
- `reconcile-account-deletions`
- iOS `SupabaseManager`, `MerianNetworkClient`,
  `AccountDeletionTransitionPolicy`, `AccountDeletionWorkflow`, both
  account-deletion coordinators and their dependency package,
  `AccountDeletionRecoveryCapabilityStore`, the Security-owned local recovery
  and manual-notice stores, the Settings `AccountDeletionDependencies`,
  `DeleteAccountViewModel`, and `DeleteAccountSheet` presentation path, and the
  app-root manual notice

The production workflow applies migrations before Edge bundles. The prior worker
rejects the new `provider_revocation_pending` cleanup result, so a stored
credential cannot fall through to Auth deletion during that short interval. Do
not intentionally exercise account deletion until the affected bundles are
deployed and the post-deploy checks pass.

Repository completion is not production completion. The source-level preparation
contract is aligned, but promotion still requires all of the following on one
immutable release SHA:

- exact Supabase CLI `2.109.1` fresh-catalog migration replay and the complete
  account-deletion pgTAP fixture;
- focused Apple exchange/revocation, registration-handler, deletion-worker,
  migration, and source-order tests;
- complete Supabase tooling, formatting, lint, and isolated function graphs;
- hosted Apple secrets synchronized without printing values;
- a real non-production Apple sign-in showing one credential mapping and one
  Vault secret, followed by account deletion that records provider completion,
  removes both secret records, and only then removes Auth;
- a forced transient revoke failure proving Auth and the Vault secret remain
  retryable;
- a legacy Apple fixture proving the deletion response sets
  `manual_provider_revocation_required`, the notice survives sign-out and
  relaunch, and the Apple support/settings path opens;
- physical-device termination at each recovery boundary: before authenticated
  intake, after server commit with a dropped response, after local Auth
  sign-out, after the SwiftData commit but before preferences cleanup, after
  verified preferences/runtime reset, after recovery acknowledgement, and after
  Keychain removal. Each relaunch must converge with the same proof without
  restoring an account or losing the manual-provider disposition;
- public recovery with no cached Auth session, using publishable `apikey` plus
  the proof only, as well as wrong-proof and matched-expired fixtures that prove
  fail-closed versus conservative-terminal behavior;
- a physical-device credential-revocation notification smoke proving the app
  queries the active provider-specific Apple subject and clears the matching
  local session when Apple no longer reports `.authorized`, while exact-SHA
  source coverage retains the stale identity/generation and released-owner
  callback fences; and
- an enforceable minimum-supported-build gate or an independent server-delivered
  manual-revocation fallback for older iOS binaries. Older installed binaries
  cannot display a response field or notice they do not implement. Merely
  publishing or distributing the supporting build therefore does not complete
  the legacy-account rollout.

As of 2026-08-06, this repository contains neither an enforced minimum iOS build
gate nor an independent server-delivered fallback for a deletion started by an
older binary. Product promotion is blocked until one of those controls is
implemented and verified. A version gate must preserve a clear, usable path to
in-app account deletion after update; a server fallback must durably deliver
Apple's manual-removal instructions without depending on a response field that
the old client ignores.

The existing account-deletion health monitor includes provider stalls inside
`auth_pending_count`; retry failures contribute to `failed_job_count` and the
bounded `last_error_code` used by restricted logs. Operators repair Apple
configuration or availability and let claim-fenced retries resume. They must
never delete Auth manually, edit provider status, copy a Vault token, or mark a
provider attempt successful from an Apple error response.

## Verification map

- `_shared/appleSignIn_test.ts`: form encoding, identity-subject binding,
  terminal exchange errors, idempotent revoke success, and response-body
  redaction.
- `register-apple-revocation-token/handler_test.ts`: idempotent lookup,
  exchange-before-store ordering, lost-response receipt reconciliation, and
  compensating revocation.
- `_tests/safeDelete.test.ts`: provider-before-Auth ordering, retry retention,
  and legacy manual disposition.
- `_tests/accountDeletionCoverage.test.ts`: source, both iOS deletion
  coordinators, extracted `AccountDeletionWorkflow`, OAuth coordinator/workflow
  registration ordering and retry, typed registration receipt validation, sole
  live Function DTO ownership, exactly one live invocation per service call,
  rejection of retry policy, asynchronous task, facade, or alternate transport
  ownership, manager pre/post session fences, prepared-v2 cancellation-to-commit
  ordering, config, and executable-fixture ordering.
- `_tests/accountDeletionMigrationContract.test.ts`: Vault schema, Auth and
  terminal fences, recovery hash ledger, ACLs, allowlist, permanent replay,
  health, and secret destruction before state commit.
- `safe-delete/protocol_test.ts`, `safe-delete/db_recovery_test.ts`, and
  `recover-account-deletion/handler_test.ts`: exact proof wire contract,
  server-side hashing, account-free recovery, stable errors, and no-store
  response behavior.
- `tests/account_deletion_security.sql`: live catalog intake, Vault read,
  provider completion, secret removal, legacy disposition, Auth fencing, retry,
  terminal completion, expired-preparation retirement, and a two-device commit
  proving an expired proof never becomes a committed recovery capability.
- Core Network's `AccountDeletionEndpointTests`,
  `AccountDeletionRecoveryEndpointTests`, and
  `AccountDeletionRecoveryTransportTests`: isolated legacy/v2 wire mapping,
  strict receipt handling, public-only recovery headers, retries, bounds, and
  cancellation. `AccountDeletionAPIModelsTests`,
  `AccountDeletionRecoveryValidationTests`, and
  `AccountDeletionResponseDecoderTests` cover exact DTOs and fixed-clock
  phase/status/expiry rules, including legacy/v2 recovery status admission and
  required acknowledgement state; `AccountDeletionBoundaryTests` guards private
  transport, owner forwarding, exact transition-session result fencing, and test
  ownership. See the
  [native verification matrix](../../apps/ios/Merian/Core/Network/README.md#account-deletion-and-recovery-verification)
  for the accepted-result context integration evidence boundary and manual
  checklist. Their preparation tests consume the same exact four-field fixture
  as the Deno handler test and also prove it cannot decode as an accepted
  receipt.
- `AuthTransitionFoundationTests` and `AuthTransitionPolicyTests`: exclusive
  transition/lease state, recovery-phase admission, transition-owned request
  fencing, shared Auth refresh policy, provider/session transition decisions,
  and exact same-UUID anonymous-to-permanent direct-link admission before
  durable merge-recovery retirement.
- `AccountDeletionTransitionPolicyTests`, `AccountDeletionIntakeWorkflowTests`,
  and `AccountDeletionCleanupWorkflowTests`: deletion error/session
  classification, exact prepare/context/marker/commit ordering, pre-commit
  context/marker short-circuiting, stale success and failure result rejection,
  cancellation before persistence, after the legacy marker, after v2
  preparation, and after the v2 marker pair, recovery phase order,
  ambiguous-response retention, deferred restoration revalidation, and terminal
  capability retirement.
- `AccountDeletionCoordinatorTests` and
  `AccountDeletionRecoveryCoordinatorTests`: fresh live-boundary order,
  preflight fences, marker routing, v1/v2 recovery, acknowledgement retention,
  proof-only restoration, retirement, stale cached-session rejection, proofless
  prepared-v2 cancellation, and raw-v1 proof continuity across an ambiguous
  pre-capability replay. These suites also cover legacy-domain recovery for the
  installed mixed-envelope state before restoration is permitted.
- `OAuthSignInWorkflowTests`, `OAuthIdentityTokenPolicyTests`,
  `OAuthSignInCoordinatorTests`, `OAuthSignInCancellationTests`,
  `OAuthProviderSignInCoordinatorTests`, and
  `AppleOAuthAuthorizationLiveProviderTests`, plus
  `AppleOAuthCredentialRegistrationServiceTests`: bounded cancellation-aware
  Apple credential-registration retry, raw credential/one-use code mapping,
  exact service forwarding, strict receipt validation, transport-error
  propagation, provider-callback and completion-task ownership, provider-subject
  validation, provider-bound merge fallback, replacement disposition, exact
  completion ordering, fail-closed provider/transition and registration wiring,
  and cancellation/session gating after every suspended phase.
  `AppleRevocationCoordinatorTests` owns seventeen cases covering transition
  deferral, overlap, Auth-context and identity drift, exact terminal-clear
  admission, purchase-handoff deferral without immediate retry, explicit stable
  resume, context-change replay without a lost wakeup, cancellation, coordinator
  release during a suspended lookup, and fail-closed local clear;
  `AppleRevocationLiveProviderTests` owns the Apple credential-state mapping,
  exact observer lifecycle, and off-main delivery into the main-actor handler.
  `SupabaseManagerTests` retains live facade assembly. The focused endpoint and
  deletion workflow suites above own account-deletion transport and sequencing;
  real-session effect assembly remains an integration responsibility.
- `AccountDeletionCapabilityStoreTests`: secure randomness, Keychain
  accessibility, write verification, reuse, and verified deletion.
- `AccountDeletionLocalCleanupStoreTests` and
  `ManualAppleRevocationNoticeStoreTests`: exact installed phase compatibility,
  persistence/event order, fail-closed unknown-state handling, and explicit
  notice resolution. `AccountDeletionSecurityArchitectureTests`,
  `KeychainKeysTests`, and `UserDefaultsKeysTests` freeze package ownership and
  the complete exact storage-key registries.
- `AccountSettingsViewModelTests`: deletion eligibility, fail-closed purchase
  continuity, fresh and pending-recovery dependency handoff, local-purge
  callback forwarding, and overlapping-attempt feedback fencing.
- `ScanRepositoryPurgeTests` and `AccountScopedPreferencesTests`: exact
  `CurrentSchema` deletion inventory, actual repository delete calls,
  idempotence, classified defaults cleanup, read-back verification, device-state
  preservation, and runtime reset delegation.
- `GamificationManagerTests` and `AppIconBadgeControllerTests`: observable and
  persisted gamification reset plus injected cancellation/state-generation
  rejection of an unread-count result admitted before cleanup. The badge suite
  covers controller persistence and OS-presentation adaptation without touching
  global state; physical Home Screen presentation remains an integration
  checklist item.
