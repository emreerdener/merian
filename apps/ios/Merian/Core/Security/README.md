# Core Security

The `Security` directory owns client-side identity boundaries that are shared
across features: stable device identity, Keychain-backed flags, paid RevenueCat
state, server-verified complimentary entitlement, versioned adult/Terms/AI
consent, account-wide optional analytics permission, and trust-and-safety
guards. Supabase Auth session creation and OAuth orchestration live in
`Core/Network/SupabaseManager`; this directory provides the secure local
primitives and external identity bindings used by that manager.

`LibrarySignOutJournalStore` owns the device-only commitment and exact-step
recovery scope. A scope rereads the journal and invokes the caller's original
container/session/transition validator; committed runtime draining does not
grant source-cleared purge authority. The Auth coordinator owns progression, and
AppDI owns composition with full-library cleanup. See the
[guest transition contract](../../../../../docs/backend-and-data/21-guest-library-transitions.md).

The consent model below is the required production contract, not a release
approval. All tracked consent findings are complete in source, but the current
candidate still requires hosted exact-SHA execution and the external owner
confirmations in the
[production consent readiness record](../../../../../docs/legal/production-consent-readiness-2026-08-03.md).

The app privacy manifest is a separate disclosure and required-reason API
contract; it never grants Gemini or PostHog permission. Its source inventory and
release evidence are documented in the
[iOS App Privacy Manifest Contract](../../../../../docs/development-guides/16-ios-privacy-manifest.md).

Transport security is an independent connection boundary. The app retains ATS
defaults and uses `SecureTransportPolicy` to reject non-HTTPS or credentialed
remote URLs before network/media frameworks see them. Core Network's Release
transport then requires both platform trust and a matching certificate-chain pin
for the exact Supabase domain boundary; it fails closed on an unreadable,
untrusted, or unmatched chain. This directory does not own that URLSession or
pin lifecycle. See the
[iOS App Transport Security Contract](../../../../../docs/development-guides/17-ios-transport-security.md).

## Components

- `DeviceReset` erases app-owned storage at the next launch, before any other
  owner opens it. Add new app-owned directories and account-bound Keychain keys
  to its lists. See the
  [device reset contract](../../../../../docs/backend-and-data/21-guest-library-transitions.md#device-reset).

- `DeviceIdentityManager` persists the stable IDFV-backed device identity used
  before Supabase establishes the canonical account UUID.
- `KeychainKeys.swift` is the single registry for exact app-owned Keychain key
  strings. Ownership moves must not rename an installed key.
- `AccountDeletion/` owns device-local deletion recovery models and stores:
  durable fail-closed phases, the manual Apple-revocation notice, secure proof
  generation, atomic v2 envelope storage, legacy proof decoding, verified
  reads/removal, and pre-Auth-bootstrap barrier restoration. HTTP payloads,
  receipt validation, workflow task lifetime, and account-local purge belong to
  their existing Network and Settings owners; see its
  [ownership guide](AccountDeletion/README.md).
- `PurchaseIdentity/` owns purchase-principal domain and wire values,
  deterministic policies, capability and resolver-state Keychain stores, secure
  random generation, typed remote/query boundaries, and provider-neutral session
  readiness. Its route-specific live adapters own the Supabase dependency,
  private wire values, four `resolve-purchase-principal` calls, four
  compatibility operations across three `transfer-signout-purchases` SDK
  invocation paths, and the legacy `users` profile query, plus their exact error
  classifications. `PurchasePrincipalResolver` remains the source-compatible
  orchestration facade. The folder also owns the installed legacy and protocol-3
  sign-out journal models and injected secure store. It preserves every
  established Keychain key, device-only accessibility rule, local format,
  fallback policy, and endpoint behavior. Deterministic validation accepts
  bounded fractional or whole-second server timestamps and exact 64-character
  lowercase activation fingerprints. Its session coordinator owns keyed resolver
  task lifetime, and its readiness coordinator owns foreground repair. It owns
  no provider SDK, Auth mutation, entitlement implementation, logger, or
  sign-out task lifetime; see its [ownership guide](PurchaseIdentity/README.md).
- `GhostProfileMerge/` owns the provider-bound ghost-profile handoff and
  version-1 queue models, their injected secure store, and the typed remote
  service. It preserves exact local JSON fields, migrates the legacy
  single-record format without losing a readable proof, validates restored
  evidence fail-closed, writes with `WhenUnlockedThisDeviceOnly`, verifies exact
  bytes, and performs verified removal. Its live service adapter alone owns the
  Supabase Function DTOs, invocation, and error mapping. It owns no Auth
  transition, provider/purchase mutation, logger, or orchestration task; see its
  [ownership guide](GhostProfileMerge/README.md).
- `RevenueCat/` owns RevenueCat value models, the typed registry for legacy
  subscriber attributes, immutable identity request/link contexts, the monotonic
  provider-operation context, and deterministic identity, access, offering,
  verification, provenance, and log/privacy policies. Its provider-neutral
  identity coordinator owns observable requested/linked identity, generation
  fencing, serialized task lifetime, and exact stale-commit rejection without
  importing the provider SDK; see its [ownership guide](RevenueCat/README.md).
  `RevenueCatManager` remains the sole live SDK facade and owns provider
  configuration/calls, paid state, paid-offline behavior, offerings,
  purchase/restore entry points, UIKit subscription management, and
  fixed-message logging. Its `isSubscribed` value—not functional complimentary
  access—drives public Pro badges.
- `EntitlementManager` owns the authenticated, current-launch server proof for
  complimentary and other functional entitlement. It exposes the total remaining
  grant, unheld capacity available to start, in-flight holds, and the monotonic
  entitlement version. It also serializes stable scan/account funding
  reservations on `@MainActor`; the exposed booleans are UI hints, not an
  admission transaction. `EntitlementStateSnapshot` is the immutable, checked-
  Sendable domain projection used to carry generated response DTO values across
  inference actor boundaries without widening those wire declarations.
- `ScanAdmissionManager` reads the authenticated account's prospective scan plan
  and UTC-day allowance immediately before Capture starts hardware or submission
  work. `ScanAdmissionSessionReadiness` first joins or retries first-launch
  anonymous setup, before acquiring the account-work lease that bootstrap must
  drain. Prior OAuth recovery, purchase handoff, deletion, and other Auth
  transitions remain blocked; cancellation and changed identities cannot admit
  the pending import. Each caller waits at most five seconds and cancellation
  returns promptly without cancelling shared bootstrap work. Preview responses
  are never cached, because even a short cache could outlive a concurrent scan's
  final daily allowance. Its exact-route PostgREST request uses Core Network's
  shared foreground session with a nonempty bearer credential, nonempty anon API
  key, and two-second request and wall-clock deadlines. It never waits for
  connectivity or retries, and returns a typed distinction between a valid
  preview, classified transport unavailability, and every other failure. Only
  the transport-unavailable result may use current local eligibility to select a
  queue-only Capture route; cancellation, malformed data, authentication/TLS,
  and server failures remain fail-closed.
  `Core/Data/OfflineSync/Policies/ScanConnectivityFailurePolicy` centralizes
  that reviewed URL-code set, recognizes bounded underlying-error wrappers,
  gives certificate/authentication/ATS policy codes veto precedence over broader
  outer transport errors, and separately defines the broader post-durability
  recovery set so the two ownership boundaries cannot drift. The manager never
  reserves quota; the provider-side `reserve_ai_quota(...)` transaction remains
  the authorization boundary and can still reject a concurrent race.
- `Consent/Models` owns the exact policy versions and evidence copy, storage and
  handoff errors, plus the source-compatible `ConsentManager.*` receipt, event,
  ledger, journal, restoration, and remote-state values. `Consent/Policies` owns
  value-only provider-head authority, account activation/rebinding, retry
  delays, the synchronization context fence, deterministic remote-state merge
  results, and state, cloud-readiness, pending-count, and analytics-permission
  projection. `Consent/Coordinators/ConsentManagerRuntime` constructs the
  focused owners and wires their narrow facade callbacks.
  `Consent/Coordinators/ConsentCloudSessionCoordinator` owns account-work lease
  and authenticated-session adoption, scheduled synchronization, inference cloud
  admission, and verified Ghost evidence rebinding through injected closures. It
  rechecks cancellation, lease ownership, and synchronization generation after
  suspended inference synchronization before cloud absence can become
  reapproval; a stale authorization context exits without changing reapproval
  state. `Consent/Coordinators/ConsentRealtimeCoordinator` owns the
  account-scoped channel identity, listener/retry lifetime, generation fences,
  repair backoff, and deinitialization-triggered, coalesced removal through
  injected effects. `Consent/Coordinators/ConsentSynchronizationCoordinator`
  owns scheduled and active task identity, same-account coalescing, generation
  invalidation, retention and exact drain of every outstanding task handle,
  including superseded and previously invalidated work, pending-evidence push
  order, authoritative fetch, and verified merge sequencing through the
  repository and remote service.
  `Consent/Coordinators/RequiredConsentRestorationCoordinator` owns the
  restoration state machine, retry budget, UUID-keyed outstanding-task
  retention, compare-before-clear completion, cancellation snapshot and drain,
  manual retry admission, and account, SDK-session, synchronization-generation,
  and caller-cancellation fences through injected effects. `Consent/Services`
  owns local evidence construction and privacy-sensitive write ordering, the
  exact insert/RPC/read wire values, deterministic mapping and ambiguous-write
  recovery, the sole live PostgREST/RPC adapter, the separate sole live
  analytics-consent Realtime adapter, and the live adapter that supplies
  Supabase Auth and account-work authority to the cloud-session coordinator.
  Only the live adapters resolve those provider effects; their cores are
  closure-injected. Their [ownership guide](Consent/README.md) freezes the
  boundary. `Consent/Repositories/ConsentLedgerRepository` owns decoded local
  state, independent storage uncertainty, verified ledger/journal transitions,
  recovery, activation, and rebinding over the injected raw-byte
  `ConsentLedgerStore`. `ConsentManager` remains the observable compatibility
  facade for mutable state, lifecycle entry points, merge publication, SDK
  application, and the Auth-transition drain; it performs no mutation
  construction, derived-state algorithm, cloud-session workflow, synchronization
  pipeline, restoration retry state machine, direct JSON, raw-store, table, RPC,
  channel, or listener work. `ConsentLedgerStore` atomically replaces and
  read-back-verifies the file-protected Application Support ledger bytes,
  migrates the former `UserDefaults` copy before removing it, and stores the
  independent Keychain withdrawal journal bytes. The repository records the
  exact immutable revocation event in that journal before the main ledger; a
  failed ledger write therefore remains fail-closed across restart and can be
  replayed without changing its ID or timestamp. The journal retains multiple
  account-owned withdrawals rather than overwriting one during account
  switching. The cloud-session coordinator binds offline records to the first
  anonymous account, synchronizes immutable account-owned rows, hydrates
  cross-device state, and requires cloud-ready adult/Terms/Gemini evidence
  before iOS constructs an inference request. After a confirmed provider-bound
  ghost handoff, it generation-cancels stale sync work, asks the repository to
  atomically rebind all four local ledgers, pushes target-owned pending actions,
  and refetches before the durable handoff can be removed. Normal account
  restoration also activates and flushes the target account before remote
  refetch while analytics remains fail-closed. Synchronization preserves the
  order target activation → all target-owned pending pushes → authoritative
  fetch → merge. AI and analytics pending events name their observed
  provider-stream head. Their authenticated RPC serializes the account against
  ghost merge and then the provider stream, assigns a server-only
  `consentRevision`, rejects a delayed grant whose parent is stale, and rebases
  a revocation to the locked current head. Rejected grants remain locally marked
  as superseded and cannot authorize either provider; accepted events retain the
  parent returned by the server. Fetch-after-error recovery also compares every
  immutable payload field before accepting an existing ID, while allowing the
  server-rebased parent of a revocation. The authoritative fetch includes the
  all-version stream head so subsequent local actions attach to the actual head.
  Local Gemini and PostHog permissions also start from that same head: a
  revocation under any disclosure version closes the gate, and only an exact
  current-version head grant may authorize the current app. The merge itself
  performs a final synchronous fence over task cancellation, the observed
  account, the Supabase SDK's current session, and the synchronization
  generation before it can mutate or persist the ledger or apply analytics.
  `ConsentRealtimeCoordinator` owns the analytics-consent subscribed account
  independently, generation-fences stale channels, and retries failures with
  foreground repair. Explicit stop, listener completion, and coordinator
  deinitialization share one removal operation; deinitialization initiates it
  without waiting for listener cancellation. OAuth account replacement closes
  analytics before session installation and reconciles the SDK's actual session
  before a current-disclosure grant at the all-version head may reopen capture.
  The database quota boundary remains the authoritative provider-dispatch gate.
  When that boundary returns exact `403 ai_consent_required`, the manager
  immediately closes its process-local cloud-ready gate and durably fences only
  the active account. A completed user routes through authoritative restoration
  to Ready across relaunch. Reapproval writes new adult, Terms, and Gemini
  evidence; the Gemini action extends the provider head fetched after rejection,
  and another authoritative merge is required before inference. A legacy ledger
  without the fence decodes as unfenced, and account switching cannot inherit
  another user's marker.
- `SocialGuardManager` centralizes block-state checks used by social surfaces.
  It retains optimistic blocking, haptics, live client resolution, and rollback;
  the `blockUser` request payload lives in
  [Core Network's Explore interaction owner](../Network/README.md#explore-interaction-endpoints).
  Endpoint extraction does not move social state into transport.
- `CircuitBreakerManager` stops repeated failing requests from turning poor
  connectivity into continuous foreground retries.

## Account-deletion recovery authority

`AccountDeletion/Stores/AccountDeletionRecoveryCapabilityStore.swift` keeps two
independent 256-bit v2 proofs in one read-after-write-verified Keychain envelope
using `WhenUnlockedThisDeviceOnly`. The compatibility-named key continues to
accept legacy 32-byte v1 data. The store does not send requests, select an
account, or decide whether a receipt permits local erasure. A present or
unreadable proof restores the conservative barrier before Auth bootstrap;
verified absence can resolve that lookup barrier without deleting data.

`AccountDeletion/Models/AccountDeletionLocalRecoveryState.swift` owns the exact
installed phase values and fail-closed classification.
`AccountDeletion/Stores/AccountDeletionLocalCleanupStore.swift` owns their
read-back-verified `UserDefaults` marker, and
`AccountDeletion/Stores/ManualAppleRevocationNoticeStore.swift` owns the
separate legacy-provider notice. The exact defaults and secure-key strings live
in `Core/Preferences/UserDefaultsKeys.swift` and `KeychainKeys.swift`; this move
changes neither string nor storage format.

`Core/Network/Auth/` owns the value-only transition/session/lease models,
deterministic admission and account-deletion classification policy, ghost-merge
queue/error policy, exact-session coordinators, pure deletion phase order, and
separate dependency-injected fresh/recovery deletion, sign-out, and ghost-merge
coordination. Its provider-neutral Auth-session lifecycle coordinator owns
session projection and fail-closed durable-fence ordering, including immediate
closure of the published Auth session, purchase identity, and local server-
verified entitlement projection when the listener observes accepted cleanup.
`AuthSessionLifecycleLiveProvider` retains the SDK stream/listener task and maps
lifecycle events. Listener replacement cancels the superseded task and deferred
replay obligation, and cancellation fences its trailing credential-revocation
resume effect; `SupabaseManager` supplies `AuthRuntimeState` transition
projections, endpoint/SDK calls, injected secure-store adapters, marker effects,
and local sign-out effects. `AppDIContainer` and the Settings purge adapter
retain private-map/SwiftData cleanup composition. Only an admitted deletion
coordinator path may delegate proof retirement through the workflow; the store
verifies Keychain removal before that path clears its marker. Every network
result capable of advancing that sequence must still match the transition's
exact UUID, anonymous/account kind, and Auth generation. Deferred noncommit
restoration revalidates its cached source while the marker remains, then makes
verified marker removal the last failable step before synchronous publication. A
definitive uncommitted v2 intent can retire its proof without signing out or
purging, unlike accepted-deletion cleanup.

Deletion intake checks task cancellation before its first recovery marker. The
legacy branch checks again after its intake marker. Protocol v2 also checks
before preparation, after the non-destructive response and before the
prepared/intake marker pair, and after that pair before destructive commit.
Cancellation preserves recovery evidence that already crossed a durable boundary
and prevents the cancelled task from dispatching any later destructive effect.

The
[Keychain contract](../../../../../docs/development-guides/05-keychain-and-secrets.md)
owns the key/envelope and privacy requirements; the
[Apple deletion contract](../../../../../docs/backend-and-data/20-sign-in-with-apple-account-deletion.md#client-crash-recovery)
owns recovery semantics. Core Network's
[ownership guide](../Network/README.md#account-deletion-and-recovery-ownership)
and
[verification matrix](../Network/README.md#account-deletion-and-recovery-verification)
separate endpoint/decoder tests from secure-store, workflow, and real-session
evidence. The operation-specific
[preparation receipt contract](../Network/README.md#preparation-receipt-contract)
is source-verified; authorized real-session deletion remains separate release
evidence.

## Purchase-identity session readiness

Provider-neutral purchase-session readiness lives under
`PurchaseIdentity/{Models,Coordinators}`. `PurchaseIdentitySessionCoordinator`
owns the active binding, last-linked Auth user, and one exact-context resolution
task, records its last-linked cache only after final caller admission, and
rejects late publication from a superseded resolution key. The shared handoff
boundary republishes every successful durable journal read to the provider's
synchronous mutation fence; both coordinators explicitly publish pending state
when that read throws before resolution or repair fails closed.
`PurchaseIdentityReadinessCoordinator` owns foreground repair behind an
account-work lease, including journal recovery, entitlement order, and the final
SDK/session/provider fence. Both receive state and effects through small closure
boundaries and import no Supabase, RevenueCat, entitlement, Keychain, or logging
owner. The typed legacy-profile service and its live companion isolate the
existing `users` projection used by legacy provider linking. The task-free
`PurchaseIdentitySessionLiveService` owns legacy attribute precedence and
provider/entitlement/diagnostic boundary assembly without importing Supabase or
resolving a singleton; its `+Live` adapter acquires RevenueCat, entitlement, the
resolver, profile query, Supabase client, and privacy-safe diagnostics. Its
reference lifetime weakly gates facade-owned deferred legacy linking and
entitlement refresh. `SupabaseManager` constructs these owners and supplies only
Auth state, exact-session/account-work, durable-handoff, and lifecycle closures
to this ordinary readiness path.

## Purchase-identity handoff storage

`PurchaseIdentityHandoffStore` is the sole codec and secure-storage owner for
`Merian_PendingSignOutPurchaseHandoff_v1` and
`Merian_PendingPurchasePrincipalAuthRotation_v1`. It accepts injected load,
persist, and verified-remove effects; its live adapter receives the existing
`KeychainManager` instance from `SupabaseManager` instead of resolving a
singleton. Both journals keep their existing camel-case JSON field names and
`WhenUnlockedThisDeviceOnly` accessibility. Successful writes require an exact
read-back match, malformed values are rejected before writes, malformed or
unreadable restored evidence fails closed, and no journal value enters logs.

`Core/Network/Auth/Coordinators/PurchaseIdentitySignOutWorkflow.swift` owns the
deterministic phase order and checks cancellation before the legacy server
destination bind and after each asynchronous phase.
`PurchaseIdentitySignOutCoordinator.swift` owns stable/legacy selection,
pending-proof recovery or source-only abandonment, failed-attempt restoration,
exact anonymous retry admission, recovery-only reset admission, and fail-closed
stable-journal verification through injected boundaries.
`PurchaseIdentityHandoffCoordinator.swift` owns stable/compatibility completion
task lifetime keyed by destination, Auth generation, and transition owner;
exact-session/cancellation fences; terminal-only proof retirement; and verified
removal ordering. The typed/live compatibility service owns the private server
DTO and request boundary. `SupabaseManager` retains Auth mutation and supplies
the live RevenueCat/StoreKit, entitlement, SDK-session, and logging effects; the
session/readiness coordinators own resolution state and foreground-repair
ordering. The facade still converts store failures to the existing
auth-transition errors. This split changes no Keychain key, JSON shape, API
payload, or provider contract. Follow-up hardening rejects malformed values
before secure-storage dispatch and stops already-cancelled finalization before
the first server destination-bind request, leaving durable proof available for
retry. Stable source discovery and preparation revalidate the exact transition
around suspension; stable and legacy completion revalidate task cancellation,
the exact anonymous manager-published user, nonexpired SDK session, captured
Auth generation, and transition context throughout their suspended phases and
immediately before verified removal. A retry without a transition owner becomes
stale as soon as another Auth transition opens.

## Ghost-profile merge

`GhostProfileMergeStore` is the sole codec and secure-storage owner for
`Merian_PendingGhostProfileMerge`. It accepts injected load, persist, and
verified-remove effects; its live adapter receives the existing
`KeychainManager` instance from `SupabaseManager` instead of resolving a
singleton. The handoff and version-1 queue keep their existing camel-case JSON
fields and `WhenUnlockedThisDeviceOnly` accessibility. Successful writes require
an exact read-back match, malformed values are rejected before writes, and
malformed or unreadable restored evidence fails closed without being treated as
absence.

The store migrates a valid legacy single-record proof to the queue format. A
failed migration leaves the readable original proof active for the current
attempt and retries migration later. It validates UUIDs, provider and provider
subject bounds, the capability-secret shape, and accepted server timestamp
formats; it deliberately does not compare expiry with the device clock.
`GhostProfileMergePolicy` owns stable replacement and the two terminal server
codes, while `GhostProfileMergeWorkflow` owns server → purchase → local-evidence
→ proof-removal order with cancellation fences around every asynchronous phase.
The Auth-owned `GhostProfileMergeCoordinator` owns preparation durability,
provider-to-transition admission before remote preparation, source-session
validation before and after that suspension, target-and-transition-keyed task
lifetime, retry, terminal cleanup, and analytics-suppression projection through
injected boundaries. `GhostProfileMergeRemoteService+Live` owns the endpoint
DTOs and Supabase invocation. `SupabaseManager` assembles live Auth, RevenueCat,
consent, Keychain, and logging effects. This split changes no Keychain key, JSON
shape, API payload, or provider contract.

## Required-consent launch restoration

`ConsentManager` exposes launch-restoration state separately from
`hasCurrentRequiredConsent`. Missing local evidence is not enough to conclude
that the user must approve again because an authenticated account may restore
the current adult, Terms, and Gemini records moments later.

`RequiredConsentRestorationCoordinator` owns the underlying state machine,
automatic retry budget, UUID-keyed outstanding-task registry,
account/session/generation and caller-cancellation fences, compare-before-clear
completion, and cancellation snapshot/drain. The manager synchronously mirrors
that state for root presentation and combines its drain snapshot with
synchronization work before Auth replacement. `ConsentManagerRuntime` supplies
the coordinator's narrow context, synchronization, publication, and failure
callbacks.

| State                              | Meaning                                                                                                                                                                                                     |
| ---------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `.awaitingInitialSession`          | No initial auth result has been observed yet.                                                                                                                                                               |
| `.reconciling(userId:)`            | A known account, including an expired cached session awaiting refresh, lacks current local evidence and its pending rows plus authoritative remote state are being reconciled.                              |
| `.waitingToRetry(userId:attempt:)` | Reconciliation failed without establishing absence; an account- and generation-fenced automatic retry is pending.                                                                                           |
| `.retryRequired(userId:)`          | Three automatic retries were exhausted; the neutral surface offers an explicit retry.                                                                                                                       |
| `.resolved`                        | The initial session is unauthenticated, current local required evidence already bypasses restoration, or an identity-fenced authoritative merge has durably established a previously unknown account state. |

`isRestoringRequiredConsent` is true only while required consent is missing and
the enum has not resolved. Current required evidence always wins and makes the
computed value false. `AppRootPresentationPolicy` in
`App/Presentation/AppRootPresentation.swift` uses that signal to hold a
completed user on a launch-matched neutral surface instead of mounting the
approval screen during an in-flight restore.

Supabase token expiry does not mean the account is absent. On cold launch, an
expired cached session contributes its user ID to this restoration state while
`SupabaseManager.isAuthenticated` remains false. A later `tokenRefreshed` event
adopts the valid session normally; a terminal Auth cleanup emits `signedOut`,
which is the event that may establish no active account.

Once missing local evidence has entered restoration, the state resolves only
after an identity-fenced authoritative merge, including a merge that proves the
evidence absent. Network, decoding, pending-row push, and persistence failures
transition to 5-, 10-, and 20-second bounded retries and expose an immediate
**Try Again** action without routing to Ready. Timers and manual retries retain
both account and synchronization-generation fences. Cancellation preserves the
pending state because an account or synchronization generation may be changing.
A duplicate auth event neither consumes the retry budget nor reopens restoration
for the same resolved session.

`invalidateSynchronizationWork()` asks both coordinators to snapshot and cancel
their outstanding work, resets the restoration retry counter, and normalizes a
retryable state for the same unresolved account back to `.reconciling`. An
ordinary invalidation need not block, but each coordinator retains its canceled
handles until exact completion. The Auth-transition caller awaits both returned
snapshots before the SDK session changes. This prevents `.waitingToRetry` from
surviving after its timer has been canceled, gives the replacement
synchronization generation a fresh retry budget, and prevents an earlier
discarded invalidation result from creating a later drain blind spot. Retry
admission also checks caller cancellation so an old timer cannot reenter if a
manual retry reuses its attempt number without changing the account or
synchronization generation.

See the
[Onboarding Flow](../../../../../docs/features-and-hardware/04-onboarding.md#root-presentation-gate)
for the complete root matrix and UI behavior.

## RevenueCat contract

The source boundary is intentionally split: deterministic models and policies
live under `RevenueCat/{Models,Policies}`; the directly held provider-neutral
observable identity state machine and serialized task lifetime live under
`RevenueCat/Coordinators`; and `RevenueCatManager.swift` retains live SDK,
paid-state, UIKit, and logging effects. Symbol names and call sites remain
source-compatible. This organization changes no identity, product, entitlement,
provider, API, persistence, or release contract.

`RevenueCatManager` remains unconfigured until Supabase has established a
session and `/resolve-purchase-principal` has selected the identity mode. In
legacy mode it uses the uppercase RFC 4122 Supabase Auth UUID. In stable mode it
uses only the server-issued immutable purchase-principal App User ID and writes
no account PII or Auth UUID attributes. RevenueCat App User IDs are
case-sensitive, so iOS and PostgreSQL must agree on the exact server-selected
value. The manager refreshes customer information and exposes the current
offering to the Settings paywall.

Merian never configures without a custom ID and never calls
`Purchases.logOut()`, both of which would generate a `$RCAnonymousID` customer.
Sign-out clears paid readiness and Auth-session fences but does not discard an
active stable purchase principal. Legacy mode retains the durable sign-out
handoff and exact UUID linkage until the cutover/rollback window closes. Any
Auth user, binding generation, account kind, or provider App User ID change also
closes subscription state and account-grant eligibility before the asynchronous
rebind begins. Reusing the same stable provider ID therefore cannot carry the
previous account's promotion through a transient resolver failure. Protocol-3
stable sign-out is not an ordinary resolver rebind. The exact linked source
first persists a rotation UUID/raw secret journal and prepares a server
reservation. Only a different anonymous Auth identity created no earlier than
preparation may claim it; unrelated permanent sessions remain blocked from
generic resolution and RevenueCat linking. After the atomic claim,
`RevenueCatManager` must establish readiness for the unchanged server App User
ID, new Auth UUID, and advanced binding generation. The client then requires a
successful `EntitlementManager.beginSession(...)` for that same session before
it may clear the journal or paid-operation fence. The removal boundary also
requires an uncancelled task, the exact anonymous manager-published user,
nonexpired SDK session, captured Auth generation, and valid transition context.
Provider or entitlement failure keeps both pending for exact same-destination
retry. The restored source may cancel; no stable sign-out path calls
`syncPurchases()`, `Purchases.logOut()`, or a customer-transfer API. Offering
reads, purchase, restore, redemption, and subscription management require the
exact resolved identity, current Auth session, binding generation, and
recognized `account_kind`. Missing, unknown, stale, or asynchronously mismatched
state fails closed. CustomerInfo, offering, purchase, restore, and subscription-
management work captures both the identity-request and handoff generations, so
even a same-App-User-ID rebind cannot publish an older completion. A generic
Edge `401` never rotates purchase identity. The trusted handoff-only StoreKit
synchronization bypasses pending-handoff purchase readiness only to finish that
protocol; it captures and rechecks the same App User ID and identity/handoff
generations around the provider suspension. `RevenueCatOfferingPolicy` requires
these App Store product identifiers:

- `pro_week`
- `pro_annual`

Unit tests lock the identifier policy, but they cannot validate App Store
Connect or RevenueCat dashboard state. During prelaunch testing:

- Debug simulator tests may use the RevenueCat Test Store with a `test_` key.
- The committed shared scheme has no attached `.storekit` configuration.
- TestFlight uses an iOS production key beginning with `appl_` and products
  imported from App Store Connect.
- Release builds keep the advisory local scan meter enabled. A debug-only local
  bypass never bypasses the authoritative server quota, so purchase QA should
  open Settings → Plan directly instead of depending on a quota-triggered
  paywall.

RevenueCat login and offering availability are independent.
`RevenueCat login
succeeded` confirms identity linking only. A complete purchase
smoke test must also load both packages, complete/restore the transaction, and
verify the server-side webhook result where applicable.

Client `CustomerInfo` controls local presentation and purchase UX only. It
cannot write durable backend access, and local paid access opens only when
RevenueCat reports `verified` or `verifiedOnDevice` entitlement verification. An
unverified snapshot immediately closes local paid state. Store provenance is
also part of that local decision: `pro_annual`, entitlement rows, and the
detached seven-day pass must resolve to a store allowed by the active binding. A
stable purchase principal accepts only exact Apple App Store provenance in
Release builds. Promotional provenance is admitted only by the approved
legacy/account-grant compatibility lane; Test Store is an explicit Debug-only
test path. Mac App Store, Play Store, Stripe, RevenueCat Billing, External,
Paddle, Amazon, Galaxy, and missing/unknown provenance fail closed even when
RevenueCat lists `pro_annual` as active. RevenueCat SDK log bodies are
discarded; fixed severity-only messages prevent provider responses or
identifiers from entering unified logs. The Supabase webhook independently
verifies RevenueCat's configured bearer credential and raw-body HMAC, fetches
authoritative server-side CustomerInfo, and applies each unique event through a
per-user monotonic database transaction. Duplicate or delayed deliveries and a
failed provider lookup therefore cannot roll durable access backward or cause a
backend tier mutation.

The RevenueCat project's own Pro billing plan enables RevenueCat dashboard and
integration features; it does not make any Merian customer Pro. A beta customer
must have an active `pro` entitlement. A promotional `pro` grant is projected by
the webhook and reconciler to the same `pro_paid` server plan as an active store
entitlement, including Field Chat, until its explicit expiration. Directly
editing `public.users.subscription_tier` is not a grant: authoritative
reconciliation will intentionally restore RevenueCat's state.

## Complimentary entitlement contract

RevenueCat does not calculate `firstSeen`, trial days, or a client-side
`pro_trial`. On each authenticated launch, `EntitlementManager.beginSession`
calls private `get_my_entitlement()` and validates exactly one snapshot before
unlocking complimentary-only functionality. Failed or absent verification
creates no complimentary offline access. RevenueCat's existing paid-offline
behavior remains unchanged.

The client distinguishes three questions:

- `RevenueCatManager.isSubscribed`: paid status for profile and Explore badges,
  paid offline behavior, and subscription management.
- `RevenueCatManager.isProActive`: functional Pro access from paid status or a
  current-launch server proof. An active hold can preserve this access.
- `RevenueCatManager.canStartProScan`: capacity to fund a new Pro scan. A
  complimentary account needs `scansAvailableToStart > 0`; an existing hold is
  not reusable capacity. This value is advisory until `claimFunding` reserves a
  class for the stable scan ID.

Every capture path calls
`EntitlementManager.claimFunding(scanId:flashFallbackEligible:)` synchronously
before writing files or starting foreground inference. The claim is idempotent
for one active account and scan and records paid Pro, locally reserved
complimentary Pro, immediate Flash, or deferred Flash with earlier blocker scan
IDs. Locally available complimentary capacity is the verified server
availability minus every unresolved local complimentary reservation and
conservative pre-protocol-3 blocker. This is the concurrency boundary that
prevents one stale remaining credit from admitting multiple offline Pro scans.

`IdentificationEvidenceAllowance` permits one non-video photo or standalone
audio plus one optional note, or one description alone, for Flash. Additional
physical media, multiple descriptions, and video-derived evidence are
ineligible; refinement remains Pro-only. See the
[funding contract](../../../../../docs/backend-and-data/18-complimentary-pro-scans.md).
Eligible later work becomes deferred when earlier complimentary assumptions are
unresolved and cannot start foreground inference. The scheduler reads blocker
funding state in one bulk status call, refreshes authoritative entitlement after
released/absent terminal state and terminal consumption, and persists any paid,
complimentary, or immediate-Flash reclassification before dispatch.

Funding lives in `OfflineJobRecord.metadataJSON` beside `inference_generation`.
A proven pre-dispatch failure is released only after a durable
`funding_reservation_released` marker is saved; ambiguous network outcomes
remain reserved. Relaunch restores nonterminal claims, while that marker
prevents an intentionally released legacy job from being restored as a blocker.
Manual retry of released work makes a fresh synchronous claim. A 402 invalidates
complimentary proof until an authoritative refresh. Completion uses both
`plan_used` and `credit_consumed`; `pro_complimentary` with
`credit_consumed = false` releases the local assumption.

Scan response metadata cannot establish a launch baseline. If a stored or live
response arrives first, the manager buffers only the newest valid snapshot, then
reconciles it after `get_my_entitlement()`. Once verified, snapshots apply only
when `entitlementVersion` is at least the installed version, so an out-of-order
replay cannot restore a stale balance. Session changes and sign-out clear the
proof and buffer. Inference response preparation only projects
`EntitlementStateSnapshot`; Offline Sync applies the accepted settlement after
successful local persistence and any required exact queue deletion under an
account-work lease retained through Auth quiescence.

The accepted product, API, offline, and rollout rules are canonical in
[Three Complimentary Pro Scans](../../../../../docs/backend-and-data/18-complimentary-pro-scans.md).

## Required security invariants

These invariants must all be demonstrated in a clean compiled test run before
the strict server cutover or a production submission.

- Legacy mode uses the uppercase Auth UUID; stable mode uses only the exact
  server-issued purchase-principal App User ID. An active stable installation
  never downgrades to the legacy identity during rollback.
- RevenueCat offering reads, purchase, restore, offer-code redemption, and
  subscription management require the exact resolved provider identity, Auth
  session, binding generation, one matching recognized account kind, and the
  unchanged identity/handoff operation fence.
- Local paid access requires verified RevenueCat CustomerInfo. Unverified,
  failed, or stale-session results fail closed.
- An unclassified `401` preserves the active Supabase identity. Ghost
  replacement requires an explicit missing/invalid-session response and a failed
  SDK refresh.
- Normal sign-out is device-local, clears RevenueCat's local linked-state fence
  and PostHog identity, and never asks RevenueCat to generate an anonymous App
  User ID. It does not change the durable account-wide analytics choice on other
  devices.
- Client SDK keys are extractable app configuration, never service-role or
  provider secrets.
- The iOS target must never contain `REVENUECAT_WEBHOOK_SECRET`,
  `REVENUECAT_WEBHOOK_SIGNING_SECRET`, or `REVENUECAT_SECRET_API_KEY`; those are
  synchronized only to Supabase Edge.
- RevenueCat-derived plan data is read durably by the backend; entitlement
  lookup failures fail closed before AI provider dispatch.
- Complimentary entitlement is current-session server state, never a Keychain or
  `UserDefaults` authorization flag.
- Local consent state closes the app gate immediately, but it cannot authorize
  Gemini by itself. Current versioned adult confirmation, Terms, and Gemini
  evidence must also exist at the service-only quota boundary before provider
  dispatch.
- Unsynchronized local consent actions must follow a ghost-to-permanent-account
  merge, and a stale or cancelled account sync must never install evidence for a
  different session. Every awaited network boundary and the final synchronous
  merge must agree on the observed user, SDK session, and synchronization
  generation before evidence or analytics can change.
- A provider consent action must carry the event head observed when it was
  created. Only the causal RPC may append it, and only its returned server
  revision may order accepted state. Fetch-first synchronization by itself is
  not a concurrency control. Stale-grant rejection and deny-wins revocation
  rebasing must remain atomic with the stream-head decision.
- PostHog must never be configured, identified, captured, or allowed to issue a
  request before the latest active account event grants permission. Withdrawal
  and account change must opt out and close the SDK without starting another
  request, clear identity, and leave core functionality unchanged.
- Every user-facing consent mutation must build a candidate ledger and install
  it in memory only after the throwing storage boundary verifies the complete
  atomic write. Onboarding cannot set its completion flag after a failed write.
  The three Ready-step switch labels omit terminal periods, and new adult,
  Terms, Gemini, and analytics evidence persists that exact displayed copy; this
  punctuation-only revision does not change the policy versions. Analytics
  withdrawal closes capture before storage, writes its Keychain journal before
  the primary ledger, and remains off while either recovery or journal cleanup
  is pending.
- Realtime account-wide analytics changes must start reliably after session
  establishment and recover after channel failure; foreground reconciliation is
  a second safety net, not the only synchronization mechanism.
- Auth transition admission snapshots, cancels, and awaits every outstanding
  scheduled and active consent synchronization handle—including superseded and
  previously invalidated work—before the SDK session can change. Entitlement
  baseline reads require either the active transition token or an exact-session
  account-work lease, then reject wrong-account, stale-generation, and
  non-single-row results before applying any functional access.
- Authentication and purchase logs contain no account, Auth, RevenueCat
  customer, purchase-principal, installation capability/fingerprint, stable
  sign-out rotation UUID/secret/hash/journal field, provider body, URL, or raw
  error values; fixed operation/error kinds are the only diagnostic payload.

See
[`02-revenue-and-identity.md`](../../../../../docs/features-and-hardware/02-revenue-and-identity.md),
[`05-keychain-and-secrets.md`](../../../../../docs/development-guides/05-keychain-and-secrets.md),
and
[`14-ios-release-versioning.md`](../../../../../docs/development-guides/14-ios-release-versioning.md)
for the full identity, environment, purchase-testing, and release contracts.
