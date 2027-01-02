# Guest library identity transitions

Guest A persists across launches. Linking a new Apple or Google account retains
A's identity; signing into an existing account transfers A through the existing
provider-bound merge protocol. A completed sign-out clears the local private
library and creates guest B. It leaves the photo, video and sound files the app
saved in Documents, where guest B cannot see them, because a file can be the
only copy. Deleting an account erases all of them. Signing in again restores the
scans, and private captures get their media back from those files or from the
account's private originals online. Cross-device restoration requires signing
into the same permanent account. Guest-only device transfer and recovery through
backups are not promised.

## Ownership and completion inventory

The first implementation drains source-owned work before identity replacement.
`LibraryMutationInventory` reads a fresh SwiftData context after Auth closes
producer admission and drains active account-work leases. Unknown, failed,
needs-attention, unreadable, and unacknowledged states fail closed. A count of
runnable jobs is never evidence that cleanup is safe.

Sign-out is the one exception to counting rows, because it erases the library
before guest B can open it. It waits only for work that exists nowhere else, so
a scan already saved in the library never holds it: the account has that result
online. `LibraryMutationInventory.savedWork` names what such a scan can leave
behind: its queue row, its upload job in any state, and an intact History
enrollment hold of the same account. A queue row still counts while it carries a
note the saved scan lacks. A Field Trip goal note counts only together with a
scan still to be sent: the scan request already carries the goal, and the server
credits it on arrival. Deleting a scan deletes its goal note. Unsent details, a
pending History selection, a damaged or unknown job, and every deletion the
server has not confirmed still block.

Shared capture storage follows the same rule. Opening it adds two bookkeeping
rows and every finished capture leaves released ones, so a row is not evidence
of unsent work. `SharedMediaStorageLookup.unfinishedWork` ignores those, and the
originals of saved scans that History has not released yet. Drafts, scans
without a saved result, and any state this build does not know still block.

Every other transition, including a guest signing in to an existing account,
keeps the library and therefore still stops on any of these rows. Nothing
deletes a leftover automatically. Cleanup itself also still requires its typed
native completion while any shared capture row exists.

A refused change writes one `account-change held` line to the local log. It
lists the kinds of item that hold the library and how many of each, such as
`job.scanIngestion.needsAttention=1`. It never names an item, its content or the
account. `MERIAN_LOCAL_CAPTURE_CHECKPOINTS=1` also prints it to the console.

Account-ownership verification failures and sign-out blocked by account recovery
show “Library account needs attention,” with a dismiss-only action. They do not
claim pending submissions or offer synchronization as an account-recovery fix.
Before provider sign-in, a missing verified owner does not raise this alert when
the existing inventory proves the library empty. Missing context, inventory
errors, retained inputs, pending work and saved scans cannot establish
emptiness. This early preparation step does not admit an account transition; the
existing provider coordinator and identity-transition checks still own
admission. Inventory-confirmed pending/failed changes retain their existing
review and sync actions. This presentation distinction does not relax identity
or data fences.

The prepared reanalysis input control is bookkeeping only when its complete
four-slot graph validates and no slot is active. Inventory then excludes exactly
that one control row; pending children and unrelated jobs retain ordinary
accounting. Missing or malformed graph authority throws. Readiness is distinct
from an empty library: any input metadata, including completed receipts, or any
`ReanalysisInputs` entry remains outgoing-library presence. Both first-launch
emptiness and automatic ghost-session reset use the same throwing presence
predicate; namespace/root lookup errors never prove absence. Full-library purge
removes `ReanalysisQueue` and `ReanalysisInputs` under the existing exclusive
Documents lock after its journal-backed row deletion, and destination
publication still waits for successful purge. These consumer checks are
implemented; the new input route remains inactive and its account/runtime
qualification is pending.

| Operation                                    | Producer and durable owner                                                                                           | Required acknowledgment and recovery evidence                                                                                                                            | Resolution                                                            |
| -------------------------------------------- | -------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | --------------------------------------------------------------------- |
| Capture, originals, derived media, ingestion | CaptureAdmission; `OfflineQueuedScan`, ingestion job and upload generation                                           | Local queue retirement after authoritative result persistence; upload acceptance alone is insufficient. Stable scan ID, media references and generation survive retries. | Existing queue retry, media repair and separately confirmed deletion  |
| Scan deletion                                | ScanRepository; account/origin-bound `PendingCloudDeletionTask` and deletion job                                     | Explicit decoded deletion success; ambiguous responses retain the same intent. Matching private-detail jobs retire only after this acknowledgment.                       | Existing deletion retry; protected history remains held               |
| Collections and membership                   | CollectionMutationService; durable collection job, dirty revision and tombstones                                     | Successful desired-state snapshot plus revision check; tombstones must be acknowledged before local removal                                                              | Open the affected library/collection; retry synchronization           |
| Notes, tags, Favorites                       | FieldNotesRepository, UserTagsDependencies, CollectionsDependencies; immutable `library-details:` OfflineJob payload | Owner-authorized RPC success with operation UUID and immutable payload receipt; local value must match an acknowledged payload before cleanup                            | Review the item; correct invalid values; retry the retained operation |
| Identification reviews                       | IdentificationReviewSyncService; owner-bound review payload                                                          | Accepted server review revision and durable reconciliation; a conflict/needs-attention job still blocks replacement                                                      | Existing review retry/reconciliation and affected Insight             |
| Species preferred names                      | SpeciesPreferredNameRepository; account-bound rows and deletion dates                                                | Exact server-read or acknowledged-upsert values, plus acknowledged deletion dates; a later generic sync timestamp does not acknowledge an edit made during the request   | Review the name; force preferred-name synchronization                 |
| Field-trip progress                          | ActiveOfflineQueuedScanGoalHint and existing progress replay owner                                                   | Server progress acknowledgment and durable hint retirement                                                                                                               | Existing progress replay                                              |
| Legacy bridge-only notes                     | FieldNotesStore                                                                                                      | Must be represented and acknowledged by the library; an empty runnable queue does not permit removal                                                                     | Review/restore the affected scan before retrying the transition       |

Stable record and operation IDs define duplicates. Separate captures of the same
subject remain separate scans. Existing resource-specific merge conflict rules
remain authoritative.

Local cleanup and source retirement have different meanings. Sign-out retains
the outgoing server account. Merge retires its profile and later its Auth shell.
The current ingestion protocol does not prove independent continuation across
that retirement, so merge rejects nonterminal source jobs and resumable intents
without a terminal matching job. Source processing must finish first. Prepared
analysis history/evidence with explicit source ownership also blocks merge until
its transfer contract exists; it is never silently stranded.

The merge transaction locks both public profiles. All supported ingestion
admission/recovery entrypoints lock and verify the public owner before taking a
scan lock. A stale source request waking after retirement receives
`scan_ingestion_owner_unavailable`; an Auth foreign key alone does not supply
this fence. The older interrupted-ingestion repair protocol remains available
for historical receipts, not as the completion boundary for new merges.

## Sign-out recovery states

`LibrarySignOutJournalStore` is device-only, verified Keychain storage. Purchase
preparation remains owned by the existing purchase journals. The library journal
is written before local session removal and retained through purchase
completion. The recovery coordinator rereads the exact journal before each step
and after every awaited sign-out, purge, guest creation and purchase completion.
A removed, malformed or changed source/phase/destination stops the attempt
without overwriting or clearing the replacement record. Sign-out and purge
dependencies receive that expected journal for nested validation.

The local sign-out composition binds a fresh `RecoveryScope` to that exact
journal, original queue container, manager and transition token, source and
expected identities, and current SDK/published identities. Only `committed` and
`sourceCleared` can join runtime-quiescent prepared-input storage holds;
ordinary transitions still require complete cleanup. Only `sourceCleared` with
an absent SDK session can purge. Nested drains revalidate after suspension;
local sign-out also revalidates before external cleanup after SDK sign-out. The
full library purge checks authorization around asynchronous cleanup and before
row deletion and preference/runtime reset. The repository rechecks after the
service returns before resetting derived presentation and restoration state;
stale completion returns failure to the journal. Only complete repository
success acknowledges the exact container's terminal retained hosts, releasing
the hold without reopening the old owner. Failure preserves recovery intent.

Native244 independently qualified this component, including the repository
completion-race fix. Native247 separately qualified the scoped account-deletion
component described in the
[account-deletion contract](20-sign-in-with-apple-account-deletion.md). Full
live SDK composition and later startup/account-lifetime renewal remain
unfinished. The prepared-history installation guard remains disabled.

| Journal state        | Recovery behavior                                                                                                                                                                                                                                                                      |
| -------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| No commitment        | Cancellation or failed inventory preserves source session and library. Prepared purchase reservations use their existing recovery path.                                                                                                                                                |
| `committed`          | Repeat verified SDK local sign-out, including when the in-memory session is already nil. Require successful SDK acknowledgment and nil published/SDK sessions.                                                                                                                         |
| `sourceCleared`      | Keep private presentation covered; purge local models, preferences, derived projections and media-recovery mappings. Retry any failed cleanup.                                                                                                                                         |
| `libraryCleared`     | Reuse an already persisted distinct anonymous SDK session, or create the replacement guest. No outgoing library is visible.                                                                                                                                                            |
| `destinationCreated` | Require the exact recorded anonymous destination, attempt purchase continuity once, recheck the destination, then remove the journal. Unfinished purchase continuity keeps its own durable journal, purchase fence, and retry. It does not hold sign-out open or create another guest. |
| Journal removed      | Show the new guest's empty private library and reopen ordinary work.                                                                                                                                                                                                                   |

**Signing you out** covers private content and capture throughout committed
recovery. When an attempt stops, the cover changes to **Sign-out didn’t finish**
and offers **Try again**, which resumes the journal, and the device reset.

Erasure checks its authority before every file. To keep that cheap, a scope
reads the saved step from the Keychain again only after this app changes it, and
the store ID is read at the main steps only. The locked store file, its parent
and the account context are still checked every time. Before commitment,
**Cancel** cancels only the request; it never cancels pending library changes.
**Keep syncing** returns to ordinary synchronization. The user starts and
confirms sign-out again afterward.

Anonymous creation has a protocol limitation: if Auth creates B but its response
is lost before the SDK or journal records B, this client cannot discover B's
identity. A later retry may create another server anonymous user. Exact recorded
local transitions are recoverable; zero additional server guests is not
promised.

## Device reset

`DeviceReset` is the one way out of a state that recovery cannot finish. A
request is a stored scope. The erase runs at the next launch, before any store,
session or file owner opens, so it needs no inventory and no running owner. The
request is cleared last; an interrupted erase runs again. From the request until
the erase, `DeviceResetPresentation` replaces the whole app, so nothing new is
captured into storage that is about to be erased. An unfinished purchase
rotation also retires the purchase installation capability, because the server
would refuse to rebind it; purchases then need **Restore purchases**.

| Scope              | Entry point                                                              | Erased                                                                         | Kept                                               |
| ------------------ | ------------------------------------------------------------------------ | ------------------------------------------------------------------------------ | -------------------------------------------------- |
| `everything`       | Library recovery screen, stuck sign-out, **Pending changes**             | App and app-group files, preferences, Auth session, unfinished account changes | Device identity, purchase installation capability  |
| `library(owner:)`  | **Continue without waiting** on a pending transfer                       | App and app-group files, account-scoped preferences                            | Session, transfer proof; `owner` becomes the owner |
| `acceptedDeletion` | Automatic after four failed local cleanups that follow accepted deletion | Same as `everything`, plus the deletion proof                                  | Same as `everything`                               |

Every manual entry asks for confirmation and says that guest scans and unsynced
changes cannot be recovered. A deletion that the server has not accepted keeps
its proof, so recovery still asks the server after a reset. An accepted-deletion
request is dropped when normal cleanup finishes first.

## Transfer, restoration and session recovery

OAuth completion reports `completed`, `pending`, or `needsAttention`
independently of authentication. The destination is pinned in each merge proof
before remote completion. Invalid/expired proofs remain as needs-attention
recovery evidence; expiration never means that the library transferred. The
needs-attention screen offers support contact without deleting that evidence.
Pending transfers block unrelated identity replacement. One recovery admission
is allowed before destination authentication: the SDK session must still be the
anonymous source, and every retained handoff must match that source and the
requested OAuth provider, have no destination, and have no needs-attention flag.
That same-provider continuation can finish the recorded merge preparation; it
does not permit a different provider/source, a destination-bound handoff, or an
attention-marked proof to start another identity change. Once authenticated as
the destination, only the recorded transfer recovery may proceed.

Linking a new provider keeps the guest's user ID, so it needs no empty queue.
The mutation inventory runs only when the provider already has an account and a
merge must be prepared, and before sign-out.

The current local library is an unpartitioned projection. The durable owner
marker decides who may use it. After destination authentication, an unresolved
transfer is covered by **Signed in; finishing library transfer**, and local
library mutations are closed, only while the marker still names the source. Once
the server acknowledges the merge, or the person chooses **Continue without
waiting**, the destination owns the library and works normally while the
retained proof keeps retrying. Merge and public-author recovery may use a
separate, verified destination lease; ordinary library workers cannot read or
relabel the source cache. After authoritative server completion, acknowledged
local detail receipts rebind to the destination, source preference caches
retire, and the proof is removed last. A durable library-owner marker also
prevents a missing or unrelated restored session from reading or overwriting
that projection. Recovery requires the original identity; anonymous bootstrap
cannot replace a nonempty local library whose session is missing. Ownership is
reevaluated after the local store opens. An old Keychain marker can be cleared
only when that store is proven empty, never when the store is unavailable or
unreadable. One clean, empty built-in Favorites collection is first-launch
scaffolding; custom collections and pending deletions remain library state. On
upgrades, retained merge proofs identify the source of an otherwise unmarked
library: destination credentials cannot establish ownership until the server
acknowledges transfer.

Ordinary account recovery never covers or disables Capture. The physical shutter
and audio recorder may stage new media locally before Auth or scan availability
resolves. They do not enqueue, upload or relabel existing library data.
Pro-video capability, permissions and media capacity still apply; gallery
imports retain entry admission. Automatic identification is revoked during
recovery. Explicit Identify retains the draft and points to Library/Profile to
restore access, without opening a login modal over Capture.

`LibraryAccountAccessView` conditionally mounts private Scans, Profile, Insight,
reanalysis and achievement content in the sheet router. Its recovery screen has
a Close action back to Capture. Private deep links enter Scans recovery before
reading retained records. Before the initial SDK event, during its expired-cache
refresh, or during anonymous bootstrap, the private destination shows progress
instead of premature sign-in instructions. Confirmed recovery offers the
existing account providers. Signing in, signing out and a pending transfer share
one account cover above every sheet. Committed sign-out and pending transfer
also keep private destination content unmounted beneath it.

`CaptureDraftSession` distinguishes unowned fresh media from an account-bound
draft. An unowned capture may bind to its first resolved identity; account-owned
content cannot move between users. Cached same-account refresh preserves it;
real account replacement clears private staging and invalidates late callbacks.
Submission checks draft ownership on both sides of admission suspension, and the
durable queue retains its own owner/funding checks before and after media
copying. No new persistence schema or permission to bypass library isolation is
introduced. Draft-only capture is not a promise of recovery after process death;
existing optional Camera Roll saving remains separate.

Stable Auth publication schedules restoration whether the purchase identity was
newly linked or was already linked during OAuth. An already-ready purchase
identity is not a reason to skip cloud restoration. Pending handoffs and the
existing current-session, generation, native-media and library-ownership fences
still apply.

Restoration tracks account and generation separately from authentication. Every
scan page and collection page must succeed; quarantined records, failed pages
and stale completions cannot report complete. Notes and Favorites are hydrated
through an owner-only bounded RPC. Pending local detail operations take
precedence over a remote snapshot. Media availability remains a separate
per-item result. The UI reports restoration completion without claiming that
pending mutations or missing media are resolved.

Legacy preference-only notes on an existing scan are staged with the source
identity before transition. Merely finding the scan ID locally does not
acknowledge those notes; its exact persisted value and durable operation must
match. A completed restored detail baseline makes the model authoritative over
its legacy note bridge, including an explicitly cleared note. A pending or
completed client tag-only operation with nil notes does not establish that the
bridge was migrated; those notes are imported into a subsequent immutable
operation before the drain can finish. Import preserves the latest immutable
operation's other fields; a stale read projection cannot manufacture an older
replacement edit. When pending intent repairs a stale projection, its local
notes, tags and favorite state are reconciled as well, so the final inventory
can prove exact acknowledgment. Stale bridge values cannot resurrect a remote
clear or indefinitely block an otherwise acknowledged library. Missing-scan and
unacknowledged legacy notes remain held for review. Both paged and targeted
restoration must durably stage legacy details before fetching a cloud snapshot;
a failed preparation save stops restoration instead of accepting an empty
baseline over local work. Targeted preparation reads only that scan and its
operations.

The detail drain re-reads durable work after every batch so an edit arriving
during a request does not lose its coalesced wake-up. If the local
acknowledgment save fails, the in-memory job also remains pending; retry uses
the same immutable operation ID. A five-second in-process fallback schedules the
retry even when another durable write is unavailable. It shares the earliest
wake with other queues and is cleared only after exact-owner admission succeeds;
the pending operation remains the restart recovery evidence. A late response
cannot acknowledge a cancelled/deleted job or an operation whose account lease
is no longer current.

Legacy server collections whose names collide with reserved `Favorites` (case-
and diacritic-insensitively) retain their IDs and memberships under
`<original label> (restored <collection UUID>)`. This adaptation is sent to the
server by the next ordinary collection sync; an older client can reintroduce the
original name, which is adapted again. If an earlier scan restoration used that
colliding row for private favorite state, only memberships backed by a
private-detail snapshot or edit are moved to the local Favorites folder.
Ordinary legacy collection membership alone never creates a private favorite.

**Review pending changes** opens affected items/library recovery and exposes
existing scan retries and synchronization. It does not silently discard
permanent failures. Deletion/discard continues through the existing separate
confirmation.

The review reads the live library database. It lists every unsent scan and every
unfinished job, including a scan job whose queue row is gone. A finished scan
that is only waiting for its originals to be released is not listed as pending.
For a signed-in account it also leaves out what never holds sign-out: the
leftovers of saved scans described above. A guest still sees them, because they
still hold a sign-in to an existing account.

## Private detail API

`set_owned_scan_library_details(p_scan_id uuid, p_operation_id uuid,
p_field_notes text, p_is_favorite boolean, p_custom_tags text[])`
requires the current owner, a live untombstoned scan, bounded values and an
immutable operation UUID. Nil notes are sent explicitly. Repeating an accepted
operation is a no-op; reusing the UUID with another payload is rejected. Newer
operations may supersede an earlier accepted value; retrying the earlier
operation never overwrites them. This guarantee applies to replay of the same
operation ID. Distinct operations from different devices follow server arrival
order; there is no cross-device revision/CAS or client-time last-edit-wins
promise, including for older clients using the legacy tags endpoint.

`get_owned_scan_library_details(p_scan_ids uuid[])` accepts at most 100 IDs and
returns owned live rows with `scan_id`, `owner_id`, nullable `field_notes`, and
`is_favorite`. Missing or malformed restoration results keep restoration
pending.

Notes and Favorites live in internal scan-linked tables without direct API-role
access. They follow the scan's ownership during merge and cascade on actual scan
deletion. Tags retain their pre-existing public projection; this change does not
alter public-content visibility. Private media signing, previously issued URL
expiry, purchase continuity and abandoned-guest retention remain separate
contracts. No automatic guest deletion or new media revocation promise is added.

## Validation and rollout

The
[test ownership matrix](../development-guides/08-testing-strategy.md#guest-library-transition-validation)
names the native, SQL and concurrency suites. The
[triage guide](../development-guides/04-logging-and-debugging.md#guest-library-transition-triage)
owns supported recovery actions. Candidate-specific pass counts remain in their
dated verification records; source coverage does not prove deployed behavior.

Native tests cover interrupted sign-out, lost local journal writes, purchase
retry, exact destination matching, unreadable journals, the anonymous response
loss limitation, mutation acknowledgment and partial/stale restoration status.
SQL fixtures cover private access, tombstones, operation conflicts, old-response
retries, source-work refusal, stale source admission and private-detail
transfer. The two-connection retirement test observes ingestion waiting on
merge, then verifies refusal after the profile commits its retirement.
Historical repair coverage explicitly seeds an older interrupted receipt after
proving new merge admission rejects that state.

Run the full migration replay, every SQL catalog, complete Deno task, recursive
Edge type/format checks, generated DTO/project checks and relevant native
suites. Physical Apple/Google sign-in, two-device library restoration, purchase
handoff, and issued-media URL expiry/revocation checks require device/hosted
verification; local synthetic evidence does not substitute for them.

Ship the migrations and merge function before a client requiring private-detail
RPCs. This document authorizes no deployment, hosted mutation, retention change,
TestFlight distribution or external publication. Follow the existing exact-SHA
release controls under a separately authorized operation and target.

## Inactive NCO-1 photo ownership and account cleanup

The V59 photo ledger is local work even when it has no runnable scan job.
`LibraryMutationInventory` includes all four P1 entities, including orphaned or
foreign-account rows, when deciding whether identity replacement is safe.
`SupabaseManager` has an optional pre-drain owner hook: close preparation,
cancel active work, await actual callback termination and preserve its durable
intent before the existing account-work drain. Failure keeps the barrier closed.
Normal composition leaves this hook nil.

`ScanRepository` forwards an optional photo-owner purge to
`ScanLibraryPurgeService`. Rows or a private namespace without that owner block
purge before legacy data is erased. The owner retires references, preserves
shared assets needed by surviving owners, confirms file unlink/synchronization
and removes its namespace before dropping the ledger. External inbox liability
requires an exact source-owner acknowledgement; an attempted cancellation or an
expired lease is insufficient. A failed purge retains the authority required to
reconcile it. No account operation or production binding is enabled here.

See the
[NCO-1 agreement](../rfcs/client-prepared-media-native-ownership-agreement-2026-10-15.md)
for the qualification-only composition and remaining installed-product gates.
