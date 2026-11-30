# Core Preferences

`Core/Preferences` owns process-wide typed settings, small `UserDefaults`-backed
compatibility stores shared across features, and the verified account-local
preferences cleanup boundary. It does not own SwiftData models, cloud
synchronization, authentication, networking, or feature presentation.

## Owners

- `AppSettings.swift` is the `@MainActor @Observable` in-memory settings
  boundary. It preserves the existing `UserDefaults` defaults, writes, external
  change observation, preview factory, and `AppSettings.shared` compatibility
  entry point. Production composition should continue to inject the
  `AppDIContainer`-owned settings instance into consumers.
- `Stores/ExploreShareStateStore.swift` owns the legacy per-scan Explore post-ID
  cache.
- `Stores/FieldNotesStore.swift` owns the legacy per-scan field-note bridge.
  `Core/Data/FieldNotes/FieldNotesRepository.swift` remains the SwiftData-first
  reconciliation authority.
- `Stores/FirstFieldTripAchievementProgressStore.swift` owns the exact
  account-qualified first-Field-trip achievement envelope. It preserves the
  installed key derivation and rejects values that cannot project to a valid
  milestone award.
- `Stores/SpeciesPreferredNameStore.swift` owns fail-closed cleanup of legacy
  device-global preferred-name keys plus account-qualified pending-delete
  timestamps and `SpeciesPreferredNameSyncDiagnostics` values. It normalizes
  duplicate marker keys to the newest timestamp, never regresses a stored delete
  generation, and clears a marker conditionally when an in-flight operation
  acknowledges only the timestamp it captured. `Core/Data/SpeciesPreferences`
  owns the SwiftData repository, reconciliation policy, and injected cloud-sync
  boundary.
- `AccountScopedPreferences.swift` composes those keyed stores with the exact
  account-derived cache-key and prefix inventory used during accepted account
  deletion. It clears and read-back verifies scan badges, collection state,
  Explore state and unread count, legacy gamification state, feedback markers,
  historical-sync throttles, capture-goal and Field trip achievement envelopes,
  and account-keyed media/profile dismissal signatures while retaining
  device-level presentation and hardware choices.
- `AccountScopedRuntimeState.swift` is the injected, post-persistence reset
  boundary for observable settings, gamification state, the app-icon badge, and
  the in-memory image cache. It runs only after SwiftData and preference cleanup
  succeed.

`UserDefaultsKeys.swift` is the single registry for exact persisted key strings.
Do not duplicate or rename those strings during an ownership move.
Account-deletion recovery models and local stores live in
`Core/Security/AccountDeletion`; Keychain key names live in
`Core/Security/KeychainKeys.swift`.

## Boundaries

- Preference owners may use `Foundation`; `AppSettings` additionally uses
  Observation and UIKit for its existing observable lifecycle and device
  default.
- Preferences owners must not import Supabase or SwiftData, depend on
  `AppDIContainer`, create network sessions, or issue database queries.
- Keyed stores accept an explicit `UserDefaults` instance so tests and previews
  remain isolated.
- `AppSettings.gridColumns` clamps runtime mutations to the supported 1...3
  range and persists that normalized value.
- Discovery alerts register an enabled default without writing over a saved
  `isPushNotificationsEnabled` value. Explicit opt-outs survive startup and
  reloads. Native notification authorization remains a separate system gate.
- `ExploreShareStateStore` and `FieldNotesStore` clear only their own key
  prefixes. The species store partitions every live tombstone/diagnostic key by
  lowercased account UUID and must not erase unrelated defaults. Its accepted
  account-deletion path deliberately clears every local account partition.
- Account cleanup must use `AccountScopedPreferences.purgeAndVerify`; it must
  not clear the deletion-recovery marker, manual Apple-revocation notice,
  consent evidence, APNs token, onboarding completion, or device settings.
- Process-local account projections must reset through
  `AccountScopedRuntimeState`. The app-icon owner generation-fences its network
  refresh so a response admitted before deletion cannot restore the prior
  account's badge count afterward.
- Defaults, trimming, notification behavior, and unrelated key strings remain
  stable. V51 introduces versioned account-qualified species metadata keys;
  device-global legacy names and sync markers are discarded, never adopted by
  the next signed-in account.

## Capture guidance preference

`hasShownCaptureNoteTip` is a device-local flag, defaulting false, persisted and
reloaded through `AppSettings`. Capture Staging uses it for the once-per-install
note tooltip. The separate `hasShownCaptureSubmitTip` flag also defaults false
and persists through `AppSettings`. It records the once-per-install submit tip
shown when physical media capacity is full and submission is ready.

## Recording preview preference

`AppSettings.boostRecordingPreviewsEnabled` is a device-local Boolean,
defaulting off, persisted and externally refreshed through `UserDefaultsKeys`.
Audio settings labels it **Boost recording previews**. Capture samples it per
new recording; per-recording controls do not write the setting. It affects
listening only and never changes original recording bytes or AI inputs. Explore
and Insight retain their separate per-item stores. The
[Audio Listen Mode contract](../../../../../docs/features-and-hardware/12-audio-listen-mode.md#recording-review-audio-boost)
owns preparation and lifecycle behavior.

## Verification

Mirrored tests live in `MerianTests/Core/Preferences/`:

- `AppSettingsTests.swift` covers defaults, normalized persistence, explicit
  reloads, and external-change observation, including Discovery-alert default-on
  behavior without overwriting saved choices or granting system authorization.
- `KeyedPreferenceStoreTests.swift` covers normalization, clearing, and prefix
  isolation for Explore share and field-note bridges.
- `FirstFieldTripProgressStoreTests.swift` covers first-Field-trip cache round
  trips, normalized account isolation, and invalid-value rejection.
- `SpeciesPreferredNameStoreTests.swift` covers account isolation, prefix-safe
  legacy removal, all-partition cleanup, pending-delete normalization and
  monotonicity, conditional acknowledgement, and sync diagnostics.
- `AccountScopedPreferencesTests.swift` locks the complete direct-cache
  inventory, verified erasure, preservation of device settings, and exact
  runtime-owner delegation.
- `PreferencesArchitectureTests.swift` freezes declaration ownership, exact
  extracted-file inventory, dependency boundaries, and the 600-line ceiling.
- `UserDefaultsKeysTests.swift` freezes the complete exact installed-key map so
  organizational moves cannot silently rename or omit persisted state.

The process owners have direct reset/race coverage in
`MerianTests/Core/Analytics/GamificationManagerTests.swift` and
`MerianTests/Core/Notifications/AppIconBadgeControllerTests.swift`. Badge tests
use an injected controller and in-memory dependencies, while the legacy
gamification suite claims its keyed shared-process-state trait.

Repository and cloud-convergence tests live under
`MerianTests/Core/Data/SpeciesPreferences/`; Preferences tests retain ownership
of only legacy cleanup, the pending-delete store, and diagnostic persistence.

`Stores/ClientUpdateRequirementStore.swift` records the installed release/build
for identification or history compatibility denials and the dismissed prompt's
release/build, scoped by account. Dismissal survives relaunch without clearing
either compatibility pause. `AccountScopedPreferences` removes the pause and
dismissal through its registered key prefix during account cleanup. Prompt state
and effects belong to `AppUpdateCoordinator`; the store has no network, view, or
queue dependencies.

## Map preferences

`AppSettings.mapAppearance` is a device-level satellite/standard choice. Missing
or invalid values default to satellite; cleanup retains the choice.
`RecentPlaceStore` retains only the ten most recent selected place labels under
versioned account-qualified keys. It stores no coordinates or raw queries.
`AccountScopedPreferences.purgeAndVerify` removes every history partition and
advances an identity-free reset generation so pending lookups cannot repopulate
history. `AppSettings` observes that generation to retire active sheets.
`MapPreferencesTests` covers restoration, bounds, deduplication, isolation,
removal, payload fields, and cleanup. See the
[shared map contract](../../../../../docs/features-and-hardware/24-explore-bottom-menu.md#shared-map-navigation).
