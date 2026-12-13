#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
workflow="$repo_root/.github/workflows/ios-build-and-test.yml"
project_guardrails_workflow="$repo_root/.github/workflows/ios-project-guardrails.yml"
startup_workflow="$repo_root/.github/workflows/ios-startup-safety.yml"
runtime_workflow="$repo_root/.github/workflows/ios-runtime-audit.yml"
startup_scope_detector="$repo_root/scripts/ci-detect-startup-safety-source-changes.sh"
source_membership_check="$repo_root/scripts/check-ios-project-source-membership.sh"
source_membership_test="$repo_root/scripts/test-ios-project-source-membership.sh"
event_routing_check="$repo_root/scripts/check-ios-event-routing.sh"
event_routing_test="$repo_root/scripts/test-check-ios-event-routing.sh"
critical_results_check="$repo_root/scripts/validate-ios-critical-test-results.sh"
focused_results_check="$repo_root/scripts/validate-ios-focused-test-results.sh"
failure_diagnostics_extractor="$repo_root/scripts/extract-ios-test-failure-diagnostics.sh"
ui_test_source="$repo_root/apps/ios/MerianUITests/merianUITests.swift"
app_source="$repo_root/apps/ios/Merian/App/MerianApp.swift"
ui_seed_source="$repo_root/apps/ios/Merian/App/UITesting/UITestSeedCoordinator.swift"
test_execution_source="$repo_root/apps/ios/Merian/Configuration/TestExecutionCoordinator.swift"
environment_context_source="$repo_root/apps/ios/Merian/Core/Hardware/EnvironmentContextManager.swift"
environment_location_controller_source="$repo_root/apps/ios/Merian/Core/Hardware/EnvironmentContext/Services/EnvironmentLocationController.swift"
environment_location_policy_source="$repo_root/apps/ios/Merian/Core/Hardware/EnvironmentContext/Policies/EnvironmentLocationPolicy.swift"
analyzing_content_source="$repo_root/apps/ios/Merian/Features/Insights/Content/Views/AnalyzingContentView.swift"
scanning_experience_source="$repo_root/apps/ios/Merian/Features/Insights/Content/Components/Scanning/ScanningExperienceView.swift"
confidence_badge_source="$repo_root/apps/ios/Merian/Features/Insights/IdentificationReview/Confidence/Views/ConfidenceBadge.swift"
queued_content_source="$repo_root/apps/ios/Merian/Features/Insights/Content/Views/QueuedContentView.swift"
queued_dependencies_source="$repo_root/apps/ios/Merian/Features/Insights/Content/Services/QueuedContentDependencies.swift"
queued_scanning_presentation_source="$repo_root/apps/ios/Merian/Features/Insights/Content/Models/QueuedScanningPresentation.swift"
insight_sheet_lifecycle_source="$repo_root/apps/ios/Merian/Features/Insights/Shell/Views/InsightSheetView+Lifecycle.swift"
insight_records_source="$repo_root/apps/ios/Merian/Features/Insights/Shell/ViewModels/InsightSheetViewModel+Records.swift"
insight_presentation_identity_source="$repo_root/apps/ios/Merian/Features/Insights/Shell/ViewModels/InsightSheetViewModel+PresentationIdentity.swift"
audio_page_source="$repo_root/apps/ios/Merian/Core/UI/Components/MediaCarousel/AudioPlayback/AudioPlaybackCarouselPage.swift"
audio_components_source="$repo_root/apps/ios/Merian/Core/UI/Components/MediaCarousel/AudioPlayback/AudioPlaybackCarouselComponents.swift"
audio_presentation_source="$repo_root/apps/ios/Merian/Core/UI/Components/MediaCarousel/AudioPlayback/AudioPlaybackPresentation.swift"
field_chat_toolbar_source="$repo_root/apps/ios/Merian/Features/FieldChat/Components/Toolbar/FieldChatToolbarButton.swift"
top_toolbar_source="$repo_root/apps/ios/Merian/Features/Insights/Toolbars/TopToolbar/TopToolbar.swift"
insight_share_button_source="$repo_root/apps/ios/Merian/Features/Insights/Sharing/Components/InsightShareButton.swift"
scans_sheet_source="$repo_root/apps/ios/Merian/Features/Scans/Shell/Views/ScansSheetView.swift"
scans_shell_view_model_source="$repo_root/apps/ios/Merian/Features/Scans/Shell/ViewModels/ScansShellViewModel.swift"
scans_shell_data_store_source="$repo_root/apps/ios/Merian/Features/Scans/Shell/Services/ScansShellDataStore.swift"
scans_grid_source="$repo_root/apps/ios/Merian/Features/Scans/Shared/Components/Grid/ScansGrid.swift"
queued_scan_snapshot_source="$repo_root/apps/ios/Merian/Features/Scans/Shared/Models/QueuedScanSnapshot.swift"
queued_context_source="$repo_root/apps/ios/Merian/Models/QueuedScanContext.swift"
queue_state_source="$repo_root/apps/ios/Merian/Models/ScanQueueState.swift"
queue_durability_source="$repo_root/apps/ios/Merian/Core/Data/OfflineSync/OfflineQueueDurability.swift"
queue_manager_source="$repo_root/apps/ios/Merian/Core/Data/OfflineSync/OfflineQueueManager.swift"
queue_replay_source="$repo_root/apps/ios/Merian/Core/Data/OfflineSync/Services/InferenceReplay/OfflineQueueManager+InferenceReplay.swift"
queue_upload_sync_source="$repo_root/apps/ios/Merian/Core/Data/OfflineSync/Services/MediaUpload/OfflineQueueManager+UploadSync.swift"
queue_upload_dispatch_source="$repo_root/apps/ios/Merian/Core/Data/OfflineSync/Services/MediaUpload/OfflineQueueManager+UploadDispatch.swift"
queue_inference_dispatch_source="$repo_root/apps/ios/Merian/Core/Data/OfflineSync/Services/BackgroundInference/OfflineQueueManager+InferenceDispatch.swift"
queue_inference_watchdog_source="$repo_root/apps/ios/Merian/Core/Data/OfflineSync/Services/BackgroundInference/OfflineQueueManager+InferenceWatchdog.swift"
queue_inference_recovery_source="$repo_root/apps/ios/Merian/Core/Data/OfflineSync/Services/BackgroundInference/OfflineQueueManager+InferenceRecovery.swift"
queue_inference_hydration_source="$repo_root/apps/ios/Merian/Core/Data/OfflineSync/Services/BackgroundInference/OfflineQueueManager+InferenceHydration.swift"
queue_inference_reconciliation_source="$repo_root/apps/ios/Merian/Core/Data/OfflineSync/Services/BackgroundInference/OfflineQueueManager+InferenceReconciliation.swift"
queue_inference_retry_source="$repo_root/apps/ios/Merian/Core/Data/OfflineSync/Services/BackgroundInference/OfflineQueueManager+InferenceRetry.swift"
background_database_upload_lifecycle_source="$repo_root/apps/ios/Merian/Core/Data/Database/BackgroundDatabaseActor+UploadLifecycle.swift"
background_database_inference_lifecycle_source="$repo_root/apps/ios/Merian/Core/Data/Database/BackgroundDatabaseActor+InferenceLifecycle.swift"
network_client_source="$repo_root/apps/ios/Merian/Core/Network/MerianNetworkClient.swift"
pinned_network_transport_source="$repo_root/apps/ios/Merian/Core/Network/Transport/PinnedNetworkTransport.swift"
inference_endpoint_source="$repo_root/apps/ios/Merian/Core/Network/Endpoints/MerianNetworkClient+Inference.swift"
inference_engine_source="$repo_root/apps/ios/Merian/Core/AI/InferenceEngine.swift"
inference_pipeline_source="$repo_root/apps/ios/Merian/Core/AI/Inference/Pipeline/InferenceLivePipelineCoordinator.swift"
scan_admission_source="$repo_root/apps/ios/Merian/Core/Security/ScanAdmissionManager.swift"
capture_analysis_source="$repo_root/apps/ios/Merian/Features/Capture/Submission/ViewModels/CaptureWorkspaceViewModel+VisualSubmission.swift"
image_cropper_source="$repo_root/apps/ios/Merian/Core/UI/Components/ImageCropperView.swift"
capture_workspace_source="$repo_root/apps/ios/Merian/Features/Capture/Shell/Views/CaptureWorkspaceView.swift"
inference_endpoint_transport_test_source="$repo_root/apps/ios/MerianTests/Core/Network/Endpoints/InferenceEndpointTransportTests.swift"
scan_publication_transport_test_source="$repo_root/apps/ios/MerianTests/Core/Network/Endpoints/ScanPublicationEndpointTransportTests.swift"
inference_engine_test_source="$repo_root/apps/ios/MerianTests/Core/AI/InferenceEngineTests.swift"
capture_workspace_test_source="$repo_root/apps/ios/MerianTests/Features/Capture/Submission/CaptureWorkspaceSubmissionTests.swift"
ios_test_sources="$repo_root/apps/ios/MerianTests"

fail() {
  echo "error: $*" >&2
  exit 1
}

assert_contains() {
  local expected="$1"
  grep -Fq -- "$expected" "$workflow" \
    || fail "iOS build workflow is missing: $expected"
}

assert_file_contains() {
  local checked_file="$1"
  local expected="$2"
  grep -Fq -- "$expected" "$checked_file" \
    || fail "$checked_file is missing: $expected"
}

assert_file_count() {
  local checked_file="$1"
  local expected_count="$2"
  local text="$3"
  local actual_count
  actual_count="$(grep -Fc -- "$text" "$checked_file" || true)"
  [[ "$actual_count" == "$expected_count" ]] \
    || fail \
      "Expected $expected_count occurrence(s) of '$text' in $checked_file; found $actual_count."
}

assert_count() {
  local expected_count="$1"
  local text="$2"
  local actual_count
  actual_count="$(grep -Fc -- "$text" "$workflow" || true)"
  [[ "$actual_count" == "$expected_count" ]] \
    || fail "Expected $expected_count occurrence(s) of '$text'; found $actual_count."
}

assert_before() {
  local first="$1"
  local second="$2"
  local first_line
  local second_line

  first_line="$(
    grep -Fn -- "$first" "$workflow" | head -n 1 | cut -d: -f1 || true
  )"
  second_line="$(
    grep -Fn -- "$second" "$workflow" | head -n 1 | cut -d: -f1 || true
  )"
  [[ -n "$first_line" && -n "$second_line" ]] \
    || fail "Cannot verify workflow ordering for '$first' before '$second'."
  (( first_line < second_line )) \
    || fail "Workflow must place '$first' before '$second'."
}

assert_file_before() {
  local checked_file="$1"
  local first="$2"
  local second="$3"
  local first_line
  local second_line

  first_line="$(
    grep -Fn -- "$first" "$checked_file" | head -n 1 | cut -d: -f1 || true
  )"
  second_line="$(
    grep -Fn -- "$second" "$checked_file" | head -n 1 | cut -d: -f1 || true
  )"
  [[ -n "$first_line" && -n "$second_line" ]] \
    || fail "Cannot verify ordering in $checked_file for '$first' before '$second'."
  (( first_line < second_line )) \
    || fail "$checked_file must place '$first' before '$second'."
}

assert_release_seed_denylist_matches_debug_source() {
  local debug_seed_literals
  local workflow_seed_literals
  local unique_workflow_seed_literals

  debug_seed_literals="$(
    # Include focused fixture extensions as well as the original coordinator.
    # A marker accidentally placed outside DEBUG must still enter the denylist
    # and fail the archived-binary check; source placement never exempts it.
    awk -F '"' '
      {
        for (field = 2; field <= NF; field += 2) {
          if ($field ~ /^-seed[A-Za-z0-9]+$/ \
              || $field ~ /^ui_test_[A-Za-z0-9_.-]+$/) {
            print $field
          }
        }
      }
    ' "${ui_seed_source%/*}/"*.swift | LC_ALL=C sort -u
  )"
  workflow_seed_literals="$(
    awk -F '"' '
      /for forbidden_ui_seed_marker in/ {
        in_release_seed_denylist = 1
        next
      }
      in_release_seed_denylist {
        for (field = 2; field <= NF; field += 2) {
          if ($field ~ /^-seed[A-Za-z0-9]+$/ \
              || $field ~ /^ui_test_[A-Za-z0-9_.-]+$/) {
            print $field
          }
        }
        if ($0 ~ /; do$/) {
          exit
        }
      }
    ' "$workflow" | LC_ALL=C sort
  )"
  unique_workflow_seed_literals="$(
    printf '%s\n' "$workflow_seed_literals" | LC_ALL=C sort -u
  )"

  [[ -n "$debug_seed_literals" ]] \
    || fail "The Debug UI-test seed coordinator exposes no auditable literals."
  [[ -n "$workflow_seed_literals" ]] \
    || fail "The Release binary audit exposes no UI-test seed denylist."
  [[ "$workflow_seed_literals" == "$unique_workflow_seed_literals" ]] \
    || fail "The Release binary seed denylist must not contain duplicate entries."
  if [[ "$debug_seed_literals" != "$unique_workflow_seed_literals" ]]; then
    diff -u \
      <(printf '%s\n' "$debug_seed_literals") \
      <(printf '%s\n' "$unique_workflow_seed_literals") >&2 || true
    fail "The Release binary seed denylist must exactly match every Debug seed argument and deterministic ui_test_ identifier."
  fi
}

assert_action_release() {
  local action_path="$1"
  local expected_count="$2"
  local required_major="$3"
  local actual_count
  local pinned_count
  local reviewed_version_count
  local release_count

  read -r \
    actual_count \
    pinned_count \
    reviewed_version_count \
    release_count < <(
    awk \
      -v action_path="$action_path" \
      -v required_major="$required_major" '
        $1 == "uses:" {
          prefix = action_path "@"
          if (index($2, prefix) != 1) {
            next
          }

          actual_count += 1
          ref = substr($2, length(prefix) + 1)
          version = $4
          valid_ref = ref ~ /^[0-9a-f]{40}$/
          version_pattern = "^v" required_major "\\.[0-9]+\\.[0-9]+$"
          valid_version = version ~ version_pattern
          if (valid_ref) {
            pinned_count += 1
          }
          if ($3 == "#" && valid_version) {
            reviewed_version_count += 1
          }
          releases[$2 " " version] = 1
        }
        END {
          for (release in releases) {
            release_count += 1
          }
          printf "%d %d %d %d\n",
            actual_count,
            pinned_count,
            reviewed_version_count,
            release_count
        }
      ' "$workflow"
  )

  [[ "$actual_count" == "$expected_count" ]] \
    || fail \
      "Expected $expected_count occurrence(s) of '$action_path'; found $actual_count."
  [[ "$pinned_count" == "$expected_count" ]] \
    || fail \
      "Every '$action_path' use must pin a full 40-character lowercase commit SHA."
  [[ "$reviewed_version_count" == "$expected_count" ]] \
    || fail \
      "Every '$action_path' use must declare the reviewed v$required_major.x.y release comment; action-major upgrades require an explicit contract review."
  [[ "$release_count" == "1" ]] \
    || fail "Every '$action_path' use must share one reviewed release."
}

assert_actions_share_release() {
  local first_action="$1"
  local second_action="$2"
  local first_release
  local second_release

  first_release="$(
    awk -v action_path="$first_action" '
      $1 == "uses:" && index($2, action_path "@") == 1 {
        print substr($2, length(action_path) + 2), $4
      }
    ' "$workflow" | sort -u
  )"
  second_release="$(
    awk -v action_path="$second_action" '
      $1 == "uses:" && index($2, action_path "@") == 1 {
        print substr($2, length(action_path) + 2), $4
      }
    ' "$workflow" | sort -u
  )"

  [[ -n "$first_release" && "$first_release" == "$second_release" ]] \
    || fail "'$first_action' and '$second_action' must share one release."
}

assert_no_runner_context_in_job_env() {
  local checked_workflow="$1"
  if ! awk '
    /^    env:[[:space:]]*$/ {
      in_job_env = 1
      next
    }
    in_job_env && /^    [^[:space:]#]/ {
      in_job_env = 0
    }
    in_job_env && /\$\{\{[[:space:]]*runner\./ {
      exit 1
    }
  ' "$checked_workflow"; then
    fail "runner context is unavailable in jobs.<job_id>.env: $checked_workflow"
  fi
}

[[ -f "$workflow" ]] || fail "Missing iOS build workflow: $workflow"
[[ -f "$project_guardrails_workflow" ]] \
  || fail "Missing iOS project guardrails workflow: $project_guardrails_workflow"
[[ -f "$startup_workflow" ]] || fail "Missing startup workflow: $startup_workflow"
[[ -f "$source_membership_check" ]] \
  || fail "Missing generated-project source membership check: $source_membership_check"
[[ -f "$source_membership_test" ]] \
  || fail "Missing generated-project source membership test: $source_membership_test"
[[ -f "$event_routing_check" ]] \
  || fail "Missing event-routing source guardrail: $event_routing_check"
[[ -f "$event_routing_test" ]] \
  || fail "Missing event-routing guardrail tests: $event_routing_test"
[[ -f "$critical_results_check" ]] \
  || fail "Missing critical iOS test-result validator: $critical_results_check"
[[ -f "$focused_results_check" ]] \
  || fail "Missing focused iOS test-result validator: $focused_results_check"
[[ -f "$failure_diagnostics_extractor" ]] \
  || fail "Missing iOS failure-diagnostics extractor: $failure_diagnostics_extractor"
[[ -f "$ui_test_source" ]] || fail "Missing iOS UI-test source: $ui_test_source"
[[ -f "$app_source" ]] || fail "Missing iOS app source: $app_source"
[[ -f "$ui_seed_source" ]] || fail "Missing iOS UI seed source: $ui_seed_source"
[[ -f "$test_execution_source" ]] \
  || fail "Missing test-execution source: $test_execution_source"
[[ -f "$audio_page_source" ]] || fail "Missing shared audio page: $audio_page_source"
[[ -f "$audio_components_source" ]] \
  || fail "Missing shared audio components: $audio_components_source"
[[ -f "$audio_presentation_source" ]] \
  || fail "Missing shared audio presentation: $audio_presentation_source"
[[ -f "$field_chat_toolbar_source" ]] \
  || fail "Missing Field Chat toolbar source: $field_chat_toolbar_source"
[[ -f "$insight_share_button_source" ]] \
  || fail "Missing Insight share-button source: $insight_share_button_source"
[[ -f "$scans_sheet_source" ]] || fail "Missing Scans sheet source: $scans_sheet_source"
[[ -f "$scans_shell_view_model_source" ]] \
  || fail "Missing Scans shell view model: $scans_shell_view_model_source"
[[ -f "$scans_shell_data_store_source" ]] \
  || fail "Missing Scans shell data store: $scans_shell_data_store_source"
[[ -f "$scans_grid_source" ]] || fail "Missing Scans grid source: $scans_grid_source"
[[ -f "$queued_scan_snapshot_source" ]] \
  || fail "Missing queued-scan snapshot source: $queued_scan_snapshot_source"
[[ -f "$queue_state_source" ]] \
  || fail "Missing scan queue-state source: $queue_state_source"
[[ -d "$ios_test_sources" ]] || fail "Missing iOS unit-test sources: $ios_test_sources"

assert_contains "  pull_request:"
assert_contains "  merge_group:"
assert_contains "    name: Hosted iOS unit tests"
assert_count 1 'name: Prepare candidate unit-test simulator'
assert_count 1 'name: Prepare candidate shard simulator'
assert_count 2 'python3 -B scripts/discover-ios27-simulator.py --prepare-only'
assert_count 3 'ios-unit-simulator-qualification.json'
assert_before 'name: Prepare candidate unit-test simulator' 'name: Compile app, unit, and performance test targets'
assert_file_contains "$repo_root/Makefile" 'python3 -B scripts/test-prepare-ios-unit-simulator.py'
python3 -B "$repo_root/scripts/test-ios-unit-shard-workflow.py"
assert_contains 'group: ios-build-and-test-${{ github.event.pull_request.number || github.run_id }}'
assert_count 4 "runs-on: xcode-27"
assert_count 4 "/Applications/Xcode_27.0.app/Contents/Developer"
# A runner label/path alias may still resolve to a beta during rollout.
# Require the reviewed release's version and build in every macOS job.
assert_file_count "$workflow" 4 '"Xcode 27.0"'
assert_file_count "$workflow" 4 '"Build version 27A266a"'
assert_file_count "$workflow" 4 'xcode-27.0-27A266a-spm-'
for checked_workflow in "$startup_workflow" "$runtime_workflow"; do
  assert_file_contains "$checked_workflow" 'runs-on: xcode-27'
  assert_file_contains "$checked_workflow" '/Applications/Xcode_27.0.app/Contents/Developer'
  assert_file_count "$checked_workflow" 1 '"Xcode 27.0"'
  assert_file_count "$checked_workflow" 1 '"Build version 27A266a"'
done
assert_file_count "$startup_workflow" 2 'xcode-27.0-27A266a-spm-'
assert_file_contains "$runtime_workflow" 'github-xcode-27-arm64-27A266a'
assert_file_contains "$runtime_workflow" 'test -x "$DEVELOPER_DIR/usr/bin/xcodebuild"'
assert_file_before "$runtime_workflow" 'name: Verify toolchain' 'name: Select available simulator'
for runtime_contract_path in \
  '.github/workflows/ios-runtime-audit.yml' \
  'scripts/config/ios-runtime-audit.json' \
  'scripts/ios-runtime-audit.py' \
  'scripts/test-ios-runtime-audit.py'; do
  assert_file_count "$project_guardrails_workflow" 2 "\"$runtime_contract_path\""
done
assert_contains "bash scripts/ci-detect-ios-build-source-changes.sh"
assert_count 1 "make validate-ios-event-routing"
assert_file_count \
  "$project_guardrails_workflow" \
  1 \
  "run: make validate-ios-event-routing"
assert_file_count \
  "$project_guardrails_workflow" \
  2 \
  '"scripts/check-ios-event-routing.sh"'
assert_file_count \
  "$project_guardrails_workflow" \
  2 \
  '"scripts/test-check-ios-event-routing.sh"'
assert_file_count \
  "$project_guardrails_workflow" \
  2 \
  '"scripts/config/ios-event-routing-singleton-allowlist.txt"'
assert_file_before \
  "$project_guardrails_workflow" \
  "run: make validate-ios-event-routing" \
  "run: bundle exec make test-ios-ci-tooling"
assert_file_before \
  "$project_guardrails_workflow" \
  "name: Setup locked iOS project parser" \
  "run: bundle exec make test-ios-ci-tooling"
assert_file_count "$project_guardrails_workflow" 2 '"scripts/ios-tooling/**"'
assert_file_contains "$project_guardrails_workflow" 'BUNDLE_GEMFILE: ${{ github.workspace }}/scripts/ios-tooling/Gemfile'
assert_file_contains "$project_guardrails_workflow" 'bundler-cache: true'
[[ -f "$repo_root/scripts/ios-tooling/Gemfile.lock" ]] \
  || fail "The iOS project parser requires a checked-in dependency lock."
assert_count 2 "bash scripts/check-ios-project-source-membership.sh"
assert_count 2 "bash scripts/test-ios-project-source-membership.sh"
assert_contains "fetch-depth: 0"
assert_count 7 "persist-credentials: false"
# Lock the reviewed Node.js 24 action major releases while allowing Dependabot
# to advance commit-pinned patch/minor releases. Major upgrades remain an
# explicit review boundary.
assert_action_release "actions/checkout" 7 7
assert_action_release "actions/cache/restore" 3 6
assert_action_release "actions/cache/save" 1 6
assert_action_release "actions/upload-artifact" 14 7
assert_action_release "actions/download-artifact" 5 8
assert_actions_share_release "actions/cache/restore" "actions/cache/save"
assert_contains "actual_sha=\"\$(git rev-parse HEAD)\""
assert_contains 'actual_sha" != "$GITHUB_SHA'
assert_contains "bash scripts/ios-release-source-fingerprint.sh"
assert_contains '[[ "$expected_source_fingerprint" =~ ^[0-9a-f]{64}$ ]]'
assert_contains "MERIAN_IOS_VALIDATION_ARCHIVE=1"
assert_contains "source_fingerprint: \$source_fingerprint"
assert_contains 'MERIAN_EXPECTED_SOURCE_REVISION="$GITHUB_SHA"'
assert_contains "Print :MERIAN_SOURCE_REVISION"
assert_contains "Print :MERIAN_SOURCE_FINGERPRINT"
assert_contains "Print :MERIAN_SOURCE_STATE"
assert_contains 'archive_source_revision" != "$GITHUB_SHA'
assert_contains 'archive_source_state" != "clean'
assert_contains 'source_state: "clean"'
assert_contains "Compile app, unit, and performance test targets"
assert_contains "Compile app and UI test target"
assert_contains "xcodebuild build-for-testing"
assert_contains "xcodebuild test-without-building"
assert_contains "xcresulttool get test-results tests"
assert_contains "xcodebuild archive"
assert_contains '-configuration Release'
assert_contains '-destination "generic/platform=iOS"'
assert_contains "-onlyUsePackageVersionsFromResolvedFile"
assert_contains "-disableAutomaticPackageResolution"
assert_contains "A non-empty checked-in Package.resolved is required."
assert_contains "Package resolution modified the checked-in lockfile."
assert_contains 'echo "SWIFT_PACKAGE_CACHE=$RUNNER_TEMP/ios-unit-package-cache"'
assert_contains 'echo "XCODE_ARCHIVE=$RUNNER_TEMP/Merian.xcarchive"'
assert_contains "CODE_SIGNING_ALLOWED=NO"
assert_contains "MERIAN_REQUIRE_PRODUCTION_REVENUECAT_KEY"
assert_contains "bash scripts/validate-ios-critical-test-results.sh"
assert_contains "bash scripts/validate-ios-focused-test-results.sh"
assert_contains 'Every ordinary inventoried method and observed parameter leaf passed; no skipped or duplicated hosted coverage. The opt-in native/SQL integration requires separate qualification.'
assert_contains 'Exact analyzing, live-to-queue, retry, completion, protected chat, and explicit refresh UX regressions: \`passed\`'
assert_contains "-only-testing:merianUITests/merianUITests/testAnalyzingPillProgressesWithoutEscapingAccessibilityWindow"
assert_contains "-only-testing:merianUITests/merianUITests/testLiveInsightConnectivityFailureTransitionsToDurableQueue"
assert_contains "-only-testing:merianUITests/merianUITests/testQueuedRetryPresentationUsesSafeActionableCopy"
assert_contains "-only-testing:merianUITests/merianUITests/testQueuedAudioScanRetainsAudioAcrossCompletionHandoff"
assert_contains "-only-testing:merianUITests/merianUITests/testExactQuestionPersistsAndReopeningKeepsPendingIdentity"
assert_contains '--arg protected_chat_case "testExactQuestionPersistsAndReopeningKeepsPendingIdentity"'
assert_contains "-only-testing:merianUITests/merianUITests/testStaleQuestionRequiresExplicitRefreshBeforeFreshChat"
assert_contains '--arg refresh_chat_case "testStaleQuestionRequiresExplicitRefreshBeforeFreshChat"'
assert_contains '$retry_case, $completion_case, $protected_chat_case, $refresh_chat_case]'
assert_contains 'echo "XCODE_UI_RESULT_BUNDLE=$RUNNER_TEMP/ios-critical-scan-ui.xcresult"'
assert_contains '${{ runner.temp }}/ios-critical-scan-ui.xcresult'
assert_contains "bash scripts/extract-ios-test-failure-diagnostics.sh"
assert_contains "dwarfdump --uuid"
assert_contains 'main_dsym_binary="$main_dsym/Contents/Resources/DWARF/Merian"'
assert_contains 'if [ ! -s "$app_uuids" ] || [ ! -s "$dsym_uuids" ]'
assert_contains "dsym_uuid_match: true"
assert_contains 'privacy_manifest="$app_path/PrivacyInfo.xcprivacy"'
assert_contains 'bash scripts/validate-ios-privacy-manifest.sh "$privacy_manifest"'
assert_contains "privacy_manifest_valid: true"
assert_contains "Privacy manifest: bundled and validated"
assert_contains 'LC_ALL=C /usr/bin/strings -a "$main_binary"'
assert_count 1 "for forbidden_ui_seed_marker in"
assert_release_seed_denylist_matches_debug_source
assert_count 1 "ios-release-main-binary-strings.txt"
assert_contains "ui_test_seed_markers_absent: true"
assert_contains "Debug-only UI-test seed markers: absent"
assert_contains "deterministic analyzing, live-to-queue, queued-retry, queued-completion, and protected-chat UI smokes"
assert_count 2 "all six critical scan UI smokes"
assert_contains "production-readiness:"
assert_contains "if: always()"
assert_contains 'UNIT_TEST_RESULT" != "success'
assert_contains 'RELEASE_ARCHIVE_RESULT" != "success'
assert_before \
  "- name: Run critical scan UI smokes" \
  "- name: Validate and summarize critical scan UI smokes"
assert_before \
  "- name: Validate and summarize critical scan UI smokes" \
  "- name: Upload UI-test evidence"

# Validate each job boundary, not just global string presence: a UI invocation
# accidentally moved back into the unit job would restore the long feedback wait.
contract_tmp="$(mktemp -d "${TMPDIR:-/tmp}/merian-ios-scheduling.XXXXXX")"
trap 'rm -rf "$contract_tmp"' EXIT
for job_id in ios-unit-build ios-unit-shards ios-unit-tests ios-critical-scan-ui ios-release-archive production-readiness; do
  awk -v header="  $job_id:" '
    $0 == header { in_job = 1; print; next }
    in_job && /^  [A-Za-z0-9_-]+:$/ { exit }
    in_job { print }
  ' "$workflow" > "$contract_tmp/$job_id"
done
for job_id in ios-unit-build ios-critical-scan-ui ios-release-archive; do
  job_file="$contract_tmp/$job_id"
  assert_file_count "$job_file" 1 '    needs: scope'
  assert_file_count "$job_file" 1 "    if: needs.scope.outputs.should_run == 'true'"
  assert_file_count "$job_file" 1 'actual_sha" != "$GITHUB_SHA'
  assert_file_count "$job_file" 1 '"Build version 27A266a"'
  if [[ "$job_id" != ios-unit-build ]]; then
    assert_file_contains "$contract_tmp/production-readiness" "      - $job_id"
  fi
done
unit_job="$contract_tmp/ios-unit-tests"
ui_job="$contract_tmp/ios-critical-scan-ui"
archive_job="$contract_tmp/ios-release-archive"
assert_file_count "$archive_job" 1 '    timeout-minutes: 90'
# Keep the larger Release compile bounded in its own step; the job must also
# leave room for package resolution and the unchanged archive evidence checks.
awk '
  /- name: Archive unsigned Release from current SHA/ { in_archive = 1; next }
  in_archive && /^      - name:/ { in_archive = 0 }
  in_archive && /^        timeout-minutes:/ { budget = $2; count += 1 }
  END { exit !(count == 1 && budget == 60) }
' "$archive_job" || fail "Release archive compilation must have one 60-minute budget."
assert_file_count "$unit_job" 0 'XCODE_UI_'
assert_file_count "$unit_job" 0 '-only-testing:merianUITests'
assert_file_count "$unit_job" 1 'bash scripts/validate-ios-critical-test-results.sh'
assert_file_count "$ui_job" 0 '-only-testing:merianTests'
assert_file_count "$ui_job" 0 '-only-testing:merianPerformanceTests'
assert_file_count "$ui_job" 1 '    timeout-minutes: 70'
assert_file_count "$ui_job" 1 'xcodebuild build-for-testing'
assert_file_count "$ui_job" 1 'xcodebuild test-without-building'
assert_file_count "$ui_job" 2 '-scheme MerianCIUI'
# Execution selectors do not prune a scheme's build-for-testing testables.
# Keep the UI build independent without removing the unit lane's full bundles.
python3 - "$repo_root" <<'PY'
from pathlib import Path
import sys
import xml.etree.ElementTree as ET

root = Path(sys.argv[1])
project = root / "Merian.xcodeproj"
if not project.is_dir():
    project = root / "merian.xcodeproj"
schemes = project / "xcshareddata/xcschemes"
primary = ET.parse(schemes / "Merian.xcscheme").getroot()
ui = ET.parse(schemes / "MerianCIUI.xcscheme").getroot()

def testables(scheme):
    action = scheme.find("TestAction")
    assert action is not None and action.get("buildConfiguration") == "Debug"
    references = action.findall("Testables/TestableReference")
    assert all(item.get("skipped") == "NO" for item in references)
    return [item.find("BuildableReference").get("BlueprintName") for item in references]

assert testables(primary) == ["merianTests", "merianPerformanceTests", "merianUITests"]
assert testables(ui) == ["merianUITests"]
build = ui.find("BuildAction")
assert build is not None and build.get("buildImplicitDependencies") == "YES"
entries = build.findall("BuildActionEntries/BuildActionEntry")
assert len(entries) == 1 and entries[0].get("buildForTesting") == "YES"
assert entries[0].find("BuildableReference").get("BlueprintName") == "Merian"
assert ui.find("TestAction").get("shouldUseLaunchSchemeArgsEnv") == "YES"
assert ui.find("TestAction/MacroExpansion/BuildableReference").get("BlueprintName") == "Merian"
def environment(scheme):
    variables = scheme.findall("LaunchAction/EnvironmentVariables/EnvironmentVariable")
    return sorted((item.get("key"), item.get("value"), item.get("isEnabled"))
                  for item in variables)
assert environment(ui) == environment(primary) == [
    ("MERIAN_ALLOW_PRODUCTION_SUPABASE_IN_DEBUG_SIMULATOR", "1", "YES")
]
print("Independent UI build scheme preserves complete unit coverage")
PY
assert_file_count "$ui_job" 1 'bash scripts/validate-ios-focused-test-results.sh'
assert_file_contains "$ui_job" 'name: ios-critical-scan-ui-evidence-'
assert_file_contains "$ui_job" 'name: ios-critical-scan-ui-failure-'
assert_file_before "$ui_job" 'xcodebuild build-for-testing' 'xcodebuild test-without-building'
assert_file_before "$ui_job" 'xcodebuild build-for-testing' 'xcrun simctl bootstatus'
assert_file_before "$ui_job" 'xcrun simctl bootstatus' 'xcodebuild test-without-building'
assert_file_count "$ui_job" 2 '${{ runner.temp }}/ios-ui-simulator-boot.log'
assert_file_contains "$contract_tmp/production-readiness" 'UI_TEST_RESULT: ${{ needs.ios-critical-scan-ui.result }}'

assert_file_before "$startup_workflow" 'xcodebuild build-for-testing' 'xcrun simctl bootstatus'
assert_file_before "$startup_workflow" 'xcrun simctl bootstatus' 'xcodebuild test-without-building'
assert_file_count "$startup_workflow" 2 '${{ runner.temp }}/startup-safety-simulator-boot.log'
assert_file_contains "$startup_workflow" 'timeout-minutes: 65'
assert_file_contains "$startup_workflow" 'timeout-minutes: 35'
assert_file_contains "$startup_workflow" 'timeout-minutes: 12'
awk '
  /^      - name:/ { in_boot = ($0 == "      - name: Wait for startup simulator boot readiness") }
  in_boot
' "$startup_workflow" > "$contract_tmp/startup-boot"
assert_file_contains "$contract_tmp/startup-boot" "if: steps.startup-scope.outputs.should_run == 'true'"
assert_file_contains "$contract_tmp/startup-boot" 'timeout-minutes: 5'
assert_file_contains "$contract_tmp/startup-boot" 'IOS_TEST_DESTINATION: ${{ steps.ios-test-simulator.outputs.destination }}'

# Exercise each real preflight with a fake simctl. A boot failure must survive
# tee and the exact selected simulator must be used without a reset.
mkdir "$contract_tmp/bin"
cat > "$contract_tmp/bin/xcrun" <<'SH'
#!/usr/bin/env bash
set -euo pipefail
[[ "$*" == 'simctl bootstatus 00000000-0000-0000-0000-000000000001 -b' ]] || exit 99
echo "simulator boot fixture: ${BOOT_EXIT_CODE}"
exit "$BOOT_EXIT_CODE"
SH
chmod +x "$contract_tmp/bin/xcrun"
check_simulator_boot() {
  local source="$1" step="$2" log_var="$3" boot_exit actual invalid_destination
  awk -v step="$step" '
    /^      - name:/ { in_boot = ($0 == "      - name: " step); in_run = 0 }
    in_boot && /^        run: \|$/ { in_run = 1; next }
    in_boot && in_run { sub(/^          /, ""); print }
  ' "$source" > "$contract_tmp/boot.sh"
  for boot_exit in 0 42; do
    actual=0
    env PATH="$contract_tmp/bin:$PATH" BOOT_EXIT_CODE="$boot_exit" \
      IOS_TEST_DESTINATION='platform=iOS Simulator,id=00000000-0000-0000-0000-000000000001' \
      "$log_var=$contract_tmp/boot.log" \
      bash "$contract_tmp/boot.sh" > "$contract_tmp/boot-console.log" 2>&1 || actual=$?
    [[ "$actual" == "$boot_exit" ]] || fail "Simulator preflight swallowed exit $boot_exit."
    assert_file_contains "$contract_tmp/boot.log" "simulator boot fixture: $boot_exit"
  done
  for invalid_destination in '' 'generic/platform=iOS Simulator' 'platform=iOS Simulator,id='; do
    if env PATH="$contract_tmp/bin:$PATH" BOOT_EXIT_CODE=0 \
      IOS_TEST_DESTINATION="$invalid_destination" "$log_var=$contract_tmp/boot.log" \
      bash "$contract_tmp/boot.sh" > "$contract_tmp/boot-console.log" 2>&1; then
      fail "Simulator preflight accepted an invalid destination."
    fi
    assert_file_contains "$contract_tmp/boot-console.log" 'Expected a concrete iOS simulator destination.'
  done
}
check_simulator_boot "$ui_job" 'Wait for UI simulator boot readiness' XCODE_UI_BOOT_LOG
check_simulator_boot "$startup_workflow" 'Wait for startup simulator boot readiness' XCODE_STARTUP_BOOT_LOG

# Exercise both real shells with synthetic Xcode output. Discovery must
# finish before the timed step, and their simulator and selectors must agree.
assert_file_before "$startup_workflow" 'mkdir "$XCODE_DERIVED_DATA"' 'xcodebuild build-for-testing'
assert_file_contains "$startup_workflow" '            -only-testing:merianTests \'
assert_file_contains "$startup_workflow" 'timeout-minutes: 8'
assert_file_contains "$startup_workflow" '${{ runner.temp }}/startup-inventory.txt'
assert_file_before "$startup_workflow" '-enumerate-tests' 'name: Run startup and migration safety tests'
assert_file_count "$startup_workflow" 3 'IOS_TEST_DESTINATION: ${{ steps.ios-test-simulator.outputs.destination }}'
startup_shell() {
  awk -v step="$1" '
    /^      - name:/ { selected = ($0 == "      - name: " step); body = 0 }
    selected && /^        run: \|$/ { body = 1; next }
    selected && body { sub(/^          /, ""); print }
  ' "$startup_workflow"
}
startup_shell 'Discover compiled startup tests on the selected simulator' > "$contract_tmp/discover.sh"
startup_shell 'Run startup and migration safety tests' > "$contract_tmp/startup-run.sh"
python3 - "$contract_tmp" <<'PY'
import json, os, plistlib, re, subprocess, sys
from pathlib import Path

root = Path(sys.argv[1])
script = root / "startup-run.sh"
discovery = root / "discover.sh"
selectors = re.findall(r"^ +(-only-testing:merianTests/\w+)$", discovery.read_text(), re.M)
assert len(set(selectors)) == len(selectors) == 23
derived = root / "Startup Products"
products = derived / "Build/Products"
products.mkdir(parents=True)
host = "Debug-iphonesimulator/Merian.app"
bundle = "PlugIns/merianTests.xctest"
manifest = products / "Merian_iphonesimulator27.0-arm64.xctestrun"
target = dict(BlueprintName="merianTests", TestHostPath="__TESTROOT__/" + host,
              TestBundlePath="__TESTHOST__/" + bundle)
def write_manifest(**override):
    manifest.write_bytes(plistlib.dumps({"merianTests": {**target, **override}}))

destination = "platform=iOS Simulator,id=00000000-0000-0000-0000-000000000001"
result = str(root / "startup.xcresult")
base = ["test-without-building", "-xctestrun", str(manifest), "-destination", destination]
flags = ["-parallel-testing-enabled", "NO", *selectors]
discover = base + flags + ["-enumerate-tests", "-test-enumeration-style", "flat",
                          "-test-enumeration-format", "text", "-test-enumeration-output-path",
                          str(root / "startup-inventory.txt")]
execute = base + ["-resultBundlePath", result, *flags]
cases = [{"nodeType": "Test Case", "nodeIdentifier": flag.split("/")[1] + "/test()", "result": "Passed"}
         for flag in selectors]
cases.append(dict(cases[0], nodeIdentifier=cases[0]["nodeIdentifier"].replace("test()", "other()")))
inventory = "Plan Merian\n" + "".join("\tmerianTests/" + c["nodeIdentifier"][:-2] + "\n" for c in cases)
inventory += "\tmerianTests/OtherSuite/test (disabled)\n"
def check(code, *, launched=False, reported=cases, build_exit=0, discovery_exit=0, plan=inventory, invalid_plan=False):
    args = root / "invocation"
    args.write_text("")
    exports = root / "env"
    exports.write_text("")
    tree = [{"nodeType": "Unit test bundle", "name": "merianTests", "result": "Passed", "children": reported}]
    env = dict(os.environ, IOS_TEST_DESTINATION=destination, XCODE_DERIVED_DATA=str(derived),
               XCODE_RESULT_BUNDLE=result, XCODE_BUILD_LOG=str(root / "startup.log"),
               RUNNER_TEMP=str(root), GITHUB_ENV=str(exports), INVENTORY=plan,
               ARGS=str(args), REPORT=json.dumps(tree), BUILD_EXIT=str(build_exit))
    doubles = r"""
xcodebuild() {
  printf '%s\n' "$@" >> "$ARGS"
  if [[ "$*" == *-enumerate-tests* ]]; then
    printf '%s' "$INVENTORY" > "$RUNNER_TEMP/startup-inventory.txt"
  fi
  return "$BUILD_EXIT"
}
xcrun() {
  [[ "$*" == "xcresulttool get test-results tests --path $XCODE_RESULT_BUNDLE" ]] || return 99
  echo "$REPORT"
}
source "$1"
"""
    command = ["bash", "-c", doubles, "fixture"]
    run = subprocess.run(command + [str(discovery)], env=dict(env, BUILD_EXIT=str(discovery_exit)), capture_output=True)
    expected = discover if launched else []
    if launched:
        assert run.returncode == (discovery_exit or int(invalid_plan)), run.stderr
    if run.returncode == 0:
        env.update(line.split("=", 1) for line in exports.read_text().splitlines())
        run = subprocess.run(command + [str(script)], env=env, capture_output=True)
        expected = expected + execute
    assert run.returncode == code, (run.returncode, run.stderr)
    assert args.read_text().splitlines() == expected

check(1)
write_manifest()
check(1)  # missing host bundle
(products / host / bundle).mkdir(parents=True)
write_manifest(BlueprintName="merianUITests")
check(1)
write_manifest(SkipTestIdentifiers=["MigrationPlanTests"])
check(1)
write_manifest()
check(0, launched=True)
check(41, launched=True, discovery_exit=41)
check(42, launched=True, build_exit=42)
check(1, launched=True, reported=[])
check(1, launched=True, reported=cases[:-1])  # all suites present, one method missing
check(1, launched=True, reported=cases[:-1], invalid_plan=True, plan=inventory.replace("/other\n", "/other (disabled)\n"))
check(1, launched=True, reported=cases + [cases[0]])
parameter = dict(cases[-1], nodeIdentifier=cases[-1]["nodeIdentifier"].replace("other()", "other(flag:)"))
plan = inventory.replace("/other\n", "/other(flag:)\n")
check(1, launched=True, reported=[*cases[:-1], parameter], plan=plan)
parameter["children"] = [{"nodeType": "Arguments", "result": "Passed"}]
check(0, launched=True, reported=[*cases[:-1], parameter], plan=plan)
check(1, launched=True, reported=[dict(cases[0], result="Skipped"), *cases[1:]])
manifest.with_name("Merian_iphonesimulator27.0-x86_64.xctestrun").write_bytes(manifest.read_bytes())
check(1)
PY

# Execute the actual readiness shell for every completion combination. Failure,
# cancellation, missing output, or skipped UI may never produce a release pass.
awk '
  /^        run: \|$/ { in_run = 1; next }
  in_run { sub(/^          /, ""); print }
' "$contract_tmp/production-readiness" > "$contract_tmp/readiness.sh"
bash -n "$contract_tmp/readiness.sh"
for should_run in true false "" invalid; do
  for unit_result in success failure cancelled skipped ""; do
    for ui_result in success failure cancelled skipped ""; do
      for archive_result in success failure cancelled skipped ""; do
        expected=1
        if [[ "$should_run" == true && "$unit_result" == success \
            && "$ui_result" == success && "$archive_result" == success ]] \
          || [[ "$should_run" == false && "$unit_result" == skipped \
            && "$ui_result" == skipped && "$archive_result" == skipped ]]; then
          expected=0
        fi
        actual=0
        INTERNAL_ONLY=false SCOPE_RESULT=success SHOULD_RUN="$should_run" SCOPE_REASON=fixture \
          UNIT_TEST_RESULT="$unit_result" UI_TEST_RESULT="$ui_result" \
          RELEASE_ARCHIVE_RESULT="$archive_result" GITHUB_STEP_SUMMARY=/dev/null \
          bash "$contract_tmp/readiness.sh" > "$contract_tmp/result.log" 2>&1 || actual=$?
        [[ "$actual" == "$expected" ]] \
          || fail "Unexpected readiness for scope=$should_run unit=$unit_result ui=$ui_result archive=$archive_result."
      done
    done
  done
done
for internal in true unknown ""; do
  if INTERNAL_ONLY="$internal" SCOPE_RESULT=success SHOULD_RUN=true SCOPE_REASON=fixture \
    UNIT_TEST_RESULT=success UI_TEST_RESULT=success RELEASE_ARCHIVE_RESULT=success \
    GITHUB_STEP_SUMMARY=/dev/null bash "$contract_tmp/readiness.sh" > "$contract_tmp/result.log" 2>&1; then
    fail "Mixed or missing execution mode counted as production evidence."
  fi
done
for scope_result in failure cancelled skipped ""; do
  if SCOPE_RESULT="$scope_result" SHOULD_RUN=true SCOPE_REASON=fixture \
    UNIT_TEST_RESULT=success UI_TEST_RESULT=success RELEASE_ARCHIVE_RESULT=success \
    GITHUB_STEP_SUMMARY=/dev/null bash "$contract_tmp/readiness.sh" \
      > "$contract_tmp/result.log" 2>&1; then
    fail "Readiness must reject scope result '$scope_result' even when all builds passed."
  fi
done

# Boot has its own deadline. Six three-minute test allowances leave seven
# minutes for runner startup and result finalization before the outer deadline.
# A passed console suite is insufficient: Xcode must still finalize its result.
assert_count 1 "-collect-test-diagnostics never"
awk '
  /^      - name:/ { in_ui_step = 0; in_boot_step = 0 }
  /^      - name: Wait for UI simulator boot readiness$/ { in_boot_step = 1 }
  in_boot_step && /^        timeout-minutes:/ { boot_timeout = $2 }
  /^      - name: Run critical scan UI smokes$/ { in_ui_step = 1 }
  in_ui_step && /^        timeout-minutes:/ { ui_timeout = $2 }
  in_ui_step && $1 == "-test-timeouts-enabled" && $2 == "YES" { timeouts_enabled += 1 }
  in_ui_step && $1 == "-default-test-execution-time-allowance" { default_allowance = $2 }
  in_ui_step && $1 == "-maximum-test-execution-time-allowance" { maximum_allowance = $2 }
  in_ui_step && NF == 3 && $1 == "-collect-test-diagnostics" \
    && $2 == "never" && $3 == "\\" { diagnostics_disabled += 1 }
  END { exit !(boot_timeout == 5 && ui_timeout == 25 && diagnostics_disabled == 1 \
    && timeouts_enabled == 1 && default_allowance == 180 && maximum_allowance == 180) }
' "$workflow" \
  || fail "Critical UI smokes must bound boot and individual tests, leaving time to finalize results."
assert_file_count "$ui_job" 0 '-retry-tests-on-failure'
assert_file_count "$ui_job" 0 'continue-on-error:'

if grep -Eq '^[[:space:]]+paths(-ignore)?:' "$workflow"; then
  fail "The required workflow must use in-workflow scope, not event path filters."
fi

# Compile and inventory the whole target. Shard selectors come only from that
# immutable inventory and aggregate reconciliation prevents selected green subsets.
# The UI bundle still executes exactly its six protected regressions.
assert_count 1 "-only-testing:merianPerformanceTests"
assert_count 10 "-only-testing:merianTests"
assert_count 7 "-only-testing:merianUITests"
assert_count 6 "-only-testing:merianUITests/"
# The Python contract confines handwritten selectors to identity and focused
# prerequisites; complete inventory and shards still require the immutable plan.
if grep -Fq -- "-skip-testing:merianTests" "$workflow"; then
  fail "The production gate must not skip any merianTests suite."
fi
if grep -Fq -- "-skip-testing:merianUITests" "$workflow"; then
  fail "The production gate must not skip any merianUITests case."
fi

# Every third-party action must use an immutable 40-character commit SHA.
while IFS= read -r action_spec; do
  if [[ "$action_spec" == ./* ]]; then
    continue
  fi
  if [[ "$action_spec" != *@* ]]; then
    fail "Third-party action has no immutable ref: $action_spec"
  fi
  action_ref="${action_spec##*@}"
  if ! [[ "$action_ref" =~ ^[0-9a-f]{40}$ ]]; then
    fail "Third-party action is not commit-pinned: $action_spec"
  fi
done < <(
  sed -nE 's/^[[:space:]]+uses:[[:space:]]+([^[:space:]#]+).*/\1/p' "$workflow"
)

if grep -Fq "macos-latest" "$workflow"; then
  fail "The production gate must use its reviewed macOS/Xcode baseline."
fi
if grep -Fq "restore-keys:" "$workflow"; then
  fail "Package caches must match the exact Xcode and Package.resolved hash."
fi
assert_no_runner_context_in_job_env "$workflow"
bash -n "$source_membership_check"
bash -n "$source_membership_test"
bash -n "$critical_results_check"
bash -n "$focused_results_check"
bash -n "$failure_diagnostics_extractor"
assert_file_contains "$critical_results_check" '.result == "Passed"'
assert_file_contains "$critical_results_check" "CameraManagerTests"
assert_file_contains "$critical_results_check" "InferenceEngineTests"
assert_file_contains "$critical_results_check" "OfflineQueueManagerTests"
assert_file_contains "$critical_results_check" "SyncStateManagerTests"
assert_file_contains "$focused_results_check" '.totalTestCount == $expected_test_count'
assert_file_contains "$focused_results_check" '.skippedTests == 0'
assert_file_contains "$focused_results_check" '($required_suites | length) == 1'
assert_file_contains "$focused_results_check" '$required_suites[0].result? == "Passed"'
assert_file_contains "$focused_results_check" '($all_cases | length) == $expected_test_count'
assert_file_contains "$focused_results_check" '($suite_cases | length) == $expected_test_count'
assert_file_contains "$ui_seed_source" "try prepareQueuedAudioHandoffMedia()"
assert_file_contains "$ui_seed_source" 'appendASCII("RIFF")'
assert_file_contains "$ui_seed_source" "#if DEBUG"
assert_file_contains "$ui_seed_source" "#else"
assert_file_contains "$ui_seed_source" "return TestExecutionCoordinator.isRunningUITests"
assert_file_contains \
  "$test_execution_source" \
  'environment["UITesting"] == "true"'
assert_file_contains \
  "$test_execution_source" \
  'environment["XCTestConfigurationFilePath"] != nil'
assert_file_contains \
  "$test_execution_source" \
  'NSClassFromString("XCTestCase") != nil'
assert_file_count "$test_execution_source" 1 "enum TestExecutionCoordinator {"
assert_file_count "$app_source" 0 "enum TestExecutionCoordinator {"
assert_file_contains \
  "$ui_seed_source" \
  'private static let requiredConsentArgument = "-seedCurrentRequiredConsent"'
assert_file_contains \
  "$ui_seed_source" \
  '"-seedLocationPermissionPromptSuppressed"'
assert_file_count \
  "$ui_seed_source" \
  2 \
  "static var isLocationPermissionPromptSuppressed: Bool"
assert_file_contains \
  "$ui_seed_source" \
  "ProcessInfo.processInfo.arguments.contains(requiredConsentArgument)"
assert_file_contains "$ui_test_source" '"-seedCurrentRequiredConsent"'
assert_file_contains \
  "$ui_test_source" \
  '"-seedLocationPermissionPromptSuppressed"'
assert_file_contains \
  "$environment_context_source" \
  "UITestSeedCoordinator.isLocationPermissionPromptSuppressed"
assert_file_count \
  "$environment_context_source" \
  3 \
  "dependencies.suppressesLocationPermissionPrompt()"
# The facade forwards prompt suppression; the extracted controller owns both
# authorization gates and applies the shared policy before requesting hardware.
assert_file_contains \
  "$environment_context_source" \
  "dependencies.locationController.validatePermissions("
assert_file_contains \
  "$environment_context_source" \
  "dependencies.locationController.requestAuthorizationIfNeeded("
assert_file_contains \
  "$environment_context_source" \
  "dependencies.locationController.requestCurrentLocation("
assert_file_count \
  "$environment_location_controller_source" \
  2 \
  "guard EnvironmentLocationPolicy.shouldRequestAuthorization("
assert_file_count \
  "$environment_location_controller_source" \
  3 \
  "suppressesPrompt: suppressesPrompt"
assert_file_contains \
  "$environment_location_policy_source" \
  'status == .notDetermined && !suppressesPrompt'
assert_file_contains "$ui_test_source" '"-seedLiveQueueHandoffFlow"'
assert_file_contains "$ui_test_source" '"-seedQueuedRetryPresentationFlow"'
assert_file_count \
  "$ui_seed_source" \
  2 \
  "static func prepareRequiredConsentIfNeeded("
assert_file_contains \
  "$ui_seed_source" \
  "consentManager.confirmAdultAndAcceptCurrentTermsAndGrantGemini("
assert_file_contains "$ui_seed_source" "analyticsEnabled: false"
assert_file_contains "$ui_seed_source" "consentManager _: ConsentManager"
assert_file_contains \
  "$app_source" \
  "UITestSeedCoordinator.prepareRequiredConsentIfNeeded("
assert_file_before \
  "$app_source" \
  "UITestSeedCoordinator.prepareRequiredConsentIfNeeded(" \
  "shouldOpenExploreOnFreshLaunch = AppLaunchPresentationPolicy.shouldOpenExplore("
assert_file_count \
  "$ui_seed_source" \
  2 \
  "static func completeQueuedAudioHandoffIfNeeded("
assert_file_count \
  "$ui_seed_source" \
  1 \
  "static func performLiveQueueHandoffIfNeeded("
assert_file_count \
  "$ui_seed_source" \
  0 \
  "static func triggerQueuedAudioHandoffIfNeeded("
assert_file_count "$ui_seed_source" 0 "4_000_000_000"
assert_file_contains "$ui_seed_source" "modelContext: ModelContext"
assert_file_contains "$ui_seed_source" "modelContext _: ModelContext"
assert_file_contains "$ui_seed_source" "try modelContext.save()"
assert_file_count "$ui_seed_source" 0 "ScanLibraryEvents.postLibraryDidUpdate()"
assert_file_count \
  "$ui_test_source" \
  1 \
  'app.buttons["ScanningStatusBadge"]'
assert_file_count "$ui_test_source" 1 '"ScanningStatusBadge"'
assert_file_count \
  "$top_toolbar_source" \
  1 \
  'return "InsightSheetCloseButton"'
assert_file_count \
  "$ui_test_source" \
  1 \
  '.buttons["InsightSheetCloseButton"]'
assert_file_count "$ui_test_source" 0 'app.buttons["InsightSheetCloseButton"]'
assert_file_contains \
  "$ui_test_source" \
  "insightSheetCloseButtonElement(in: app)"
assert_file_count "$ui_test_source" 0 'app.buttons["Close"]'
assert_file_contains \
  "$ui_test_source" \
  "testAnalyzingPillProgressesWithoutEscapingAccessibilityWindow()"
assert_file_contains \
  "$ui_test_source" \
  "testLiveInsightConnectivityFailureTransitionsToDurableQueue()"
assert_file_contains \
  "$ui_test_source" \
  "testQueuedRetryPresentationUsesSafeActionableCopy()"
assert_file_contains \
  "$ui_test_source" \
  'identifier: "QueuedPresentation_\(scanId)"'
assert_file_contains \
  "$ui_test_source" \
  'localizedCaseInsensitiveContains('
assert_file_contains \
  "$ui_test_source" \
  '"Continuing automatically"'
assert_file_contains \
  "$ui_test_source" \
  '"Saved to Scans. Analysis is continuing automatically."'
assert_file_contains "$ui_test_source" "scanningStatusBadge.tap()"
assert_file_contains \
  "$ui_test_source" \
  "applicationFrame.contains(scanningStatusBadgeFrame)"
assert_file_contains "$ui_test_source" "appFrame=\\(applicationFrame)"
assert_file_contains "$ui_test_source" "badgeFrame=\\(scanningStatusBadgeFrame)"
assert_file_contains \
  "$scanning_experience_source" \
  ".fixedSize(horizontal: true, vertical: true)"
assert_file_contains \
  "$analyzing_content_source" \
  "UITestSeedCoordinator.performLiveQueueHandoffIfNeeded("
assert_file_before \
  "$scanning_experience_source" \
  "            supplementalContent" \
  "            DidYouKnowCard("
assert_file_contains "$confidence_badge_source" "private struct BadgeGlareSweep: View"
assert_file_contains "$confidence_badge_source" "Canvas { context, size in"
assert_file_count "$confidence_badge_source" 0 "GeometryReader"
assert_file_count "$confidence_badge_source" 0 ".offset(x:"
assert_file_contains "$confidence_badge_source" ".allowsHitTesting(false)"
assert_file_contains "$confidence_badge_source" ".accessibilityHidden(true)"
assert_file_count \
  "$confidence_badge_source" \
  0 \
  ".accessibilityElement(children: .ignore)"
assert_file_contains \
  "$confidence_badge_source" \
  ".accessibilityLabel(Text(data.label))"
assert_file_contains "$confidence_badge_source" ".contentTransition(.opacity)"
assert_file_contains "$image_cropper_source" "NavigationStack {"
assert_file_contains \
  "$image_cropper_source" \
  "ToolbarItem(placement: .topBarLeading)"
assert_file_contains \
  "$image_cropper_source" \
  "ToolbarItem(placement: .topBarTrailing)"
assert_file_contains \
  "$image_cropper_source" \
  'accessibilityIdentifier("ImageCropperCloseButton")'
assert_file_contains \
  "$image_cropper_source" \
  'accessibilityIdentifier("ImageCropperDeleteButton")'
assert_file_count "$image_cropper_source" 0 "safeAreaInsets.top"
assert_file_count "$image_cropper_source" 0 ".safeAreaPadding(.top"
assert_file_count "$image_cropper_source" 0 "ImageCropperLayout.topToolbarInset"
assert_file_contains "$image_cropper_source" ".tint(.accentColor)"
assert_file_count "$image_cropper_source" 0 ".tint(.white)"
assert_file_count \
  "$capture_workspace_source" \
  0 \
  "isCropPresentationTransitionActive"
assert_file_count "$capture_workspace_source" 0 "shouldShieldForCrop"
assert_file_contains \
  "$queued_content_source" \
  "UITestSeedCoordinator.completeQueuedAudioHandoffIfNeeded("
assert_file_contains \
  "$queued_content_source" \
  '"QueuedPresentation_\(queuedContext.id)"'
assert_file_count "$queued_content_source" 0 '"Continuing automatically"'
assert_file_count "$queued_content_source" 0 '"Saved to Scans'
assert_file_contains \
  "$queued_content_source" \
  'genericPhrases: InferenceEngine.genericScanningPhasePhrases'
assert_file_contains \
  "$queued_scanning_presentation_source" \
  '? genericPhrases'
assert_file_contains "$queued_content_source" "modelContext: modelContext"
assert_file_count "$queued_content_source" 0 "container: modelContext.container"
assert_file_contains \
  "$queued_content_source" \
  "viewModel.promoteQueuedScanIfLocalRecordExists("
assert_file_count \
  "$queued_content_source" \
  1 \
  "operationViewModel.publishSeededHandoffCompletion()"
assert_file_contains \
  "$queued_dependencies_source" \
  "appEventPublisher.send(.scanLibraryChanged)"
assert_file_before \
  "$queued_content_source" \
  "let didPromoteQueuedScan = viewModel.promoteQueuedScanIfLocalRecordExists(" \
  "operationViewModel.publishSeededHandoffCompletion()"
assert_file_before \
  "$queued_content_source" \
  "guard didPromoteQueuedScan else {" \
  "operationViewModel.publishSeededHandoffCompletion()"
assert_file_contains \
  "$insight_records_source" \
  "func bindQueuedPresentationPreferringCompletedRecord("
assert_file_contains \
  "$insight_records_source" \
  "isPresentingLocalRecord(scanId: queuedScan.id)"
assert_file_before \
  "$insight_records_source" \
  "isPresentingLocalRecord(scanId: queuedScan.id)" \
  "bindQueuedPresentation(queuedScan)"
assert_file_count \
  "$insight_sheet_lifecycle_source" \
  2 \
  "viewModel.bindQueuedPresentationPreferringCompletedRecord("
assert_file_contains \
  "$insight_sheet_lifecycle_source" \
  ".task(id: viewModel.scanBoundActionGeneration)"
assert_file_count \
  "$insight_sheet_lifecycle_source" \
  0 \
  ".task(id: viewModel.persistentScanId)"
assert_file_contains \
  "$insight_sheet_lifecycle_source" \
  "viewModel.revealBottomBarTools("
assert_file_contains \
  "$insight_presentation_identity_source" \
  "func revealBottomBarTools("
assert_file_contains \
  "$scan_publication_transport_test_source" \
  "testCancelledExploreShareUsesCanonicalCancellationAndDoesNotReplay()"
assert_file_contains "$scan_publication_transport_test_source" "defer { requestTask.cancel() }"
assert_file_contains \
  "$scan_publication_transport_test_source" \
  "let firstRequestDeadline = ContinuousClock.now.advanced(by: .seconds(5))"
assert_file_contains \
  "$scan_publication_transport_test_source" \
  "while probe.isEmpty && ContinuousClock.now < firstRequestDeadline"
assert_file_contains \
  "$scan_publication_transport_test_source" \
  "try await Task.sleep(for: .milliseconds(10))"
assert_file_count "$scan_publication_transport_test_source" 0 "for _ in 0..<100 {"
assert_file_contains \
  "$inference_endpoint_source" \
  "private static let directIdentifyRequestTimeout: TimeInterval = 90"
assert_file_contains \
  "$inference_endpoint_source" \
  "private static let queueBackedForegroundIdentifyRequestTimeout: TimeInterval = 15"
assert_file_contains \
  "$inference_endpoint_source" \
  "private static let proQueueBackedForegroundIdentifyRequestTimeout: TimeInterval = 30"
assert_file_contains \
  "$inference_endpoint_source" \
  "durableQueueOwnsRecovery: Bool = false"
assert_file_contains \
  "$inference_endpoint_source" \
  "allowsTransientTransportRetry: !durableQueueOwnsRecovery"
assert_file_count \
  "$inference_endpoint_source" \
  0 \
  "allowsInlineTransportRetry"
assert_file_count \
  "$inference_engine_source" \
  0 \
  "durableQueueOwnsRecovery:"
assert_file_count \
  "$inference_pipeline_source" \
  2 \
  "durableQueueOwnsRecovery:"
durable_queue_generation_bindings="$(
  awk '
    index($0, "durableQueueOwnsRecovery:") {
      if (getline > 0 \
          && index($0, "session.durableQueueOwnsRecovery")) {
        count += 1
      }
    }
    END { print count + 0 }
  ' "$inference_pipeline_source"
)"
[[ "$durable_queue_generation_bindings" == "2" ]] \
  || fail \
    "Both live pipeline request call sites must derive durable queue recovery from the admitted foreground owner."
assert_file_contains \
  "$inference_endpoint_transport_test_source" \
  "request.timeoutInterval == (isProFunded ? 30 : 15)"
assert_file_contains \
  "$inference_endpoint_transport_test_source" \
  "request.timeoutInterval == 90"
assert_file_contains \
  "$inference_engine_test_source" \
  "errorCode: .timedOut"
assert_file_contains \
  "$inference_engine_test_source" \
  "retiresBeforeFailure: false"
assert_file_contains \
  "$inference_engine_test_source" \
  "The foreground deadline branch must begin with the exact durable owner still active."
assert_file_contains \
  "$scan_admission_source" \
  "nonisolated static let previewRequestTimeout: TimeInterval = 2"
assert_file_contains \
  "$pinned_network_transport_source" \
  "configuration.waitsForConnectivity = false"
assert_file_contains \
  "$pinned_network_transport_source" \
  "boundedRequest.timeoutInterval = timeoutInterval"
assert_file_contains \
  "$scan_admission_source" \
  "timeoutInterval: Self.previewRequestTimeout"
assert_file_contains \
  "$network_client_source" \
  "performPinnedScanAdmissionPreviewRequest("
assert_file_contains \
  "$scan_admission_source" \
  "retryEnabled: false"
assert_file_contains \
  "$scan_admission_source" \
  "case connectivityUnavailable"
assert_file_contains \
  "$capture_analysis_source" \
  "admissionRoute == .foreground &&"
assert_file_contains \
  "$capture_analysis_source" \
  "admissionRoute == .queued || !shouldOptimizeLiveImageAnalysis"
assert_file_contains \
  "$capture_workspace_test_source" \
  "testConnectivityUnavailableAdmissionQueuesWithoutForegroundInferenceAndCancelsVisualContext"
assert_file_contains \
  "$capture_workspace_test_source" \
  "testScanAdmissionPreviewUsesBoundedFailFastTransportPolicy"
assert_file_contains \
  "$capture_workspace_test_source" \
  "testMalformedScanAdmissionPreviewRemainsFailClosed"
assert_file_contains \
  "$ui_seed_source" \
  "static var isEnabled: Bool { return false }"
assert_file_count "$ui_seed_source" 2 "enum UITestSeedCoordinator {"
assert_file_contains \
  "$ui_seed_source" \
  "static func prepareIfNeeded(container _: ModelContainer) {}"
assert_file_contains \
  "$audio_presentation_source" \
  'controlAccessibilityIdentifier = "AudioPlaybackControl_'
assert_file_contains \
  "$audio_page_source" \
  "presentation.controlAccessibilityIdentifier"
assert_file_contains \
  "$audio_components_source" \
  ".accessibilityIdentifier(accessibilityIdentifier)"
assert_file_contains \
  "$field_chat_toolbar_source" \
  '.accessibilityIdentifier("FieldChatToolbarButton")'
assert_file_contains \
  "$insight_share_button_source" \
  '.accessibilityIdentifier("InsightShareButton")'
assert_file_count \
  "$scans_sheet_source" \
  3 \
  "shellViewModel.kickQueuedScanPipelineIfNeeded("
assert_file_count \
  "$scans_shell_view_model_source" \
  3 \
  "guard hasAutomaticQueuedRecoveryWork("
assert_file_contains \
  "$scans_shell_view_model_source" \
  "queuedScan.isAutomaticRecoveryEligibleForCurrentNetwork("
assert_file_contains \
  "$scans_shell_view_model_source" \
  'String($0.queueState.rawValue)'
assert_file_contains \
  "$scans_shell_view_model_source" \
  '"constrained:\(offlineQueueManager.isCurrentNetworkConstrained)"'
assert_file_contains \
  "$scans_shell_data_store_source" \
  "capturedMediaJSON: CapturedMediaSnapshot("
assert_file_contains \
  "$scans_shell_data_store_source" \
  "let firstNonRunnableRaw = ScanQueueState.externalImport.rawValue"
assert_file_contains \
  "$scans_shell_data_store_source" \
  '$0.scanStateRaw < firstNonRunnableRaw || $0.queueNeedsAttention'
assert_file_contains \
  "$queued_scan_snapshot_source" \
  "var isAutomaticRecoveryEligible: Bool"
assert_file_contains \
  "$queued_scan_snapshot_source" \
  "func isAutomaticRecoveryEligibleForCurrentNetwork("
assert_file_contains "$queued_scan_snapshot_source" "guard isOnline,"
assert_file_contains "$scans_grid_source" "var onQueuedScanRetry:"
assert_file_contains \
  "$queue_manager_source" \
  "private var currentPathIsConstrained = false"
assert_file_contains \
  "$queue_manager_source" \
  "private var currentPathIsExpensive = false"
assert_file_contains \
  "$queue_manager_source" \
  "var allowsAutomaticNetworkWorkOnCurrentPath: Bool"
assert_file_contains \
  "$queue_inference_dispatch_source" \
  "guard allowsAutomaticNetworkWorkOnCurrentPath,"
assert_file_contains \
  "$queue_inference_watchdog_source" \
  "self.allowsAutomaticNetworkWorkOnCurrentPath else"
assert_file_count \
  "$queue_inference_dispatch_source" \
  6 \
  "allowsAutomaticNetworkWorkOnCurrentPath"
assert_file_count \
  "$queue_inference_recovery_source" \
  6 \
  "allowsAutomaticNetworkWorkOnCurrentPath"
assert_file_count \
  "$queue_inference_hydration_source" \
  2 \
  "allowsAutomaticNetworkWorkOnCurrentPath"
assert_file_count \
  "$queue_inference_reconciliation_source" \
  1 \
  "allowsAutomaticNetworkWorkOnCurrentPath"
assert_file_count \
  "$queue_inference_retry_source" \
  3 \
  "allowsAutomaticNetworkWorkOnCurrentPath"
assert_file_count \
  "$queue_inference_watchdog_source" \
  1 \
  "allowsAutomaticNetworkWorkOnCurrentPath"
assert_file_count \
  "$queue_upload_sync_source" \
  2 \
  "Set<String>(liveTasks.compactMap { task -> String? in"
assert_file_count \
  "$queue_upload_dispatch_source" \
  1 \
  "Set<String>(liveTasks.compactMap { task -> String? in"
assert_file_contains \
  "$queue_replay_source" \
  "Set<String>(allTasks.compactMap { task -> String? in"
assert_file_contains \
  "$queue_upload_dispatch_source" \
  "func queuedUploadRequest("
assert_file_contains \
  "$queue_upload_dispatch_source" \
  "request.allowsConstrainedNetworkAccess = false"
assert_file_contains \
  "$queue_upload_dispatch_source" \
  "request.allowsExpensiveNetworkAccess ="
assert_file_contains "$queue_upload_sync_source" "finalPolicy.isOnline"
assert_file_contains \
  "$queue_upload_dispatch_source" \
  "var entriesByScanId: [String: [UploadDispatchEntry]]"
assert_file_contains \
  "$queue_upload_dispatch_source" \
  "let durableOwnership = BackgroundAccountWorkOwnership("
assert_file_contains \
  "$queue_upload_dispatch_source" \
  "guard await queueActor.activateBackgroundAccountWork("
assert_file_contains \
  "$queue_upload_dispatch_source" \
  "var uploadTasks: [URLSessionUploadTask] = []"
assert_file_contains \
  "$queue_upload_dispatch_source" \
  "guard retainBackgroundAccountWork("
assert_file_contains \
  "$queue_upload_dispatch_source" \
  "uploadTasks.count == entries.count"
assert_file_contains \
  "$queue_upload_dispatch_source" \
  "for uploadTask in uploadTasks"
assert_file_before \
  "$queue_upload_dispatch_source" \
  "guard await queueActor.activateBackgroundAccountWork(" \
  "let task = session.uploadTask("
assert_file_before \
  "$queue_upload_dispatch_source" \
  "guard retainBackgroundAccountWork(" \
  "uploadTask.resume()"
assert_file_contains \
  "$queue_upload_sync_source" \
  "candidateScanIds: undispatchedScanIDs"
assert_file_contains \
  "$background_database_upload_lifecycle_source" \
  'message: "Recovered an upload claim without an active task."'
assert_file_contains \
  "$background_database_inference_lifecycle_source" \
  'message: "Recovered an inference claim without an active task."'
assert_file_contains \
  "$queue_state_source" \
  "func isManualRetryEligible("
assert_file_contains \
  "$queue_state_source" \
  "guard self != .externalImport else { return false }"
assert_file_contains \
  "$queued_scan_snapshot_source" \
  "queueState.isManualRetryEligible("
assert_file_contains \
  "$queued_context_source" \
  "queueState.isManualRetryEligible("
assert_file_contains \
  "$queue_durability_source" \
  "guard scan.queueState != .externalImport else { return false }"
assert_file_contains \
  "$ui_test_source" \
  'app.buttons["AudioPlaybackControl_ui_test_queued_audio_handoff.wav"]'
assert_file_contains "$ui_test_source" 'app.buttons["FieldChatToolbarButton"]'
assert_file_contains "$ui_test_source" 'app.buttons["InsightShareButton"]'

protected_case_count=0
while IFS="|" read -r \
  protected_case_name \
  protected_display_name \
  protected_suite_name; do
  [[ -n "$protected_case_name" ]] \
    || fail "Critical-result validator emitted an empty protected test-case name."

  # XCResult includes argument labels for parameterized Swift Testing cases.
  # Swift declarations still begin with the base function name.
  protected_declaration_name="${protected_case_name%%(*}"
  protected_declarations="$(
    grep -REn \
      --include='*.swift' \
      "^[[:space:]]*(@Test(\\([^)]*\\))?[[:space:]]+)?func[[:space:]]+${protected_declaration_name}[[:space:]]*\\(" \
      "$ios_test_sources" \
      || true
  )"
  protected_declaration_count="$(
    printf '%s\n' "$protected_declarations" \
      | awk 'NF { count += 1 } END { print count + 0 }'
  )"
  if [[ "$protected_declaration_count" != "1" ]]; then
    fail \
      "Critical-result validator requires exactly one Swift declaration for $protected_case_name; found $protected_declaration_count."
  fi

  protected_declaration_file="${protected_declarations%%:*}"
  protected_declaration_tail="${protected_declarations#*:}"
  protected_declaration_line="${protected_declaration_tail%%:*}"
  protected_annotation_start="$protected_declaration_line"
  if (( protected_annotation_start > 1 )); then
    protected_annotation_start=$((protected_annotation_start - 1))
  fi
  protected_annotation="$(
    sed -n \
      "${protected_annotation_start},${protected_declaration_line}p" \
      "$protected_declaration_file"
  )"
  if ! grep -Eq \
    '^[[:space:]]*@Test([[:space:](]|$)' \
    <<<"$protected_annotation"; then
    # XCTest discovers zero-argument test* methods, including methods declared
    # in an extension of a suite inheriting through a shared fixture base.
    # Require the actual XCTestCase ancestry; a similarly named helper is not
    # sufficient evidence that the runner discovers this protected case.
    if [[ "$protected_case_name" != test* ]] \
      || [[ -n "$protected_display_name" ]] \
      || ! grep -Eq "func[[:space:]]+${protected_declaration_name}[[:space:]]*\\([[:space:]]*\\)" <<<"$protected_annotation" \
      || ! python3 - "$ios_test_sources" "$protected_suite_name" <<'PY'
from pathlib import Path
import re
import sys

parents = {}
for path in Path(sys.argv[1]).rglob("*.swift"):
    for name, bases in re.findall(r"\bclass\s+(\w+)\s*:\s*([^{}]+)\{", path.read_text()):
        parents[name] = [base.strip() for base in bases.split(",")]
pending, visited = [sys.argv[2]], set()
while pending:
    name = pending.pop()
    if name == "XCTestCase":
        sys.exit(0)
    if name not in visited:
        visited.add(name)
        pending.extend(parents.get(name, []))
sys.exit(1)
PY
    then
      fail \
        "Critical-result validator references a declaration not discoverable by Swift Testing or XCTest: $protected_case_name"
    fi
  fi
  if [[ -n "$protected_display_name" ]] \
    && ! grep -Fq \
      "@Test(\"${protected_display_name}\"" \
      <<<"$protected_annotation"; then
    fail \
      "Critical-result validator display name is not bound to $protected_case_name: $protected_display_name"
  fi
  if ! grep -Eq \
    "^[[:space:]]*(final[[:space:]]+)?(struct|class|extension|enum)[[:space:]]+${protected_suite_name}([[:space:]:{]|$)" \
    "$protected_declaration_file"; then
    fail \
      "Critical-result validator maps $protected_case_name to $protected_suite_name, but that suite is not declared in $protected_declaration_file."
  fi
  protected_case_count=$((protected_case_count + 1))
done < <(
  awk '
    /assert_suite_has_passed_test_case \\/ {
      in_call = 1
      quoted_count = 0
      primary_suite = ""
      required_case = ""
      alternate_case = ""
      next
    }
    in_call && match($0, /"[^"]*"/) {
      value = substr($0, RSTART + 1, RLENGTH - 2)
      quoted_count += 1
      if (quoted_count == 2) {
        primary_suite = value
      } else if (quoted_count == 4) {
        required_case = value
      } else if (quoted_count == 5) {
        alternate_case = value
      }
    }
    in_call && $0 !~ /\\[[:space:]]*$/ {
      printf "%s|%s|%s\n", required_case, alternate_case, primary_suite
      in_call = 0
    }
  ' "$critical_results_check"
)
[[ "$protected_case_count" == "103" ]] \
  || fail \
    "Expected 103 exact protected iOS test cases; found $protected_case_count."

for exact_scan_regression in \
  "consentRequiredFailuresStayOutOfNetworkCircuitForVisualAndNonVisual" \
  "providerAdmissionFailuresStayOutOfNetworkCircuitForVisualAndNonVisual" \
  "queueBackedConnectivityFailuresUseQueuedPresentationForVisualAndNonVisual" \
  "queueBackedAttemptRequiresForegroundGenerationForAllMedia" \
  "retiredQueueOwnerStillPublishesQueuedAfterTransportSuccess" \
  "queueBackedServerFailureDoesNotMasqueradeAsConnectivityLoss" \
  "queueLessTransportFailureKeepsReviewedNetworkTimeoutPresentation" \
  "staleAttemptForSameScanCannotOverwriteReplacementGeneration" \
  "recoveredBackgroundResultCanReplaceExactReleasedAttempt" \
  "recoveredQueuedResultCanReplaceExactRetainedPresentation" \
  "recoveredQueuedResultRejectsStaleOrMismatchedScan" \
  "queueBackedIdentifyReturnsFirstTransportFailureWithoutInlineReplay(isProFunded:)" \
  "queueLessIdentifyRetainsOneReviewedInlineTransportReplay(isProFunded:)" \
  "observationRejectionStaysTerminalAndOutOfNetworkCircuitForVisualAndNonVisual" \
  "testEdgeFunctionSelfHealingRefreshesInvalidSessionBeforeRetry" \
  "scheduledServerFailureRetryBreaksStatusUploadDeadlock" \
  "scheduledServerFailureMarkerIsReadFromDurableStore" \
  "testMarkScanAsStagedPreservesScheduledServerFailureRetry" \
  "testScheduleInferenceRetryUsesMonotonicMirroredAttempt" \
  "testInferenceRetryCannotOverrideCompletedCloudOwnership" \
  "testManualRetryResetsBudgetForDescriptionOnlyScan" \
  "consentReapprovalResumesOnlyNewestOwnedFundedScan" \
  "consentReapprovalSkipsUnownedOrUnfundedScans" \
  "testCompleteOnboardingResumesConsentBlockedScanForCurrentAccount" \
  "testCompleteOnboardingDoesNotResumeWithoutCurrentAccount" \
  "pausedScansCannotBeClaimedOrReconciled" \
  "testReconcileOrphanedUploadingScansResetsOrphansKeepsActive" \
  "pendingFetchPagesPastDelayedAndLocallyBlockedRowsWithoutStarvingRunnableWork" \
  "pendingFetchPrioritizesFundingAndPreservesTierOrder" \
  "emptyPendingQuarantineIsAtomicAndStateBound" \
  "unsyncedCountIncludesOnlyAutomaticallyRunnableScans" \
  "uploadBatchSelectionSkipsBlockedHeadRowsAndPacksLaterWork" \
  "testMediaStagingContractRejectsEmptyFilesBeforeUpload" \
  "testRetryQueuedScanNowRejectsLegacyExternalImport" \
  "testLifecycleInterruptionFencesOverlappingStillCapture" \
  "testLifecycleInterruptionCancelsPendingVideoStartupWithoutAdmission" \
  "cloudDeletionRequiresExplicitNetworkConfirmation" \
  "cloudDeletionRetriesNeverEnterAnUnrecoverableState" \
  "cloudDeletionDrainIsProcessSingleFlight" \
  "testExploreShareSendsMissingScanRecoveryPayload" \
  "testMissingScanRecoveryNeverRacesActiveOrRetryableIngestion" \
  "testExploreMediaIncidentsAndLifecycleNotificationsDecode" \
  "testExploreMediaIncidentsRejectsUnknownSuccessShape" \
  "testUploadStagedVideoFilesRejectsEmptyFileBeforeSigning" \
  "testDeleteScanRejectsUnconfirmedSuccessResponse"; do
  assert_file_contains "$critical_results_check" "$exact_scan_regression"
done

for startup_requirement in \
  "fetch-depth: 0" \
  "merge_group:" \
  "bash scripts/test-ci-detect-startup-safety-source-changes.sh" \
  "runs-on: xcode-27" \
  "/Applications/Xcode_27.0.app/Contents/Developer" \
  "-onlyUsePackageVersionsFromResolvedFile" \
  "-disableAutomaticPackageResolution"; do
  grep -Fq -- "$startup_requirement" "$startup_workflow" \
    || fail "Startup Safety is missing its shared toolchain invariant: $startup_requirement"
done
for startup_scope_path in \
  "apps/ios/Merian/Models/Schema/SchemaV54.swift" \
  "apps/ios/Merian/Models/Schema/SchemaV54ScanSnapshots.swift" \
  "apps/ios/Merian/Models/Schema/SchemaV54QueueSnapshots.swift" \
  "apps/ios/Merian/Models/Schema/SchemaV55.swift" \
  "apps/ios/Merian/Models/ActiveSchema/LocalAnalysisStateRecord.swift" \
  "apps/ios/Merian/Models/Schema/SchemaV56ScanSnapshots.swift" \
  "apps/ios/Merian/Models/Schema/SchemaV56QueueSnapshots.swift" \
  "apps/ios/Merian/Models/Schema/SchemaV57.swift" \
  "apps/ios/Merian/Models/Schema/SchemaV57ScanSnapshots.swift" \
  "apps/ios/Merian/Models/Schema/SchemaV57QueueSnapshots.swift" \
  "apps/ios/Merian/Models/Schema/SchemaV58.swift" \
  "apps/ios/MerianTests/Models/LocalAnalysisStateRecordTests.swift" \
  "apps/ios/Merian/Core/UI/Components/AsyncLocalImageView.swift" \
  "apps/ios/Merian/Core/UI/Modifiers/ImageRecoveryReloadModifier.swift" \
  "apps/ios/Merian/Core/UI/Components/ScanThumbnail.swift" \
  "apps/ios/Merian/Core/UI/Services/ScanThumbnailLoader.swift" \
  "apps/ios/Merian/Features/Explore/Shared/Media/Components/ExploreHeroImageView.swift" \
  "apps/ios/Merian/Features/Explore/Feed/Components/Composer/ExplorePostComposerImageView.swift" \
  "apps/ios/Merian/Features/Profile/UserProfile/Components/Publications/ProfilePublicScanImageView.swift" \
  "apps/ios/MerianTests/Core/UI/ScanThumbnailLoaderTests.swift" \
  "apps/ios/MerianTests/Core/Data/Images/LocalScanMediaRecoveryRevisionTests.swift" \
  "apps/ios/MerianTests/Core/Data/Images/LocalImageLoaderTests+RecoveryEvidence.swift" \
  "apps/ios/Merian/Core/Data/Database/ScanRepository.swift" \
  "apps/ios/Merian/Core/Data/Images/Services/ScanMediaRecoveryRegistrationService.swift" \
  "apps/ios/Merian/Core/Data/OfflineSync/OfflineQueueManager.swift" \
  "apps/ios/MerianTests/Core/Data/Database/CoreDataIntegrationArchitectureTests.swift" \
  "apps/ios/MerianTests/Core/Data/Images/ScanMediaRecoveryRegistrationTests.swift" \
  "apps/ios/MerianTests/Core/Data/OfflineSync/QueueActorCacheTests.swift" \
  "apps/ios/MerianTests/Core/Data/OfflineSync/ProfileActorCacheTests.swift"; do
  assert_file_contains "$startup_scope_detector" "$startup_scope_path"
done
for startup_suite in \
  "LocalScanMediaRecoveryRevisionTests" \
  "ScanThumbnailLoaderTests" \
  "ModelStoreRecoveryCoordinatorTests" \
  "StartupStoreDiagnosticTests" \
  "StoreRecoveryArtifactArchiverTests" \
  "StoreRecoveryArchitectureTests" \
  "ModelContainerBootstrapperTests" \
  "PersistentStoreBootstrapSessionTests" \
  "StartupStoreFenceTests" \
  "SharedMediaNativeAppAdmissionTests" \
  "SharedMediaNativeAccountLifetimeTests" \
  "NativeMediaSceneLifecycleTests" \
  "AppLifecycleManagerTests" \
  "AppRootArchitectureTests" \
  "AppRootPresentationTests" \
  "LocalImageLoaderTests" \
  "CloudScanImageRepairActorTests" \
  "ScanMediaRecoveryRegistrationTests" \
  "ImageLoadingArchitectureTests" \
  "CoreDataIntegrationArchitectureTests" \
  "QueueActorCacheTests" \
  "ProfileActorCacheTests" \
  "MigrationPlanTests"; do
  assert_file_contains \
    "$startup_workflow" \
    "-only-testing:merianTests/$startup_suite"
done
if grep -Fq "macos-latest" "$startup_workflow"; then
  fail "Startup Safety must use the same reviewed macOS/Xcode baseline."
fi
if grep -Eq '^[[:space:]]+paths(-ignore)?:' "$startup_workflow"; then
  fail "Startup Safety must resolve its complete scope in-workflow, without event path filters."
fi
assert_no_runner_context_in_job_env "$startup_workflow"

echo "iOS build-and-test workflow contract passed."
