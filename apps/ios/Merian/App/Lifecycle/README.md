# App Lifecycle

`NativeMediaLifetimeCoordinator` owns the app's retained native-media admission,
account drain, and Capture recovery workers. `AppDIContainer` constructs it once
from stable injected service identities. Its private runtime state remains the
source of exact lifetime, container and quiescence checks.

Native opening failures synchronously seal the lifetime with `beginShutdown` and
propagate the error before joining cleanup. A Capture borrower can itself be
waiting for opening, so joining it from the opening task would form a cycle. The
lifetime retains the coalesced cleanup task and all fences until actual borrower
exit; account transitions still await `shutdown()`. Failed cleanup stays sealed
and requires explicit retry.

`NativeMediaSceneLifecycle` seals and joins the same lifetime on scene
background, with a finite UIKit background execution assertion. Expiration ends
that assertion and reaffirms the sealed drain without claiming quiescence or
releasing a live borrower's fence. The initial drain closes/cancels borrowers;
expiration also repeats the opening-task cancellation request. Successful drain
explicitly invalidates and closes the store fence even if stale presentation
closures retain the object. Foreground waits for that drain and uses the
existing account-checked renewal before reopening admission. Repeated foreground
requests coalesce; a newer background transition invalidates older renewal
completion. Capture retires old runtime presentations and restores the saved
draft, including same-account retry inputs and notes. Inactive-only system
overlays do not retire the runtime. Device suspension qualification remains a
separate incident exit criterion.

`NativeLibraryCleanup` owns accepted sign-out/deletion cleanup and
acknowledgement. It receives the coordinator's captured runtime check and reads
the current prepared host through a weak closure. Native completion remains
retained and revalidated across generic History-file cleanup; failure preserves
recovery authority. Its isolated DEBUG environment changes test directories and
fault injection only. Tests exercise actual retained-consumer exit,
generic-cleanup failure, sessionless retry and parent replacement across
suspension.

`AppLifecycleManager.swift` is the app-owned `@MainActor` scene-phase
orchestrator. `MerianApp` constructs it from `AppDIContainer` and forwards
active, inactive, and background transitions.

The manager preserves two admission gates: completed onboarding precedes consent
synchronization and purchase-identity repair, while current required consent
precedes hardware, notification, usage, historical-sync, and durable queue
maintenance. Local reanalysis erasure is the explicit privacy exception:
foreground requests receipt-bound filesystem cleanup before either gate, without
starting network or Auth work. Repository configuration and committed parent
deletion also request that same coalesced owner. Failed receipts remain pending
for a later lifecycle opportunity; they never create network scheduler wakes.
Foreground also requests owner-bound reanalysis recovery before the UI consent
route: stored results and local prepared files can recover, while fresh
admission retains its current-consent and network checks. After asynchronous
consent synchronization, the original account and current consent are rechecked
before sending an explicit advisory grant wake. A stale account's completion
cannot rearm another owner's held submission. The dedicated advisory timer can
recover local files offline and is awaited during Auth teardown.
Capture-specific interruption and claim release remain in Capture state owners.
Durable wake ordering remains in
`Core/Data/OfflineSync/OfflineJobScheduler.swift`.

Initializer-injected callbacks isolate the admission matrix without replacing
the live maintenance route. Tests live in
`MerianTests/App/Lifecycle/AppLifecycleManagerTests.swift`; the Utilities-wide
architecture suite freezes the app-owned path.

See the canonical
[App Lifecycle Management](../../../../../docs/development-guides/02-app-lifecycle.md)
contract.
