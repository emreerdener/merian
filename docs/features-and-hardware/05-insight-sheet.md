# Insight Sheet

The Insight Sheet is the primary post-scan result screen, surfacing AI taxonomy,
confidence data, ecological context, and media for every scan. Capture presents
it modally when `CaptureWorkspaceViewModel.activeSheet == .insight`; Scans and
Explore can host the same feature as a pushed destination in their existing
navigation stack.

## Field Chat Entitlement Boundary

Field Chat is a Pro capability. A customer with an active store subscription,
receipt-backed free trial, or explicitly approved finite RevenueCat beta
promotion receives Field Chat after that entitlement is projected to
`public.users.subscription_tier = 'pro'`. RevenueCat's developer project being
on the Pro plan does not grant any customer access, and a client-only Pro value
is not sufficient because `/insight-chat`, `/explore-post-chat`, and
`/species-dictionary-chat` enforce the server projection. Separately, an exactly
verified `pro_complimentary` functional tier also satisfies the server chat gate
while an available credit or active hold remains; it does not create a
RevenueCat entitlement or paid badge.

The shared iOS conversation implementation is owned by
`apps/ios/Merian/Features/FieldChat/`. Insight Shell owns scan eligibility,
readiness-task lifecycle, dismissal handoffs, and its typed presentation slot;
`FieldChatEndpoint` and `InsightChatViewModel` own source adaptation and
subject-fenced conversation state. Core Network retains the Codable wire
contracts, the shared endpoint extension and strict response decoder, private
authenticated transport, and the owned-row readiness/recovery mechanics. See the
[Core Field Chat ownership guide](../../apps/ios/Merian/Core/Network/README.md#field-chat-endpoints-and-validation)
for those boundaries. Chat endpoint or validation changes require the
[Core Field Chat matrix](../../apps/ios/Merian/Core/Network/README.md#field-chat-verification)
alongside the host's feature regressions. Insight cloud-readiness and
missing-owner admission are covered by `OwnedScanRecoveryPolicyTests` and
`ScanPublicationRecoveryArchitectureTests` in the
[scan-publication/recovery matrix](../../apps/ios/Merian/Core/Network/README.md#scan-publication-and-owned-recovery-verification),
not by the direct chat endpoint suites or the aggregate network suite.

Availability preparation is same-subject single-flight; subject replacement or
clearing invalidates older readiness. Prompt refresh is latest-trigger-wins, and
a canceled in-flight send returns the exact current pending bubble to retryable
state under its original UUID. These shared rules apply equally to Insight,
Explore-post, and Species Dictionary hosts.

An empty Field Chat displays a 184-point elevated image stack from the source
sheet, with its featured image first, horizontal swiping that loops in both
directions and reference-image credits. Page position is announced by VoiceOver
without a visible numeric label. The front card tracks the drag, then slides and
rotates outward while the next card moves forward; a 0.12-second eased exit
flows into a 0.16-second eased return behind the deck without an opacity fade or
spring-settling pause. Insights retains capture order and includes existing
video posters and displayed reference images; Explore and Dictionary use their
existing public media projections. Audio and video playback are excluded. Images
are presentation-only and never change the text-only AI context. Missing or
failed images fall back to the twinkle graphic, independently of chat loading.

The welcome aligns to the top of the content below the toolbar, with 8 points of
top padding. It is a distinct presentation state with a conversational heading
and three full-width, multiline suggested-question buttons beneath the image,
with 16-point side margins matching the composer. Their opaque fill is white in
light mode and a contrasting secondary-system background in dark mode. A
decorative directional arrow is vertically centered at the trailing edge of each
prompt. The question area stays reserved while generated suggestions load,
without showing temporary questions. The finished set animates in once; failure
or a four-second deadline reveals the local fallback set instead. The deadline
runs from welcome presentation, even while drafting or offline hides the
questions; returning after it reveals the best available set immediately. Once
shown, welcome questions remain stable for that presentation, including across
typing or connectivity changes. Late generated results do not replace visible
questions. Reduce Motion disables the reveal animation, and dismissing or
replacing the welcome cancels its deadline task. A tap uses the existing send
flow, telemetry, and preference-aware selection haptic. The welcome is never
persisted as an assistant message. Once a saved or pending message exists, the
welcome disappears and suggestions use compact chips above the pinned composer.
Compact chips use the same delayed reveal and four-second fallback policy. They
exclude stale generated questions while loading and remain fixed once revealed.
Each new reply or subject starts a fresh set; typing and background refreshes do
not replace an already visible set. The compact row reserves its height while
loading and respects Reduce Motion, without moving the pinned composer. Drafting
and offline states hide the initial questions; large text and the keyboard allow
the welcome content to scroll.

Explore and Species Dictionary keep the privacy caption below the pinned
composer near the bottom of the viewport, including after the conversation
begins. Focusing the input hides the caption; dismissing focus restores it.

Committed swipe or VoiceOver page changes produce one selection haptic through
the existing preference-aware feedback owner. Automatic loading/fallback
changes, canceled swipes, and single-image navigation stay silent. The stack
supports Reduce Motion and disappears when messages appear; the empty content
scrolls when large text or the keyboard requires more space. Thumbnail loading
retains the selected image and next two images in circular order, capped at 600
pixels each, and refills visible slots after a failed rear image. Rear cards
wait for decoding before appearing, avoiding blank cards. Canceled gestures
restore the front card, and navigation waits for the current card to decode. The
animation may retain one additional outgoing thumbnail until it finishes or the
view leaves; stale loads and animation completions cannot update a replacement
subject. See the
[Field Chat owner](../../apps/ios/Merian/Features/FieldChat/README.md) for
adapters and validation ownership.

The Species Dictionary source is a release-held candidate. Its shared sheet and
entitlement wiring do not authorize product promotion until the Ghost merge and
three-family admission contracts, explicit post-deploy cutover activation,
no-write quota denial, automatic idempotent replay, authenticated-wrapper
evidence, exact Swift/Deno label parity, candidate-matched live bundle digests,
ready-state rerun selection, retained hold-exit evidence, automated live
repository-control checks, and the remaining release gates pass the
[canonical Dictionary checklist](16-species-dictionary.md#candidate-release-status).

The beta grant operation remains release-held until the identity, cohort, and
reconciliation conditions in the
[RevenueCat customer identity incident](../incidents/2026-08-revenuecat-customer-identity-drift.md)
are satisfied.

---

## Field Chat Species Knowledge

Field Chat can answer general questions about stable species traits, such as
typical flower fragrance, even when the scan or dictionary did not record that
detail. The three chat routes share backend rules that use the supplied
scientific name, preserve identification uncertainty, and qualify relevant
individual or cultivar variation. General knowledge is not evidence that a trait
was observed in this specimen, and does not provide live search, current/local
facts, or additional access to media or private data.

The backend places these answer rules after the saved scan context. It treats
`Unavailable` as a record limitation and casual pronouns in typical-trait
questions as references to the identified species. Straightforward questions
receive the direct species fact first; only questions explicitly about the
current individual require observation evidence. Chat answers share one Gemini
request contract across Insight, Explore, and Dictionary hosts.

Field-note drafts use recorded scan evidence and explicit observations reported
by the user. General species facts in assistant replies or dictionary prose,
questions, hypotheticals, and suggested checks must not become recorded
observations.

## Architecture

| File                                                                     | Role                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
| ------------------------------------------------------------------------ | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `Shell/ViewModels/InsightSheetViewModel.swift` + product-area extensions | `@Observable @MainActor final class` — the root file owns stored state, init/reset, and `UIState`. Shell extensions own lifecycle, records, capabilities, content presentation, media presentation, and presentation identity in `Shell/ViewModels/`. Field notes remain in `FieldNotes/ViewModels/`, Explore sharing in `Sharing/ViewModels/`, media export in `Media/Utilities/`, and name preferences plus result actions in `Content/ViewModels/`, preserving the scan-ID/snapshot safety boundary.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
| `InsightSheetView`                                                       | Root Insight presentation. `InsightPresentationStyle` selects modal-sheet behavior or embedded Scans-library navigation. The optional `queuedScan: QueuedScanContext?` is a value snapshot, never an `OfflineQueuedScan @Model`; the custom initializer seeds `InsightSheetViewModel(queuedContext:)` before body evaluation. Queued presentations use a dedicated trash action, suppress duplicate inference banners, and observe both their initial task and typed `.scanLibraryChanged` invalidations for completion. `attemptQueuedCompletionHandoff` retries up to 8 × 350 ms for the matching `LocalScanRecord`, then replaces queued state with the completed result without dismissing or popping the presentation. See §Queued Scan Completion Transition.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
| `Shell/Views/InsightSheetView+Toolbar.swift`                             | Keeps toolbar assembly out of the root sheet body. It wires queued-scan trash handling, collection actions, report/reanalyze/review/confirm actions, and bottom-toolbar visibility using view-model capability flags and record snapshots.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
| `Shell/Modifiers/EmbeddedInsightNavigationModifiers.swift`               | Hosts the feature-local back-swipe, navigation swipe enabler, and species-dictionary destination modifier used by embedded Insight navigation stacks.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |
| `Shell/Models/InsightPresentation.swift`                                 | Defines `.sheet` and `.embeddedInScansLibrary` presentation styles plus `ScanInsightRoute`, whose stable scan ID is the value-only route for completed Scans-library Insights. The queued route is private to `ScansSheetView` because it must carry a `QueuedScanContext` snapshot while hashing by scan ID.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
| `Toolbars/Models/InsightToolbarRecordSnapshot.swift`                     | Captures the toolbar's value snapshot of a `LocalScanRecord` before modal/share/delete boundaries so UI work does not retain a deleted SwiftData model.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
| `InsightContentView` / `InsightContentRouterView`                        | `InsightContentView` owns the hero/media shell and delegates the four-way mode switch (`.analyzing` / `.queued` / `.nonBiological` / `.biological`) to `InsightContentRouterView`. The first-open timing guard keeps `queuedScan` as a plain input value and falls back to it until `viewModel.queuedContext` is bound, preventing the wrong scanning body from flashing.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |
| `Media/Carousel/`                                                        | `ImagesCarousel` is the stable Insight composition entry. Feature `Models` own selection, focus, image-origin, and availability policy; `Builders` derive ordered pages; `InsightMediaPlaybackDependencies` adds Insight telemetry and feedback naming to the Core playback dependency value; `Playback` owns only the inline Insight video and pause coordinator; and `Pages`, `Components`, and `Animation` retain feature-specific rendering, gestures, and analysis motion. The fullscreen gallery, audio page, generic video chrome, pager, and gallery values live in Core UI. Carousel views perform no networking or direct live-service lookup, and every production Carousel Swift file stays below the 600-line review guard.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
| `AnalyzingContentView` / `ScanningExperienceView`                        | `AnalyzingContentView` supplies the foreground engine's rotating `scanningPhaseText` and live telemetry. Generic `ScanningExperienceView` owns the shared visible scanning contract for foreground and queued work: status pill, optional actionable supplemental content, rotating `DidYouKnowCard`, Field notes, and `ScanInformationCard`. Queue recovery therefore remains ahead of educational content whenever it is present. The animated status pill is constrained to its intrinsic bounds after overlay composition so its accessibility activation frame remains inside the window.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
| `QueuedContentView`                                                      | Owns queued polling, the one-second/350-millisecond SwiftUI task timing, phrase animation, and recovery interaction wiring while delegating visible layout to `ScanningExperienceView`. `QueuedScanningPresentation` owns phrase/rotation policy, `QueuedContentViewModel` owns retry single-flight and refresh request identity, and `QueuedContentDependencies` owns scheduling, durable row hydration, retry mutation, event, and feedback effects. The view receives only `QueuedScanContext` value data. Ordinary active queued inference reuses `InferenceEngine.genericScanningPhasePhrases`; an exact online live-to-queue handoff continues its ephemeral contextual deck without restarting on queue/save-state changes. Offline, backoff, finalization, and needs-attention states use honest queue-specific phrases. It does not render a separate heading, helper paragraph, media-kind summary, or file-size label. Retry timing, friendly errors, and `Retry now` appear only when actionable. Field notes and telemetry continue to use the queued snapshot and survive completed-result handoff.                                                                                                                                              |
| `BiologicalView`                                                         | Full biological result: taxonomy, ecology badges, confidence, Wikipedia, habitat/distribution, observation patterns, and lookalike diagnostic. Cards enter with a hardware-gated staggered animation via the feature-owned `InsightCardEntranceModifier`; the hardware eligibility value arrives through `InsightContentDependencies`.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
| `NonBiologicalView`                                                      | Simplified result for non-biological subjects (objects, structures); renders its name, description, and retention notice directly on the sheet, followed by a `ScanInformationCard`. The header title resolves to the friendly display label `Non-biological` even when the stored fallback common name is `Unknown Subject` or `Not Applicable`. Local inference error placeholders such as `Network timeout`, `Analysis delayed`, `Approval needed`, `Upgrade needed`, `Retrying shortly`, and `Try another capture` reuse this simple layout but hide the non-biological pill and retention notice because they are recovery, provider-admission, or terminal policy states, not model classifications. Daily quota exhaustion does not enter this router: Capture replaces the root Insight sheet with `PaywallView` before publishing any error `SpeciesData`. `SpeciesData.presentationRole` explicitly separates inference errors from results; display titles cannot change routing. The separate queue-handoff transport blocker is tracked below.                                                                                                                                                                                                    |
| `InsightHeader`                                                          | Scrollable header with species name, description, `ConfidenceBadge`, and the Core render-only `ModelTierBadge`. `BiologicalView` prepares its complimentary/upgrade presentation from environment-provided entitlement owners and Insight Shell owns the paywall. For dog/cat scans with a displayable `SpeciesData.petIdentification`, the large headline uses the pet label while the subtitle remains the scientific name only; otherwise the header uses normal common-name/scientific-name behavior. It deduplicates a subtitle that exactly matches the title and routes alternative-name taps to the shared `NamePickerSheet`. Non-biological results display `Non-biological`. Optional Apple Vision analysis text appears first, then cross-fades to Gemini reasoning while feature-injected feedback preserves the existing entrance behavior.                                                                                                                                                                                                                                                                                                                                                                                                       |
| `Core/UI/Components/NamePickerSheet`                                     | Display-only bottom sheet (`.medium` detent) presented when the user taps the "Also known as" line in `InsightHeader`. The shared component renders a `NavigationStack` list of caller-provided common names with a checkmark on the active name; it owns no repository or feedback. Pet labels are intentionally excluded by Insight Content. `Content/ViewModels/InsightSheetViewModel+NamePreferences` uses injected Content dependencies to write through `SpeciesPreferredNameRepository`, refresh state, and publish the existing toast/feedback.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
| `ImagesCarousel`                                                         | Horizontally scrolling mixed-media strip combining live captures, persisted user media pages, and reference images. `ActiveScanMedia` preserves images, videos, standalone audio clips, and descriptions in one stable timeline. A missing video resolves in place to its one retained poster or middle sampled frame; if a submitted user visual becomes unavailable and no usable user visual remains, `Original photo unavailable` is appended after all nonvisual, reference, and loading pages. Intentionally audio/description-only scans never synthesize a photo error. Images and playable videos open the Core `FullscreenMediaGallery`; audio, descriptions, loading pages, and the terminal unavailable state stay out. Page identity remains stable across queued/live/result handoff and asynchronous fallback replacement.                                                                                                                                                                                                                                                                                                                                                                                                                      |
| `ConfidenceBadge`                                                        | Tappable liquid-glass capsule showing the AI's confidence band (Strong / Possible / Weak) with a shimmering glare animation; opens `ConfidenceExplanationSheet` on a completed-result tap. When `userIdentificationOverride` is non-nil or `userConfirmedIdentification` is `true`, shows "Confirmed" (green, `checkmark.circle.fill`). **Analyzing mode** (`analyzingPhrase != nil`): background glass layers collapse to transparent, icon switches to `sparkle`, text uses the AI gradient on a minimal capsule border, and the optional private analyzing callback receives the tap without opening the explanation sheet. Label changes use an opacity-only content transition and the capsule width springs to fit the new string. The completed-state glare is painted inside a fixed Canvas, so neither animation creates translated child geometry that can enlarge the Button's accessibility frame. Phrases are auto-suffixed with `...` if not already ending with one.                                                                                                                                                                                                                                                                            |
| `ConfidenceSpectrum`                                                     | Visual confidence spectrum with `SpectrumNode` labels; band thresholds derived from `InferenceConfidencePolicy`                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
| `ConfidenceExplanationSheet`                                             | Sub-sheet explaining the confidence scale, AI limitations, and tips for improving scan accuracy. When an alternatives-exhausted, override, or confirmed state is active, renders bespoke explanation cards at the top of the modal payload that allow the user to undo, reset, review again, or ask the community for help. **Alternative/confirmation cards (mutually exclusive within their stack):** `AllCandidatesReviewedView` (`alternativesExhausted == true`; user rejected all swipe-deck alternatives), `OverriddenView` (user selected an alternative species), and `ConfirmedView` (user confirmed the AI match). A separate review notice distinguishes explicit rejection, a reanalysis proposal awaiting acceptance, and review needing attention; it exposes eligible Undo or proposal acceptance and explains unavailable actions. Contains `ConfidenceHeader`, `ConfidenceSpectrum`, `ModelInfoSection`, `AIMistakesBanner`, and `ProTips`. The sheet supplies the environment-observed Pro state to `ProTips`; Settings, refinement-route, SwiftData snapshot, haptic, image, and review-mutation effects resolve only through Identification Review Services.                                                                              |
| `ModelInfoSection`                                                       | Informational card inside `ConfidenceExplanationSheet` showing which Naturebook AI tier processed the scan. Standard tier (`inferenceTier == nil` or `"flash"`) renders a blue `cpu` icon with a gray "Standard" capsule badge. Pro tier (`inferenceTier == "pro"`) renders an indigo `sparkles` icon with an indigo "Pro" capsule badge and a "Powered by Gemini 2.5 Pro" footnote. Positioned between `ConfidenceSpectrum` and `AIMistakesBanner`.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
| `CandidatesCard`                                                         | Identification candidates card with a multi-state approve/deny and Community handoff UX. Shown only with policy-visible candidates from `CandidateReviewVisibilityPolicy`, not raw `speciesData.candidates`. Hidden after confirmation, override, or alternatives exhaustion; when `alternativesExhausted == true`, `AllCandidatesReviewedView` inside `ConfidenceExplanationSheet` replaces the card with a condensed summary, Review again, and Ask the community affordances.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
| `TaxonomyCard`                                                           | Collapsible card showing the full Linnaean tree. Also reused by the Explore detail page when public taxonomy data is available.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
| `SimilarSpeciesGallery`                                                  | Horizontally scrolling carousel of lookalikes sourced from `speciesData.similarSpecies` in Insight and from public `similar_species` on Explore detail. Each `SimilarSpeciesCard` renders `referenceImageUrl` via `AsyncLocalImageView` when available, or asks the generation-fenced `SimilarSpeciesImageFetcher` to publish image state from the injected `SimilarSpeciesImageService` Wikipedia → GBIF waterfall. Image load failures never remove a card — on failure the card falls back to a leaf-icon placeholder so species names remain visible. Cards are excluded when their `scientificName` is blank, when they duplicate the active species scientific name, or when the same scientific name appears twice. If a lookalike shares the active species' common name, the gallery suppresses the duplicate common-name label and lets the scientific name carry the distinction. Insight, Explore detail, and Species Dictionary pass `routeForSpecies` builders so cards push `SpeciesDictionaryPageContentView` in the current sheet/navigation stack, preferring `speciesId` when present and falling back to scientific name. The card no longer renders relation rationale copy; it stays focused on image, common name, and scientific name. |
| `OverviewCard`                                                           | Structural card rendering dynamic biological metrics (e.g., size, life stage, sex with supporting cue/confidence, interactions, and conservation). Invasive status is grouped into a compact local summary: the primary `Invasive` / `Not invasive` value, an optional assessed-region and confidence detail line, and an optional `WHY NATUREBOOK THINKS THIS` rationale note from the original AI assessment. The card then shows an 8-line truncated Wikipedia extract and a built-in Safari "Learn more" button when available.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
| `InsightChatSheet`                                                       | Shared bottom-sheet Field chat. For completed biological, non-human Insights, a valid toolbar tap presents the loading shell immediately; the sheet then preflights ownership through `/check-scan-status` before using `/insight-chat`. Explore post details reuse the same floating `FieldChatToolbarButton`, sheet, and view model with `/explore-post-chat`. Every loaded canonical Species Dictionary page uses a third source with `/species-dictionary-chat`; loading/error states hide its bottom bar, while Share stays at top. Each Explore or Dictionary thread belongs only to the requesting viewer, and Non-Pro users open the existing paywall. The sheet renders saved messages, deterministic/AI prompt chips, in-memory offline reading, durable failed-send retry/edit, safety refusal styling, answer feedback, deletion, and an anchored composer. Owner-only Insight actions such as append-to-notes, feature feedback, identification review, and reanalysis are disabled for Explore and Dictionary threads. Backend context stays source-specific and text-only. Dictionary product telemetry omits species names and IDs.                                                                                                            |
| `ScanInformationCard`                                                    | Privacy-aware spatiotemporal context card. Reads `ProfileViewModel.defaultGeoprivacy`: `private` hides location/elevation/weather/map, `obscured` shows sanitized location plus rounded map region, and `open` may show exact owner-facing location context.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
| `GBIFHeatmapMapView`                                                     | SwiftUI `View` that composites two images to render a full-world GBIF occurrence heatmap natively. (1) A static `world-map-base` custom Mapbox topography background image, entirely eliminating MapKit CPU overhead. (2) The GBIF density zoom-0 tile (`/0/0/0@2x.png`) — a single 512 px PNG covering the entire world in Web Mercator — is fetched by `GBIFHeatmapTileService`, generation-fenced by `GBIFHeatmapViewModel`, and drawn on top. Both images perfectly align their projection/extent. A custom `UIViewRepresentable` bridge unlocks elastic 2-finger pinch and pan exploration, locks the encompassing parent `ScrollView`, and engages `.interactiveDismissDisabled` to prevent sheet conflicts. The same map primitive is also reused by Explore's public habitat/distribution card.                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
| `HabitatAndDistributionCard`                                             | Habitat and distribution card for encyclopedic habitat text. It keeps the map mounted while showing usable habitat text, a shimmer during bounded hydration, or an unavailable message with Retry for eligible scans after five attempts. Empty and whitespace-only habitat are missing content. Retry tasks are scoped to scan, species, and presentation generation and recheck state after every delay. Reads `habitatDescription` and `scientificName` directly from `inferenceEngine.speciesData` (not passed as parameters) so the card directly tracks `@Observable` changes on `speciesData` and re-renders the moment enrichment writes to it, independent of any parent view re-render timing.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
| `SpeciesObservationChartsCard`                                           | Reusable Swift Charts card rendered after Habitat & Distribution for known biological species. The generation-fenced `SpeciesObservationStatsViewModel` coordinates injected local/public loading; the Services-owned `SpeciesObservationStatsDatabaseActor` fetches local SwiftData projections off the main actor; and the platform-neutral `SpeciesObservationStatsReducer` computes on-device aggregates before they are combined with cached global public iNaturalist stats from `/species-observation-stats`. Tabs are Seasonality, History, and Life Stage; per-scan sex is shown in `OverviewCard` instead.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
| `ToxicityBanner`                                                         | Core render-only hazard banner shown when the caller-provided hazard type is not `none`. It preserves the full-width liquid-glass treatment, severe-versus-irritant tint, and hazard-specific copy without reading `InferenceEngine` or resolving feature state.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
| `ConservationBanner`                                                     | IUCN Red List status banner                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    |
| `FieldTripProgressCard`                                                  | Persistent server-backed **Field trips** card for a saved biological scan's standard-outing and Event credits. It uses the Core `MerianCardHeader`, an uppercase completion eyebrow, a headline-sized goal, an experience-only subtitle, enlarged goal artwork, a green completion badge, and a prominent `GoalProgressRing`; every contribution remains visible as its own row. A row pushes the owning experience's Goals overview without carrying Capture's checklist focus, and native Back returns to the Insight.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
| `MilestoneToastBanner` / `MilestoneToastPresenter`                       | Shared bottom in-app milestone notification for Field trip progress, achievement unlocks, and `New to Naturebook`. `ScanMilestoneCoordinator`, not the Insight lifecycle, batches scan milestones after remote progress finishes.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |

---

### Shell ownership boundaries

The root Shell is organized into `Models`, `Services`, `ViewModels`, `Views`,
`Components`, and `Modifiers`. Deterministic presentation identities and display
values live in Models. `InsightShellDependencies` in Services is the sole Shell
owner that resolves `MerianNetworkClient`, authentication, repositories, app
routing, feature access, badge updates, and haptic feedback. It projects those
live implementations into narrow initializer-injected closures; Shell views and
view-model extensions do not resolve endpoints or shared managers directly.

`InsightContentPresentation`, `InsightShellPresentation`, and the supporting
display/load-key values are platform-neutral Models. The root view model keeps
stored state, initialization, and reset in `InsightSheetViewModel.swift`, then
splits lifecycle, record mutation, capability policy, content presentation,
media presentation, and presentation identity into named extensions. The
optional trailing `InsightShellDependencies` parameter defaults to `.live`, so
existing callers preserve their initializer contract while tests supply
deterministic closures.

`InsightSheetView` and `InsightContentView` remain the stable composition entry
points. Focused extensions own their content and Shell presentation hosts,
bindings, lifecycle attachment, toolbar, chat actions, content/toast routing,
queued handoff, and Explore-composer responsibilities while the views retain
gallery, scrolling, focus, animation, and dismissal timing. Every production
Shell Swift file remains below the 600-line review guard.

Each appearance begins one explicit Insight presentation session. Close,
programmatic dismissal, refinement dismissal, a binding transition to false, and
a completed embedded-navigation back swipe all end that session before
navigation continues. Ending is idempotent and invalidates scan-bound
generations, delayed onboarding, sharing operations, Field-trip contribution
loads, and media-export task ownership. An async dependency that ignores
cancellation therefore cannot publish feedback or another UIKit presentation
over a later Insight.

`Sharing/` mirrors that boundary below the Shell. Platform-neutral Models own
Share copy and action projection; Services alone adapt the live publication,
Community request, detail, share-state, cache, app-event, and feedback effects;
focused root-view-model extensions own mutations and reconciliation; and the
observable Community request view model owns only its draft/load state. Views
and Components retain sheet, focus, selection, and action-generation timing and
perform no networking. The existing `InsightShareButton`, Community request
sheet, root view-model action, and route signatures remain stable, and every
production Sharing Swift file stays below the 600-line guard.

Mirrored tests live under `MerianTests/Features/Insights/Shell`, `Content`,
`FieldNotes`, `Media`, and `Sharing`. `InsightShellArchitectureTests` enforces
the Shell folder shape and boundaries. `FieldNotesArchitectureTests` separately
requires Field Notes Models, Services, ViewModels, Views, and Card/Editor
Components; platform-neutral Models; Services-only live persistence, speech, and
feedback resolution; no networking in Views or Components; retired aggregate
paths; and the 600-line production-file ceiling. Core repository reconciliation
and Share-cache refresh assertions live with their Core and Sharing owners
rather than in the Field Notes state suite.

## Identification sheet and Insights menu

The November 13 native presentation slice renames the confidence destination to
**Identification**. The confidence badge and the menu's Identification shortcut
share the Shell presentation. The sheet retains the existing confidence bands,
model/provenance explanation, alternatives, confirmed/corrected/incorrect
states, plan information and tips. The identification summary card leads the
content stack; there is no separate large confidence heading. The explanatory
copy sits with the confidence scale in the Confidence score card. The summary
badge shows the exact score in its match color, including while a confirmation
or rejection banner is displayed; a correction, an unsettled review or an
unqualified score keeps its status label instead. The summary uses the existing
confirmation and incorrect-review sliders and review owners. Identification and
History use light tinted confidence capsules from the same palette as the
Insight badge and confidence scale: Strong/Confirmed green, Possible/Awaiting
review orange, Weak/Unknown gray, Incorrect red, and Analyzing blue. History
puts the confidence capsule first, followed by a neutral gray Current capsule;
Identification omits Current because it always shows the current result. An
older rejected card shows a red Incorrect capsule. These styles do not change
confidence thresholds. The confirmed and incorrect-review banners, including
eligible Undo actions, are embedded inside the Identification summary and
current History card. They replace the unreviewed sliders while a review is
displayed. Incorrect cards offer community and reanalysis sliders below the
banner through the existing prepared routes; History resolves those actions
against that exact version. Undo availability, pending-save messages and
named-confirmation prompts retain their existing owners. Undo review is distinct
from the temporary Undo identification change button in the History toolbar.

An unreviewed species-level primary result offers confirmation independently of
confidence or the availability of alternative candidates. Existing eligibility
guards still exclude unresolved, human/non-biological, already confirmed or
corrected results and pending/blocked review states. History-enrolled results
continue to use their exact-version review capabilities. Ordinary results save a
species name without an explicit primary record; they offer the same Confirm,
and the server verifies that saved name before applying it. Confirm is hidden
when the saved name is plainly not a species or the result was imported.

The overflow contains Identification history, community help (or View community
request for an existing request), and the existing reanalysis/status actions.
History is separated from the other actions, using the clipboard symbol;
community actions use the people symbol. Ask the community stays visible but
disabled when the result format cannot be shared. History card menus omit Review
alternatives and Review decision. Alternatives remain in Identification, and
review Undo is in the expanded current card. Older cards retain green Correct
and red Incorrect actions with filled status icons; current cards omit those
duplicate menu actions. History is pushed within the same sheet; Back returns to
Identification and closing returns to Insights. Prepared actions leaving
Identification wait for actual sheet dismissal and retain their scan, generation
and account fences.

The main menu keeps Field notes and Add to collection behavior, names the
existing export action Download media, groups linked View post/Edit post actions
under Explore post, and separates Delete scan at the bottom. The all-media
source chooser, version deletion and shared Capture staging remain separate
implementation slices in the
[approved redesign roadmap](../rfcs/identification-history-version-actions-and-redesign-2026-10-11.md).
This presentation change does not qualify those unfinished capabilities or
change saved scan data, backend admission or selection semantics.

## Progressive Analyzing Pill

For foreground visual scans, `AnalyzingContentView` continues to read only
`InferenceEngine.scanningPhaseText`. The engine remains the stable presentation
facade and the only observable dependency exposed to the view;
`InferencePresentationState` owns the stored text behind that computed accessor.
Its private `InferenceLocalAnalysisCoordinator` progresses that value through a
narrow callback, from generic visible analysis to a qualifying broad Apple
Vision category, then to five bounded image-specific dominant-color, saturation,
lighting, light-contrast, and surface-detail cues from the current deterministic
local extractor. The category handoff is immediate; later automatic label
changes use the shared 2.3-second clock. The default-enabled
`AppleFoundationVisualCueProvider` can replace the deterministic trait deck with
up to six richer complete cues on eligible iOS 27 devices. The Foundation deck
then cycles through five general visual phrases before repeating observations,
including when fewer than six cues qualify. A full eleven-phrase cycle spans
25.3 seconds. New streamed observations take the next tick and then resume the
general tail without restarting it. Source priority stays monotonic: late
category or deterministic callbacks cannot replace this deck.

Visible trait strings are natural verb-led observations such as **Analyzing gray
and green colors**, **Reviewing softly colored areas**, and **Observing light
and shadow areas**, never labeled `Color: description` fields. Trait kinds and
numeric buckets stay internal and only select the visible wording; midpoint copy
never says **moderate color levels** or **balanced light and dark**.

The pill must not claim a species, confidence, candidate match, records lookup,
range check, or completed cloud result. Deterministic local analysis is limited
to five complete, unique labels of at most 36 rendered characters; the
Foundation stream is limited to six. Partial cue objects and text rejected by
the validator never reach SwiftUI. The identity filter covers fixed forbidden
vocabulary and Vision candidate tokens, not every possible subject name; follow
the
[Foundation acceptance contract](../system-architecture/04-ai-engineering.md#stable-xcode-27-foundation-models-milestone)
for outstanding device validation. Gemini remains the only source for the
completed identification and Insight content.

When iOS emits the normal inactive-then-background callback pair, the
coordinator cancels current local model and cadence tasks once while retaining
the visible phrase and at most one pending resume for the exact visual
presentation. Repeated nonactive callbacks are idempotent. Reactivation restarts
only phrase cadence; it never reruns Vision, deterministic traits, Foundation
work, audio analysis, or Describe analysis.

`ConfidenceBadge` keeps the same opacity-only text transition and intrinsic
capsule composition. The deterministic `-seedProgressiveAnalyzingFlow` UI
fixture advances generic → category → trait on explicit badge taps and verifies
that the native Button's accessibility frame remains inside the application
window at every label width. Its Debug-only manual context survives launch-time
inactive/background transitions without starting an automatic phrase timer;
advances are accepted only while its exact presentation is active.

Unsupported devices silently retain Vision plus deterministic image-trait
wording. `AppleFoundationVisualCueProvider` uses the default-on
`foundationVisualCues` release flag. Debug builds can disable it for comparison;
Xcode 26.6 compiles an inert branch. Hosted Xcode 27 validation and
physical-device acceptance remain outstanding checks. Low Power Mode,
serious/critical thermal pressure, inactive app state, unavailable or not-ready
Apple Intelligence, result arrival, and every scan-ownership handoff all
suppress or cancel the richer stage without changing the visible fallback.

Daily-quota presentation is normally decided before Insight exists. Online
Capture runs the caller-scoped scan-admission preview before staged submission
begins; physical camera/audio capture does not wait for it. An exhausted
allowance opens the root `PaywallView` while preserving staged input. Insight's
exact `ai_quota_daily_exceeded` handler is retained only for authoritative
post-preview races, and it replaces the sheet without publishing a synthetic
result. The preview has a two-second no-wait/no-retry transport bound. A
classified connectivity failure plus local eligibility selects queue-only, so
the observation is saved without opening an analyzing Insight or creating a
foreground inference generation. Cancellation, malformed data,
authentication/TLS, and server failure block new processing with retry feedback
instead of allowing an unverified request to reach Insight.

## Embedded Field-trip Completion Route

Completed standard-outing goals reuse the existing Insight surface instead of
presenting a second sheet. The authenticated Field trips catalog/detail payload
supplies an optional private `completed_scan_id`; `ExploreView` resolves that ID
to a device-local `LocalScanRecord` and appends `ScanInsightRoute` to its
current `NavigationPath`. The destination mounts first; `LocalScanInsightLoader`
then performs the exact record lookup and engine hydration before constructing
the Insight content.

The destination constructs `InsightSheetView` with
`InsightPresentationStyle.embeddedInScansLibrary`, disables another Explore
presentation, hides the bottom tab bar, and uses the feature-local back arrow
and interactive back gesture. Back returns to the existing outing detail and
sheet state. No Field trips payload supplies or downloads media. If the local
record cannot be found, Explore shows the non-destructive unavailable message
and does not push an empty Insight route.

## Persistent Field Trip Progress Card

`InsightSheetViewModel` loads `field-trips` action `scan_contributions` whenever
the persistent scan ID or authenticated account identity changes. Including
authentication state and account ID in the SwiftUI task key makes a cold-launch
presentation retry automatically when Supabase finishes restoring its cached
session, and clears/reloads correctly on sign-out or account switching. The read
is attempted only for authenticated, saved biological Insights while Field trips
are enabled. Queued scans, non-biological results, missing IDs, unauthenticated
sessions, empty responses, and network failures render no placeholder or error.
Event rows are presented alongside standard outing contributions.

The card is rendered after toxicity and identification-review content and before
educational cards. Its visible header is **Field trips**. It shows all returned
contributions without collapsing or selecting a primary experience. Rows have no
separators or disclosure chevrons: each uses an uppercase **GOAL COMPLETE**
eyebrow above the standalone goal name, followed by the experience title and
credited level. Enlarged exact goal artwork and a green completion badge lead
the row; a prominent trailing ring shows the credited level's current count. The
entire row remains the navigation target. Its VoiceOver label follows the form
`Butterfly or moth goal complete in Park Pollinators, 3 of 4`. The card adds no
haptic, confetti, or milestone notification; the existing transient milestone
queue remains the only immediate celebration surface.

Each row carries a typed `CaptureGoalDestination`. Standard outings open the
template detail focused on the credited checklist item; Event rows open the
challenge detail. An Insight already embedded in Explore reuses that navigation
stack. A root modal Insight dismisses/routes through its optional
`onOpenCaptureGoal` callback so it does not build a second Explore stack.
`fieldTripScanContributionsInvalidated(scanId:)` reloads only the matching open
Insight after scan progress or correction completes. Contributions are never
cached in SwiftData in this release; historical reopening always asks the
private server read model.

## Data Source

`InsightSheetView` reads everything from `InferenceEngine.shared.speciesData` (a
`SpeciesData` struct). It does NOT own a copy of the data — it observes the
engine directly via `@Environment(InferenceEngine.self)`.

`InsightSheetViewModel` holds a reference to the `InferenceEngine` and exposes
computed properties:

### Audio subject presentation

Audio does not add a content-router state or client DTO. A Human-only result has
`isBiological == true`, routes through `BiologicalView`, and presents canonical
`Human` / `Homo sapiens`. Confident non-human presence without a resolved taxon
also remains biological and displays **Unidentified Wildlife**, but
`presentationConfidenceScore` is `nil`, candidates and reference imagery are
suppressed, and reanalysis remains available when source media survives. A true
non-biological audio result routes through `NonBiologicalView` and displays **No
wildlife detected** with the ordinary non-biological retention behavior.

`HumanSubjectIdentityPolicy` recognizes structured common-name, scientific-name,
and override aliases including malformed `Homo sapien`; it never searches AI
reasoning. Historical `Unknown Subject` / `Taxonomy Unavailable` audio keeps its
stored values and receives safe unresolved presentation only. No SwiftData
field, schema version, or migration is introduced.

### First-result presentation boundary

For a live-camera still scan, `InferenceLivePresentationCoordinator` revalidates
the exact local/durable attempt and commits `speciesData` through the lifecycle
and presentation-state owners only after the response has parsed and the local
scan/media write succeeds. It does so before award calculation or Field trips.
Field trips remain gated on `/check-scan-status` confirming server ingestion,
and optional enrichment may fill cards later without blocking the initial
result.

The biological common-name header wraps onto as many lines as needed at its full
height, preserving centered large-title typography without truncation. The
scientific-name subtitle likewise wraps at its full height, retaining its
centered italic typography without shrinking or truncating.

Completed biological and non-biological results show the full available AI
response inline in the scroll view. Response text has no line cap and takes its
full wrapped height, preventing layout compression from replacing the ending
with an ellipsis. Existing inference limits and fallback messages still apply.
Scientific-name highlights in the biological header use a subtle 3-point corner
radius on each wrapped segment on iOS 18 and later. iOS 17 retains the standard
attributed-text background; typography, highlight color, and wrapping are
unchanged.

`InsightSheetView` records tap-to-first-render with a one-shot 1x1 UIKit draw
probe installed on the result hierarchy. The measurement closes only after an
actual display pass; `speciesData` assignment, `onAppear`, or a SwiftUI task
yield is not an acceptable substitute. This keeps the release target of
response-to-first-render p95 at or below 300 ms tied to user-visible output.

The one-time Explore onboarding recommendation is delayed by a stored,
cancellable main-actor task keyed to the exact scan ID and presentation
generation. Re-evaluating the same result does not restart its three-second
clock. Reset, record replacement, non-biological/error resolution, or task
cancellation clears ownership; the task revalidates share eligibility and the
one-time setting before mounting the sheet. It assigns presentation state
directly so a producer-level animation transaction cannot redraw the Insight
hierarchy.

`SpeciesData.isNewDiscovery` remains the local "new to this user" signal for
stats, persona, firefly progress, and achievement calculations. It no longer
drives a user-facing Insight celebration. `SpeciesData.isNewToMerianDictionary`
is the separate global dictionary contribution signal returned by the identify
Edge payload. `ScanMilestoneCoordinator` evaluates that flag for the final saved
scan after the Field trip progress attempt and appends **New to Naturebook**
after any standard outing progress, Seasonal Challenge progress, and newly
unlocked achievements. The Insight lifecycle retains VoiceOver/result haptic
work but does not enqueue the dictionary milestone, preventing repeated sheet
appearances from duplicating it. Error placeholders created by local fallback
handling have no scan ID, preserve their sentence-case title such as
`Network timeout`, and never show non-biological collection or retention
messaging. That timeout placeholder is reserved for direct work without a
durable queue owner. An exact queue-backed connectivity failure instead binds
the matching `OfflineQueuedScan` snapshot and routes the sheet to `.queued`.
Queue-owned foreground transport has a 15-second safety deadline so a
path-satisfied but silently stalled connection cannot keep the sheet analyzing
for the direct caller's 90-second window. An exhausted queue-backed service
failure uses **Analysis delayed / Scan saved** and now satisfies
`isInferenceErrorPlaceholder`, so the simple renderer cannot apply
non-biological success treatment to an operational failure. The
transport/ownership source boundary is now protected; exact-SHA and
physical-device closure remain release-blocked by the
[live scan connectivity handoff incident](../incidents/2026-08-live-scan-connectivity-handoff-gap.md).

The exact Identify replay conflicts `ai_request_in_progress`,
`ai_request_already_completed`, `scan_already_complete`, and
`scan_already_finalized` use the distinct **Restoring scan** placeholder. Its
customer copy explains that the scan was safely saved and is being restored; it
is not presented as connectivity loss. `InferenceLiveAttemptCoordinator` retains
the exact recoverable presentation scan ID, and the engine exposes it so either
a background Identify response or status-recovered `LocalScanRecord` can replace
the placeholder. A stale completion can never publish over a newer scan.

```swift
var resolvedHeaderTitle: String {
    // Non-biological results → "Non-biological".
    // Displayable dog/cat petIdentification labels win the headline.
    // Otherwise user's preferred common name (SpeciesPreferredNameRepository)
    // → canonical DB commonName. Falls back to `scientificName` if `commonName`
    // is empty, avoiding capitalization rules that corrupt scientific taxonomy
    // casing, and suppressing subtitle duplication.
    if species.isBiological == false { return "Non-biological" }
    if let pet = species.petIdentification, pet.isDisplayable { return pet.label }
    if let preferred = preferredCommonName, !preferred.isEmpty { return preferred }
    // ... fallback to species.commonName / scientificName
}
var displayAlternativeCommonNames: [String]? {
    // Filters allNamesForPicker (which includes the canonical primary name alongside
    // alternativeCommonNames) to exclude the currently resolved headline (case-insensitive).
    // This means the default primary name reappears in the footnote when the user has
    // selected an alternative as their preferred headline — the picker always shows
    // all other available names relative to whatever is currently displayed as the title.
    // Nil when no alternatives exist after filtering.
}
var allNamesForPicker: [String] {
    // Full deduped list: [primaryCommonName] + alternativeCommonNames. Fed into NamePickerSheet.
}
var hazardType: String { inferenceEngine?.speciesData?.insightData.hazardType ?? "none" }
var isHazardous: Bool { hazardType != "none" }
var refUrls: [String] {
    // Returns [] when speciesData.shouldSuppressReferenceImages — blocks Wikipedia/GBIF
    // reference images for humans, Felis catus, and Canis lupus familiaris.
    // totalImages derives from refUrls, so the carousel page count drops
    // automatically with no additional call sites to update.
    // Historical unresolved biological placeholders also suppress reference-loading
    // pages until they have a resolved biological identification.
}
var activeMedia: ActiveScanMedia {
    if queuedContext != nil { return cachedActiveMedia ?? ActiveScanMedia() }
    return inferenceEngine?.activeMedia ?? ActiveScanMedia()
}
var totalImages: Int {
    // Delegates to the unified media model, which already accounts for live media,
    // persisted user media, and reference-image loading state.
    return activeMedia.totalItems
}

// Processing state — mirrors InferenceEngine.isProcessing.
// Routing this through the viewModel means toolbar flags and contentMode
// all share one source of truth without each view needing its own engine read.
// When a queuedContext is set, always returns true — not for content routing (that
// is handled by .queued), but to keep the toolbar in its non-interactive state
// (suppresses the ellipsis menu and the bottom bar tools while a scan is queued).
var isProcessing: Bool {
    if queuedContext != nil { return true }
    return inferenceEngine?.isProcessing ?? false
}

// Toolbar capability flags — all short-circuit to false when queuedContext != nil
// (the queued-scan path exposes only a trash button; no review actions apply).
var isReviewLocked: Bool   { guard queuedContext == nil else { return false }; /* userConfirmedIdentification || userIdentificationOverride != nil */ }
var canReanalyze: Bool     { guard queuedContext == nil else { return false }; /* not review-locked, local path, no additional images */ }
var canReviewAlternatives: Bool { guard queuedContext == nil else { return false }; /* reviewAlternativeCandidates is non-empty */ }
var canReviewIdentificationConcernCandidates: Bool { /* stored candidates for explicit Field chat ID concerns */ }
var canConfirm: Bool       { guard queuedContext == nil else { return false }; /* reviewAlternativeCandidates is non-empty */ }
var canShareToExplore: Bool { /* resolved non-Human biological identity in both active result and record */ }
var canRequestCommunityIdentification: Bool { canShareToExplore && activeImageCount > 0 }

// Content routing — derived from queuedContext / isProcessing / speciesData.
// InsightContentView switches on this enum rather than duplicating the guard chain.
// queuedContext maps to .queued (its own dedicated view); engine isProcessing maps to .analyzing.
enum ContentMode: Equatable { case analyzing, queued, nonBiological, biological }
var contentMode: ContentMode {
    if queuedContext != nil { return .queued }
    // ... .analyzing when isProcessing; else .nonBiological / .biological
}
```

Historical unresolved biological placeholders (`Unknown Subject` /
`Taxonomy Unavailable`) are treated as compatibility data, not valid
identifications. They suppress visible AI confidence, reference-loading carousel
pages, and Explore sharing until reanalysis produces a resolved biological
result. The local programmatic share guard returns
`Reanalyze this scan before sharing to Explore.` for those records.

**Name preference methods** (all routed through
`SpeciesPreferredNameRepository`, keyed by account plus normalized scientific
name):

- `loadPreferredCommonName(for:modelContext:)` — reads the current account's
  `UserSpeciesPreference` into `preferredCommonName`; called from
  `InsightSheetView.task(id: scanId)` when a new species loads.
- `setPreferredCommonName(_:for:modelContext:)` — writes the account-qualified
  `UserSpeciesPreference`, updates `preferredCommonName` in-memory (triggering
  `@Observable` recompute of `resolvedHeaderTitle`), and fires a `toastMessage`.
- `clearPreferredCommonName(for:modelContext:)` — deletes the SwiftData row,
  records an account-qualified pending cloud tombstone after save, and nils
  `preferredCommonName`, reverting the headline to the canonical DB name.

`SpeciesPreferredNameRepository` intentionally remains separate from
`AppSettings`: preferred names are per-species keyed data, not global UI state.
The repository and its conflict policy live in `Core/Data/SpeciesPreferences`;
the focused local-recovery service repairs SwiftData/tombstone interruption
windows, and the initializer-injected cloud client plus single-flight
coordinator own PostgREST/Auth work, pagination, post-suspension refetching, and
lifecycle coalescing outside the repository's local CRUD surface. `MerianApp`
runs `discardLegacyUnscopedPreferences(modelContext:)` after SwiftData
bootstraps. V50 rows and `speciesPreferredName_*` defaults are device-global and
have no trustworthy owner, so V51 deletes rows while the source schema is active
and discards defaults instead of assigning another account's choice to the next
sign-in. The coordinator then syncs account-qualified SwiftData rows to Supabase
`user_species_preferences`; clears are retained as account-qualified pending
local delete timestamps until a remote `deleted_at` tombstone is confirmed. Sync
triggers from auth restore, foreground activation, and local edits are
single-flight, so only one preferred-name cloud reconciliation is active at a
time; the coordinator records the latest trailing context and preserves force
intent across every queued request, so a later lifecycle trigger cannot hide an
edit saved after the active sync's local fetch. Clean lifecycle/auth syncs skip
only when the latest outcome is a success from the last 60 seconds for the same
account, while local edits force the sync path. A later failure or interrupted
attempt invalidates the earlier success. The account lease is acquired before
this freshness decision, and a future success timestamp is treated as clock
skew. Cloud pages use immutable scientific-name keyset ordering; inserts before
an active cursor are picked up on the next sync without offset duplication.
Equal-time local values consistently win over remote tombstones. The local,
remote, and pending-delete union is bounded to 1,000 species, and names longer
than the server's 200-character maximum are rejected locally. The union is
rechecked after an upsert suspension before the earlier remote page is applied,
preventing an in-flight local edit from being overwritten or exceeding the
bound. `SpeciesPreferredNameStore.syncDiagnostics(ownerUserID:)` records the
latest attempt/success/status/message plus pushed/pulled counts for support.
Explore feed, map, detail, comments, and share text resolve display names
through an `ExploreFeedViewModel` cache hydrated from the SwiftData-backed
repository using the current `ModelContext`. The network DTO owners under
`Core/Network/Models/Explore/` never read `UserDefaults` directly;
`SpeciesPreferredNameStore` remains only as the fail-closed legacy cleanup,
account-qualified cloud-delete staging, and diagnostics owner.

Pet labels are not species preferences. They are scan-level metadata decoded
from `SpeciesData.petIdentification` / `LocalScanRecord.petIdentificationData`
and may change from scan to scan even when the scientific name is the same.

`InsightSheetView` also queries SwiftData directly via `@Query` for non-deleted
`[ScanCollection]` rows (reverse-sorted by `createdAt`) to populate the
collection management toolbar. Its predicate excludes the durable
`isPendingDeletion` application tombstone so a collection pending remote
deletion does not reappear in the add-to-collection menu. Active V51 maps that
property to the released `isDeleted` column with `@Attribute(originalName:)`, so
the filter remains effective after save/refetch and reopening the store. The
complete contract is described in
[Collections](./07-feature-modules-and-ui.md#collections-top-level-photo-albums).
The original released V50 graph is the historical source for this rename: its
`isDeleted` field is preserved in one frozen migration snapshot. A second frozen
V50 graph captures the later processed release that already used
`isPendingDeletion`; current UI code reads only the active property.

Explore share state in the bottom toolbar uses a two-step hydration path.
`InsightSheetViewModel.fetchLocalRecord(for:modelContext:)` first restores
`sharedExplorePostId` from the per-scan `UserDefaults` cache so the button can
immediately render `View post` on same-device relaunch.
`InsightSheetView.task(id: scanId)` then calls `/get-scan-explore-share-state`
in the background and reconciles that authoritative server answer back into the
same cache. The server response only reports a live Explore post when the post
has saved public `explore_post_media`; any historical or invalid media-less row
clears the local post cache instead of opening a phantom post. It also carries
the saved post-level `location_sharing` for live posts, or the scan's current
geoprivacy as the default for new shares, so the share/edit composer can hydrate
Open, Obscured, or Private without mutating the underlying scan. This keeps the
toolbar fast on-device while also correcting stale cache after reinstall,
cross-device share/unshare, failed media publish, or remote visibility changes.

The reconciliation state belongs to
`Sharing/ViewModels/InsightSharingOperationState.swift`. Each authoritative read
captures one request token and the current same-scan mutation revision.
Replacement reads, sheet reset, record replacement, and successful publication
or Community mutations invalidate an older read before it can update the open
Insight. `Sharing/Services/InsightSharingDependencies.swift` is the only Sharing
declaration that resolves the live endpoint, local share-state cache, app-event
publisher, preferred-name repository, or haptic feedback.

The completed `InferenceEngine.speciesData.scanId` is the action presentation
authority. `presentedSpeciesScanId` returns a value only when any active
local-record ID and toolbar snapshot identify that same scan. Explore requires
all three identities before enabling publication. If asynchronous SwiftData
lookup targets a different scan and misses, the view model clears stale
scan-bound post, Community, notes, media, and action state; a same-scan miss
retains its immutable snapshot during context propagation. Field Chat captures
the exact selected ID, presents its loading shell synchronously, passes the ID
into cloud preflight, fences every await, and dismisses if the engine changes
scans.

Persisted-record actions additionally require `presentedLocalRecordScanId`,
which proves the engine result, active model, active-record ID, and toolbar
snapshot all agree. A monotonic presentation generation invalidates older
asynchronous publication, post-edit, Community, and field-note callbacks. Sheet
reset advances rather than zeroes the Explore request/revision clocks, so an A →
B → A cycle cannot make an older response token numerically current.
Record-bound collection, reanalysis, identification review, and deletion actions
independently carry or recheck their expected scan ID; candidate dismissal
requests additionally capture the engine presentation generation. The Explore
and Community editors, Field Notes editor, New Collection alert, and delayed
Explore onboarding prompt capture both the scan ID and presentation generation.
Nested Share receives that parent generation and compares it directly on every
callback, including before `onChange` cleanup. The toolbar captures one
immutable scan/generation target for collection, export, Field Chat,
identification, share, review, reanalysis, and deletion callbacks instead of
rereading the engine when a menu callback finally runs. Media-carousel
observation taps, audio-boost bindings, local-gallery sheets, Wikipedia/Safari
sheets, common-name selection, candidate modals, Explore composer submissions,
and toast actions retain that same exact target. Parent Field Chat close/toast
callbacks also require the generation that opened the thread. A
queued-to-completed handoff advances the generation even when the UUID is
unchanged, invalidating callbacks rendered by the queue presentation before
result controls become active. The delayed bottom toolbar reveal and Field Notes
synchronization tasks are therefore keyed to that generation rather than
`persistentScanId`; queued and completed presentations intentionally share the
UUID, so an ID-keyed task canceled during promotion would not restart to expose
Field Chat, Share, or completed notes. Presentation dismissals clear only the
matching captured target, never an editor, gallery, Safari page, candidate
review, or chat opened by a newer render. Same-scan Explore and Community
mutations also retain the exact post/request UUID across their await. The
advisory post-detail projection preserves the last confirmed or optimistic Field
Notes visibility when that read is unavailable or echoes a different post UUID.
Community editor hydration likewise requires the decoded detail to echo the
requested request UUID; a mismatch preserves the current draft and follows the
normal invalid-response feedback path.

`InsightContentView` maps its independently-owned destination state into one
typed `InsightContentPresentation`. Safari, Community request, Explore composer,
candidate review, Field Notes, and observation description share one item-based
sheet host; the media gallery uses a full-screen binding filtered from that same
mutually exclusive value. Destination callbacks keep their existing scan and
generation fences, but no destination may add a sibling sheet modifier to the
Insight content root.

The outer `InsightSheetView` has a separate single typed slot for paywall,
Field-trip author, Field Chat, Explore onboarding, and Explore. It retains at
most one validated follow-up while UIKit tears down the active sheet and mounts
that value only from the active sheet's real `onDismiss`. Field Chat and Explore
retain their captured scan ID and presentation generation through dismissal;
stale, replaced, or disallowed requests are cleared instead of creating a second
presenter. `SwipeableCandidateCard` follows the same local rule for its original
capture, candidate gallery, and distinguishing-feature sheets.

The delete alert captures its target when opened.

Identification hydration and persistence carry the original scan, scientific
name, presentation generation, and latest review-action generation through
dictionary, enrichment, Wikipedia, and GBIF awaits. Local/cloud review writes
and the species-metadata writes they trigger drain through one serial tail. If
an older write has already begun, the newer choice waits behind it and remains
the final durable writer; if it has not begun, its stale generation rejects it.

The Share sheet routes low-confidence biological scans through Identify by
default. A Strong AI result uses the configured inference-tier threshold (Flash
`>= 0.95`, Pro `>= 0.85`); anything below that, or a missing confidence value
from restored state, defaults the primary Share action to **Ask the Community**
when image media is available. User-confirmed identifications, manual user
overrides, existing feed-visible posts, and community-resolved requests ready
for owner publication keep **Share to Explore** as the primary path. A direct
low-confidence Explore publish remains available before an Identify request
exists, but it requires an explicit warning confirmation.

Both actions require a resolved non-Human biological identity in the active
result and persisted toolbar snapshot. Human aliases and unresolved taxonomy
therefore suppress the Share/Community entry points even when audio or other
user media is available. `/share-scan-to-explore`, reused by the Community
route, independently repeats that owner-row eligibility check.

`TopToolbar` also exposes **Ask the Community** beside the identification
actions when `canRequestCommunityIdentification` is true. The CTA opens
`Sharing/Views/Community/CommunityIdentificationRequestSheet`, where the user
can add an optional note and choose the same Open/Obscured/Private post-level
location sharing used by Explore sharing. The sheet delegates existing-request
detail hydration to its generation-fenced Sharing view model, whose injected
Service closure owns the endpoint call. Submission calls
`/request-community-identification`, creating or reusing the scan's Explore post
and flagging it as a `needs_id` community request. That post is then marked
`community_needs_id` in `explore_observation_projection` and hidden from the
normal Explore feed/map/author/hashtag projections. Resolved community requests
remain public inside Identify, but they do not enter normal Explore surfaces
until the owner explicitly publishes them afterward.

Taxonomy resolution and audible-media moderation complete before one final
`request_community_identification_atomically(...)` mutation. The post/media
snapshot and hidden request commit together; a late request or projection
failure restores the prior post instead of leaking a normal Explore item.
Reopening withdrawn state begins a fresh consensus generation while preserving
withdrawn vote history. A write-time `needs_id` recheck also prevents a
concurrent direct share from returning success after a Community request wins.

If an Insight-originated action finds that the authenticated owner's cloud row
is absent, `Core/Network/Recovery/MerianNetworkClient+OwnedScanRecovery.swift`
first polls `/check-scan-status` through the existing network client. Active or
retryable ingestion remains authoritative, and known moderation/provider-policy
rejection is not repaired. Eligible legacy drift uses the single-request
`recovery_scan` contract to recreate only bounded non-media fields; server
species IDs are resolved by scientific name instead of trusting local-only
UUIDs.

The media step then remains endpoint-specific. Direct Explore sharing combines
`recovery_scan` with staged local image, video, or audio keys in
`/share-scan-to-explore`. Ask the Community repairs the row through
`/check-scan-status`, uploads saved local image paths or the active live image
buffer to staging, and retries `/request-community-identification` with
`restored_object_keys`. Field Chat uses status recovery without publishing media
before it presents `/insight-chat`. No path directly upserts `public.scans` from
iOS, and a transient still-syncing result stays retryable instead of permanently
marking Field Chat unavailable. The Ask affordance is gated on actual user image
media, not a padded display count, so image-less historical/text scans cannot
enter a request that the server cannot publish.

Customer feedback stays at the feature boundary:

- Explore missing row: “This observation is still syncing. Please wait a moment
  and try sharing again.”
- Explore internal boundary: “Explore is temporarily unavailable. Please try
  again in a few minutes.”
- Field Chat: “This observation is still syncing. Please try Field chat again in
  a moment.”

Raw database authorization text is never customer-facing. The complete joined
behavior is maintained in
[Scan Ingestion Reliability and Recovery](../backend-and-data/16-scan-ingestion-reliability-and-recovery.md).

The request sheet title is `Ask the community` in sentence case. The shared
`CommunityIdentificationRequestSheet` is used for both new requests and existing
request edits, with the primary action in the toolbar: `Send`/`Sending...` for
new requests and `Save`/`Saving...` for edits. When the scan already has an
active community request, the Insight share sheet shows horizontal **Edit** and
**View** actions, then a separate **Publish to Explore** action with a visible
reminder that the community is still reviewing the ID. After the community
request resolves, owner publish materializes any new GBIF-backed species into
the Dictionary, writes that species to `scans.confirmed_species_id`, preserves
the original AI `scans.species_id`, and makes the post eligible for normal
Explore surfaces.

---

## Queued Scan Value-Type Pattern

`InsightSheetView` supports viewing pending `OfflineQueuedScan` records from the
library grid. A critical constraint is that **no live `@Model` reference may be
held** after the scan is deleted from the SwiftData context — accessing any
unfaulted attribute on a deleted `@Model` crashes with
`"backing data was detached from a context without resolving attribute faults"`.

Two value-type structs encapsulate all data the insight chain needs at snapshot
time, while the `@Model` object is live:

| Type                 | Purpose                                                                                                                                                                                                                                                                                                          |
| -------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `QueuedScanSnapshot` | Grid value containing identity, cover/media snapshot, queue state, retry presentation fields, timestamp, and an internal approximate-byte estimate. Used by `LazyVGrid` so no tile holds a detached `@Model` reference.                                                                                          |
| `QueuedScanContext`  | Richer Insight-route value containing captured media, queue/retry state, telemetry, focus descriptors, and internal diagnostics. Offline Sync's main-actor persistence projection copies it from a live `OfflineQueuedScan`; queued UI then reads `capturedMediaSnapshot` and never retains the SwiftData model. |

`InsightSheetViewModel.queuedContext: QueuedScanContext?` stores the context.
All computed properties (`isProcessing`, `contentMode`, toolbar flags, carousel
sources) switch on `queuedContext == nil` rather than accessing any `@Model`
attribute after initialization.

**`gridId` namespacing**: `LocalScanRecord.id` and `QueuedScanSnapshot.id` share
the same UUID value (`client_scan_id`). Without namespacing, `LazyVGrid`'s
`ForEach` produces duplicate `AnyHashable` keys. `QueuedScanSnapshot.gridId`
returns `"q_\(id)"` so queued-scan tiles always have a distinct key from their
eventual `LocalScanRecord` counterpart.

Historical completed scans follow the same value-boundary rule.
`InferenceEngine.load(from:)` may receive a live `LocalScanRecord`, but it
delegates immediately to `InferenceHistoricalLoadCoordinator`. That owner
releases the previous live-media buffers before constructing and synchronously
publishing the immutable `InferenceHistoricalRecordProjection`, preventing the
old live presentation and the persisted media snapshot from overlapping in
memory. Media, reference-image URLs, candidate blobs, taxonomy primitives,
review state, IDs, and the optional model container are snapshotted on
`@MainActor` before registered follow-up starts.
`InferenceHistoricalHydrationCoordinator` receives only those values and narrow
callbacks; it must not read the live model after suspension, because the scan
can be deleted or detached while the Insight sheet is dismissing.

### Queued Retry Presentation and Wake

`QueuedContentView` treats `queueNextRetryAt` as a durable eligibility boundary,
not proof that work is actively running. On presentation it asks through
`QueuedContentViewModel` and `QueuedContentDependencies` for the live scheduler
to restore the earliest persisted wake. While visible, the view advances a
one-second reference clock; the injected Service snapshots the queued row
through a fresh `ModelContext`. This makes deadline removal,
`.staged → .inferencing` claims, failures, and reschedules observable without
retaining a live `OfflineQueuedScan`. The view also retains the exact
350-millisecond explicit-retry refresh task. Request identity in the view model
prevents an older completion from clearing a replacement retry.

`QueuedRetryPresentation` resolves all customer-facing retry state. It maps
stable queue/server codes to safe explanations and never displays the stored raw
error message. Direct and inference-prefixed HTTP `402` codes resolve to the
same entitlement explanation and **View plans** action. A future online deadline
explains why analysis paused, shows a live automatic-retry countdown, and
exposes **Retry now** when another attempt can help. Offline work explains that
the connection was interrupted and that retry resumes when it returns, with no
numeric countdown or **Retry now** action. A dedicated local navigation action
such as **View plans** may remain available offline because it does not dispatch
queue work. Once a deadline elapses, the helper and retry action disappear; the
analyzing state already communicates that work is underway. Consent,
entitlement, missing-media, and terminal states use their dedicated explanation
or action rather than a misleading retry.

`ScanQueueState.isManualRetryEligible` is the single state/deadline baseline
used by `QueuedScanSnapshot` and `QueuedScanContext`. This value-level agreement
keeps the grid and Insight route from drifting, but it does not authorize a
mutation: retry services re-fetch the current SwiftData row, and
`QueuedRetryPresentation` may further suppress the action for connectivity or a
reason-specific state.

The queued presentation otherwise follows the same visible scanning contract as
foreground inference: a rotating status pill, `DidYouKnowCard`, Field notes, and
`ScanInformationCard`. When queue recovery is actionable, its retry timing,
error, and control block is inserted directly after the status pill and before
`DidYouKnowCard`. `QueuedContentView` rotates honest phrases from the exact
queued state and reuses the engine's generic scanning phrases while the server
is processing an ordinary queued scan. It intentionally omits a separate
heading, explanatory paragraph, media-kind summary, and approximate-byte label;
the copied media and byte fields remain internal routing and diagnostic data.

This view also owns the presentation half of the required live-to-queue handoff.
The engine accepts an active visual transfer only for the exact scan ID and
attempt generation owned by its typed visual-presentation session. It keeps the
current phrase first, consumes every unseen phrase before revisiting seen copy,
and retains presentation-owned `ActiveScanMedia`. A prepared visual transfer
gets the full generic deck without live media; audio and Describe transfers use
their existing nonvisual copy. Failed ownership checks expose no contextual
phrase or media. Queue upload, server state, persistence, and offline/online
changes do not restart the active visual cursor. **Waiting for connection** is a
temporary overlay and consumes no deck entry. The transition adds no
saved/continuing explanation, emits no error haptic, and preserves normal
same-ID completed-result promotion.

The same ownership rule applies to the carousel presentation. An exact live
visual handoff keeps its overlay mounted through pending, uploading, staged, and
inferencing queue states, while ordinary queued scans animate only during
inferencing and failed, external-import, completed, or attention-required states
remain still. The shell continues passing the canonical scan ID and the engine's
in-memory `ActiveScanMedia`, preserving the selected page, native page
controller, decoded image, and focus state instead of replacing them with the
new queue path. The time-derived scan sweep session lives above the conditional
overlay and resets only for a different canonical scan or a later analysis after
completion; Reduce Motion remains fixed at the sweep midpoint.

`TopToolbar` likewise keeps one trailing item mounted. Before a durable queued
ID exists, a clear 44-point non-control placeholder reserves its layout; no
native button is mounted. On iOS 26, the item's shared toolbar background is
also hidden while the placeholder is active because the toolbar item itself can
otherwise draw empty Liquid Glass even when its child content is clear. Binding
the exact queued row restores automatic toolbar glass, inserts the delete button
with a 0.2-second opacity transition, and exposes `InsightQueuedDeleteButton`;
tapping it retains the existing queued **Cancel upload & delete** confirmation
and deletion semantics. The queued delete button and completed-result actions
menu explicitly use circular border shapes. No second toolbar item or sheet
relayout is introduced.

The engine half remains release-gated, with its source behavior now remediated.
The queue manager can retire durable foreground ownership as soon as the path
becomes unsatisfied, before URLSession's error reaches the engine. The catch
path uses exact local presentation authority only to publish queue takeover;
provider results and generic failures still require full ownership, so a newer
scan or completed result fences them. Queue-backed transport does not replay
inline. The protected transport/retirement race and request-count matrix are
defined in the
[live scan connectivity handoff incident](../incidents/2026-08-live-scan-connectivity-handoff-gap.md).

Each poll and delayed Retry callback applies its fresh `QueuedScanContext` only
when the view model still presents that exact queued scan ID. A completion from
scan A cannot restore A's queue snapshot after scan B has opened. A direct
parent `queuedScan` replacement calls `bindQueuedPresentation` so A's action
generation and scan-bound state are invalidated before B's snapshot and media
are installed. An accepted same-scan refresh replaces both queue state and the
cached media snapshot. Manual Retry tracks `retryingScanId`, so A's delayed
completion cannot release B's indicator. Its 350 ms follow-up refresh is an
identity-keyed SwiftUI task rather than a fire-and-forget callback, so view
teardown cancels it before it can retain or mutate a replaced queued
presentation. Queued Field Notes remain editable: their sheet captures the
queued scan ID and presentation generation, writes through the injected Field
Notes repository adapter, and rejects any callback after the queue presentation
changes. The editor's own observable state separates draft/save/dictation logic
from SwiftUI focus and dismissal timing. Interactive disappearance cannot
duplicate an active explicit save, and a rapid dictation stop/restart waits for
the canceled startup to finish teardown before the replacement enters the shared
speech manager. Explicit stop or automatic speech termination invalidates the
editor's generation before a late transcript can mutate the draft; automatic
termination does not redundantly stop the already-ended shared session.

---

## Live Result Ownership and Background Handoff

Capture prepares `InferenceEngine` only after durable queue acceptance and
immediately before opening the Insight sheet. A live task owns three identities:
the stable scan ID, a process-local presentation UUID, and the foreground
inference UUID persisted on the scan-ingestion job.
`InferenceLiveAttemptCoordinator` stores that tuple and the task handle. Task
defer belongs to `InferenceLivePipelineCoordinator`; it asks the attempt
coordinator to atomically clear the still-current presentation UUID before the
finish callback from `InferenceLivePresentationCoordinator` asks
`InferenceSessionLifecycleCoordinator` to clear `isProcessing` and finish the
exact presentation owner. The live-presentation coordinator is the sole
production callback factory, rejects a stale completion before persisted-media
projection, and routes exact accepted commits, typed failure actions, post-
result hydration, and visual local-analysis callbacks. That lifecycle owner also
preserves the reviewed cross-owner order for replacement, queue handoff,
cancellation, historical loading, and Auth quiescence without storing another
task. Provider dispatch and every result or failure publication additionally
require the durable foreground UUID to remain current. Live-attempt durable
operations pass through `InferenceLiveQueueService`, whose `+Live` adapter is
the only Core AI owner that resolves the queue singleton for that lifecycle.
Response preparation only projects exact-ID-matched entitlement metadata into an
immutable settlement. Offline Sync applies that settlement after durable queue
deletion and retains its account lease through the Auth-drained reconciliation
follow-up.

If background URLSession recovery completes first, the stable
`commitRecoveredBackgroundResult` facade forwards the exact scan, presentation
UUID, and released foreground UUID to `InferenceSessionLifecycleCoordinator`.
That owner also verifies the absence of a replacement foreground owner,
atomically detaches and retains the exact live task, invalidates its
presentation identity, cancels that displaced task, and only then commits
recovered `speciesData`. The caller does not re-read or cancel the facade task
after that call, so a synchronous observer may safely install replacement B.
Queued-result and status-recovered-record facades use the same owner: it fences
the retained presentation, echoed result or record ID, and current active scan,
then clears recovery ownership before publication or synchronous record loading.
A stale completion for attempt A cannot hydrate, cancel, or publish over
replacement B. Queue finalization also rechecks all three identities after
awaited deletion, so A cannot clear or retire B when both use the same scan ID.
Likewise, A's delayed failure-coordinator invocation cannot emit telemetry,
update the circuit breaker, trigger an error haptic, or replace B with a timeout
placeholder.

`InsightContentView` observes the recovered state and leaves analyzing mode
immediately. Correctness comes from the ownership transfer, not from assuming
task cancellation is immediate.

The queued-scan trash action is intentionally different: its
`deleteQueuedScan(scanId:)` call represents an explicit user request to cancel
all work for that scan, so it deliberately omits a generation expectation.

---

## Queued Scan Completion Transition

When an offline scan completes while an embedded `InsightSheetView` is open, the
pushed destination must **transition to results without popping**.
`LibraryView.openQueuedScan` first checks for a completed `LocalScanRecord` to
close the render-to-tap race. If no completed record exists, it fetches the
fresh queue row, snapshots `QueuedScanContext`, and emits it through
`onQueuedInsight`. `ScansSheetView` appends a private `QueuedScanInsightRoute`
to its existing `NavigationPath`; the route carries the immutable context but
compares and hashes by queue ID.

```
LibraryView.openQueuedScan(snapshot)
    → completed record exists: push ScanInsightRoute
    → otherwise snapshot QueuedScanContext and emit onQueuedInsight
    → ScansSheetView appends QueuedScanInsightRoute
    → InsightSheetView(
          queuedScan: context,
          presentationStyle: .embeddedInScansLibrary
      )
    → bindQueuedPresentationPreferringCompletedRecord(...)
        → same-ID LocalScanRecord exists: promote immediately
        → otherwise retain queued presentation
    → AppEvent.scanLibraryChanged emits through the container bus
    → InsightSheetView.attemptQueuedCompletionHandoff(...)
    → Retry up to 8 × 350 ms for LocalScanRecord with matching ID
    → viewModel.queuedContext = nil        // Clear BEFORE load so .analyzing guard passes
    → inferenceEngine.load(from: record)   // Triggers isProcessing true→false
    → InsightContentView renders results
```

The same Insight destination remains on the Scans navigation stack while the
queue row is deleted and the completed record is loaded. Native Back therefore
returns to the library, matching completed-scan navigation; no second sheet is
presented over the Scans sheet. A fallback context can be built from the grid
snapshot if the queue row disappears between tap and fetch. Because a
`NavigationPath` retains that queued value snapshot, every destination bind
treats a persisted same-ID completed record as authoritative; a parent refresh
cannot resurrect analyzing UI after completion. Rebinding that stale route after
the exact completion is already visible is idempotent and preserves both the
presentation generation and result controls.

The shared scanning badge contains no translated SwiftUI child geometry. Its
completed-state glare is painted inside one fixed Canvas, label changes use an
opacity-only content transition, and its native Button receives an explicit
label before the caller applies an intrinsic-size constraint and assigns
`ScanningStatusBadge`. It is not re-composed through
`.accessibilityElement(children: .ignore)`, because hosted Run 105 proved that
doing so prevents the outer identifier from remaining discoverable as a Button.
This stronger boundary is deliberate: one simulator layout exposed a 703-point
translated overlay as the Button's accessibility frame in a 402-point window;
another hierarchy phase exposed width 1,406 around the same roughly 234-point
visible capsule. Visually clipping those descendants did not repair their
semantic geometry, as hosted Run 104 proved. Automation had consequently tapped
a fallback edge point instead of the capsule. The exact queued-audio smoke
requires the frame to remain fully inside the app window before it initiates
deterministic completion and reports both rectangles on failure.

The companion live-connectivity smoke starts from an analyzing Insight whose
exact durable queue row already exists. Its Debug-only trigger calls the same
production queue-presentation transition used after a transport handoff. The
test requires an invisible identifier-scoped queued-presentation marker, keeps
the visible pill on the same user-facing AI-analysis copy, rejects the removed
saved/continuing explanation and any **Network timeout** card, dismisses the
sheet, and verifies that the same scan ID remains queued in Scans. The hosted
gate accepts only the exact four-case set containing the progressive analyzing
smoke, this transition, the queued-retry safe-copy smoke, and the queued-audio
completion smoke.

The handoff single-flight is subject-aware rather than one global busy Boolean.
A request for a different queued scan advances its generation and replaces the
older poller; the older task checks that token and exact queued ID before every
promotion attempt. It also checks task cancellation before each attempt, and a
canceled 350 ms sleep exits instead of resuming another poll. Dismissal or
identity-keyed task replacement therefore cannot mutate a newer presentation.
`promoteQueuedScanIfLocalRecordExists` independently requires the same queued ID
before it releases queued routing and loads the completed record. A direct
open-destination promotion completes before `.scanLibraryChanged` is sent for
parent Library refresh. Reversing that order would synchronously rebuild the
parent while its route still carried the stale queued snapshot.

Clearing `queuedContext` before calling `load(from:)` is critical:
`InsightSheetView.onChange(of: inferenceEngine.isProcessing)` has a
`guard viewModel.queuedContext == nil else { return }` guard — if
`queuedContext` were still set when `isProcessing` goes false, the completion
path (celebration, haptics, record-marking) would be skipped.

---

## Tab Bar Badge Dot (`hasUnseenScan`)

`MainTabBar` reads `AppSettings.hasUnseenScan` to display an 8 pt red dot on the
Scans icon. The flag is persisted underneath so background completions survive
process suspension, and `AppLifecycleManager` calls
`AppSettings.refreshFromDefaults()` on foreground to reconcile background
delegate writes.

**Set to `true` (badge appears):**

- `CaptureWorkspaceViewModel.handleInferenceProcessingChange` — when live
  `isProcessing` goes false **and** `activeSheet != .insight` (user is not
  already viewing the result).
- `Services/BackgroundInference/OfflineQueueManager+InferenceCompletion.processInferenceDownloadResult`
  — when an offline scan completes, **unless**
  `AppSettings.suppressInferenceBanners` is `true` (insight sheet is open and
  the user is watching the transition to results).

**Set to `false` (badge cleared):**

- `CameraSheetRouter.scans.onAppear` — when the scans sheet opens from the
  camera tab bar.
- `CameraSheetRouter.insight.onAppear` — when the insight sheet opens from the
  camera flow.
- `ScansSheetView.onAppear` asks `ScansShellViewModel` to clear it on every
  scans sheet presentation.
- `ScansSheetView.onChange(of: appSettings.hasUnseenScan)` asks the view model
  to clear it immediately if it fires while the scans sheet is already visible
  (a scan completing while the user is already in the library).
- `InsightSheetView.onAppear` — clears the badge whenever any insight sheet
  opens (camera or library path).

When an accepted capture opens its own insight, the sheet waits for the Review
cover's `onDismiss`. Opening both in one update drops that callback and leaves
the workspace controls hidden.

---

## Push Notification Delivery

`InsightSheetView` manages the `AppSettings.suppressInferenceBanners` flag:

- **`onAppear`**: sets `suppressInferenceBanners = true`
- **`onDisappear`**: sets `suppressInferenceBanners = false`

`PushNotificationManager.willPresent(_:withCompletionHandler:)` reads the
persisted key synchronously when the app is in the foreground because the
delegate method is nonisolated and must call its completion handler immediately.
If `true` (user is on the insight sheet), the notification is delivered silently
(`completionHandler([])`). If `false` (user is elsewhere in the app), the banner
is shown (`completionHandler([.banner, .sound, .list])`).

Enabled notification scheduling covers authorized live commits, direct
background completions, and recovered server results. The two background paths
use `BackgroundScanNotificationService` after local result persistence and
successful queue deletion, before awaiting milestone work. It marks the scan
unseen and refreshes the badge when Insight is not visible, and schedules the
alert only when Discovery alerts are enabled. Both paths share the notification
manager's scan-ID deduplication. Scheduling omits an
`applicationState != .active` guard. Foreground suppression is delegated
entirely to `PushNotificationManager.willPresent`. When the app is backgrounded,
`willPresent` is never called and the OS shows the notification automatically.

Discovery alerts default to enabled when no preference has been saved. Existing
saved choices, including an explicit off value, are preserved. This app
preference is separate from iOS notification authorization; changing the default
does not grant system permission. Capture's `handleRootSheetDismissed` offers
the notification opt-in after a completed Insight closes, including the Close
button and swipe dismissal. Error placeholders and still-processing results do
not qualify. The prompt is shown only when Discovery alerts are enabled, the
notification manager's system-authorization mirror is false, and it has not
previously been offered; the attempted-prompt flag is set when the prompt takes
the presentation slot. Pending local navigation, global routes, and active
presentations take priority without consuming that opportunity. A saved off
preference is not prompted automatically. Declining the prompt or denying native
authorization saves Discovery alerts as off; dismissing the sheet does not grant
permission. Delivery still requires native authorization.

---

## Mixed-Media Carousel

The carousel now renders a unified mixed-media page model rather than stitching
together separate image-only arrays.

Source ownership mirrors the runtime pipeline: `Media/Carousel/Models` defines
deterministic presentation values, `Builders` assembles and filters pages,
`Services` supplies the narrow live side-effect seam, `Playback` contains
AVPlayer lifetimes, and mounted UI state stays in `Pages`, `Components`, and the
two root carousel views. Domain-neutral paging, zoom, and pagination shared with
Field Trips belong to `Core/UI/Components/MediaCarousel`. Core UI owns the
transparent top-toolbar modifier applied directly to `InsightContentView`’s
scroll view. The split does not change the mixed-media order, copy,
accessibility identifiers, animation clock, mute policy, focus timing, fallback
behavior, or fullscreen routes.

1. **Live captures** (`viewModel.activeMedia.liveImageData`) — display-quality
   `Data` for the current session's live frame when analysis is still in flight.
2. **Persisted user media** (`viewModel.activeMedia.items`) — the ordered user
   timeline rebuilt from `CapturedMediaSnapshot`. This can contain image pages,
   video playback pages, standalone audio playback pages, and description pages
   in one stable sequence. Video poster thumbnails stay attached to the video
   item for grid/list preview purposes and are not duplicated as separate
   carousel pages. During a live submission, `InferenceLiveMediaProjector`
   suppresses a display image only when its index explicitly matches the
   following video's `posterImageIndex`; an adjacent still with a different
   index remains its own page. Extracted video audio is kept as inference
   metadata on the video item, not a visible media page. Cloud hydration uses
   `scans.captured_media` as authoritative only when its nonempty decoded
   projection contains a usable image or video; owner-history hydration also
   dual-reads durable image/audio/video URL columns and
   `user_observation_context` so an empty, device-only, incomplete, or legacy
   manifest cannot erase durable media or submitted description text. New
   canonical manifests preserve every audio and description position. The
   compatibility columns lack cross-modal positions, so only legacy missing
   audio is appended in stored-array order and the stored context follows it.
   They are not deletion authority. Cloud audio replaces a local standalone clip
   only on an exact path or unique `sourceIndex` match; unindexed ambiguous
   media and unmatched descriptions are retained rather than consumed by ordinal
   guess. Legacy rows with `video_storage_urls` collapse sampled frame URLs into
   the video thumbnail instead of rendering those frames as standalone pages.

   An active video may carry one degraded image fallback without changing the
   persisted wire format: the stored poster wins, otherwise the middle retained
   sampled frame is used. When cloud reconciliation receives an explicitly empty
   `video_storage_urls`, a stale video manifest is demoted to that image in its
   timeline position, including for an already-cached remote record. Runtime
   playback failure resolves through the same path with the same page identity,
   removes playback and mute controls, and makes the replacement a normal
   zoomable image. The other sampled frames never become pages.

   If a scan contained a user image or video and availability resolution leaves
   no usable user visual, failed visual pages are removed and
   `Original photo
   unavailable` is appended after all audio, description,
   reference, and reference-loading pages. A scan composed only of audio and
   description pages does not create this photo-specific state. The state is not
   tappable and is excluded from the fullscreen gallery.

Backend finalization now proves this same canonical projection. Forward
migration `20260729012153_fix_video_scan_canonical_finalization.sql` no longer
requires sampled frame URLs as ready standalone images, but still requires the
exact owner's ready playback row and every genuine image/audio row before a
fresh multimodal result can complete. The UI must not compensate for an
incomplete backend scan by manufacturing sampled-frame pages; the one retained
degraded fallback above is availability handling for a completed historical
scan, not canonical backend media completion.

Persisted, completed scans with standalone audio offer **Boost audio** directly
on the spectrogram. The Insights menu no longer duplicates this player action.
The compact bottom-left control shares the carousel attribution-tag inset and
transitions to **Boosted audio** when the processed source is ready; a matching
bottom-right badge shows elapsed and total playback time. The preference is
device-local and per scan, applies to every standalone audio page in a
mixed-media carousel, and remains independent from any public Explore-post
preference. Restoration is silent; explicit activation shows progress, and
successful playback displays **Boosted audio** without modifying the original
recording. An idle first play remains disabled while a restored boosted source
is being prepared. If a boost or revert finishes during active playback, the
prepared source is staged without interrupting the active player. The source
handoff occurs at the next pause, marker drag, or clip end and aligns the
replacement to the live player position immediately before the swap. If a marker
drag resumes playback, playhead observation restarts for the replacement player.
Completion callbacks from replaced players are ignored so they cannot reset the
active playhead.

The direct spectrogram control is also available during foreground and queued
analysis. The audio page uses a containing accessibility group with separately
reachable playback, seeking and Boost controls; a full-page accessibility
overlay must not mask those controls.

Boost processing writes a Core Audio file inside an explicit close scope, then
reopens and decodes every rendered frame before publishing the source to a
player. Decode errors and callback-less playback stops invalidate the cached
boost and fall back to the original recording at the last confirmed playhead
position, so the UI cannot remain falsely stuck in its playing state.

Insight audio spectrograms support focused seeking. A tap jumps playback to the
selected time. During playback, the thin playmarker and its 44-point invisible
drag target sample `AVAudioPlayer.currentTime` on SwiftUI's display-synchronized
animation timeline; the raster-backed, equatable spectrogram remains outside
that frame loop. A drag that starts on the marker pauses playback while moving
and resumes only if the clip was previously playing. Horizontal drags elsewhere
continue paging through mixed media. VoiceOver adjusts the position in
five-second steps. Seek position is session-local and works identically for
original and boosted playback. Playback taps use the shared Merian haptic
vocabulary: medium feedback for play or enabling boost, light feedback for
pause, mute, or disabling boost, and a single begin/commit pair for a scrub
gesture. Timer updates, playhead movement, silent preference restoration, and
carousel hydration do not generate haptics. 3. **Reference images**
(`speciesData.referenceImageUrl`) — comma-separated verified field observations
(e.g. iNaturalist) and Wikimedia images populated natively via GBIF occurrence
hydration. **Suppressed for humans and domestic cats/dogs**: `viewModel.refUrls`
returns `[]` when `speciesData.shouldSuppressReferenceImages` is true. Beyond
the existing human rule, suppression matches only the normalized scientific
names `Felis catus` and `Canis lupus familiaris`; wild felids and canids retain
their reference galleries. The user's captured media remains visible in every
case. Before counts or pages are derived, `InsightSheetViewModel` also removes
references matching the exact scan's image/video paths, persisted or queued
thumbnails, and cover image. Other scans' Naturebook media and unrelated
Wikipedia/GBIF references remain eligible.

**Current-scan reference deduplication**: `ReferenceImageDeduplicationPolicy`
identifies Naturebook media by normalized host and encoded object path, ignoring
scheme, query strings, and fragments. External references use their complete
trimmed URL identity. This is URL/provenance deduplication, not perceptual image
matching: a separately uploaded copy with a different object path remains
visible. `ActiveScanMedia.removingDuplicateReferenceImages(excluding:)` runs
before `refUrls`, `totalImages`, `CarouselPageBuilder`, and
`InsightImageGalleryBuilder` consume the state. Surviving references keep their
source order and attribution; an emptied `.loaded` state becomes `.empty`, so
inline and fullscreen galleries report the same corrected count without an empty
reference page.

**Seamless user-media handoff**: On a live scan, the saved on-disk media is
rebuilt into `ActiveScanMedia` before `speciesData` is assigned and before the
transient live image is cleared. On queued scans, `InsightSheetViewModel` seeds
`cachedActiveMedia` directly from
`queuedContext.capturedMediaSnapshot.activeScanMedia`. On completed records,
`fetchLocalRecord` hydrates the same structure from
`record.capturedMediaSnapshot.activeScanMedia`. That shared read path is what
keeps the playback video clip, standalone audio clip, or mixed-media order
intact while the Insight presentation transitions from queued/analyzing state to
results. Pending video paths may move from temporary capture storage into
Documents during queue persistence, so the resolver falls back by filename
before declaring video unavailable.

**Video presentation rule**: Scan tiles, widgets, map/profile previews, and
share previews remain thumbnail-first by reading `coverImagePath`,
`primaryImagePath`, or `thumbnailImagePaths`. Once the Insight sheet is open,
`ActiveScanMedia` renders `.video` pages as playback surfaces, and tapping a
video opens the fullscreen modal carousel on that video item. The poster image
is therefore a preview asset, not a user-visible duplicate of the clip inside
Insight. Non-biological video scans use the same media timeline, so their result
body changes but the video remains playable media rather than a strip of sampled
inference frames.

**SwiftData fault safety**: `CapturedMediaSnapshot` for `LocalScanRecord` and
`OfflineQueuedScan` intentionally decodes `capturedMediaJSON` before touching
the `capturedMediaEntries` relationship. This keeps insight-sheet body
evaluation, `BiologicalView`, and carousel hydration on scalar SwiftData reads
whenever the JSON mirror is valid, avoiding child-row faults during layout.
`capturedMediaEntries` remains a fallback mirror, not the preferred hot read
path.

**On-disk image quality**: Persisted image pages restored into `ActiveScanMedia`
are 2048 px WebP (display-quality path). This covers the full native pixel width
of all current iOS devices without upscaling (iPhone Pro Max at 3× ≈ 1290 px;
iPad Pro at 2× = 2048 px), eliminating the JPEG blocking artifacts that appeared
when the carousel rendered the 1024 px inference payload directly. The AI
inference path remains at 1024 px — see
[Image Pipeline → Dual-Path Downsample](../system-architecture/03-image-pipeline.md)
for the full architecture.

All images are loaded through the cross-feature
`Core/UI/Components/AsyncLocalImageView`, which handles RAM cache hits, request
coalescing, and local-vs-remote routing transparently. Its live
`LocalImageLoader` resolution is isolated in
`Core/UI/Services/AsyncLocalImageDependencies.swift`; the Insights carousel
supplies sources and transient availability callbacks without owning the loader.

Image availability is transient presentation state owned by `ImagesCarousel`.
Load failures do not mutate `ActiveScanMedia`, the persisted user-media
timeline, or `speciesData.referenceImageUrl`. Instead, image slots are stably
partitioned so unavailable images move behind available images while audio,
video, and description slots retain their positions. If the selected image
fails, selection advances to the first available visual page when one exists. A
later successful retry restores the image to its source order. The transient
failure set is cleared when `scanId` changes so a URL reused by a different
observation is never inherited as unavailable. The same scan boundary resets
selection to the first page and restores muted video playback.

### NativePageCarousel & Per-Page Zoom Architecture

`ImagesCarousel` and the private Field-trip Goals hero render pages via the
shared `NativePageCarousel` — a `UIViewControllerRepresentable` wrapping
`UIPageViewController` in `Core/UI/Components/MediaCarousel`. The pager consumes
the domain-neutral `NativePageCarouselPage`: Insight projects its existing
image-origin, still-source, and focus identity into the reuse key, while Field
Trips uses its stable goal-derived page ID plus the existing reference/user
source-family boundary. Both surfaces also use `MediaCarouselPaginationDots` for
the same single-page hiding, selection animation, material capsule, and
accessibility count treatment. Their top-edge hero scroll views directly apply
Core UI’s `transparentTopToolbar()`, which keeps the iOS 26+ top scroll-edge
effect hidden even after the hero clears the toolbar. `TabView(.page)` was
evaluated and rejected for two reasons: it lazily instantiates pages (so
`AsyncLocalImageView.task` only fires when the user swipes to a page, causing
image loads during the swipe transition), and its gesture recogniser conflicts
with the sheet's pan gesture. `UIPageViewController` fixes both: the
`Coordinator` pre-creates all controllers upfront, and its internal
`UIScrollView` defers to the sheet's pan without manual workarounds.

The Core page defaults its reuse key to its stable ID. When both values remain
equal, the coordinator pushes updated SwiftUI content into the mounted
controller without losing page-local state. If the ordered page sequence or a
feature-supplied reuse key changes, the pager nil-resets its native data source
and reinstalls the selected controller so `UIPageViewController` cannot retain a
stale cached neighbor. Insight's image-origin, source-index, and focus
projection therefore preserves exact live/queue continuity while still
remounting a structurally different page.

**`ZoomPageViewController`**: Each carousel page is a `ZoomPageViewController` —
a `UIViewController` that embeds its SwiftUI content inside a `ZoomScrollView`.
It exposes a `rootView: AnyView` computed property that proxies to the inner
`UIHostingController`, preserving `updateUIViewController`'s existing state-push
pattern (`controller.rootView = pages[i]`) without any changes to the
page-update path.

**`ZoomScrollView`**: A `UIScrollView` subclass configured with
`minimumZoomScale: 1.0` and `maximumZoomScale: 4.0`. It overrides
`gestureRecognizerShouldBegin(_:)` to return `false` for its
`panGestureRecognizer` when `zoomScale ≤ minimumZoomScale + 0.01`. This is the
only safe way to suppress the inner pan at 1×: replacing
`panGestureRecognizer.delegate` directly throws `NSInvalidArgumentException` at
runtime because UIKit requires the scroll view itself to remain its pan
gesture's delegate. At 1× the UIPageViewController swipe wins; above 1× the
inner scroll view's pan fires, allowing the user to explore the zoomed image
freely.

**Snap-back**: Both `scrollViewDidEndZooming` (pinch released) and
`scrollViewDidEndDragging` (pan released while zoomed) call
`snapBackToIdentity`, which cancels any pending deceleration then runs
`UIView.animate(usingSpringWithDamping: 0.72)` to restore `zoomScale → 1.0` and
`contentOffset → .zero` simultaneously.

---

## Scan Information Card

`ScanInformationCard` uses the visible heading **Your scan**. Completed
biological results place it after the species reference cards, followed by the
separate **Field notes** card and then **Tags**. Foreground and queued scanning
retain their earlier Field notes prompt position.

The card renders the spatiotemporal context captured at the moment of the scan
after applying `ProfileViewModel.defaultGeoprivacy`. It is hidden entirely when
no privacy-visible data remains (for example, a private scan with only
location/weather telemetry), preventing the card from appearing as an empty
placeholder.

Rows displayed when present:

| Row         | Source                                                 | Condition                                            |
| ----------- | ------------------------------------------------------ | ---------------------------------------------------- |
| LOCATION    | `speciesData.locationName`                             | Non-empty string                                     |
| ELEVATION   | `speciesData.gpsElevation`                             | Non-nil, non-zero                                    |
| WEATHER     | `speciesData.weatherTemperatureF` + `weatherCondition` | Both non-nil                                         |
| DATE        | `timestamp` parameter                                  | Non-nil                                              |
| TIME        | `timestamp` parameter                                  | Non-nil                                              |
| IMAGES      | `imageCount` parameter                                 | `imageCount > 1` only; hidden for single-image scans |
| CAMERA ZOOM | `speciesData.zoomFactor`                               | Non-nil (1× scans omit this row)                     |
| Map         | `speciesData.gpsLatitude` + `gpsLongitude`             | Valid coordinate pair, not `(0, 0)`                  |

The ZOOM row shows the value formatted as `"3.0×"`. It is omitted for 1× scans
because `CaptureTelemetry.zoomFactor` is set to `nil` when zoom is at 1× — a 1×
value carries no useful signal for identification. The row is also absent for
scans captured on single-lens hardware
(`CameraManager.isZoomSupported == false`) and any scan recorded before
`MerianSchemaV13`.

---

## Custom Tags

`Content/Components/Tags/UserTagsCard` is the render and interaction surface for
personal scan labels on biological and non-biological results. It owns the
capsule layout and alert draft only. `UserTagValidation` trims surrounding
spaces, treats duplicates and empty input as no-ops, and rejects more than 50
tags, a visible tag longer than 64 characters, a tag larger than 256 UTF-8
bytes, or any control character. These limits match the authenticated metadata
RPC's durable bounds while retaining the stricter iOS display cap.

`UserTagsViewModel` mutates the presented `LocalScanRecord` and saves its
`ModelContext` before any external effect. A save failure rolls the context and
record back to the prior tag array and starts neither cloud synchronization nor
search-index invalidation. After a successful save,
`UserTagsCloudSyncCoordinator` serializes immutable snapshots in mutation order,
so an older add cannot complete after and overwrite a newer removal. Each
snapshot retains the authenticated user ID observed when it was enqueued;
`UserTagsDependencies` must acquire an exact account-bound work lease before
calling `update_owned_scan_custom_tags`, and skips the request when an Auth
transition makes that identity stale. The RPC still derives ownership from the
JWT and accepts no user ID parameter.

Cloud synchronization is a best-effort mirror of already committed local state.
A remote failure is logged without response data and does not roll back the
SwiftData value or typed local search-index invalidation. See
[Authenticated Scan Metadata RPCs](../backend-and-data/05-api-contracts.md#authenticated-scan-metadata-rpcs)
for the trusted boundary.

---

## Species Insights

`HabitatAndDistributionCard` renders habitat and distribution intelligence for
the identified species. Available to all users.

### Loading Flow (new scans)

After a successful biological scan, the engine delegates through
`InferenceSpeciesPresentationCoordinator`, which admits one tracked live
hydration operation in `InferenceSpeciesHydrationCoordinator`; that owner's
enrichment sub-coordinator requests the required scopes for all users. While
metadata is in flight:

- `inferenceEngine.isEnrichmentLoading` is `true`
- `HabitatAndDistributionCard` renders an animated shimmer skeleton (three
  placeholder text lines)
- When data arrives (typically 2–3 seconds post-scan), a full `SpeciesData`
  value containing `habitatDescription` is published on `@MainActor`, the
  skeleton is replaced by content with no navigation required, and the data is
  persisted to `LocalScanRecord`

**24h enrichment deduplication** (`enrichedSpeciesTimestamps`): After the
species coordinator completes usable hydration, it asks
`InferenceHydrationCoordinator` to record the scientific name in its
`UserDefaults`-persisted timestamp dictionary. The coordinator owns its 24-hour
TTL and pruning policy. This write requires a **non-empty habitat description
after trimming whitespace**, plus usable taxonomy. If no usable habitat remains
after enrichment, no timestamp is recorded, so the species remains retryable.
Edge results, cached records, enrichment responses, and identification-override
dictionary reads normalize blank habitat text to `nil`. A metadata response
without usable habitat preserves any existing description for the same species.

### Loading Flow (historical scans)

When `InferenceEngine.load(from:)` loads an eligible resolved non-Human
`LocalScanRecord`, `InferenceHistoricalRecordProjection` plans metadata
hydration when habitat is missing/blank, the GBIF key is missing, or taxonomy is
unusable. It plans lookalike hydration when the cache-reset policy applies, the
rich blob is missing, or a nonempty decoded rich set has no common names. The
load coordinator publishes that plan and registers
`InferenceHistoricalHydrationCoordinator`, which submits only the required
scopes through the shared species coordinator. Human and unresolved records skip
this path and load without stale candidates, lookalikes, GBIF keys, or external
reference imagery. For eligible species, metadata remains species-cache-aware,
but lookalikes are still fetched per scan whenever the record lacks rich local
lookalike data. This gap-fills enrichment for older resolved scans (even those
that already have flat `similarSpecies` string arrays) to retrieve rich image
and common-name JSON payloads from the V27 pipeline. Before the displaced
hydration generation is invalidated, `InferencePresentationState` synchronously
clears the metadata/enrichment and lookalike loading flags; the old task can no
longer clear them after its exact-presentation fence fails, so a historical
replacement cannot inherit a permanent skeleton.

### States

| State           | Trigger                                                      | Rendered                                                                                                                                              |
| --------------- | ------------------------------------------------------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Loaded**      | Habitat contains non-whitespace text                         | Trimmed habitat text                                                                                                                                  |
| **Loading**     | Habitat is missing and automatic enrichment is eligible      | Shimmer skeleton while polling an active request or awaiting one of up to five attempts, delayed by 2, 4, 8, 16, and 32 seconds                       |
| **Unavailable** | Automatic attempts are exhausted or enrichment is ineligible | **Habitat information is not available for this species yet.** Eligible resolved non-Human scans also offer **Retry**, which starts a new retry cycle |

The GBIF map remains mounted in every state. The retry task and exhausted state
are keyed to scan ID, scientific name, and presentation generation. After each
delay, the card rechecks cancellation, identity, habitat content, and active
enrichment before dispatching, so a completed hydration or changed species
cannot trigger an obsolete retry.

### Observation Pattern Charts

`SpeciesObservationChartsCard` renders immediately after
`HabitatAndDistributionCard` when the biological result has a non-empty
scientific name and is not the `"Taxonomy Unavailable"` placeholder.

Data flow:

- `BiologicalView` passes `viewModel.activeLocalRecord?.confirmedSpeciesId` and
  `inferenceEngine.speciesData?.scientificName`.
- `SpeciesObservationStatsViewModel` invokes initializer-injected
  `SpeciesObservationStatsDependencies`. The live Services adapter creates
  `SpeciesObservationStatsDatabaseActor` for filtered SwiftData projection
  fetches and delegates local normalization/bucketing to
  `SpeciesObservationStatsReducer`.
- Local Seasonality, History, and Life Stage are computed on-device from
  effective species matches using `captureDate ?? timestamp`.
- `MerianNetworkClient.getSpeciesObservationStats(...)` fetches the cached
  global public iNaturalist baseline. The request contains only dictionary
  species ID and scientific name, never local counts or local dates.
- A per-load generation token prevents late local/public responses from
  overwriting a newer species request. Local and public failures are handled
  independently.
- The chart normalizes local and public series independently so personal logs
  stay visible beside large public datasets. Footer/accessibility text keeps raw
  peak counts available.

States:

| State          | Trigger                                         | Rendered                                            |
| -------------- | ----------------------------------------------- | --------------------------------------------------- |
| Local + Public | Local rows and public cache/provider data exist | Normalized comparison chart with raw summary footer |
| Local only     | Public request fails or is unavailable          | Local chart plus public-unavailable note            |
| Public only    | No local rows yet                               | Public chart baseline                               |
| Partial/Stale  | Backend returns `partial` or `stale`            | Chart plus refresh/cache note                       |
| Empty          | Selected tab has no local or public values      | Compact empty state explaining the tab              |

See [`Species Observation Charts`](./18-species-observation-charts.md) for the
full API contract, iNaturalist annotation mappings, cache rules, and privacy
boundary.

### Similar Species Rendering

`similar_species` data is rendered by `SimilarSpeciesGallery` inside
`BiologicalView` sequentially. The gallery is explicitly treated as
informational and unconditionally renders as "Similar species". Previous dynamic
confidence-based gating has been removed to prioritize objective reference
availability.

**Mathematical Baseline Constraints**: To prevent Apple's SwiftUI Layout Engine
from allowing extreme intrinsic image aspect ratios (e.g., highly vertical
photos) from stretching the row, `SimilarSpeciesCard` enforces fixed card
geometry at `200 x 260` points. The image fills the card bounds, while the
bottom text overlay uses material chrome and internal padding so a 2-line
`.subheadline` common name and 1-line `.caption` scientific name remain stable
without resizing the carousel.

Each `SimilarSpeciesCard` receives a `SimilarSpeciesEntry`. When
`referenceImageUrl` is non-nil, the card renders it via `AsyncLocalImageView`;
if the URL fails, local `@State var remoteImageFailed` flips to `true` and the
card shows the leaf-icon placeholder instead. When `referenceImageUrl` is nil, a
`.task` asks the generation-fenced `SimilarSpeciesImageFetcher` to load. Its
injected `SimilarSpeciesImageService` resolves the Wikipedia/GBIF waterfall and
delegates permitted bitmap downloads to `LocalImageLoader`. In all failure cases
the card stays in the gallery — it is never removed. The only exclusion rule is
a blank `scientificName` (truly invalid server data), filtered in
`validEntries`.

---

## Identification Candidates

When the AI's confidence falls below the tier-specific `diagnosticTrigger`
threshold (`0.99` for both Flash and Pro) the `candidates` array is forwarded to
the client and persisted for the scan. This threshold is intentionally above the
`strong` band on each tier (`0.95` Flash / `0.85` Pro), so Possible, Weak, and
most Strong-match scans can still carry candidates as an escape hatch for
overconfident wrong IDs. Only scans at or above `0.99` have candidates stripped.

Stored candidates do **not** automatically create a visible candidate-review UI.
Display is controlled on-device by `CandidateReviewVisibilityPolicy`, which is
shared by the inline `CandidatesCard`, `ConfidenceExplanationSheet`, toolbar
actions, and the Needs review smart collection. The policy shows review
alternatives when the primary identification is below the tier's Strong
threshold, or when a Strong primary has a genuinely competitive alternative.

### Data Flow

1. **Executable model contract**
   (`services/supabase/functions/_shared/identify/contract.ts`): `candidates` is
   required in `merianModelContract`, which generates the Gemini schema and
   validates the live provider value. The generic visual/Describe policy asks
   resolved biological subjects for alternative species, while non-biological
   subjects return an empty array. The private audio contract permits acoustic
   candidates only for `identified_non_human`; `unidentified_non_human`,
   `human_only`, and `no_confident_biological_source` require an empty array.
   Each candidate entry is
   `{ scientific_name, confidence_score, distinguishing_feature }` where
   `distinguishing_feature` is the required observable trait separating the
   candidate from the primary identification. `common_name` is absent from the
   provider model contract and is enriched server-side from
   `species_dictionary`; it is present for a cache hit and nullable on a miss.
   The complete enriched response is validated against the final wire contract
   before it can reach Swift or persistence.
2. **Server-side strip**
   (`services/supabase/functions/identify-multimodal/index.ts`, shared
   thresholds in `services/supabase/functions/_shared/identify/thresholds.ts`):
   After Gemini returns, the active multimodal handler first normalizes
   processed-material results to non-biological and clears candidates. For
   remaining biological results, it calls `diagnosticTriggerForTier(tier)`. If
   `confidence_score >= diagnosticTrigger`, the `candidates` array is cleared to
   `null` before the response is sent to the client and before the `insertScan`
   DB write. This is the sole confidence gate: Gemini is not asked to
   self-suppress, the server enforces the rule unconditionally. **Thresholds**:
   `0.99` for both Flash and Pro (intentionally above `FLASH_STRONG` = 0.95 and
   `PRO_STRONG` = 0.85 so Strong match scans still carry candidates).
   `InferenceConfidencePolicy.flash.diagnosticTrigger` and
   `InferenceConfidencePolicy.pro.diagnosticTrigger` in the iOS client mirror
   these values and must be kept in sync.
3. **Supabase persistence** (`candidates` JSONB, migration
   `20260330000000_add_candidates_to_scans.sql`): Stored as a JSONB column on
   `public.scans`. `NULL` for non-biological scans, processed-material
   demotions, scans at or above the diagnostic trigger (`0.99`), and all scans
   from before this migration. A partial index (`WHERE candidates IS NOT NULL`)
   keeps index overhead minimal since most near-certain scans do not need stored
   alternatives.
4. **SwiftData persistence** (`candidatesData: Data?`, `MerianSchemaV28`): The
   iOS client JSON-encodes `[IdentificationCandidate]` via `JSONEncoder` and
   stores the blob in `LocalScanRecord.candidatesData`.
   `InferenceHistoricalRecordProjection` snapshots the blob before async
   hydration and decodes it back via `JSONDecoder` for historical scans.
5. **Historical sync** (`ScanRepository.syncHistoricalScansDown`): The
   service-owned scan projection includes the `candidates` column. A
   `CloudIdentificationCandidate` DTO
   (`{ scientific_name: String, common_name: String?, confidence_score: Double, distinguishing_feature: String? }`)
   decodes the cloud JSONB. `HistoricalDatabaseActor.ingestScans` re-encodes it
   to `IdentificationCandidate` (including `distinguishingFeature`) and persists
   as `candidatesData`. The actor's `updateExistingScans` backfill path checks
   `existing.candidatesData == nil` before writing, ensuring cloud candidates
   are retroactively available in pre-existing local records.
   `distinguishing_feature` is `String?` in the DTO to decode gracefully from
   pre-migration JSONB rows that have only the two-field shape.

### Display Gate

`CandidateReviewVisibilityPolicy` centralizes review visibility.
`BiologicalView`, `ConfidenceExplanationSheet`, and
`InsightSheetViewModel.canReviewAlternatives` call this policy instead of
checking raw candidate presence independently.

Visible candidate-review UI is allowed when all baseline guards pass:

```swift
isBiological == true
isUnknownSubject == false
isHumanSubject == false
candidates.isEmpty == false
userIdentificationOverride == nil
userConfirmedIdentification == false
alternativesExhausted == false
primaryConfidence < InferenceConfidencePolicy.bands(forInferenceTier: tier).diagnosticTrigger
```

After the baseline guards pass, one of these confidence checks must also pass:

```swift
primaryConfidence < InferenceConfidencePolicy.bands(forInferenceTier: tier).strong

// OR, for Strong primaries:
topCandidateConfidence >= 0.80
abs(primaryConfidence - topCandidateConfidence) <= 0.15
```

These constants live in `CandidateReviewVisibilityPolicy`:

- `minimumCompetitiveCandidateConfidence = 0.80`
- `competitiveCandidateMargin = 0.15`

**`isUnknownSubject`** — suppresses candidates when taxonomy is unavailable; the
alternatives would be equally unresolved.

**`isHumanSubject`** delegates to `HumanSubjectIdentityPolicy`, which normalizes
whitespace and checks structured `commonName`, `scientificName`, and
`userIdentificationOverride` against Human aliases such as `Human`, `Person`,
`Homo sapiens`, malformed `Homo sapien`, `Human breathing`, and `Human speech`.
It never searches `aiReasoning`. The result suppresses candidates for human
subjects; surfacing plausible-sounding primate alternatives would be misleading
and inappropriate.

**`hasReviewState`** — suppresses candidates once a decisive identification
action has been taken (`userIdentificationOverride`,
`userConfirmedIdentification`, or `alternativesExhausted`). Legacy `isFlagged`
values no longer hide candidate review or surface a review UI. When
`alternativesExhausted == true`, `CandidatesCard` is hidden and
`AllCandidatesReviewedView` inside `ConfidenceExplanationSheet` takes over
instead.

The policy returns the stored candidate array only when it is visible. Hidden
candidates remain persisted for recovery and future flows, but inline cards,
confidence-sheet rows, and toolbar Review alternatives actions behave as if the
candidate list is empty.

**`isHumanSubject` and the override path**: A Human override applied to an
otherwise non-Human result is itself protected. For an originally Human saved
scan, the persisted toolbar/reference snapshot retains the original structured
identity even if a live override temporarily changes display fields, so sharing,
Field Chat, and reference imagery stay suppressed. Candidate review is also
hidden whenever any override is active.

### `CandidateSwipeModal` — Alternatives Review Sheet

`CandidateSwipeModal` is presented as a `.sheet` from both `CandidatesCard` (via
`BiologicalView`) and `ConfidenceExplanationSheet`. It receives an explicit
`@Binding var isPresented: Bool` rather than using `@Environment(\.dismiss)` —
the dismiss environment value leaks up through nested sheets in SwiftUI and
would close the parent `InsightSheetView` instead of only the modal.

**State model**: `CandidateSwipeSession` in
`IdentificationReview/Candidates/Models` owns `originalCandidates`,
`remainingCandidates`, `confirmedCandidate`, and `isExhausted`, plus the
skip/reject/confirm/restart decisions. `CandidateSwipeModal` keeps animation,
drag offsets, the structured success-acknowledgement task, paywall presentation,
and typed dismissal-request wiring in SwiftUI. `CandidateReviewViewModel` owns
the scan-and-generation fence and delegates review mutations to
`CandidateReviewDependencies`; the modal performs no direct engine mutation or
live-service lookup. A staged request is unavailable until the modal has
actually dismissed, is consumed only once, and is invalidated if the current
scan disappears or no longer matches its captured presentation generation.

**Card stack**: The top card is draggable (Tinder-style). Dragging ≥ 200 pt
right confirms the candidate through the session; left rejects it. The card
behind it scales up as the drag percentage increases. A "Skip" capsule button
appears when `session.remainingCandidates.count > 1`, moving the top card to the
bottom of the queue.

Candidate live thumbnails downsample off-main and check cancellation before
publishing. The original-capture picture-in-picture decode is additionally keyed
to and revalidates the engine presentation generation, so a late image cannot
appear on a replacement scan.

**Grid mode**: When `session.remainingCandidates.count > 1`, a grid toggle
button appears in the top-right toolbar. Grid mode shows all remaining
candidates as `GridSwipeableCell` rows with per-row confirm/reject buttons.

**Toolbar**: The leading X button sets `isPresented = false`. When multiple
candidates remain, the trailing button toggles grid/stack mode. When
alternatives are exhausted (`session.isExhausted && !isDismissing`), a plain
**Restart** text button appears in the trailing slot and calls
`session.restart()` without closing the sheet.

**Exhausted state** (`exhaustedStateContent`): Shown when all candidates have
been swiped away. Displays the original scan thumbnail and up to three action
controls stacked vertically:

1. `SlideToConfirm(label: "Reanalyze species", color: .orange)` — shown when a
   persisted scan record allows refinement; Pro users stage `.refineScan`,
   dismiss the candidate modal, and let the owner resume from `onDismiss`, while
   free users see the modal-owned paywall
2. `SlideToConfirm(label: "Ask the community", color: .blue)` — only shown when
   the owner allows it; stages `.askCommunity`, dismisses, and opens the
   Community request only from the source sheet's real `onDismiss`
3. `SlideToConfirm(label: confirmButtonTitle)` — always shown; stages
   `.confirmOriginal` and dismisses before the owner mutates the result

**Refinement wiring**: `BiologicalView` resolves the persisted
`LocalScanRecord`, requests
`AppRoute.refinement(scanId:initialDescription:entryPoint:)` through
`AppRouteCoordinator`, and dismisses the Insight presentation. The action
threads through `BiologicalView` → `CandidatesCard` → the typed
`CandidateSwipeDismissalRequest`. `ConfidenceExplanationSheet` independently
fetches the same persisted record and stages an equivalent typed action.
Availability follows the toolbar's persisted-record rule; cloud-backed,
multi-image, and standalone-audio scans are supported because refinement staging
resolves remote media and selects the first usable historical item. Historical
audio is never passed through as a URL-like path. It is downloaded when
necessary, preflighted with AVFoundation, decoded through the bounded Core Audio
converter, and materialized as a new local Int16 PCM WAV before refinement can
enter the capture/queue pipeline. If every audio reference fails, the first
saved description is staged as the safe fallback.

Entering a new refinement cancels previous preparation and clears the prior
Capture draft before loading this record's original evidence. Users may add one
more evidence item and one supplementary description. **Analyze** includes the
current nonempty description automatically, while **+** can stage it first; both
update the same supplement. Historical description evidence remains separate,
and a rejected draft prevents submission rather than being silently omitted. The
[Describe contract](11-describe-and-voice-dictation.md) specifies tray editing,
removal, dictation, and capacity behavior.

**Confirmed state**: After a stack or grid confirm, `session.confirmedCandidate`
is set, showing a green `checkmark.circle.fill` success screen for 1.5 s before
the sheet auto-dismisses. That acknowledgement is an identity-keyed SwiftUI
`.task`; unmounting the modal cancels it. The owner receives
`.applyOverride(scientificName:)` before dismissal and invokes
`applyIdentificationOverride` only from the exact `onDismiss`, after rechecking
the captured scan and presentation generation.

**`onDisappear` guard**: If `session.isExhausted && !isDismissing` and the
original scan ID plus engine presentation generation still own the sheet,
`inferenceEngine.markAlternativesExhausted(expectedScanId:)` is called. This
sets the `alternativesExhausted` flag that surfaces `AllCandidatesReviewedView`
in `ConfidenceExplanationSheet` on next open. Candidate confirmation, Community
handoff, and reanalysis requests all carry the same two-part ownership identity;
the owning `CandidatesCard`, `InsightContentView`, or nested confidence sheet
revalidates it after actual dismissal. The direct card controls wrap confirm,
review, dismiss, Community, and refine actions in that ownership check too.

Original-identification sliders show progress while confirmation runs and reset
when it returns. The candidate owner invokes its success callback only for the
same scan after confirmation is applied, with no pending AI-review intent. A
failed operation leaves the slider retryable; a queued operation displays a
waiting-to-sync explanation and does not enqueue another confirmation. The
explicit-primary path awaits its serialized review task before checking the
result. A finished drag alone is not shown as a successful identification.

**Incorrect-identification guidance**: The main biological Insight places a
white, shadowed **Find a better match** card immediately before its candidates
section while the review state is `aiRejected`, including locally pending marks.
It stacks the existing orange Reanalyze species and blue Ask the community
actions, respecting host eligibility and scan-generation checks. The card stays
available when candidates are absent, dismissed, or exhausted; Undo or accepted
identification removes it. No card is shown when neither action is available.
Dark mode uses the surrounding candidate-card treatment. The confidence sheet
and its existing incorrect-state card are unchanged.

**Nested sheet `Menu` incompatibility**: SwiftUI `Menu` uses
`UIContextMenuInteraction` which fails to attach in nested sheet contexts — the
tap falls through to the sheet's dismiss gesture. All contextual actions are
surfaced as first-class controls within the view body rather than toolbar menus.

### Stage 2 — Approve / Deny UX

Users can confirm or override the AI's primary identification directly from
`CandidatesCard`. The card manages a local `ReviewState` enum:

- **`.pending`**: Default state. Shows a "Was the AI correct?" prompt with a
  `SlideToConfirm` drag-to-confirm pill. The system passes a dynamically
  injected name derived from `viewModel.resolvedHeaderTitle` (e.g., "Confirm
  Giant Panda") rather than a hardcoded string. To prevent text overflow on
  these long dynamic names, the pill natively relies on
  `minimumScaleFactor(0.6)` typographic squishing before truncating. The user
  drags the thumb ≥88% of the track width to confirm; releasing early springs
  the thumb back. On completion,
  `InferenceEngine.confirmAIIdentification(expectedScanId:modelContext:)` is
  called, setting `userConfirmedIdentification = true` locally and transitioning
  to `.confirmed`. Confirmation uses its own per-scan action generation on the
  shared final-writer tail, cancels only a superseded identification-review
  hydration, and leaves unrelated live/historical same-species hydration valid.
  It is rejected if an override has already become the current presentation.
  Refusing all alternatives lets the user ask the community for help instead of
  sending a dead moderation flag. For candidates with missing `commonName`
  strings (or common names identical to taxonomy), `SwipeableCandidateCard`
  securely elevates the `scientificName` to the primary title string
  un-capitalized. Each card also displays `distinguishingFeature` (the single
  most important observable visual trait separating this candidate from the
  primary ID) below the species name in sentence case, truncated to 2 lines.
  Tapping the feature text opens a `DistinguishingFeatureSheetView` sheet ("What
  to look for") at `.fraction(0.35)` height showing the full untruncated text.
  The original capture is also accessible via a PiP thumbnail (bottom-right)
  that expands to a full-screen `OriginalCaptureExpandedView`; that expanded
  path downscales `activeMedia.liveImageData` through `ImageDownsampler` at
  `ImagePreparationPolicy.displayMaxDimension` rather than inflating the
  original capture with `UIImage(data:)`. Tapping the candidate image expands it
  to a paged `TabView` carousel containing up to 5 progressively loaded
  reference images inside `CandidateImageExpandedView`.
- **`.confirmed`**: Replaces the prompt with nothing (the card hides its body).
  `ConfidenceBadge` transitions to "Confirmed" (green, `checkmark.seal.fill`).
  `ConfidenceExplanationSheet` shows a confirmation message.
- **`.overridden(to:)`**: Active after the user selects a candidate as their
  preferred identification. Renders an `OverriddenView` showing "Your
  identification" with the override name, "AI originally suggested X" footer,
  and an Undo button. `ConfidenceBadge` transitions to "Your ID" (indigo,
  `person.fill.checkmark`). Candidate exhaustion is a separate state: when
  `alternativesExhausted == true`, `AllCandidatesReviewedView` shows
  "Alternatives reviewed", the stored candidate count, a Reset button
  (`resetIdentificationReview`), a **"Review again" button** that re-opens
  `CandidateSwipeModal` with stored candidates, and an **"Ask the community"
  button** that opens the Community request sheet for human identification help.

**Override flow**: Selecting a candidate calls
`InferenceEngine.applyIdentificationOverride(scientificName:expectedScanId:modelContext:)`,
which:

1. The review workflow revalidates the expected scan and inactive Auth/write
   fence using the species-presentation bridge's single hydration callback
   bundle, advances the review and legacy-flag action generations, and cancels
   older species hydration. The same bundle supplies current species,
   presentation generation, exact-identity checks, and admitted-write routing
   throughout the workflow. It then sets
   `speciesData.userIdentificationOverride` and `speciesData.scientificName` to
   the override name through one full-value observable replacement, clearing
   prior-species presentation fields and the legacy local flag bit.
2. Enqueues and awaits
   `BackgroundDatabaseActor.beginScanIdentificationOverride`. That single local
   mutation stores the override, clears confirmation/legacy flag state, and
   replaces old-species fields with a scientific-name placeholder before network
   I/O.
3. `InferenceReviewWorkflowCoordinator` registers the complete lookup in the
   replaceable `.review` task slot, then resolves the displayed species through
   its private dictionary/enrichment resolver. A cache, enrichment, or
   species-ID fallback result can continue only when the task remains
   uncancelled and its scan ID, scientific name, presentation generation,
   review-action generation, and Auth fence still match after every suspension.
   The caller awaits the exact task it registered even if a newer review
   replaces the slot.
4. Persists any hydrated Species Dictionary fields through
   `BackgroundDatabaseActor.updateScanWithOverrideSpeciesData` on the same
   ordered tail. Interactive replacement passes
   `replacingSpeciesIdentity: true`, so missing taxonomy and prior
   lookalike/alternate-name fields cannot combine two species. Historical
   same-species refresh passes `false` and preserves valid sparse-row fallbacks.
5. Serializes final local review persistence and cloud review synchronization
   behind one per-engine write tail. This guarantees a request that already
   started cannot finish after and overwrite a newer confirm, override, or
   reset. Local persistence uses
   `BackgroundDatabaseActor.updateScanWithOverride`, followed by the
   authenticated `update_owned_scan_identification_review(...)` RPC through the
   injected `Core/Network/Inference/InferenceIdentificationReviewService`.
   `InferenceIdentificationReviewCoordinator` owns this local-before-cloud order
   and emits the Explore post refresh before milestone processing only after the
   RPC succeeds. Its live adapter owns database-actor construction, shared-post
   lookup, and the AppDI-captured event/milestone bridges; the engine issues no
   direct persistence, Supabase, Explore, or milestone effect. The database
   derives ownership from `auth.uid()`, validates the complete typed review
   state, and updates override/confirmation/species/state atomically without
   exposing general scan-table mutation.
6. Completes missing reference-image hydration inside that same `.review` task;
   GBIF does not create a detached or second task owner. `scientificName`
   remains excluded from hydrated-field writes — `record.scientificName` is the
   authoritative original-AI identifier reused as `aiScientificName` on
   `load(from:)`, so reset does not require another schema field.

**Re-opening an overridden scan**: `InferenceHistoricalRecordProjection`,
constructed by `InferenceHistoricalLoadCoordinator` behind the stable
`InferenceEngine.load(from:)` facade, applies two rules when
`record.userIdentificationOverride != nil`:

- Sets `speciesData.scientificName` to `record.userIdentificationOverride` (the
  override name) rather than `record.scientificName` (the original AI name).
- Suppresses `InsightData.aiReasoning` — the AI's vision reasoning was written
  for the original species and is misleading under the override name.
  `record.scientificName` is always used as `aiScientificName`, enabling the "AI
  originally suggested X" footer and the Undo/reset path regardless of how many
  times the sheet is reopened.

**Data model**: Four fields on `LocalScanRecord` (all cloud-synced):

- `userIdentificationOverride: String?` — mirrors
  `public.scans.user_identification_override`.
- `userConfirmedIdentification: Bool` — mirrors
  `public.scans.user_confirmed_identification`. Both legacy fields are sent in
  `ReviewSyncPayload` alongside the explicit enum.
- `userReviewStateRaw: String` — typed mapping storing the `user_review_state`
  enum value natively.
- `isFlagged: Bool` — legacy V31 persistence field retained for schema
  compatibility; it no longer drives Insight confidence or candidate-review UI.

**Re-identification**: A user who has already acted on a review can always
re-enter the selection flow:

- From `.overridden`: tap Undo → calls `resetIdentificationReview` → reverts to
  `.pending` with policy-visible candidates available again.
- From `.confirmed`: tap "Change" in `ConfirmedView` → calls
  `resetIdentificationReview` → reverts to `.pending`.
- `resetIdentificationReview` clears `userIdentificationOverride`,
  `userConfirmedIdentification`, any legacy flag bit, and
  `alternativesExhausted` locally, reverts `speciesData.scientificName` to
  `aiScientificName`, and clears the override-owned presentation fields before
  any suspension. It enqueues the local `.unreviewed` mutation and cloud reset
  on the ordered identification tail, then starts the tracked Species Dictionary
  lookup. The local mutation atomically clears common-name, hazard, taxonomy,
  Wikipedia, reference-image, conservation, habitat, GBIF, lookalike, and
  alternate-name fields; every hydrated metadata write is serialized behind it,
  even if the network lookup completes while the reset is draining. A failed
  lookup therefore leaves a safe scientific-name placeholder rather than stale
  override content. Clearing `alternativesExhausted` is required for the
  `AllCandidatesReviewedView` → full reset path; otherwise
  `CandidateReviewVisibilityPolicy` would keep candidate actions suppressed
  after reset.

**Cross-device sync caveat**: `HistoricalDatabaseActor.updateExistingScans`
propagates `userConfirmedIdentification` in the `true` direction only — a reset
performed on device A (which syncs `user_confirmed_identification = false` to
the cloud) will not propagate to device B during that device's next sync. Device
B retains its local confirmed/overridden state. Full bidirectional review-state
sync is deferred.

---

## Confidence Badge and Spectrum

### Complimentary Pro counter

`BiologicalView` derives a `ModelTierBadgePresentation` for the Results
countdown; it is not limited to the Possible-match upgrade case. For a verified
unpaid complimentary account, it shows the server-reported scans remaining and
routes the Core render-only badge action to Insight Shell's `PaywallView`. On
the third usable Pro result it immediately changes to the exhausted upgrade
action, while the current and historical Pro result content remains fully
available.

Only Results and Settings enable this detail. Capture and public Profile or
Explore badges do not show it, and paid accounts use paid plan state instead.
The feature observes environment-provided RevenueCat and versioned
`EntitlementManager` state and never decrements a local credit counter. The Core
badge resolves neither singleton and owns no sheet. See
[Three Complimentary Pro Scans](../backend-and-data/18-complimentary-pro-scans.md).

`ConfidenceBadge` is a tappable liquid-glass capsule that shows the AI's
confidence band for the current scan. The badge first checks durable
identification decisions before falling back to the confidence-band logic:

**Identification review states** (take precedence over confidence bands):

| State          | Label       | Color | Icon                    | Trigger                               |
| -------------- | ----------- | ----- | ----------------------- | ------------------------------------- |
| User override  | "Confirmed" | Green | `checkmark.circle.fill` | `userIdentificationOverride != nil`   |
| User confirmed | "Confirmed" | Green | `checkmark.circle.fill` | `userConfirmedIdentification == true` |

**Confidence display bands** (when no review state is set — resolved from the
saved execution profile by `InferenceConfidencePolicy.displayBands`):

**Gemini 2.5 Flash (Ordinary Naturebook Tier)**

“Ordinary” is the app plan tier. The production provider request still uses the
approved paid Gemini project; it is not a statement that Google processing is on
unpaid-Service terms.

| Band label     | Color  | Score range |
| -------------- | ------ | ----------- |
| Strong match   | Green  | ≥ 95%       |
| Possible match | Orange | 75% – <95%  |
| Weak match     | Gray   | Below 75%   |

**Gemini 2.5 Pro (Premium Tier)**

| Band label     | Color  | Score range |
| -------------- | ------ | ----------- |
| Strong match   | Green  | ≥ 85%       |
| Possible match | Orange | 65% – <85%  |
| Weak match     | Gray   | Below 65%   |

**OpenAI photo (`openai_photo_v1`, every plan tier)**

| Band label     | Color  | Model score range |
| -------------- | ------ | ----------------- |
| Strong match   | Green  | ≥ 95%             |
| Possible match | Orange | 60% – <95%        |
| Weak match     | Gray   | Below 60%         |

OpenAI thresholds apply only to the exact recognized V2 production profile,
including the original `openai_identify_vision_v1` and revised
`openai_identify_vision_observed_traits_v1` prompts with the same schema and
remaining settings. Saved results retain their original prompt. Older apps
without the revised-prompt reader show Needs review for new results. After the
existing additive backend/migration prerequisites, distribute the reader before
deploying this prompt revision. These thresholds use the structured-output
contract's morphology anchors and describe model estimates, not measured
probabilities of correct identification. The sheet explains that limitation. The
numeric score and `openai_unqualified_v1` provenance remain unchanged. Unknown
or damaged present profiles retain Needs review; legacy records without
provenance keep their existing behavior. See the
[threshold decision](../rfcs/identification-openai-confidence-display-2026-09-28.md)
for evidence limitations and the stricter structured-schema anchor.

Display bands do not qualify OpenAI for candidate suppression, automatic
verification, score-based sharing or upgrade recommendations, rewards, or public
confidence metrics. Those consumers retain `InferenceConfidencePolicy.bands` /
`SpeciesData.identificationConfidenceBands` and the corresponding server
qualification rules.

For Gemini, the inclusive lower edge of **Possible match** is also the
server-side automatic evidence gate for Field trip goals: `0.75` for Flash and
`0.65` for Pro. An unreviewed **Weak match** remains pending and does not
advance an outing or Event until the user confirms the identification or a
confirmed correction/community resolution supplies stronger evidence. See the
[canonical Field Trip policy](25-field-trips.md#identification-evidence-policy).

The badge renders for override/confirmed states even when `confidenceScore == 0`
(historical scans where confidence is unavailable).

`ConfidenceSpectrum` renders a vertical list of `SpectrumNode` items using the
same `InferenceConfidencePolicy.displayBands` as the badge. Classification uses
the raw score; the percentage header rounds it for display.

`ConfidenceExplanationSheet` opens as a bottom sheet from the badge tap. It
contains `ConfidenceHeader`, `ConfidenceSpectrum`, `ModelInfoSection`,
`AIMistakesBanner`, and `ProTips` (which conditionally shows a location
permission prompt when GPS access is not granted). `ModelInfoSection` appears at
the start of the recognized confidence spectrum. Gemini retains its Naturebook
AI branding, Flash/Pro chip and existing tier explanation. OpenAI shows
Naturebook AI with model-estimate guidance and no Flash/Pro chip or plan-based
accuracy claim, because its exact photo profile is the same across plans. The
sheet reads stored candidates for the alternatives-exhausted Review again path
and `CandidateReviewVisibilityPolicy.visibleCandidates(for:)` for normal
candidate display. Review-state cards rendered at the top of the sheet (mutually
exclusive, evaluated in order):

Actions that leave Confidence explanation are
`ConfidenceExplanationDismissalAction` values. Nested candidate mutations may
complete after the candidate modal's own `onDismiss` while the explanation
remains visible; Community and refinement actions are staged through the outer
sheet and executed by `ConfidenceBadge` only after its `onDismiss` and a fresh
engine scan/generation check. No sibling presentation is mounted during UIKit
teardown.

| Priority | Condition                             | View                        | Action                                                                                                                 |
| -------- | ------------------------------------- | --------------------------- | ---------------------------------------------------------------------------------------------------------------------- |
| 1        | `alternativesExhausted == true`       | `AllCandidatesReviewedView` | Review again → `CandidateSwipeModal`; Ask the community → Community request sheet; Reset → `resetIdentificationReview` |
| 2        | `userIdentificationOverride != nil`   | `OverriddenView`            | Undo → `resetIdentificationReview`                                                                                     |
| 3        | `userConfirmedIdentification == true` | `ConfirmedView`             | Undo → `resetIdentificationReview`                                                                                     |

When none of the above conditions are met, no review card is rendered and the
full confidence explanation is shown unobstructed.

`blur_score` is populated from live inference only (`SpeciesData.blurScore` maps
to `EdgeResponse.blur_score`). It is `nil` for scans loaded from the local
SwiftData library since it is not persisted to `LocalScanRecord`.

---

## Reference Image and Wikipedia Hydration

Extended ecological media data is loaded in three passes:

1. **Cached with the inference response** (live scans): the post-Gemini
   dictionary RPC includes an already-cached primary species row, so existing
   `wikipedia_overview`, `wikipedia_url`, and reference imagery can populate
   immediately. A cache miss is not added to the already-validated live
   response; primary Wikipedia/GBIF resolution may run during the required scan
   persistence finalization, while group-tag and candidate enrichment remain
   optional `EdgeRuntime.waitUntil` work.
2. **Retroactive Wikipedia hydration** (eligible resolved non-Human live scans
   where Wikipedia was missing, and equivalent historical scans):
   `InferenceSpeciesHydrationCoordinator.hydrateWikipedia` asks the injected
   `SpeciesReferenceHydrationService` to issue a `GET` to
   `en.wikipedia.org/api/rest_v1/page/mobile-sections/<scientific_name>` with an
   8-second timeout. The service's private wire decoder finds the first section
   whose `title` case-insensitively equals `"Description"` and strips its HTML
   off the main actor. If no Description section exists, the service still
   returns valid page/image metadata for thumbnail recovery, but Inference
   applies none of that Wikipedia state. On a usable overview the coordinator
   rechecks presentation identity through the species-presentation callback and
   publishes `speciesData.wikipediaOverview` (the stripped description body),
   `speciesData.wikipediaUrl` (constructed from `lead.normalizedtitle`), and
   `speciesData.referenceImageUrl` (`lead.originalimage.source`) in a single
   full-value replacement on `@MainActor`.
3. **Dynamic GBIF Native Hydration**: When the species' `gbif_taxon_key` is
   available (either instantly on a Cache Hit, or returned seconds later by the
   `enrich-scan` API), the iOS client calls
   `InferenceSpeciesHydrationCoordinator.hydrateGBIF`. The same injected service
   queries `api.gbif.org/v1/occurrence/search`, selects the first still image
   from each of at most four occurrences off the main actor, and returns only
   URL strings. The coordinator then applies identity and URL policy, publishes
   the bounded carousel state through the species-presentation callback, and
   emits an immutable reference snapshot through the bridge's bounded write
   owner; the live `InferenceHydrationPersistenceService` performs the admitted
   local mutation.

The registered live hydration task revalidates its exact
scan/species/presentation/review identity on its first actor turn, before it can
publish a reference loader or start either provider. Deferred cleanup checks the
same identity and changes only a still-loading state, so replacing a
presentation between task registration and execution cannot create or clear the
newer presentation's loader.

For historical Insights, `InferenceHistoricalHydrationCoordinator` owns the
registered sequence around those shared species operations: deferred projection
decoding, displayed-override refresh, concurrent Wikipedia and enrichment, then
GBIF after enrichment has supplied the final taxon key.
`InferenceHistoricalLoadCoordinator` publishes the initial historical projection
synchronously and registers that follow-up;
`InferenceSpeciesPresentationCoordinator` supplies the observable and bounded-
write callbacks. The historical-hydration coordinator revalidates exact
presentation identity before each post-suspension publication and changes its
own still-current reference loader to empty when Wikipedia and GBIF yield no
usable image; stale same-scan cleanup cannot overwrite a newer presentation.

Hydration may append a URL that also exists in the scan's own media timeline.
Callers must expose hydrated references through
`InsightSheetViewModel.activeMedia` rather than reading
`speciesData.referenceImageUrl` directly; the view-model boundary applies
suppression, current-scan deduplication, and empty-state normalization before
either carousel is built.

---

## Scan milestone notification

After a foreground or background scan reaches a final saved scan ID,
`ScanMilestoneCoordinator` checks the global dictionary contribution flag, not
the local "new to me" flag:

```swift
if data.isNewToMerianDictionary && data.isBiological
    && lowerName != "not applicable" && lowerName != "unknown subject" && lowerName != "inanimate object" {
    includesNewToNaturebook = true
}
```

The coordinator waits for the existing remote-persistence/progress attempt,
collects newly unlocked achievements without presenting them immediately, and
atomically enqueues standard Field trips, Seasonal Challenges, achievements,
then **New to Naturebook**. The final scan ID deduplicates foreground and
background completion races. Progress failure or an empty match result does not
suppress the achievement/dictionary milestones; it only delays them until the
attempt has finished.

The old local `CelebrationBanner` pill is removed. The shared
`MilestoneToastBanner` appears at the bottom of the app with the same queue,
haptics, horizontal/vertical swipe dismissal, close button, 3.5-second timeout,
and VoiceOver announcement. Tapping the `New to Naturebook` body dismisses the
banner because the user is already viewing the scan Insight; achievement taps
open achievement detail, and Field trip taps route to the credited outing goal
or challenge.

VoiceOver users continue to receive the Insight accessibility announcement,
including a hazard-specific warning (venomous / allergenic / irritant / toxic)
when `hazardType != "none"`.

---

## Scroll-Aware Toolbar

`InsightSheetView` tracks whether the common name has scrolled past the viewport
boundary to seamlessly morph the species name into the `TopToolbar`'s
`.principal` display. Tracking an element's `maxY` inside a stretchy header
`ScrollView` creates cyclical layout resolution hazards if `PreferenceKey`
architectures are used (which inherently force sequential multi-pass frame
layouts).

**Asynchronous Geometry Telemetry**: To permanently eradicate the _"Bound
preference tried to update multiple times per frame"_ runtime warning,
`InsightHeader` abandons the `PreferenceKey` system entirely. It embeds a
passive `Color.clear.onChange(of: geo.maxY, initial: true)` hook directly within
its `GeometryReader`. This intercepts the positional coordinate strictly
post-layout and transmits it instantly to `viewModel.evaluateScrollOffset` via
an injected callback (`onScrollOffsetChange`), cleanly decoupling the telemetry
from SwiftUI's layout-invalidation phase lock constraint.

**Dynamic Form Controls**: `TopToolbar` acts as the primary global contextual
sheet. It houses a `Menu` button anchored to the trailing edge spanning four
categories natively via SwiftUI `Section` wrappers. The collection picker lives
directly below Add/Update field notes in this menu, reusing the same Favorites,
existing-collection toggles, and New Collection flow previously hosted in the
bottom toolbar:

Its leading controls retain the visible and VoiceOver labels **Close** and
**Back**, while exposing the stable automation identifiers
`InsightSheetCloseButton` and `InsightSheetBackButton`. Tests must use those
identifiers through the current `InsightSheetView` rather than a global label
query because an underlying SwiftUI presentation can remain in the accessibility
tree during a live-to-queue handoff.

1. Base Export (Download photos and videos)
2. Identification Section (Confirm species, Review alternatives, Reanalyze
   species, Ask the community)
3. Destructive Section (Delete scan) The middle tier ("Identification") is
   driven by `InsightSheetViewModel` display properties. `Confirm species` and
   `Review alternatives` both depend on `reviewAlternativeCandidates`, which is
   filtered through `CandidateReviewVisibilityPolicy`; when policy-visible
   candidates are absent, both actions are hidden. Field chat's
   explicit-identification-concern panel is the exception: it can route to
   `identificationConcernCandidates`, which uses stored scan candidates as a
   manual recovery source without changing the normal toolbar policy.
   `Reanalyze species` remains independently available through its local-record
   guard. `Ask the community` is available for biological, shareable scans with
   image media and opens the Community request sheet. Confirmed, overridden,
   exhausted, unknown, non-biological, and human-subject states suppress
   candidate actions. Reanalysis remains independently available when its source
   record survives; unresolved and Human subjects also suppress Community and
   Explore publication.

---

## Collection Management

Users can add or remove the current scan from any `ScanCollection`:

```swift
func toggleScanInCollection(
    _ collection: ScanCollection,
    modelContext: ModelContext,
    expectedScanId: String?,
    expectedGeneration: UInt64?
) {
    // revalidates the presented record ID and generation
    // toggles record.collections membership
    // saves or rolls back the ModelContext
    // invokes the injected collection-sync and feedback effects after save
}
```

"New Collection" is handled by the `newCollectionAlert` view modifier attached
to `InsightSheetView`. It creates a `ScanCollection` in SwiftData with a UUID
immediately, saves locally, and then schedules cloud sync through the shared
`CollectionActionAlertModifier` and its `CollectionMutationService`. The
service's live dependency delegates to `OfflineQueueManager`'s shared collection
drain; the view and modifier do not resolve that manager directly. The alert
captures the exact local record ID and presentation generation when it opens and
passes that immutable record ID into the modifier. The modifier revalidates
`canCreate` before inserting or attaching anything, so even an alert action
racing dismissal cannot mutate an obsolete presentation.

---

## Deletion

`eradicateCurrentScan` delegates to
`ScanRepository.shared.eradicateScan(record:modelContext:)`, which follows the
transactional deletion protocol:

1. Tombstones any in-flight upload via `softDeleteQueuedScan`
2. Inserts `PendingCloudDeletionTask` + deletes `LocalScanRecord` atomically,
   then calls `modelContext.save()` (DB commit first)
3. Purges local image files via `FileIOActor` only after save succeeds
4. Immediately attempts cloud deletion via `syncPendingDeletions()`

After deletion is accepted, the view invokes the same session-aware dismissal
path used by close, back, and queued deletion. The view model owns no SwiftUI
presentation action, and pending scan-bound work is invalidated before the sheet
or embedded route closes.

Local acceptance is not proof of cloud erasure. If the server refuses legacy
deletion of an observation with retained history, the local sync queue keeps a
durable held task; the Insight may already have closed and removed its local
record. Normal builds have no history restoration or held-task resolution UI.
The prepared history sheet below does not recover legacy deletion holds. See the
[compatibility status](../backend-and-data/01-offline-sync-pipeline.md#reanalysis-history-compatibility-status--october-2-2026)
for the remaining activation requirements.

---

## Share & Export

`InsightSheetViewModel+MediaExport` maps the current immutable scan/media
snapshot into requests for the Core `MediaExportService`. Save and share
preparation each have a retained task plus operation UUID and must still own the
scan ID, sheet generation, and presentation session before committing UI state.
The service handles two export paths:

- **Save to Photos**: `MediaSaveRequest` carries live capture data, valid
  historic local or approved cloud image/video sources, and the existing
  approved reference-photo URL. The private service actor saves images through
  `PhotoLibraryManager.saveImageManual`, while retained playback clips use the
  file-backed `.video` resource path. Cloud URLs require HTTPS and the exact
  `media.merian.app` host. The ephemeral, cookie-free export session refuses a
  redirect away from that host before following it and revalidates the final
  response URL. Completion returns separate photo and video counts so alerts and
  batch toasts describe what was actually saved. See
  [Camera Roll and Captured-Media Export](./27-camera-roll-media-export.md) for
  URL approval, temporary-file ownership, and failure semantics.
- **Share Sheet**: `DiscoveryShareRequest` exports the captured image (live or
  historic), original audio recordings, and playback video files. Reference
  photos are not substituted for captured media. Its summary includes common and
  scientific names, scan date, finite AI confidence, and AI reasoning, but
  excludes structured location, owner IDs, private notes, and raw Describe
  context. Description-only scans intentionally share the summary alone. Core
  keeps local and remote preview decoding file-backed where possible,
  downsamples the selected image to at most 2,048 px, and returns a Sendable
  payload. The injected Shell adapter converts it to UIKit values and delegates
  to `Core/UI/Services/ShareSheetPresenter`; that shared presenter performs the
  main-actor activity-controller presentation and delivers dismissal on the main
  actor only after the task fences pass. Audio/video export copies retain their
  supported extensions and remain alive through the share sheet; releasing the
  last payload/activity owner removes only the temporary copy. Missing expected
  media reports a retry error instead of silently presenting a text-only share.
  AirDrop can deliver media files and a separate text summary; Messages, Mail,
  Notes, Save to Files, and third-party apps decide how to display the supplied
  media and text. No Explore publication or private-link creation occurs.

Scans batch export uses the same request and service types, so URL approval,
attachment preparation and failure behavior remain consistent between Library
and Insight. Batch summaries and recordings are numbered by discovery. Its
retained share images use the lower 1,024 px bound under the existing
20-selection cap. Before release, verify image-only, audio-only, video,
mixed-media, description-only, and multi-scan exports on a physical iPhone,
including AirDrop to a Mac, Messages, Mail, Notes, and Save to Files. Verify
unavailable media, cancellation, and switching scans during preparation as well
as successful attachment delivery. The separate Messages extension still sends
its established photo cards; it is distinct from the system share sheet's
Messages destination.

## Identification rejection menu action

The Undo actions in this section reverse review decisions. They do not restore a
previous completed AI analysis. Reanalysis still follows the native replacement
workflow in normal builds. A separately injected history sheet is prepared below
but remains disabled for normal access. The agreed activation behavior is to
append every completed analysis within one scan, preserve the existing
selection, and restore only through an explicit revision-checked selection. See
the
[implementation status](../rfcs/reversible-reanalysis-and-identification-history-2026-10-02.md#implementation-progress)
and
[offline compatibility requirements](../backend-and-data/01-offline-sync-pipeline.md#reanalysis-history-compatibility-status--october-2-2026).

**Mark as incorrect** is the last action in the scan menu’s Identification
section and appears below Ask the community in the confidence sheet’s button
stack. Both actions are red and show a confirmation alert with a destructive
Mark as incorrect action and Cancel before saving. Confirmation calls the
retained `InferenceEngine.markIdentificationIncorrect` workflow for the captured
scan. Already rejected, pending, and ineligible identifications do not offer the
action. The original identification names, reasoning, and reference content
remain visible. The confidence badge turns red and reads **Incorrect**, and the
confidence sheet heading reflects that state. A red **Marked as incorrect** card
above the candidates mirrors the Match confirmed layout, with an inline **Undo**
action.

Saved review decisions and queued operations remain intact. A presentation-only
copy restores the original AI result and confidence without restoring species
authority, statistics, or Field Trip credit. Background review sync continues.

When an identification is marked incorrect, candidate cards and the end of the
candidate swipe deck hide the green original-identification confirmation slider.
Alternative candidate selection remains available.

After a rejection is saved locally, a brief **Marked as incorrect** toast offers
**Undo**. The menu offers **Undo incorrect** while the original rejection
remains reversible. The confidence sheet offers **Undo** in the incorrect-state
card; the completed candidate-review screen retains its neutral gray Undo
button. Undo needs no confirmation, restores the confidence presentation and
candidate confirmation controls, and does not confirm the species. It uses the
durable review queue, including when the rejection has not yet synced.
Reanalysis proposals awaiting acceptance and conflicts do not offer rejection
Undo.

After Undo, **Mark as incorrect** is available immediately, including while Undo
is waiting to sync. Repeated rejection and Undo operations remain ordered in the
durable queue.

The exhausted candidate-review screen offers **Mark as incorrect** last in its
action stack as a red slide-to-confirm control. Completing the slide saves the
mark directly, without an additional dialog, and shows the immediate Undo toast.
A reversible rejection replaces that action with **Undo incorrect**. The
completion screen scrolls when its content exceeds the available height.

**Review alternatives** remains in the scan menu after all candidates have been
reviewed. It reopens the stored candidate list without clearing saved completion
state or resurfacing the inline candidate card.

The confidence sheet omits its subheading for confirmed, overridden, and
incorrect identifications because their review-state cards provide the
explanation. Unreviewed scans retain the standard confidence subheading.

In the confidence sheet, the incorrect-state card replaces the standalone gray
Undo button. Menu and completed candidate-review Undo actions remain available.

## Prepared identification history sheet

**Source capability: enabled in validated normal-OAuth Release and
HistoryTesting builds; deployment and device qualification remain separate.**
`InsightShellDependencies.historyAccess` defaults to nil until the App root
installs the prepared, account-bound bundle. Default Debug remains inert unless
a synthetic UI-test fixture is explicitly injected. Installing the bundle does
not activate server gates or start enrollment.

When explicitly injected, **Identification history** appears for a saved local
scan without requiring two locally cached versions. Opening validates the
existing enrolled, owned, live observation session. From Identification, an
opening failure stays visible in a History unavailable destination with Retry,
Back and Close, rather than a toast beneath the sheet. Retry reuses the same
guarded opener. An eligible older scan is imported on demand with its saved
identification preserved as the first entry and an explicit imported origin;
unrecorded prior analyses are not reconstructed. The bounded page load refreshes
the available versions, including a single current result. A partial cache does
not hide the route needed to load History, and no cascade relationship is
enumerated. The menu opens a large native sheet in the existing
`InsightShellPresentation` slot, bound to the scan and its presentation
generation.

- History renders cards with the current identification expanded first and the
  remaining page in newest-first server ordinal order. Earlier identifications
  replaces the 20-entry window; Newest returns to its beginning. A current
  version outside that window is fetched and context-checked separately, adding
  at most one pinned row without changing the paging cursor. A partial cache is
  never presented as complete history.
- Older cards stay compact and expose actions in their menus. Opening a menu
  does not select or review anything. Choosing an action obtains that exact
  version's existing detail/review capability before invoking the existing
  owner. Current review controls use slides and are not duplicated as
  Correct/Incorrect menu actions. Older cards expose those menu actions, which
  affect only that version. Card actions use the native menu, with Correct and
  Incorrect as paired quick actions carrying green and red symbols. Correct is
  disabled when the result saved no species to confirm, and Ask the community is
  disabled when its format cannot be shared; neither silently does nothing.
  Existing name/candidate and community-consent forms remain auxiliary forms,
  not a full identification-preview destination. Unknown completion dates are
  omitted rather than replaced by import time.
- Visible cards request their exact version's first immutable picture: a photo,
  or a clip's first frame. Dated photo results use the existing
  account/deletion-fenced private-photo resolver; later formats use the
  digest-bound history-media loader. Reads and off-main decoding are serialized;
  the cache retains at most 21 images downsampled to 192 pixels. Each row is
  attempted once per page generation, and page/revision changes or dismissal
  cancel and clear the cache. Missing media uses neutral placeholders, never
  another identification's cover or a species reference image. Download and
  per-version deletion remain separate roadmap work.
- When a prepared assembler explicitly injects the historical reanalysis route,
  a source-qualified preview exposes **Reanalyze from this identification**.
  This preserves the exact historical source even when another result is
  current. It opens evidence review; it does not submit inference or change
  selection. Pending selection, missing source or stale context removes this
  capability. History read/restore and this preparation do not require inference
  consent; durable admission checks current consent later. Shell consumes the
  staged handoff only after nested sheet dismissal, checking parent
  presentation, account generation, observation context and immutable source
  again. Root routing owns the later Insight-to-Capture transition. No ordinary
  access gate is enabled by this prepared integration.
- **Use this identification** stages a durable conditional selection before
  dispatch. The current scan remains unchanged until current server authority
  and the operation outcome are admitted together. Choosing a result does not
  confirm it, clear rejection, publish it or issue Field Trip credit.
- A successful current receipt exposes **Undo identification change** for 15
  seconds as an Undo button in the History toolbar, which otherwise has only
  Back. Pull to refresh reloads the page; a Refresh button appears beside a
  message that needs it or an empty page. Undo is another conditional selection,
  tied to that receipt and its revision. A newer choice or authority revision
  invalidates it. Durable conflicts refresh current state and require a fresh
  preview; they never silently rebase the choice.
- An ambiguous failure keeps the exact pending operation and shows Retry.
  Dismissing the sheet clears private presentation values but preserves that
  operation. Opening the sheet again can retry it. Ordinary scheduling remains
  disabled.

A separate prepared `ObservationReanalysisOperationStatus` read projects local
submitted work for one owner and observation in bounded child-ID pages. It keeps
consent, unavailable evidence, reconciliation, retry-limit and terminal failure
states distinct, without returning private job payloads. Reading status never
retries or discards work and does not require inference consent. Its local
processing phase makes no claim about provider execution. Completed results
belong to history; a cleanup receipt alone never means completion. A separate
prepared **Reanalysis status** menu and native sheet use this reader, including
when history contains only one completed result. History also remains reachable
with a single result or a partial local cache. Status offers refresh and bounded
paging, without retry, discard or inference actions. An empty page with a
continuation keeps its More requests action so omitted corruption cannot hide
later valid work. Account, parent and presentation changes clear the sheet;
delayed reads cannot restore its private state. Phase-only rows contain no
source photos or provider claims. Explicit remediation remains separate, and
ordinary status access is nil.

An acknowledged selection or authority revision invalidates the existing rows,
preview and photo, including titles derived from community review. A delayed
page or preview cannot reinstall an older revision. Restore/Undo refreshes the
newest bounded page after acknowledgment; if that read fails, the acknowledged
choice and eligible Undo remain valid while the user can refresh the entries.
The parent Insight receives acknowledgement only after the History command has
released its busy/task ownership. Review receipt delivery requests a fresh
bounded list automatically, including when revision validation has already
invalidated the review preview. Negative terminal receipts also require fresh
rows and a new preview; refreshing never repeats a review or changes selection.
Back is disabled during a pending operation's active dispatch; Done remains the
explicit dismissal/cancellation path.

Opening or paging requires a server-ordered page. This slice does not provide a
complete offline history index. An already-loaded entry may fall back to its
validated cached preview during a transport outage, and an eligible selection
can be staged pending reconnection. Missing or stale authority/display cannot be
restored. The sheet retains one page, at most one extra current row, one detail
and one downsampled private photo (maximum 1,280 pixels on its longest side).
Photo requests use the existing account/deletion-fenced, hash-verified resolver,
never persisted URLs. Late or superseded image results cannot replace the
requested preview.

The sheet retains only identity and the read-only Auth session generation, never
a long-lived account-work lease. An idle/background sheet cannot block sign-out
while Auth drains in-flight work. Individual Core operations retain their own
leases. Account/presentation changes, library change events and foreground
return invalidate or revalidate the presentation. Each operation rechecks
persisted ownership and deletion before and after suspension. Undo uses one
deadline task; the sheet does not poll SwiftData while idle. The parent Insight
reloads only after its acknowledged selection or authority revision changes, not
after harmless pagination or preview. History lives in
`Features/Insights/History`; its Core persistence owner is
`Core/Data/AnalysisHistory`. See the
[local ownership map](../../apps/ios/Merian/Features/Insights/History/README.md)
and
[activation hold](../backend-and-data/06-supabase-deployment-runbook.md#observation-analysis-history-activation-hold).

### Prepared account composition

The inert App-owned `PreparedHistoryReanalysisComposition` binds History,
Reanalysis status and protected Capture to one supplied cloud/auth context.
Availability, sheet sessions, private-photo resolution, editor loading and
original-photo preparation use that context. Same-owner return after an account
generation change cannot revive an earlier sheet or route handoff. Construction
performs no I/O or queue work. Exact submitted-child and erasure callbacks use
the AppDI queue's existing owners.

Ordinary live access remains nil. This composition neither enrolls a scan nor
changes selection, and read-only History/status does not require inference
consent. Explicit enrollment admission and activation qualification remain
separate work.

The prepared saved-result entry reuses the existing **Reanalyze species** menu
action. When injected, it takes precedence over legacy refinement and supplies
its own unlocked presentation independently of legacy Pro access. A first result
is enrolled using the correction visible at the tap, then opens the exact
imported identification; older results with no immutable photos start an empty
editor for explicit added evidence. An enrolled result freezes the selected
analysis and acknowledged revision before suspension. A changed account,
container, correction, source or presentation prevents routing. Failures do not
fall back to the replacement flow. Dismissing the caller does not cancel another
caller's shared enrollment. Ordinary access remains disabled, History still
requires more than one result, and opening History/status never enrolls or
requires inference consent.

The prepared protection applies to Reanalyze from Field Chat, incorrect-result
guidance, candidate review and the confidence explanation as well as the menu.
The request is fixed at the tap, before any child dialog closes. A nested
candidate/confidence handoff carries that same request through both dismissals.
Changing the displayed result, closing the parent or switching accounts
invalidates the handoff; it cannot select a newer result or enter legacy
replacement. The parent remains visible on failure. All ordinary activation
gates remain disabled.

### Default-off atomic installation

The App root retains a single optional prepared bundle. Its source-controlled
qualification constant is false and prevents factory evaluation. No runtime
preference, remote flag or consent change enables this gate. The prepared root
wiring passes its exact Capture access before workspace State initialization and
supplies History/status/saved-result entry together through a feature-owned
optional environment value to all Insight hosts. Explicitly injected test
feature dependencies win. Ordinary live factories remain unchanged and all
accesses remain nil while the gate is false. This assembly does not enroll,
select, publish or start work; current account/session and presentation fences
continue to govern every explicit action.

### Legacy mutations during enrollment

Staged enrollment and acknowledged history metadata block the scan-only review
and Insight Community create/edit workflows locally. The common review owner
checks before optimistic changes, action generations, lookups or queue writes.
Community callbacks use a fresh ModelContext check even when their editor was
opened before enrollment. Missing review context, deleted or ambiguous scan
rows, or failed lookups deny the operation; async completions recheck before
presentation effects. Unenrolled legacy workflows remain available. This
protection does not substitute the selected analysis or authorize analysis-bound
review or publication.

Queued legacy writes also check inside their database transaction. An existing
legacy review job blocked by enrollment keeps its original request in a held
state without a retry deadline. A late success, failure or conflict-recovery
response cannot overwrite history authority. Backend generation locks remain the
final authority for an enrollment race during network execution.

### Prepared historical-result review

The gated history preview now has explicitly injected analysis-bound review
controls. Confirmation names the immutable primary result or an explicitly
entered, validated species name. Mark incorrect and Undo apply only to the
previewed result; neither selects it. Undo requires its completed applied Reject
receipt and exact current rejection association.

The button callback captures one immutable request and durably stages it before
any asynchronous delivery. An uncertain local save retains that request for an
exact retry, even if a status read returns nothing. Pending and held reviews are
shown distinctly; held work is not automatically restarted. A terminal conflict
or unverified name requires a fresh preview without silently updating the old
request's revisions.

A queue pass-exit generation and foreground entry trigger scoped local status
reads, without idle polling or an idle account lease. Closing, backing out,
paging, account changes and acknowledged revision changes invalidate nested
review controls. Fresh unfinished-review checks block restoration, selection
Undo and reanalysis. All ordinary access and activation gates remain disabled;
prepared community consent is described below, with operational qualification
still pending.

### Prepared selected-result review baseline

The default-off App composition also prepares an owner-bound selected-result
review capability using the existing history Session. Its toolbar snapshot
records the exact selected analysis and revision only after loading the saved
parent into the presentation. Metadata refreshes and collection edits cannot
adopt a newer identification while an older result remains visible. Opening the
capability requires that frozen baseline and its immutable review ticket still
match fresh local authority, with no pending selection. It neither enrolls nor
dispatches review and holds no idle Auth lease. Ordinary Release composition
remains disabled; the local HistoryTesting configuration enables this capability
with normal OAuth for the current simulator qualification.

The selected-result adapter passes the typed observation UUID to the shared
History Session in canonical lowercase form. Session review reads and admission
retain strict identifier validation. Opening a valid menu must complete the real
pending-review and Undo-eligibility reads; merely constructing its ticket is not
sufficient evidence that review is usable.

The retained selected-review host binds during presentation lifecycle rather
than view rendering. Its bind and delivery-refresh callbacks schedule
short-lived MainActor tasks owned by that presentation, because SwiftUI
callbacks can inherit a cancelled task. Rebinding, closing or invalidating
cancels queued reads; refresh coalesces against the exact key, token and model.
The task releases its ownership before synchronous binding or receipt
retirement. Persistence cancellation and account checks remain unchanged. A
successful idle status refresh clears a stale read-error message; pending, held,
terminal and uncertain-save messages remain bound to their existing request
state. Protected toolbar actions use its immutable ticket and primary scientific
name; the actual tap synchronously persists one request before waking delivery.
Retry saving review retains the same operation after an uncertain local save.
Delayed confirmation callbacks carry a binding token, so closing and reopening
even the same scan cannot authorize an old action.

The confidence badge consumes that same ticket's protected confirmation state,
so an acknowledged primary confirmation or named correction displays
**Confirmed** even when legacy display flags are intentionally absent. Pending
review attention, rejection and awaiting-acceptance presentation retain their
existing priority. The badge does not infer Undo permission: the receipt lookup,
current ticket and retained action still establish eligibility independently.

When the immutable primary does not permit direct species confirmation but
allows an explicit name, that same menu action reads **Confirm species name**
and opens `SelectedAnalysisNameConfirmationSheet`. Opening and typing create no
review operation. The final tap validates the bounded name and original host,
owner, displayed authority and both presentation generations, then persists
synchronously through the retained review model. A busy or dismissing shell
cannot install a new form. Dismissal clears only the name form; an uncertain
saved request remains in the parent host for exact retry. A stale dismissal
cannot clear a newer form. No legacy taxonomy override or fresh ticket is used.

The prepared selected-result **Review alternatives** menu and History preview
open a retained candidate review bound to that exact displayed ticket. Each
choice retains its original immutable array ordinal and scientific name;
duplicate names remain distinct. The final button or right-swipe stages the
candidate synchronously before animation or dismissal. Local skipping and deck
restart do not reject or exhaust an analysis. Closing the deck leaves an
uncertain review request with its parent owner for exact retry.

The candidate card uses saved provenance for confidence qualification and the
exact historical photo loader for original evidence. Unavailable originals show
an unavailable state, never a current-parent substitute. Species-reference
imagery remains separately injected. The alternatives card design is unchanged.
Biological and Confidence controls carry the same frozen choices and a
`CandidateReviewTicket`. The actual tap prepares the retained model before the
Confidence sheet dismisses; only the matching current, idle root can consume
that one-use ticket. Cancellation closes only its deck, preserving any durable
review. Both local and engine presentation generations are checked. A legacy
Chat alternatives callback rechecks enrollment after dismissal and is dropped if
legacy mutation is no longer permitted; it never constructs a replacement
history ticket. History owns its nested candidate presentation above the dynamic
list section; opening or closing that child does not end the parent review
session. Actual shell dismissal and account/scope loss still retire the session.
Protected candidate cards allow vertical scrolling alongside horizontal review;
the alternatives card layout remains unchanged. Ordinary access and activation
gates stay disabled.

Queue pass completion refreshes owner-bound receipt status. Applied completion
refreshes the reconciled parent once; it never projects a child directly. A
conflict or unsuccessful verification retires the old controls and requires an
explicit fresh presentation. Scope loss or dismissal clears private presentation
state without canceling durable delivery. There is no idle polling or Auth
lease.

Fresh enrollment protection takes precedence even for a staged intent, missing
protected access, or a failed local lookup. Protected scans withhold older
candidate, override, reset and Confidence review controls; callbacks already
queued by those surfaces recheck protection before mutation. Ordinary unenrolled
scans retain their legacy review flow. Protected reanalysis in the Confidence
footer keeps its separate exact-source handoff. All activation gates remain
false; prepared community consent is described below, and integrated operational
qualification remains open.

## Prepared community photo consent

With explicit prepared History access, **Ask the community** checks for an
existing request before showing **Choose photos to share**. An existing local
request and a remote request are displayed separately; neither can be replaced
from this screen. Uncertain reads keep new sharing blocked. The descriptive
preflight must still match the displayed historical identification and its
review revisions.

The chooser starts with no selection and lists every immutable candidate. Users
explicitly select one to six photos, in the order they want to share, and can
preview one downsampled saved photo at a time. Final confirmation submits
exactly that ordered selection, without private notes. The selected
identification does not change. Existing AI rejection does not itself prohibit
community help; backend preflight remains authoritative for eligibility.

A save failure retains the exact choice and operation UUID at the parent Insight
scope. Closing and reopening History, switching historical entries or refreshing
authority cannot create a replacement while that choice is held. Retry saves the
same request. Actual parent teardown or account/container change clears private
presentation state; persisted operations continue under their existing owner
fences. A committed save followed by an error is recovered as the original
durable operation, never interpreted as permission to resubmit with another
identity.

Status uses local receipt refresh after actual delivery passes and foreground
opportunities. No idle polling or Auth lease is retained. Server admission is a
historical receipt, not a guarantee that a post is currently visible. All
ordinary access and activation gates remain disabled; dedicated consent UI
automation and integrated operational qualification remain pending.

The selected Insight screen shares this flow through its existing retained
History session. Its toolbar and biological content use the already-displayed
selected ticket. Confidence and candidate sheets capture a one-use presentation
handle at the tap before dismissing; they never reconstruct the target in a
dismissal callback. Scope, authority or selection changes invalidate the handle.
The chooser shares the parent continuation with History, so moving between the
two entry points cannot replace an uncertain sharing choice. Protected scans
with unavailable access do not fall back to legacy publication. The shell admits
a chooser only when its presentation and dismissal slots are idle, so an earlier
sheet's delayed dismissal cannot close a newer chooser.

The Debug-only photo-consent UI scenario uses real enrolled V2 storage and the
production prepare/stage path with strict synthetic external boundaries. It
checks empty-selection admission, explicit photo order, private preview and
existing-request occupancy after reopening from selected Insight and a different
History result. Its local wake checks the durable request and unchanged
selection; it never calls a provider or enables rollout. Execution evidence is
recorded separately from this fixture contract.

### Legacy reanalysis admission fence

Legacy refinement routes check fresh enrollment protection before Capture
staging or the Pro paywall. A staged enrollment intent, acknowledged history,
damaged intent, missing record or unavailable context denies the route. The
independent historical route still requires its exact protected access. Insight
toolbar, chat, biological/candidate and confidence actions withhold legacy
reanalysis when protected access is absent and repeat the fence at delayed
handoffs. The content action checks again before feedback or navigation.
Ordinary unenrolled scans retain legacy behavior; protected failure never
authorizes replacement.

Already-open legacy drafts repeat enrollment checks before admission preview and
after its suspension, before enqueue. A denial preserves the draft and its
original target. Completed legacy results also check fresh protection before
copying source tags, collections or notes; the existing deletion fence remains
independent. This does not cancel or refund an already dispatched legacy child,
and legacy requests do not carry a server-verifiable parent association.

### Prepared protected Field Chat presentation

The app currently opens the ordinary Field Chat for every scan, including scans
with identification history; the server supplies the selected identification.
The immutable presentation below is prepared but not installed, because its
server execution is closed. `usesProtectedChat` selects it only when
`protectedChatAccess` is installed, which must ship before that cutover. Asking
to review alternatives from chat opens the history candidate review for scans
with history.

When installed, enrolled scans use a dedicated presentation, with the
identification actually displayed at entry. Protected entry runs before legacy
Pro or chat availability caches; missing access or a stale baseline shows an
unavailable message without falling back. The initial request preserves the
displayed analysis and revisions, exact question and original IDs before any
network work.

The composer saves synchronously at the final tap. If saving is uncertain, its
parent retains the same question and IDs across sheet reopening and offers
retrying that save without sending it. Saved pending questions offer an explicit
send action; interrupted questions offer recovery of that same request. A
running attempt cannot replay until its original claim expires. Reading status,
reopening or changing connectivity never automatically sends. Completed replies
display only the original saved question and immutable assistant receipt, with
bounded pages.

Closing the sheet releases UI state without cancelling durable delivery.
Account/container/route changes invalidate presentation, and task-exit signals
refresh local state without polling. An uncertain request continues to occupy
its observation; a generic HTTP error or absent read cannot authorize a new
question in its place. Server-issued no-admission remediation remains required.
The UI is assembled only in the inert complete History bundle; rollout and
ordinary access remain disabled. A dedicated Debug UI smoke covers durable
question identity across reopening; runtime and device qualification remain
open.

## Integrated identification-history review corrections

An explicit rejection displays **Incorrect**. A legacy reanalysis replacement
awaiting acceptance displays **Review new result** and offers explicit species
acceptance without requiring alternative candidates. Pending or conflicted
review explains unavailable actions; it never presents a new proposal as a user
rejection. This preserves the legacy carry contract. Prepared history reanalysis
instead appends an unreviewed child, leaving selection and the original result's
rejection unchanged.

Protected Undo uses the same exact retained review action in the main menu and
confidence card, with presentation, owner and receipt checks. It never confirms
an identification. Completed prepared reanalysis emits a library change after
its atomic append. An idle History list and Status page refresh from their
current scoped readers; an open preview or unresolved decision is preserved,
with the list refresh deferred until it is safe. The menu reevaluates history
availability independently of presentation generation. No refresh selects the
new result or rewrites an immutable review or publication ticket.

Ordinary prepared access and activation gates remain disabled. Local and CI
verification do not replace device migration/restart, retained-memory, hosted
runtime, storage/CDN or independently scheduled erasure qualification.
