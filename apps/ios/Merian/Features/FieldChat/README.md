# Field Chat

`Features/FieldChat` is the cross-feature iOS owner for the Pro-tier Field Chat
experience used by Insights, Explore posts, and Species Dictionary pages.

## Ownership and Boundaries

- `Models/` owns deterministic source and presentation values. It must remain
  independent of SwiftUI, UIKit, networking, and live service resolution.
- `Services/` owns the configurable source endpoint and the narrow live
  dependency adapter. This is the only Field Chat layer that may resolve
  `MerianNetworkClient`, haptics, telemetry, the clipboard, or other process
  services.
- `ViewModels/` owns `@MainActor @Observable` conversation, prompt, feedback,
  availability, identification-review, and empty-state thumbnail state.
  `FieldChatOperationState` contains mutable task and generation bookkeeping so
  late work cannot cross a subject boundary.
- `Views/` composes the shared sheet and retains UI-only focus, scrolling,
  keyboard/composer, confirmation, and dismissal timing.
- `Components/` owns focused conversation, feedback, notes, shared visual
  pieces, and `Toolbar/FieldChatToolbarButton.swift`, which is reused by
  Insight, Explore, and Species Dictionary hosts. Components issue no endpoint
  calls.

The three host features remain responsible for their own eligibility,
entitlement, navigation, and mutually exclusive presentation slots. Core Network
retains the Codable wire DTOs in `InsightChatAPIModels.swift`, all 17 source
methods in
[`Endpoints/MerianNetworkClient+FieldChat.swift`](../../Core/Network/Endpoints/MerianNetworkClient+FieldChat.swift),
and stateless candidate-success validation in
[`Decoding/FieldChatResponseDecoder.swift`](../../Core/Network/Decoding/FieldChatResponseDecoder.swift).
[`Transport/AuthenticatedRequestRetryPolicy.swift`](../../Core/Network/Transport/AuthenticatedRequestRetryPolicy.swift)
owns replay decisions, and the request-scoped executor applies them.
`PinnedNetworkTransport` owns the sole session/TLS boundary,
`AuthenticatedTransportDispatcher` owns each authenticated attempt, and the main
client injects both. Cloud readiness lives in
[`Recovery/MerianNetworkClient+OwnedScanRecovery.swift`](../../Core/Network/Recovery/MerianNetworkClient+OwnedScanRecovery.swift)
and delegates status requests to
[`MerianNetworkClient+ScanLifecycle.swift`](../../Core/Network/Endpoints/MerianNetworkClient+ScanLifecycle.swift);
its strict decoder and account-bound raw-response bridge do not move recovery
orchestration into Field Chat. These Core owners do not replace this feature's
Services or task and generation state. The Supabase functions remain the
authorization, context, quota, persistence, and provider owners.

`InsightChatSheet`, `InsightChatViewModel`, `InsightChatReplyAction`, and
`InsightChatFieldNotesAppendKind` keep their existing names and
source-compatible initializers; the sheet's presentation-only `media` input
defaults to empty. The historical names do not imply Insights ownership; new
shared Field Chat implementation belongs here.

The sheet toolbar button uses Core UI's shared `rainbowCapsuleAccent` for its
rainbow glow and occasional border sweep. Species search reuses that visual
owner; button actions, accessibility, and routing remain feature-owned. The
button applies its accessibility identity before decorative layers so the moving
shimmer cannot inherit the identifier or expand the tappable AX frame.

## Purpose

The empty conversation shows a 184-point, elevated image stack from its host:
Insights supplies ordered capture stills, existing video posters, and displayed
reference images; Explore supplies public post stills/posters with its featured
image first; Dictionary supplies ordered reference images and their existing
credit labels. Host-owned adapters produce platform-neutral `FieldChatMedia`
values. These images never enter endpoint requests, AI context, or the
transcript.

`FieldChatEmptyState` owns rendering and swipe/VoiceOver interaction.
`FieldChatImageStackModel` owns failed-image exclusion, selection, and a window
of at most three decoded thumbnails: the selected image and the next two in
circular order. The view renders that same window, and failed rear images are
replaced until each available visible slot is loaded. Rear cards are shown only
after decoding, so pending requests do not appear as blank cards.
`FieldChatImageDependencies` reuses the shared image loader and off-main
live-image preparation at a 600-pixel cap. Loading is independent of chat
readiness, retries failed images on reconnection, and rejects canceled or
superseded results. Subject or media identity replacement creates a fresh stack.
Failed candidates are skipped; no usable image restores the existing twinkle
graphic. The stack disappears when a message is visible.

Each committed user page change requests exactly one `.selection` effect through
the existing Field Chat feedback dependency, respecting the haptics preference.
Initial loading, image failures, single-image navigation, canceled swipes, and
automatic selection changes remain silent. Swiping and VoiceOver adjustment wrap
from the last image to the first and back, without opening a viewer. Page
position remains available to VoiceOver without a visible numeric label;
reference-image attribution remains beneath the stack. The shared
`MediaAttributionText` formatter preserves credit names and renders URLs as
tappable website or license titles rather than raw addresses. During a swipe the
front card follows the finger; a committed change slides and rotates that card
outward, promotes the next card, then tucks the outgoing card behind the deck. A
0.12-second eased exit flows directly into a 0.16-second eased return, without
waiting for a spring to settle. Stable media identities avoid opacity
transitions. The view holds at most one additional outgoing thumbnail during the
swap and releases it on completion or disappearance. Repeated gestures are
ignored until the swap finishes and the selected image has decoded. Gesture
cancellation restores the front card automatically; failed destinations,
dismissal, and enabling Reduce Motion discard the in-flight swap. Obsolete
animation completions cannot restore dismissed state. Reduce Motion disables
drag and page-change animation, and the empty-state content can scroll with
large text or a visible keyboard.

The welcome remains a separate presentation state, not an assistant message. It
aligns to the top of the scrollable content below the toolbar, with 8 points of
top padding, so taller containers leave extra space below the welcome. Beneath
the image and conversational heading, up to three full-width, multiline question
buttons use 16-point side margins matching the composer, with an opaque white
fill in light mode and a contrasting secondary-system fill in dark mode. A
directional arrow sits at the trailing edge, vertically centered opposite the
multiline prompt and hidden from VoiceOver as decoration.
`FieldChatWelcomePrompts` reserves the question area without showing or enabling
temporary questions while generated prompts load. `FieldChatPromptRevealModel`
reveals the existing ranked suggestions once ready, or the deterministic
fallback set on failure or after four seconds. The set fades and rises into view
together; Reduce Motion makes the reveal immediate. Once visible, the questions
remain fixed for that welcome presentation, even when late results arrive or
drafting/offline temporarily hides them. Questions that have not yet been shown
can still adopt newer results while hidden. The deadline runs from welcome
presentation and does not restart when questions are temporarily hidden;
returning after it reveals the best available set immediately. A new subject or
a newly created welcome gets a fresh presentation; disappearance cancels the
deadline task and canceled work cannot reveal old questions. Cached generated
questions can reveal immediately. `FieldChatCompactPrompts` uses the same
`FieldChatPromptRevealModel` for the horizontal conversation chips: reserve
space, reveal generated suggestions together, or reveal local fallbacks on
failure or after four seconds. While loading, candidates exclude generated
questions from the previous reply. A revealed set survives typing and background
refreshes; each new last-message identity or subject starts a fresh presentation
and cancels the previous timer. Reduce Motion skips the reveal animation.
Selecting a welcome question uses the same send, telemetry, and preference-aware
selection feedback as a compact chip. The privacy caption sits below the pinned
composer for public-source chats and hides while the input is focused; questions
hide while drafting or offline. A pending or saved message removes the welcome,
and subsequent suggestions use the compact horizontal chips above the composer.
Welcome questions scroll with the rest of the content at large text sizes or
with the keyboard visible.

This area allows Pro users to ask contextual follow-up questions about a
completed biological scan without needing to re-upload raw images. It also
provides the shared presentation and floating control used by private per-viewer
chats on every visible Explore post, including the viewer's own posts. Insight
conversations receive owner-only scan context; Explore conversations receive the
privacy-filtered public post and Species Dictionary projection. Loaded in-app
Species Dictionary pages use a third source with the latest bounded canonical
dictionary text. All three can answer general questions from well-established
species knowledge even when a detail is absent from their reference text. The
shared backend prompt rules distinguish typical species traits from evidence
about an individual and preserve uncertainty and privacy. Insight field-note
drafts remain limited to recorded evidence and explicit user observations. All
three use Gemini 2.5 Flash and smart prompt chips, with no live search or source
retrieval.

Generated Insight prompt chips are merged with deterministic local fallbacks,
deduplicated, and filtered against pending or previously sent questions. For an
identification below 70% confidence, the three-chip result reserves a
confidence-category slot. An available server confidence prompt owns that slot
even when it arrives after three ordinary suggestions; otherwise the local
uncertainty fallback does. This prevents evidence, ecology, or seasonal
suggestions from crowding out the observation's uncertainty context.
Explore-post prompt chips do not use private scan confidence and retain their
separate public fallback behavior. Species Dictionary chips use the same
confidence-free deterministic fallback and bounded server labels. Swift and Deno
execute `docs/contracts/species-dictionary-prompt-label-policy.json`: labels are
capped at 64 Unicode scalars, the contract enumerates normalized whitespace and
punctuation, U+2013 EN DASH is accepted, U+0085 NEXT LINE collapses to one ASCII
space, and U+FEFF BYTE ORDER MARK is rejected. Unsupported input falls back to
`this species` in both runtimes.

Prompt refresh generations are allocated synchronously when refresh is
requested, before asynchronous work is scheduled. The newest trigger therefore
owns the visible result even when tasks start or finish out of order. A
connectivity change before scheduled work begins still clears the loading state
instead of leaving the prompt spinner active.

For Explore posts and Species Dictionary, the composer footer uses the concise
trust message `This Field chat is private and visible only to you.` It remains
available after the conversation begins and is shown only while the input is
unfocused. The conversation is never shown to other viewers. Technical context
limitations remain enforced by the backend and documented in the API contract
instead of being presented as additional empty-state disclaimers.

## Connectivity Ownership

`InsightChatViewModel` consumes connectivity state; it does not create or own an
`NWPathMonitor`. Insight, Explore-post, and Species Dictionary hosts project the
existing app-scoped `OfflineQueueManager.isOnline` value into their chat view
model and apply its initial value when the host mounts. This keeps one
reachability authority for the process and prevents transient SwiftUI view
construction from repeatedly starting and canceling path monitors. Offline state
disables new sends without clearing an already-loaded private thread.

## Owned Insight Readiness

Insight Field Chat depends on the exact authenticated-owner `public.scans` row;
a locally completed `LocalScanRecord` alone is not sufficient. A valid toolbar
tap presents the Field Chat shell immediately, where a loading state calls
`ensureCloudScanAvailableForFieldChat(scan:expectedScanId:)` before the first
`/insight-chat` request. A successful readiness result flows directly into chat
loading instead of paying for a redundant second status request.

Both client presentation and the `/insight-chat` server boundary require a
resolved, non-Human biological taxonomy. The endpoint checks the confirmed
species relation first, rejects unresolved placeholders and `Homo sapiens`
(including legacy `Homo sapien`), and does not rely on a hidden toolbar action
as authorization.

The completed engine result is the presentation authority. Any cached local
record model, record ID, and toolbar snapshot must match that exact scan ID
before the action is enabled. The preflight independently rejects a mismatched
record, captures the selected chat scan ID, and revalidates it before and after
every asynchronous readiness step. The sheet uses that captured ID instead of
rereading a mutable engine ID; an engine scan change dismisses the sheet. A
delayed preflight therefore cannot recover one observation and populate another
observation's private thread.

Queued and completed presentations intentionally reuse one scan UUID. Promotion
advances the Insight presentation generation, and the delayed bottom-toolbar
task is keyed to that generation rather than the UUID. This guarantees Field
Chat is revealed for the completed record even when queued-state invalidation
canceled the prior toolbar task, while still rejecting every callback captured
by the queued presentation.

`InsightChatViewModel` provides a second subject boundary at presentation. The
toolbar activates the captured subject before making the shell visible, so a
different scan's in-memory transcript cannot flash during readiness. Opening a
different scan/post/species advances a subject generation, invalidates the prior
load and prompt tokens, and clears the prior private transcript, pending
message, draft, feedback, and note-summary state before the new request starts.
Load, send, delete, feedback, feature-feedback, summary, and prompt completions
must still own that exact subject generation before changing visible state.
Cross-subject availability preparation cancels and replaces the older request
instead of making the new chat fail merely because an obsolete preflight is
still running; same-subject requests remain single-flight. Even a
network-validated response is applied only when its exact `subject_id` also
matches the active generation. Activating the current subject also invalidates
preparation for any different subject, clearing the chat cancels preparation,
and a canceled caller cannot commit a successful readiness result. A late
completion can therefore never replace another observation's thread or copy its
private draft into the new composer. The parent Insight sheet applies the same
scan/generation check to readiness failure toasts, paywall routing,
unavailable-state dismissal, explicit close, and chat-provided toast callbacks.
A callback owned by an older sheet therefore cannot close, toast over, or
reroute a newer observation's Field Chat.

Chat-to-alternatives, chat-to-reanalysis, and Pro-paywall follow-ups are typed
`InsightChatDismissalAction` values declared in
`Shell/Models/InsightShellPresentation.swift`. `InsightSheetView` records the
action, closes Field Chat, and resumes it only from the chat sheet's exact
`onDismiss`. Cloud-readiness work enters the Shell through the narrow
`InsightShellDependencies.ensureCloudScanAvailableForFieldChat` closure rather
than a network client resolved by the view. The captured scan ID and
presentation generation are checked again before the candidate modal, refinement
route, or paywall can mount. Field-note confirmation and copy acknowledgement
timers are identity-keyed SwiftUI `.task` work, so unmounting the chat cancels
them. Copy acknowledgement stays inside `InsightChatAnswerControls` as the
transient `Copied` badge and never calls the parent `onToast`; this shared rule
covers Insight, Explore, and Species Dictionary threads. The separate field-note
confirmation toast cannot block underlying controls.

`Core/Network/Recovery/MerianNetworkClient+OwnedScanRecovery.swift` owns the
preflight and its private payload-building/status-recovery helpers. The
preflight:

1. polls `/check-scan-status` using the stable scan UUID;
2. returns immediately when the exact owner row is found;
3. leaves processing, finalizing, retrying, and retryable server ingestion under
   server ownership;
4. refuses known moderation, provider-safety, deletion, and ambiguous terminal
   state; and
5. for eligible historical drift only, builds a bounded non-media
   `OwnedScanRecoveryPayload`, submits it through single status recovery, and
   requires a final owner `found` response.

Recovery resolves the server species ID by scientific name and derives owner
from the current persisted Auth session. It never sends raw image/audio/video
bytes, local paths, object keys, direct cloud URLs, or a client-selected owner.
Field Chat does not restore or publish public media.

If status remains transiently unavailable, the button stays available for a
later retry and the user sees:

`This observation is still syncing. Please try Field chat again in a moment.`

Do not cache this result as permanent unavailability. A current Identify `200`
followed by this preflight returning missing is a severity incident because
durable owner read-back is part of Identify success.

`InsightChatViewModel` must make the same distinction after preflight. It stores
permanent `unavailableScanId` only for terminal ownership failure,
`unsupported_scan`, an unavailable Explore-post source identified by
`post_not_available`, or an unavailable dictionary subject identified by exact
`species_not_available`. Owned-scan `scan_not_ready`, action-level
`message_not_found` / `conversation_not_found` from either source, and a plain
status `not_found` remain retryable and must not hide the toolbar action.
`stillSyncingMessage` is the single client copy for this state.

Video owner readiness follows the canonical media timeline: one ready playback
clip and its poster, not separate ready image rows for sampled inference frames
retained in compatibility storage. The client does not manufacture frame media
to make Field Chat available; backend finalization migration
`20260729012153_fix_video_scan_canonical_finalization.sql` restores the shared
completed prerequisite while keeping Field Chat context text-only.

Platform route failure is distinct from a handler-owned missing scan.
`MerianError.edgeFunctionUnavailable` uses temporary service-unavailable copy
and must not enter owner-row recovery.

Every chat HTTP `200` is candidate evidence, not completion by itself. Before
the view model replaces the visible thread, the network client requires an exact
top-level `subject_id` echo even for an empty thread, valid v1 contract limits,
unique UUID message IDs, one valid conversation UUID when messages are present,
an exact subject match on every message, trimmed/nonempty message text no longer
than 4,000 characters, and a JSON body no larger than 1 MiB before decoding.
Insight messages must reference the requested scan; Explore and Species
Dictionary messages must reference the requested post/species through the
compatibility `scan_id` field. A send success additionally contains exactly one
persisted user message and one persisted assistant message carrying the original
`client_message_id`; its user row must acknowledge the exact trimmed question
sent. Malformed, incomplete, cross-subject, or cross-conversation payloads
become `MerianError.invalidResponse`. A failed send therefore remains visible
with retry/edit recovery instead of clearing the pending question or displaying
another thread.

`PendingInsightChatMessage.id` is the send's durable idempotency UUID. Automatic
network replay and `retryFailedMessage` must reuse it in canonical lowercase
form; a manual retry must never allocate a new UUID and insert a duplicate
question. If a caller is canceled after the pending bubble enters its sending
state, the exact current-subject bubble becomes failed and retryable with that
same UUID; stale-subject cleanup cannot rewrite a replacement chat. Insight,
Explore, and Species Dictionary are in the audited automatic-replay allowlist.
The Dictionary regression loses the first retryable response and proves the
automatic retry carries the exact same UUID and returns one saved pair. Reusing
the UUID for edited text is a server-confirmed
`field_chat_idempotency_conflict`, so Edit intentionally starts a new send UUID.
The backend coalesces an in-flight quota replay into the exact saved pair or
returns retryable `field_chat_send_in_progress`. It reserves both persisted rows
within the 30-row conversation cap and gives the assistant a deterministic row
identity, preventing concurrent or ambiguous persistence from duplicating an
answer. Database admission is authoritative across devices and all three chat
families: it serializes the shared 20/day count, conversation capacity, and the
user-row insert. `field_chat_admission_unavailable` and
`field_chat_recovery_unavailable` are retryable failures, never permission to
clear the pending bubble or create a replacement UUID. A quota-committed
unanswered request can be reopened only by exact server proof after ten minutes;
iOS does not calculate or assume that state.

Explore and Dictionary keep an unacknowledged failed question in memory while
the same account reopens the same subject. Retry reuses its request UUID and
Edit restores its text. A saved reply, a different server-side unanswered
question, or deletion or replacement of a known conversation takes precedence.
An account change closes the open sheet and clears its private state, including
an edited question and any open Delete confirmation. An ordinary token refresh
for the same account preserves the conversation. An earlier load finishing after
Retry or Delete leaves the newer result in place.

The 20/day count must survive deletion of retained conversation content. The
backend candidate introduces a content-free admission ledger and remains
release-held until executable evidence is retained. The migration registers its
Ghost handler in the effective merge-policy allowlist; fixtures exercise all
three real reserve-delete-fresh-reserve branches, quota denial without an empty
conversation, and the complete merge orchestrator race. Its lower-bound seed
still cannot reconstruct earlier same-day deletions, so novel admission remains
closed through the next UTC boundary and until explicit post-bundle activation.

Migration `20260730180000_bind_field_chat_rows_to_subjects.sql` makes the same
identity rule structural for retained server data. Every retained Insight
conversation is a deferred composite child of its exact scan owner, each message
is a child of its exact `(conversation, scan/post, user)`, and each answer
rating is a child of its exact copied message identity. Sheet-level feature
feedback remains independently bound to its exact scan owner even when it has no
conversation context. This remains compatible with the transactional
anonymous-account merge while preventing a malformed historical or future
service write from poisoning the whole strictly decoded thread. Insight
answer/feature-feedback tables are Edge-only as well; iOS must never bypass the
chat endpoint with direct Data API writes.

Migration `20260821030027_add_species_dictionary_field_chat.sql` adds the
equivalent Edge-only composite bindings for dictionary conversations, extends
atomic admission and stale recovery to the third subject type, and includes
these conversations in anonymous-account linking.

On load, `reconcileThread` distinguishes a completed historical user/assistant
turn from the latest unanswered UUID-bound user row whose answer never
persisted, even if a filtered orphan assistant follows it. That unanswered row
is removed from the delivered transcript and restored as the failed pending
bubble with its canonical UUID, text, timestamp, Retry, and Edit actions.
Orphan/duplicate UUID-bound assistant rows are not displayed. The separate
persisted-row count still controls composer capacity, so hiding an interrupted
row cannot create a local 29-row off-by-one send.

Action responses use the same subject rule. Answer feedback requires the exact
scan/post/species echo, `ok: true`, and the requested message UUID and rating;
feature feedback requires the exact scan echo, `ok: true`, a valid
saved-feedback UUID, and the requested sentiment. Field-note summaries must echo
the scan, be nonempty and bounded, and remain free of canonical internal UUIDs,
including UUIDv7. Prompt suggestions echo their scan/post/species and are
limited to three unique, trimmed, 120-character allowlisted safe prompts with an
optional valid conversation UUID. Invalid best-effort suggestions fall back to
local chips; invalid feedback or summaries never show success.

Send-time and prompt safety match unsafe action intent rather than isolated
words. Direct requests to harvest or handle the observation remain blocked,
while educational questions about poison ivy habitat, tea plants, animal
foraging, bee stings, or why handling is discouraged are not discarded or
automatically refused merely because they contain a safety-adjacent word.

## Context and Privacy

Owned Insight chat uses only saved owner text evidence. Explore-post chat is a
separate per-viewer source that uses only the privacy-filtered public post and
Species Dictionary projection. Dictionary chat uses only canonical names,
taxonomy, overview, habitat, hazard, conservation, group tags, and lookalikes;
it excludes sightings, observation charts, scans, notes, users, locations,
media, URLs, and attribution identities. No source receives raw media or exact
GPS. Dictionary product telemetry omits species names and UUIDs.

Dictionary refusals use source-specific copy and never imply a saved scan or
observation. Local fallback prompt chips collapse only the explicitly enumerated
whitespace scalars, accept only Unicode letters, marks, decimal digits, and
reviewed punctuation, and fall back to `this species` for empty, overlong,
instruction-like, emoji, control-bearing, or U+FEFF-bearing input. Swift and
Deno execute the same fixture vectors for ASCII hyphen, U+2013 EN DASH,
punctuation, combining marks, non-BMP input, U+FEFF, and U+0085.

Lookalike suggestion chips use the same UUID/scientific-name identity boundary
as the gallery. A distinct lookalike sharing the current species' common name is
retained and named by scientific name so the comparison remains unambiguous.

See:

- [`insight-chat` route contract](../../../../../services/supabase/functions/insight-chat/README.md)
- [`explore-post-chat` route contract](../../../../../services/supabase/functions/explore-post-chat/README.md)
- [`species-dictionary-chat` route contract](../../../../../services/supabase/functions/species-dictionary-chat/README.md)
- [Scan ingestion reliability and recovery](../../../../../docs/backend-and-data/16-scan-ingestion-reliability-and-recovery.md#field-chat-readiness)
- [Insight sheet architecture](../../../../../docs/features-and-hardware/05-insight-sheet.md)

## Verification Ownership

- Wire request/response decoding stays in
  `MerianTests/Core/Network/FieldChatAPIModelsTests.swift` beside the Codable
  contracts.
- `MerianTests/Core/Network/Endpoints/` owns the 17-method request and transport
  matrix in `FieldChatNetworkEndpointTests` and
  `FieldChatNetworkTransportTests`. `FieldChatConversationEndpointTests`,
  `FieldChatActionEndpointTests`, and `SpeciesDictionaryChatEndpointTests` own
  the five rehomed strict-response regressions. Each case uses an isolated
  client and scoped mock session.
- `Core/Network/Endpoints/NetworkEndpointTestSupportTests.swift` protects the
  shared single-read request snapshot used for exact body/key/timeout replay
  comparisons. It covers both data- and stream-backed bodies without running the
  authenticated client; the endpoint transport suites remain required.
- `Core/Network/Decoding/FieldChatResponseDecoderTests.swift` owns pure
  candidate-success boundaries: byte/character limits, subject/message binding,
  send acknowledgement, confirmation, summary trimming, and safe suggestions.
- `Core/Network/Recovery/OwnedScanRecoveryPolicyTests.swift` owns the Field Chat
  local/cloud identity fence and deterministic missing-row admission policy;
  `Core/Network/Endpoints/ScanPublicationRecoveryArchitectureTests.swift`
  protects the relocated preflight and private recovery boundary.
- Presentation, view-model state, preparation, dependency routing, stale-work
  fencing, and architecture coverage live under
  `MerianTests/Features/FieldChat/`. `FieldChatPresentationTests` includes the
  shared-common-name lookalike prompt regression.
- `FieldChatMediaTests` covers host image ordering, posters, deduplication, and
  attribution. `FieldChatImageStackTests` covers bounded loading, failures,
  reconnection, cancellation, stale results, and selection-feedback admission.
  `FieldChatEmptyStateRenderingTests` retains deterministic light/dark,
  compact/large-text, single/stack, and fallback visual fixtures in XCResult,
  plus compact suggestion loading and revealed states.
  `FieldChatPromptRevealTests` covers shared reveal timing, freezing, hidden
  updates, and cancellation.
- `FieldChatArchitectureTests` enforces the cross-feature owner,
  platform-neutral Models, Services-only live resolution, and the 600-line
  production-file ceiling.

Run the
[Core Network Field Chat matrix](../../Core/Network/README.md#field-chat-verification)
and the
[scan-publication/recovery matrix](../../Core/Network/README.md#scan-publication-and-owned-recovery-verification)
with the complete unit target on fresh candidate products. Those matrices join
the Core suites to these unchanged feature suites; native decoder/source checks
do not replace iOS transport execution or manual three-source regression.

The canonical endpoint and privacy contract remains
[`05-api-contracts.md`](../../../../../docs/backend-and-data/05-api-contracts.md);
this README documents iOS ownership rather than redefining that wire contract.

## Prepared enrolled-observation chat

The default-off identification-history path uses the dedicated
[Insights Shell protected chat owner](../Insights/Shell/README.md#prepared-protected-field-chat).
It freezes the displayed result, saves immutable requests and shows exact
receipts, so it does not use this feature's mutable thread, media, quota UI or
legacy cloud-readiness side effects. The shared toolbar button remains the entry
control; enrollment protection selects the prepared path before legacy checks,
and missing prepared access cannot fall back. Its real-persistence UI smoke is
`ProtectedInsightChatUITests`; no live provider or public activation is
involved.
