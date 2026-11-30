import {
  assert,
  assertEquals,
  assertMatch,
  assertStringIncludes,
} from "@std/assert";

const workflowsDirectory = new URL(
  "../../../../.github/workflows/",
  import.meta.url,
);
const setupDenoActionUrl = new URL(
  "../../../../.github/actions/setup-deno/action.yml",
  import.meta.url,
);
const functionsDenoConfig = new URL("../deno.json", import.meta.url);
const REMOTE_ACTION_PATTERN =
  /^[A-Za-z0-9_.-]+\/[A-Za-z0-9_.-]+(?:\/[A-Za-z0-9_.-]+)*@[0-9a-f]{40}(?:\s+#\s+v?\S+)?$/;

async function workflowSources(): Promise<Array<[string, string]>> {
  const sources: Array<[string, string]> = [];
  for await (const entry of Deno.readDir(workflowsDirectory)) {
    if (
      entry.isFile &&
      (entry.name.endsWith(".yml") || entry.name.endsWith(".yaml"))
    ) {
      sources.push([
        entry.name,
        await Deno.readTextFile(new URL(entry.name, workflowsDirectory)),
      ]);
    }
  }
  return sources.sort(([left], [right]) => left.localeCompare(right));
}

Deno.test("production workflows pin remote actions and declare permissions", async () => {
  const sources = await workflowSources();
  assert(sources.length > 0);

  for (const [name, source] of sources) {
    assertMatch(
      source,
      /^permissions:\n(?:[ ]{2}[a-z-]+: (?:read|write|none)\n)+/m,
      `${name} must declare explicit top-level token permissions.`,
    );

    for (const line of source.split("\n")) {
      const action = line.match(/^\s*uses:\s*(\S.*)$/)?.[1];
      if (!action || action.startsWith("./")) continue;
      assertMatch(
        action,
        REMOTE_ACTION_PATTERN,
        `${name} uses a mutable or malformed remote action reference: ${action}`,
      );
    }
  }

  const setupDenoAction = await Deno.readTextFile(setupDenoActionUrl);
  for (const line of setupDenoAction.split("\n")) {
    const action = line.match(/^\s*uses:\s*(\S.*)$/)?.[1];
    if (!action || action.startsWith("./")) continue;
    assertMatch(
      action,
      REMOTE_ACTION_PATTERN,
      `setup-deno/action.yml uses a mutable or malformed remote action reference: ${action}`,
    );
  }
});

Deno.test("every Deno workflow uses the bounded exact-version installer", async () => {
  const sources = await workflowSources();
  const setupDenoAction = await Deno.readTextFile(setupDenoActionUrl);
  let localSetupCount = 0;
  let versionInputCount = 0;

  for (const [name, source] of sources) {
    assert(
      !source.includes("uses: denoland/setup-deno@"),
      `${name} bypasses the repository's bounded Deno installer`,
    );
    localSetupCount += source.match(/uses: \.\/\.github\/actions\/setup-deno/g)
      ?.length ?? 0;
    versionInputCount += source.match(/deno-version: v2\.9\.4/g)?.length ?? 0;
  }

  assert(localSetupCount > 0, "No workflow uses the pinned Deno installer.");
  assertEquals(
    versionInputCount,
    localSetupCount,
    "Every Deno installer invocation must request the exact reviewed version.",
  );
  assertEquals(
    setupDenoAction.match(
      /uses: denoland\/setup-deno@22d081ff2d3a40755e97629de92e3bcbfa7cf2ed/g,
    )
      ?.length ?? 0,
    3,
    "The shared installer must make exactly three bounded attempts with the reviewed action SHA.",
  );
  assertEquals(
    setupDenoAction.match(/continue-on-error: true/g)?.length ?? 0,
    2,
    "Only the first two Deno installation attempts may tolerate failure.",
  );
  for (
    const fragment of [
      "steps.setup_deno_attempt_1.outcome == 'failure'",
      "steps.setup_deno_attempt_2.outcome == 'failure'",
      'expected_version="${EXPECTED_DENO_VERSION#v}"',
      'actual_version="$(deno --version | awk',
      'if [ "$actual_version" != "$expected_version" ]; then',
    ]
  ) {
    assertStringIncludes(setupDenoAction, fragment);
  }
});

Deno.test("first-party JavaScript actions use Node 24-era majors", async () => {
  const minimumMajor = new Map([
    ["checkout", 6],
    ["setup-node", 5],
    ["upload-artifact", 6],
    ["cache/restore", 5],
    ["cache/save", 5],
  ]);

  for (const [name, source] of await workflowSources()) {
    for (const line of source.split("\n")) {
      const action = line.match(
        /^\s*uses:\s*actions\/([^@]+)@[0-9a-f]{40}\s+#\s+v([0-9]+)\./,
      );
      if (!action || !minimumMajor.has(action[1])) continue;

      const major = Number(action[2]);
      assert(
        major >= (minimumMajor.get(action[1]) ?? Number.MAX_SAFE_INTEGER),
        `${name} uses a Node 20-era actions/${action[1]} major.`,
      );
    }
  }
});

Deno.test("uploaded artifacts are unique across workflow reruns", async () => {
  for (const [name, source] of await workflowSources()) {
    const lines = source.split("\n");
    for (let index = 0; index < lines.length; index++) {
      if (!lines[index].includes("uses: actions/upload-artifact@")) continue;

      const artifactName = lines.slice(index + 1, index + 12)
        .map((line) => line.match(/^\s+name:\s*(.+)$/)?.[1])
        .find((value) => value !== undefined);
      assert(
        artifactName?.includes("${{ github.run_attempt }}"),
        `${name}:${index + 1} has an artifact name that can collide on rerun.`,
      );
    }
  }
});

Deno.test("workflow secrets are scoped below the job environment", async () => {
  const sources = await workflowSources();

  for (const [name, source] of sources) {
    for (const line of source.split("\n")) {
      if (!line.includes("secrets.")) continue;
      const indentation = line.length - line.trimStart().length;
      assert(
        indentation >= 10,
        `${name} exposes a secret at workflow/job scope: ${line.trim()}`,
      );
    }
  }
});

Deno.test("production Supabase CLI telemetry is disabled at job scope", async () => {
  const deployWorkflow = await Deno.readTextFile(
    new URL("deploy.yml", workflowsDirectory),
  );
  const telemetryOptOut = deployWorkflow.indexOf(
    '      SUPABASE_TELEMETRY_DISABLED: "1"',
  );
  const deployJob = deployWorkflow.indexOf("  deploy:");
  const steps = deployWorkflow.indexOf("    steps:", deployJob);

  assert(
    deployJob >= 0 && telemetryOptOut > deployJob && telemetryOptOut < steps,
    "The production job must disable Supabase telemetry before any CLI step runs.",
  );
});

Deno.test("Supabase candidate validation is reusable and production-isolated", async () => {
  const [candidateWorkflow, deployWorkflow, codeowners] = await Promise.all([
    Deno.readTextFile(
      new URL("supabase-candidate-validation.yml", workflowsDirectory),
    ),
    Deno.readTextFile(new URL("deploy.yml", workflowsDirectory)),
    Deno.readTextFile(new URL("../CODEOWNERS", workflowsDirectory)),
  ]);

  assertStringIncludes(candidateWorkflow, "  pull_request:");
  for (
    const path of [
      "_shared/captureSourceCollector_test.ts",
      "_shared/captureSourceEvidence_test.ts",
      "_shared/analysisHistory/initialEvidenceManifest_test.ts",
      "_shared/analysisHistory/initialEvidenceStaging_test.ts",
      "_shared/analysisHistory/initialEvidenceRetention_test.ts",
      "_shared/analysisHistory/initialEvidenceRecovery_test.ts",
      "_shared/analysisHistory/initialEvidenceRepository_test.ts",
      "_shared/analysisHistory/initialEvidenceCapturePlan_test.ts",
      "_shared/analysisHistory/initialCaptureAudioStaging_test.ts",
      "_shared/analysisHistory/initialCaptureAudioStageRepository_test.ts",
      "_tests/initialPhotoPreparationMigration.test.ts",
      "_tests/initialCaptureStagingPlanMigration.test.ts",
      "_tests/initialCaptureAudioStagesMigration.test.ts",
      "_tests/initialCaptureAudioAdoptionDb.test.ts",
      "_tests/initialCaptureClientStageDb.test.ts",
      "_tests/privateCaptureAdmissionDb.test.ts",
      "_tests/privateCaptureRetentionDb.test.ts",
      "_shared/analysisHistory/privateCaptureIntent_test.ts",
      "_shared/analysisHistory/initialCaptureClientStaging_test.ts",
      "upload-capture-stage/route_test.ts",
    ]
  ) {
    assertEquals(
      candidateWorkflow.split(`supabase/functions/${path}`).length - 1,
      2,
      `Capture source/retention boundary must be type-checked and tested: ${path}`,
    );
  }
  assertEquals(
    candidateWorkflow.split(
      "supabase/functions/_shared/analysisHistory/publicPhotoStorage_test.ts",
    ).length - 1,
    2,
    "Publication credential separation must be type-checked and tested on the candidate",
  );
  assertEquals(
    candidateWorkflow.split(
      "supabase/functions/_shared/analysisHistory/videoProvenance_test.ts",
    ).length - 1,
    2,
    "Video provenance must be included in both candidate type-check and helper-test lists",
  );
  assertEquals(
    candidateWorkflow.split(
      "supabase/functions/_shared/analysisHistory/videoManifest_test.ts",
    ).length - 1,
    2,
    "Video manifest must be included in both candidate type-check and helper-test lists",
  );
  assertEquals(
    candidateWorkflow.split(
      "supabase/functions/_shared/analysisHistory/videoAdmission_test.ts",
    ).length - 1,
    2,
    "Prepared video request must be included in both candidate type-check and helper-test lists",
  );
  assertEquals(
    candidateWorkflow.split(
      "supabase/functions/_shared/analysisHistory/videoAudioContainer_test.ts",
    ).length - 1,
    2,
    "Prepared video companion must be included in both candidate type-check and helper-test lists",
  );
  assertEquals(
    candidateWorkflow.split(
      "supabase/functions/_shared/analysisHistory/videoFrameContainer_test.ts",
    ).length - 1,
    2,
    "Prepared video frames must be included in both candidate type-check and helper-test lists",
  );
  assertEquals(
    candidateWorkflow.split(
      "supabase/functions/_shared/analysisHistory/retainedVideoEnvelope_test.ts",
    ).length - 1,
    2,
    "Retained video envelope must be included in both candidate type-check and helper-test lists",
  );
  assertEquals(
    candidateWorkflow.split(
      "supabase/functions/_shared/analysisHistory/retainedVideoStructure_test.ts",
    ).length - 1,
    2,
    "Retained video structure must be included in both candidate type-check and helper-test lists",
  );
  assertEquals(
    candidateWorkflow.split(
      "supabase/functions/_shared/analysisHistory/retainedVideoContainer_test.ts",
    ).length - 1,
    2,
    "Retained source verifier must be included in both candidate type-check and helper-test lists",
  );
  assertEquals(
    candidateWorkflow.split(
      "supabase/functions/_shared/analysisHistory/videoSourceFingerprint_test.ts",
    ).length - 1,
    2,
    "Held video fingerprint must run in both candidate type-check and helper-test lists",
  );
  for (
    const suite of [
      "observationVideoFingerprintMigrationContract.test.ts",
      "observationVideoFingerprintDb.test.ts",
      "observationVideoCohortMigrationContract.test.ts",
      "observationVideoCohortDb.test.ts",
      "observationVideoStorageMigrationContract.test.ts",
      "observationVideoStorageDb.test.ts",
      "observationVideoReservationMigrationContract.test.ts",
      "observationVideoReservationDb.test.ts",
      "observationVideoRetirementDb.test.ts",
      "observationVideoEvidenceDb.test.ts",
      "observationVideoEvidenceMigrationContract.test.ts",
    ]
  ) {
    assertEquals(
      candidateWorkflow.split(`supabase/functions/_tests/${suite}`).length - 1,
      2,
      `${suite} must run in both candidate type-check and helper-test lists`,
    );
  }
  assertEquals(
    candidateWorkflow.split(
      "supabase/functions/_shared/analysisHistory/videoCohort_test.ts",
    ).length - 1,
    2,
    "Held video inventory must run in both candidate type-check and helper-test lists",
  );
  assertEquals(
    candidateWorkflow.split(
      "supabase/functions/_shared/analysisHistory/videoSourceReservation_test.ts",
    ).length - 1,
    2,
    "Prepared video source contract must run in both candidate lists",
  );
  assertEquals(
    candidateWorkflow.split(
      "supabase/functions/_shared/analysisHistory/videoSourceRetirement_test.ts",
    ).length - 1,
    2,
  );
  assertEquals(
    candidateWorkflow.split(
      "supabase/functions/_shared/analysisHistory/videoEvidence_test.ts",
    ).length - 1,
    2,
    "Prepared video upload contract must run in both candidate lists",
  );
  assertEquals(
    candidateWorkflow.split(
      "supabase/functions/_shared/analysisHistory/videoMaterialization_test.ts",
    ).length - 1,
    2,
    "Prepared video byte materialization must run in both candidate lists",
  );
  assertEquals(
    candidateWorkflow.split(
      "supabase/functions/_shared/analysisHistory/videoEvidenceRepository_test.ts",
    ).length - 1,
    2,
    "Prepared video RPC adapter must run in both candidate lists",
  );
  assertEquals(
    candidateWorkflow.split(
      "supabase/functions/_shared/analysisHistory/videoUpload_test.ts",
    ).length - 1,
    2,
    "Prepared video upload coordinator must run in both candidate lists",
  );
  assertEquals(
    candidateWorkflow.split(
      "supabase/functions/_shared/analysisHistory/videoReader_test.ts",
    ).length - 1,
    2,
    "Video reader must be included in both candidate type-check and helper-test lists",
  );
  assertEquals(
    candidateWorkflow.split(
      "supabase/functions/_shared/initialAnalysis/admission_test.ts",
    ).length - 1,
    2,
    "Initial admission parity must run in both candidate type-check and helper-test lists",
  );
  assertEquals(
    candidateWorkflow.split(
      "supabase/functions/_shared/initialAnalysis/transport_test.ts",
    ).length - 1,
    2,
    "Initial transport must run in both candidate type-check and helper-test lists",
  );
  const helperStep = candidateWorkflow.split(
    "- name: Test shared Edge helpers",
  )[1]
    ?.split("- name:")[0];
  assert(helperStep, "Candidate helper step must remain explicit");
  assertEquals(
    helperStep.match(/--allow-read=([^\s]+)/)?.[1],
    "supabase/functions,../apps/web,supabase/migrations/20261010005747_prepare_video_source_fingerprint_parity.sql,supabase/migrations/20261010015758_prepare_video_cohort_inventory.sql,supabase/migrations/20261010024956_prepare_video_cohort_storage.sql,supabase/migrations/20261010040600_prepare_video_source_reservation.sql,supabase/migrations/20261010054046_prepare_video_evidence_allocation.sql,supabase/migrations/20261010135143_prepare_video_execution_evidence_guard.sql,supabase/migrations/20261010142136_prepare_video_initial_admission.sql,supabase/migrations/20261010144617_prepare_private_video_dispatch.sql,supabase/migrations/20261010150954_prepare_private_video_outcome_recovery.sql,supabase/migrations/20261010161048_prepare_private_video_draft_persistence.sql,supabase/migrations/20261010162902_prepare_private_video_accounting.sql,supabase/migrations/20261010164735_prepare_private_video_terminal_settlement.sql,supabase/migrations/20261010170334_prepare_private_video_completion.sql,supabase/migrations/20261010173424_prepare_video_history_reader.sql,supabase/migrations/20261011070945_prepare_initial_analysis_admission.sql,supabase/migrations/20261114192749_prepare_composition_source_contract.sql,supabase/migrations/20261114212929_prepare_composition_source_ownership.sql,supabase/migrations/20261114221256_prepare_composition_execution_evidence_guard.sql,supabase/migrations/20261120184235_preserve_initial_photo_preparation.sql,supabase/migrations/20261120194518_validate_initial_capture_staging_plan.sql,supabase/migrations/20261120195723_prepare_initial_capture_audio_stages.sql,supabase/migrations/20261120200525_repair_capture_stage_deletion_trigger.sql,supabase/migrations/20261120200815_integrate_capture_stage_private_erasure.sql,supabase/migrations/20261120202921_adopt_capture_audio_stage_after_retention.sql,supabase/migrations/20261120203942_extend_private_capture_stage_client_inventory.sql,supabase/migrations/20261120205233_seal_private_capture_stage_admission.sql,supabase/migrations/20261121192558_allow_full_aspect_photo_selection.sql",
    "Helper reads must include reviewed video and initial admission migration fixtures without broadening filesystem access",
  );
  assertStringIncludes(candidateWorkflow, "  merge_group:");
  assertStringIncludes(candidateWorkflow, "  workflow_dispatch:");
  assertStringIncludes(candidateWorkflow, "  workflow_call:");
  assert(
    !/^\s{4}paths(?:-ignore)?:/m.test(candidateWorkflow),
    "Candidate validation must report on every pull request and scope work inside the workflow.",
  );
  assertStringIncludes(
    candidateWorkflow,
    "bash scripts/test-ci-detect-supabase-candidate-source-changes.sh",
  );
  assertStringIncludes(
    candidateWorkflow,
    "bash scripts/ci-detect-supabase-candidate-source-changes.sh",
  );
  assertStringIncludes(candidateWorkflow, "needs: scope");
  assertStringIncludes(
    candidateWorkflow,
    "if: needs.scope.outputs.should_run == 'true'",
  );
  assertStringIncludes(candidateWorkflow, "candidate-readiness:");
  assertStringIncludes(candidateWorkflow, "name: Candidate readiness");
  assertStringIncludes(candidateWorkflow, "if: always()");
  assertStringIncludes(
    candidateWorkflow,
    'if [ "$SCOPE_RESULT" != "success" ]; then',
  );
  assertStringIncludes(
    candidateWorkflow,
    'if [ "$VALIDATION_RESULT" != "success" ]; then',
  );
  assertStringIncludes(candidateWorkflow, "deno-version: v2.9.4");
  assertStringIncludes(candidateWorkflow, "version: 2.109.1");
  assertStringIncludes(candidateWorkflow, "fetch-depth: 0");
  assertStringIncludes(candidateWorkflow, "persist-credentials: false");
  assertStringIncludes(candidateWorkflow, "git status --porcelain");
  assertStringIncludes(candidateWorkflow, "supabase db start");
  const registryFallback =
    `run: echo 'SUPABASE_INTERNAL_IMAGE_REGISTRY=' >> "$GITHUB_ENV"`;
  const registryFallbackPosition = candidateWorkflow.indexOf(registryFallback);
  const cliVersionCheckPosition = candidateWorkflow.indexOf(
    "run: bash supabase/scripts/require_supabase_cli_version.sh",
  );
  assert(
    cliVersionCheckPosition >= 0 &&
      registryFallbackPosition > cliVersionCheckPosition &&
      registryFallbackPosition < candidateWorkflow.indexOf("supabase db start"),
    "The pinned CLI must regain built-in registry fallback before disposable database startup.",
  );
  assert(
    !deployWorkflow.includes("SUPABASE_INTERNAL_IMAGE_REGISTRY"),
    "The disposable-check registry override must not alter the production job.",
  );
  assertStringIncludes(
    candidateWorkflow,
    "bash supabase/scripts/test_database_catalogs.sh",
  );
  assertStringIncludes(
    candidateWorkflow,
    "python3 -B supabase/scripts/test_historical_gemini_database.py --normal-container supabase_db_merian",
  );
  assertStringIncludes(candidateWorkflow, "supabase db lint --local");
  assertStringIncludes(candidateWorkflow, "supabase db advisors --local");
  assertStringIncludes(candidateWorkflow, "supabase stop --no-backup");
  const focusedWorkflowSecurityReadScope =
    "--allow-read=supabase/functions/deno.json,../.github/workflows,../.github/actions/setup-deno,../.github/CODEOWNERS";
  assertStringIncludes(candidateWorkflow, focusedWorkflowSecurityReadScope);
  assert(!deployWorkflow.includes("supabase db start"));
  assert(
    !deployWorkflow.includes(
      "python3 -B supabase/scripts/test_historical_gemini_database.py --normal-container supabase_db_merian",
    ),
  );
  assert(
    !candidateWorkflow.includes("environment: Production") &&
      !candidateWorkflow.includes("secrets.") &&
      !candidateWorkflow.includes("supabase db push") &&
      !candidateWorkflow.includes("deploy_function_batches.sh") &&
      !candidateWorkflow.includes("verify_production_release_holds.ts"),
    "Candidate validation must not receive production access or perform production mutations.",
  );

  const prerequisite = deployWorkflow.indexOf(
    "fresh-candidate-validation:\n    name: Validate candidate without production access",
  );
  const reusableCall = deployWorkflow.indexOf(
    "uses: ./.github/workflows/supabase-candidate-validation.yml",
    prerequisite,
  );
  const reuseResolver = deployWorkflow.indexOf("  validation-reuse:");
  const validationGate = deployWorkflow.indexOf(
    "  candidate-validation:",
    reusableCall,
  );
  assert(
    reuseResolver >= 0 && prerequisite > reuseResolver &&
      validationGate > reusableCall,
  );
  assertStringIncludes(
    deployWorkflow,
    "needs: [validation-reuse, fresh-candidate-validation]",
  );
  assertStringIncludes(deployWorkflow, "resolve_candidate_validation_reuse.ts");
  assertStringIncludes(
    deployWorkflow,
    "if: needs.validation-reuse.outputs.reuse == 'false'",
  );
  const holdJob = deployWorkflow.indexOf("  production-hold:", validationGate);
  const holdDependency = deployWorkflow.indexOf(
    "needs: [candidate-validation, production-scope]",
    holdJob,
  );
  const holdVerifier = deployWorkflow.indexOf(
    "verify_production_release_holds.ts",
    holdDependency,
  );
  const holdOutputs = deployWorkflow.indexOf(
    "deploy_allowed: ${{ steps.candidate.outputs.current == 'true' && steps.release-hold.outputs.deploy_allowed == 'true' }}",
    holdJob,
  );
  const deployJob = deployWorkflow.indexOf("  deploy:", holdVerifier);
  const deployDependencies = deployWorkflow.indexOf(
    "needs: [candidate-validation, production-hold]",
    deployJob,
  );
  const deployHoldCondition = deployWorkflow.indexOf(
    "if: ${{ !cancelled() && needs.candidate-validation.result == 'success' && needs.production-hold.result == 'success' && needs.production-hold.outputs.deploy_allowed == 'true' }}",
    deployJob,
  );
  assert(
    prerequisite >= 0 && reusableCall > prerequisite &&
      holdJob > reusableCall &&
      holdDependency > holdJob &&
      holdOutputs > holdDependency &&
      holdVerifier > holdDependency &&
      deployJob > holdVerifier &&
      deployDependencies > deployJob &&
      deployHoldCondition > deployDependencies,
    "Production deployment must require reusable candidate validation and the non-Production release-hold job first.",
  );

  const holdBlock = deployWorkflow.slice(holdJob, deployJob);
  assert(
    !holdBlock.includes("environment: Production") &&
      !holdBlock.includes("secrets.") &&
      holdBlock.includes("services/supabase/release-holds.json") &&
      holdBlock.includes('--github-output "$GITHUB_OUTPUT"') &&
      holdBlock.includes(
        '--allow-write="$GITHUB_STEP_SUMMARY,$GITHUB_OUTPUT"',
      ),
    "The hold status must remain isolated from Production secret access while publishing only bounded workflow outputs.",
  );
  for (
    const exactEvidence of [
      "ref: ${{ github.sha }}",
      "fetch-depth: 0",
      "run: bash services/supabase/scripts/verify_production_hold_candidate.sh",
      "id: candidate",
      "if: steps.candidate.outputs.current == 'true'",
      '"$GITHUB_SHA"',
      "--candidate-sha",
      "--mode source-status",
    ]
  ) {
    assertStringIncludes(holdBlock, exactEvidence);
  }
  assertStringIncludes(
    holdBlock,
    "deno run --frozen --config services/supabase/functions/deno.json",
  );

  const productionEnvironmentJobs = deployWorkflow.match(
    /^ {4}environment: Production$/gm,
  ) ?? [];
  assertEquals(
    productionEnvironmentJobs.length,
    1,
    "Only the downstream deploy job may own the Production environment.",
  );

  const jobsSource = deployWorkflow.slice(deployWorkflow.indexOf("\njobs:\n"));
  const jobHeaders = [...jobsSource.matchAll(/^ {2}([a-z0-9-]+):$/gm)];
  for (const [index, match] of jobHeaders.entries()) {
    const jobName = match[1];
    const start = match.index ?? 0;
    const end = jobHeaders[index + 1]?.index ?? jobsSource.length;
    const jobBlock = jobsSource.slice(start, end);
    if (jobName === "deploy") continue;
    for (
      const productionCapability of [
        "environment: Production",
        "secrets.",
        "supabase db push",
        "supabase secrets set",
        "deploy_function_batches.sh",
        "SUPABASE_DB_URL",
      ]
    ) {
      assert(
        !jobBlock.includes(productionCapability),
        `Non-Production job ${jobName} contains production capability ${productionCapability}.`,
      );
    }
  }

  const deployBlock = deployWorkflow.slice(deployJob);
  const deployHoldConditionInBlock = deployBlock.indexOf(
    "if: ${{ !cancelled() && needs.candidate-validation.result == 'success' && needs.production-hold.result == 'success' && needs.production-hold.outputs.deploy_allowed == 'true' }}",
  );
  const productionEnvironment = deployBlock.indexOf("environment: Production");
  assert(
    deployHoldConditionInBlock >= 0 &&
      productionEnvironment > deployHoldConditionInBlock,
    "The Production environment must be unreachable unless the checked-in hold explicitly allows deployment.",
  );
  const exactCheckout = deployBlock.indexOf("ref: ${{ github.sha }}");
  const exactHead = deployBlock.indexOf(
    "Verify exact clean production candidate",
  );
  assertEquals(
    deployBlock.includes("MERIAN_PRODUCTION_RELEASE_CLEARANCE_JSON"),
    false,
  );
  const clearance = deployBlock.indexOf(
    "Verify automatic Production release controls",
  );
  const clearanceEnd = deployBlock.indexOf(
    "- name: Setup Supabase CLI",
    clearance,
  );
  const productionSecret = deployBlock.indexOf("SUPABASE_ACCESS_TOKEN:");
  const databasePush = deployBlock.indexOf("supabase db push");
  const functionDeploy = deployBlock.indexOf("deploy_function_batches.sh");
  assert(
    exactCheckout >= 0 && exactHead > exactCheckout &&
      clearance > exactHead && productionSecret > clearance &&
      databasePush > clearance && functionDeploy > clearance,
    "The mutation job must pin and clean-check GITHUB_SHA, then verify automatic repository controls before production credentials or mutations.",
  );
  assertStringIncludes(deployBlock, "refs/remotes/origin/main");
  assertStringIncludes(
    deployBlock,
    '"$GITHUB_REF" != "refs/heads/main"',
  );
  for (
    const clearanceEvidence of [
      "MERIAN_GITHUB_RELEASE_AUDIT_TOKEN",
      "--mode automatic-release",
      "supabase/release-holds.json",
      'candidate-sha "$GITHUB_SHA"',
      "--allow-net",
      "GITHUB_REPOSITORY",
    ]
  ) {
    assertStringIncludes(deployBlock, clearanceEvidence);
  }
  assert(
    clearanceEnd > clearance,
    "Protected clearance step must end before Supabase CLI setup.",
  );
  assertStringIncludes(
    deployBlock.slice(clearance, clearanceEnd),
    "deno run --frozen --config supabase/functions/deno.json",
  );

  for (
    const ownedPath of [
      "/.github/CODEOWNERS @emreerdener",
      "/.github/workflows/deploy.yml @emreerdener",
      "/.github/workflows/release-evidence.yml @emreerdener",
      "/services/supabase/release-holds.json @emreerdener",
      "/services/supabase/migrations/ @emreerdener",
      "/services/supabase/scripts/verify_production_release_holds.ts @emreerdener",
      "/services/supabase/scripts/github_release_evidence.ts @emreerdener",
    ]
  ) {
    assertStringIncludes(codeowners, ownedPath);
  }

  const firstProductionBoundary = Math.min(
    ...[
      deployWorkflow.indexOf("environment: Production", deployJob),
      deployWorkflow.indexOf("secrets.", deployJob),
      deployWorkflow.indexOf("supabase db push", deployJob),
      deployWorkflow.indexOf("deploy_function_batches.sh", deployJob),
    ].filter((index) => index >= 0),
  );
  assert(
    firstProductionBoundary > holdVerifier,
    "The checked-in release hold must execute before every production-capable boundary.",
  );
});

Deno.test("release evidence publishing is exact-SHA, reviewed, and production-isolated", async () => {
  const workflow = await Deno.readTextFile(
    new URL("release-evidence.yml", workflowsDirectory),
  );
  for (
    const requiredControl of [
      "workflow_dispatch:",
      "environment: Release Evidence",
      "ref: ${{ inputs.candidate_sha }}",
      "fetch-depth: 0",
      'if [ "$GITHUB_REF" != "refs/heads/main" ]',
      "refs/remotes/origin/main",
      'if [ "$GITHUB_SHA" != "$EXPECTED_CANDIDATE_SHA" ]',
      "git status --porcelain",
      "prepare_release_evidence.ts",
      "MERIAN_RELEASE_EVIDENCE_BASE64",
      '--candidate-sha "$EXPECTED_CANDIDATE_SHA"',
      '--hold-id "$HOLD_ID"',
      '--criterion-id "$CRITERION_ID"',
      "--allow-net=api.github.com",
      "merian-release-evidence-${{ inputs.criterion_id }}-${{ inputs.candidate_sha }}-${{ github.run_id }}-attempt-${{ github.run_attempt }}",
      "compression-level: 0",
      "retention-days: 90",
    ]
  ) {
    assertStringIncludes(workflow, requiredControl);
  }
  for (
    const unsafeInterpolation of [
      '--candidate-sha "${{ inputs.',
      '--hold-id "${{ inputs.',
      '--criterion-id "${{ inputs.',
    ]
  ) {
    assert(
      !workflow.includes(unsafeInterpolation),
      `Release evidence dispatch input is interpolated into shell: ${unsafeInterpolation}`,
    );
  }
  for (
    const forbiddenCapability of [
      "environment: Production",
      "SUPABASE_ACCESS_TOKEN",
      "SUPABASE_DB_URL",
      "supabase db push",
      "supabase secrets set",
      "deploy_function_batches.sh",
    ]
  ) {
    assert(
      !workflow.includes(forbiddenCapability),
      `Release evidence workflow contains production capability ${forbiddenCapability}.`,
    );
  }
});

Deno.test("every runner job has an explicit bounded timeout", async () => {
  const sources = await workflowSources();

  for (const [name, source] of sources) {
    const runnerJobs = source.match(/^[ ]{4}runs-on:[^\n]+$/gm) ?? [];
    const boundedRunnerJobs = [...source.matchAll(
      /^[ ]{4}runs-on:[^\n]+\n[ ]{4}timeout-minutes: ([1-9][0-9]*)$/gm,
    )];
    assertEquals(
      boundedRunnerJobs.length,
      runnerJobs.length,
      `${name} has a runner job without a timeout immediately after runs-on.`,
    );
    for (const definition of boundedRunnerJobs) {
      const minutes = Number(definition[1]);
      const job = source.slice(0, definition.index).match(
        /^ {2}[A-Za-z0-9_-]+:$/gm,
      )?.at(-1);
      // Native validation and the read-only four-hour recovery observer have
      // scoped larger budgets. The guardian and all other production jobs
      // retain the common cap. Native contracts separately lock 90m compilation,
      // 120m focused tests and 240m shard tests.
      const nativeValidationLimits: Record<string, number> = {
        "  ios-unit-build:": 340,
        "  ios-unit-shards:": 350,
      };
      const limit = name === "ios-build-and-test.yml"
        ? (nativeValidationLimits[job ?? ""] ?? 120)
        : name === "private-evidence-recovery-observation.yml" &&
            job === "  observe:"
        ? 285
        : 120;
      assert(
        minutes <= limit,
        `${name} has an excessive ${minutes}-minute job timeout.`,
      );
    }
  }
});

Deno.test("Markdown quality checks the complete immutable change range", async () => {
  const workflow = await Deno.readTextFile(
    new URL("markdown-quality.yml", workflowsDirectory),
  );

  assertStringIncludes(workflow, "  pull_request:");
  assertStringIncludes(workflow, "  merge_group:");
  assertStringIncludes(workflow, "      - checks_requested");
  assertStringIncludes(workflow, "  push:");
  assertStringIncludes(workflow, "  workflow_dispatch:");
  assert(
    !/^\s{4}paths(?:-ignore)?:/m.test(workflow),
    "Markdown quality must report on every pull request and merge group.",
  );
  assertStringIncludes(workflow, "fetch-depth: 0");
  assertStringIncludes(workflow, "persist-credentials: false");
  assertStringIncludes(workflow, "deno-version: v2.9.4");
  assertStringIncludes(
    workflow,
    "bash scripts/test-check-changed-markdown-format.sh",
  );
  assertStringIncludes(
    workflow,
    'base_sha="$(git merge-base HEAD "origin/$DEFAULT_BRANCH")"',
  );
  assertStringIncludes(
    workflow,
    'bash scripts/check-changed-markdown-format.sh "$base_sha" "$GITHUB_SHA"',
  );
});

Deno.test("only the isolated checklist writer requests repository write access", async () => {
  const sources = await workflowSources();
  const writers = sources
    .filter(([, source]) => /^[ ]+contents: write$/m.test(source))
    .map(([name]) => name);

  assertEquals(writers, ["import-community-taxonomy.yml"]);
  const writeGrants = sources.flatMap(([name, source]) =>
    (source.match(/^[ ]+([a-z-]+): write$/gm) ?? []).map((grant) =>
      `${name}: ${grant.trim()}`
    )
  );
  assertEquals(writeGrants, [
    "import-community-taxonomy.yml: contents: write",
  ]);

  const importWorkflow =
    sources.find(([name]) => name === "import-community-taxonomy.yml")?.[1] ??
      "";
  assertMatch(importWorkflow, /^permissions:\n[ ]{2}contents: read$/m);
  assertMatch(
    importWorkflow,
    /\n[ ]{2}commit-checklist:\n[\s\S]*?\n[ ]{4}permissions:\n[ ]{6}actions: read\n[ ]{6}contents: write\n/,
  );
});

Deno.test("production uses the candidate tooling gate and cumulative deployment scope", async () => {
  const deployWorkflow = await Deno.readTextFile(
    new URL("deploy.yml", workflowsDirectory),
  );

  assertMatch(
    deployWorkflow,
    /- name: Checkout repository[\s\S]*?fetch-depth: 0\n\s+persist-credentials: false/,
    "Production deploy must not persist its repository token into Git config.",
  );
  assertMatch(
    deployWorkflow,
    /apps\/ios\/Merian\/Core\/AI\/InferenceEdgeDTOs\.swift/,
    "Swift DTO changes must trigger the contract gate.",
  );
  for (
    const contractPath of [
      "apps/ios/Merian/Core/Network/SupabaseManager.swift",
      "apps/ios/Merian/Core/Network/MerianNetworkClient.swift",
      "apps/ios/Merian/Core/Network/Transport/PinnedNetworkTransport.swift",
      "apps/ios/Merian/Core/Network/Transport/AuthenticatedTransportDispatcher.swift",
      "apps/ios/Merian/Core/Network/Models/ObservationAnalysis/ObservationSourceReservation.swift",
      "apps/ios/Merian/Core/Network/Transport/ObservationSourceReservationTransport.swift",
      "apps/ios/Merian/Core/Network/Transport/ObservationVideoEvidenceTransport.swift",
      "apps/ios/Merian/Core/Network/Auth/**",
      "apps/ios/Merian/Core/Security/**",
    ]
  ) {
    assertStringIncludes(
      deployWorkflow,
      contractPath,
      `${contractPath} changes must trigger the production contract gate.`,
    );
  }
  const candidateWorkflow = await Deno.readTextFile(
    new URL("supabase-candidate-validation.yml", workflowsDirectory),
  );
  assertMatch(
    candidateWorkflow,
    /- name: Gate whole-tree Supabase formatting\n\s+run: deno fmt --check supabase\/functions supabase\/scripts/,
    "Production deploy must format-gate functions and tooling.",
  );
  assertMatch(
    candidateWorkflow,
    /- name: Gate whole-tree Supabase TypeScript lint\n\s+run: \|\n\s+deno lint --config supabase\/functions\/deno\.json \\\n\s+supabase\/functions \\\n\s+supabase\/scripts/,
    "Production deploy must lint functions and tooling.",
  );
  assertMatch(
    candidateWorkflow,
    /- name: Test complete Supabase tooling suite\n\s+run: bash supabase\/scripts\/test_supabase_tooling\.sh/,
    "Production deploy must invoke the discovery-based tooling test gate.",
  );

  const planStart = deployWorkflow.indexOf(
    "- name: Plan affected Edge Function deployment",
  );
  const planEnd = deployWorkflow.indexOf(
    "- name: Prepare database connection URL",
    planStart,
  );
  assert(planStart >= 0 && planEnd > planStart);
  const planStep = deployWorkflow.slice(planStart, planEnd);
  for (
    const scopedResolverControl of [
      "--latest-successful-deploy-sha",
      "--allow-env=GITHUB_TOKEN,GITHUB_REPOSITORY,GITHUB_SHA",
      "--allow-net=api.github.com",
      "--allow-run=git",
    ]
  ) {
    assertStringIncludes(planStep, scopedResolverControl);
  }
  assert(
    !/--allow-(?:env|net|run)(?:\s|\\)/.test(planStep),
    "Production deploy baseline resolution contains an unrestricted Deno permission.",
  );
});

Deno.test("production deploy runs the discovery-based complete Edge suite before mutation", async () => {
  const [deployWorkflow, candidateWorkflow, denoConfigSource] = await Promise
    .all([
      Deno.readTextFile(new URL("deploy.yml", workflowsDirectory)),
      Deno.readTextFile(
        new URL("supabase-candidate-validation.yml", workflowsDirectory),
      ),
      Deno.readTextFile(functionsDenoConfig),
    ]);
  const denoConfig = JSON.parse(denoConfigSource) as {
    tasks?: Record<string, unknown>;
  };
  const completeTestTask = denoConfig.tasks?.test;

  assertEquals(typeof completeTestTask, "string");
  assertMatch(
    completeTestTask as string,
    /^deno test --frozen [^\n]* \.$/,
    "The complete Edge task must discover tests from the whole Function tree.",
  );
  assert(
    !(completeTestTask as string).includes("--filter"),
    "The complete Edge task must not filter out runtime tests.",
  );

  const databaseStart = candidateWorkflow.indexOf(
    "- name: Start disposable database for privileged-routine validation",
  );
  const catalogValidation = candidateWorkflow.indexOf(
    "- name: Validate database security catalogs",
  );
  const completeEdgeSuite = candidateWorkflow.indexOf(
    "- name: Test complete Edge Function suite",
  );
  const databaseAdvisors = candidateWorkflow.indexOf(
    "- name: Validate database lint and advisors",
  );
  const deploymentPlan = deployWorkflow.indexOf(
    "- name: Plan affected Edge Function deployment",
  );
  const compatibilityPredeploy = deployWorkflow.indexOf(
    "- name: Deploy fail-closed recovery consumers before compatibility migrations",
  );
  const ghostMergeCiProof = deployWorkflow.indexOf(
    "- name: Record Ghost merge disposable-CI proof",
  );
  const ghostMergePredeploy = deployWorkflow.indexOf(
    "- name: Deploy Ghost merge mapper before Ghost merge migrations",
  );
  const migrationPush = deployWorkflow.indexOf(
    "- name: Push Database Migrations",
  );
  const functionDeploy = deployWorkflow.indexOf(
    "- name: Deploy affected Edge Functions",
  );
  const productionSmoke = deployWorkflow.indexOf(
    "- name: Smoke test production backend endpoints",
  );
  const ghostMergeHealthAudit = deployWorkflow.indexOf(
    "- name: Audit Ghost merge health after deployment",
  );

  assertMatch(
    candidateWorkflow,
    /- name: Test complete Edge Function suite\n\s+env:\n\s+SUPABASE_DB_TEST_URL:[^\n]+\n\s+run: python3 -B supabase\/scripts\/test_historical_gemini_database\.py --normal-container supabase_db_merian/,
  );
  for (
    const command of [
      "supabase db lint --local --schema public,internal \\\n            --level warning --fail-on warning",
      "supabase db advisors --local --type security \\\n            --level warn --fail-on error",
      "supabase db advisors --local --type performance \\\n            --level warn --fail-on error",
    ]
  ) {
    assertStringIncludes(candidateWorkflow, command);
  }
  assertStringIncludes(
    deployWorkflow,
    "needs: [candidate-validation, production-hold]",
  );
  assert(!deployWorkflow.includes("supabase db start"));
  assert(
    databaseStart >= 0 &&
      databaseStart < catalogValidation &&
      catalogValidation < completeEdgeSuite &&
      completeEdgeSuite < databaseAdvisors &&
      deploymentPlan >= 0 &&
      deploymentPlan < ghostMergeCiProof &&
      ghostMergeCiProof < compatibilityPredeploy &&
      compatibilityPredeploy < ghostMergePredeploy &&
      ghostMergePredeploy < migrationPush &&
      migrationPush < functionDeploy &&
      functionDeploy < productionSmoke &&
      productionSmoke < ghostMergeHealthAudit,
    "Disposable-database catalogs, the complete Edge suite, lint, and advisors must pass before the compatibility predeploy, the first possible production mutation.",
  );
});

Deno.test("production smoke proves critical user Edge routes reach Merian handlers", async () => {
  const deployWorkflow = await Deno.readTextFile(
    new URL("deploy.yml", workflowsDirectory),
  );

  assertStringIncludes(deployWorkflow, "probe_user_function_route()");
  assertStringIncludes(
    deployWorkflow,
    "grep -Eqi '^x-merian-handler:[[:space:]]*1[[:space:]]*$'",
  );
  assertStringIncludes(deployWorkflow, '[ "$status" = "401" ]');
  for (
    const functionName of [
      "identify-multimodal",
      "check-scan-status",
      "share-scan-to-explore",
      "get-explore-composer-media",
      "get-explore-media-incidents",
      "insight-chat",
    ]
  ) {
    assertMatch(
      deployWorkflow,
      new RegExp(`^\\s+${functionName}$`, "m"),
      `${functionName} must be route-probed before production smoke completes.`,
    );
  }
});

Deno.test("production smoke authenticates the deletion reaper without mutating work", async () => {
  const deployWorkflow = await Deno.readTextFile(
    new URL("deploy.yml", workflowsDirectory),
  );

  for (
    const fragment of [
      '"/functions/v1/reconcile-account-deletions"',
      "'{\"dry_run\":true}'",
      '(keys | sort) == ["dry_run", "success"]',
      ".success == true",
      ".dry_run == true",
    ]
  ) {
    assertStringIncludes(deployWorkflow, fragment);
  }
  assert(
    deployWorkflow.indexOf("probe_all_function_routes") <
      deployWorkflow.indexOf('account_deletion_reaper_validation="$('),
    "The authenticated non-mutating reaper probe must run after every route reaches a Merian handler.",
  );
});

Deno.test("production smoke proves every Edge route reaches a Merian handler", async () => {
  const deployWorkflow = await Deno.readTextFile(
    new URL("deploy.yml", workflowsDirectory),
  );

  assertStringIncludes(deployWorkflow, "probe_all_function_routes()");
  assertMatch(
    deployWorkflow,
    /plan_function_deploy\.ts\s+\\\n\s+--all > "\$function_plan_file"/,
  );
  assertStringIncludes(deployWorkflow, "-X OPTIONS");
  assertStringIncludes(
    deployWorkflow,
    'mapfile -t pending_functions < "$function_plan_file"',
  );
  assertStringIncludes(
    deployWorkflow,
    'map(select(startswith("sb_publishable_") | not)) | first // empty',
  );
  assertStringIncludes(
    deployWorkflow,
    '-H "Authorization: Bearer ${route_probe_jwt}"',
  );
  assertStringIncludes(
    deployWorkflow,
    "A publishable API key is never valid Bearer authorization.",
  );
  assertMatch(
    deployWorkflow,
    /grep -Eq \\\n\s+'\^\[\[:space:\]\]\*verify_jwt/,
  );
  assertStringIncludes(
    deployWorkflow,
    "grep -Eqi '^x-merian-handler:[[:space:]]*1[[:space:]]*$'",
  );
  assertMatch(
    deployWorkflow,
    /probe_all_function_routes\s*\n\s*critical_user_functions=/,
  );
  for (
    const criticalRoute of [
      "identify-multimodal",
      "check-scan-status",
      "share-scan-to-explore",
      "get-explore-composer-media",
      "get-explore-media-incidents",
      "insight-chat",
      "request-community-identification",
      "transfer-signout-purchases",
    ]
  ) {
    assertStringIncludes(deployWorkflow, criticalRoute);
  }
});

Deno.test("production smoke drains and checks the private DwCA cleanup outbox", async () => {
  const deployWorkflow = await Deno.readTextFile(
    new URL("deploy.yml", workflowsDirectory),
  );

  assertMatch(
    deployWorkflow,
    /dwca_cleanup_response[\s\S]*post_server_json[\s\S]*\/functions\/v1\/reconcile-dwca-archive-cleanup/,
  );
  assertStringIncludes(deployWorkflow, '.health_status == "healthy"');
  assertStringIncludes(deployWorkflow, '.health_status == "warning"');
  assertStringIncludes(
    deployWorkflow,
    "'{claimed, completed, deferred, health_status}'",
  );
});

Deno.test("operational Supabase scripts run with least-privilege Deno scopes", async () => {
  const sources = new Map(await workflowSources());
  const monitorWorkflows = [
    "account-deletion-health-monitor.yml",
    "dwca-export-health-monitor.yml",
    "revenuecat-reconciliation-health-monitor.yml",
    "scan-media-health-monitor.yml",
  ];

  for (const name of monitorWorkflows) {
    const source = sources.get(name) ?? "";
    assertStringIncludes(
      source,
      '--allow-net="${PROJECT_ID}.supabase.co"',
    );
    assertStringIncludes(
      source,
      "--allow-env=SUPABASE_URL,SUPABASE_SERVER_API_KEY,MERIAN_SUPABASE_SERVER_API_KEY,SUPABASE_SECRET_KEYS,SUPABASE_SECRET_KEY,SUPABASE_SERVICE_ROLE_KEY",
    );
    assertStringIncludes(source, '--allow-write="$RUNNER_TEMP"');
    assertMatch(source, /deno run --frozen/);
    assert(
      !/--allow-(?:net|env|read|write)(?:\s|\\)/.test(source),
      `${name} contains an unrestricted Deno permission.`,
    );
  }

  const ghostMergeMonitor = sources.get(
    "ghost-profile-merge-health-monitor.yml",
  ) ?? "";
  const deployWorkflow = sources.get("deploy.yml") ?? "";
  assertStringIncludes(ghostMergeMonitor, "persist-credentials: false");
  for (const source of [ghostMergeMonitor, deployWorkflow]) {
    assertStringIncludes(source, "deno_postgres_net_scope.sh");
    assertStringIncludes(source, 'database_network_scope="$(');
    assertStringIncludes(
      source,
      '--allow-net="$database_network_scope"',
    );
    assertStringIncludes(
      source,
      '--allow-env="MERIAN_DATABASE_URL,PG*"',
    );
  }
  assertStringIncludes(ghostMergeMonitor, '--allow-write="$RUNNER_TEMP"');
  assertStringIncludes(
    ghostMergeMonitor,
    "services/supabase/scripts/monitor_ghost_profile_merges.ts",
  );
  assertMatch(ghostMergeMonitor, /deno run --frozen/);
  assert(
    !/--allow-(?:net|env|read|write)(?:\s|\\)/.test(ghostMergeMonitor),
    "Ghost merge monitor contains an unrestricted Deno permission.",
  );

  const importWorkflow = sources.get("import-community-taxonomy.yml") ?? "";
  assertStringIncludes(importWorkflow, "persist-credentials: false");
  assertStringIncludes(
    importWorkflow,
    '--allow-net="${PROJECT_ID}.supabase.co"',
  );
  assertStringIncludes(
    importWorkflow,
    "--allow-env=SUPABASE_URL,SUPABASE_SERVER_API_KEY,MERIAN_SUPABASE_SERVER_API_KEY,SUPABASE_SECRET_KEYS,SUPABASE_SECRET_KEY,SUPABASE_SERVICE_ROLE_KEY",
  );
  assertStringIncludes(
    importWorkflow,
    "--allow-read=docs/backend-and-data/07-community-taxonomy-import-checklist.md",
  );
  assertStringIncludes(
    importWorkflow,
    '--allow-write="$RUNNER_TEMP",docs/backend-and-data/07-community-taxonomy-import-checklist.md',
  );
  assert(
    !/--allow-(?:net|env|read|write)(?:\s|\\)/.test(importWorkflow),
    "Taxonomy import contains an unrestricted Deno permission.",
  );

  const importStep = importWorkflow.indexOf(
    "services/supabase/scripts/import_community_taxonomy.ts",
  );
  const tokenStep = importWorkflow.indexOf("GH_TOKEN: ${{ github.token }}");
  assert(importStep >= 0 && tokenStep > importStep);
  assertStringIncludes(importWorkflow, "needs: import");
  assertStringIncludes(importWorkflow, 'gh run download "$GITHUB_RUN_ID"');
  assertStringIncludes(importWorkflow, "gh auth setup-git");
});

Deno.test("production RevenueCat monitoring promotes rotation health from immutable deploy evidence", async () => {
  const monitor = await Deno.readTextFile(
    new URL("revenuecat-reconciliation-health-monitor.yml", workflowsDirectory),
  );

  assertStringIncludes(monitor, "--warning-prepared-rotations");
  assertStringIncludes(monitor, "--critical-prepared-rotations");
  assertStringIncludes(
    monitor,
    "INPUT_WARNING_PREPARED_ROTATIONS: ${{ inputs.warning_prepared_rotations || '100' }}",
  );
  assertStringIncludes(
    monitor,
    "INPUT_CRITICAL_PREPARED_ROTATIONS: ${{ inputs.critical_prepared_rotations || '500' }}",
  );
  assertStringIncludes(
    monitor,
    "The established purchase-principal aggregate remains mandatory",
  );
  for (
    const fragment of [
      "actions: read",
      "fetch-depth: 0",
      "persist-credentials: false",
      "resolve_deployed_health_monitor_modes.ts",
      "--feature purchase-principal-signout-rotation",
      "--allow-env=GITHUB_TOKEN,GITHUB_REPOSITORY,GITHUB_SHA",
      "--allow-net=api.github.com",
      "--allow-run=git",
      "PURCHASE_PRINCIPAL_SIGNOUT_ROTATION_HEALTH_MODE: ${{ steps.rotation-health-mode.outputs.mode }}",
      '--purchase-principal-signout-rotation-health-mode "$PURCHASE_PRINCIPAL_SIGNOUT_ROTATION_HEALTH_MODE"',
    ]
  ) {
    assertStringIncludes(monitor, fragment);
  }
  const resolverStep = monitor.indexOf(
    "- name: Resolve deployed rotation health mode",
  );
  const secretStep = monitor.indexOf("- name: Validate monitor secrets");
  assert(
    resolverStep >= 0 && secretStep > resolverStep,
    "Rotation strictness must resolve before the workflow loads Supabase credentials.",
  );
  assert(
    !monitor.includes("--purchase-principal-health-mode"),
    "The established principal-health RPC must not expose a compatibility flag.",
  );
  assert(
    !monitor.includes(
      "--purchase-principal-signout-rotation-health-mode expand-compatible",
    ),
    "The scheduled rotation mode must come from immutable deployment evidence.",
  );
});

Deno.test("account deletion monitor promotes recovery health from immutable deploy evidence", async () => {
  const monitor = await Deno.readTextFile(
    new URL("account-deletion-health-monitor.yml", workflowsDirectory),
  );

  for (
    const fragment of [
      "actions: read",
      "fetch-depth: 0",
      "persist-credentials: false",
      "resolve_deployed_health_monitor_modes.ts",
      "--feature account-deletion-recovery",
      "--allow-env=GITHUB_TOKEN,GITHUB_REPOSITORY,GITHUB_SHA",
      "--allow-net=api.github.com",
      "--allow-run=git",
      "RECOVERY_HEALTH_MODE: ${{ steps.recovery-health-mode.outputs.mode }}",
      '--recovery-health-mode "$RECOVERY_HEALTH_MODE"',
    ]
  ) {
    assertStringIncludes(monitor, fragment);
  }
  const resolverStep = monitor.indexOf(
    "- name: Resolve deployed recovery health mode",
  );
  const secretStep = monitor.indexOf("- name: Validate monitor secrets");
  assert(
    resolverStep >= 0 && secretStep > resolverStep,
    "Recovery strictness must resolve before the workflow loads Supabase credentials.",
  );
  assert(
    !monitor.includes("--recovery-health-mode expand-compatible"),
    "The scheduled recovery mode must come from immutable deployment evidence.",
  );
});

Deno.test("candidate and deploy workflows never mutate purchase identity rollout modes", async () => {
  for (
    const filename of [
      "supabase-candidate-validation.yml",
      "deploy.yml",
    ]
  ) {
    const workflow = (await Deno.readTextFile(
      new URL(filename, workflowsDirectory),
    )).toLowerCase();

    for (
      const forbidden of [
        "apply_purchase_identity_rollout_operation",
        "control_purchase_identity_rollout.ts --apply",
        "update internal.purchase_identity_rollout_config",
      ]
    ) {
      assert(
        !workflow.includes(forbidden),
        `${filename} must not contain rollout mutation ${forbidden}.`,
      );
    }
  }
});

Deno.test("complete release gates execute the purchase identity rollout tool tests", async () => {
  const denoConfig = JSON.parse(
    await Deno.readTextFile(functionsDenoConfig),
  ) as { tasks?: Record<string, string> };
  const completeTestTask = denoConfig.tasks?.test ?? "";

  assertStringIncludes(
    completeTestTask,
    "../scripts/control_purchase_identity_rollout_test.ts",
  );
  const candidateWorkflow = await Deno.readTextFile(
    new URL("supabase-candidate-validation.yml", workflowsDirectory),
  );
  const deployWorkflow = await Deno.readTextFile(
    new URL("deploy.yml", workflowsDirectory),
  );
  assertStringIncludes(
    candidateWorkflow,
    "python3 -B supabase/scripts/test_historical_gemini_database.py --normal-container supabase_db_merian",
  );
  assertStringIncludes(
    deployWorkflow,
    "uses: ./.github/workflows/supabase-candidate-validation.yml",
  );
  assertStringIncludes(
    deployWorkflow,
    "needs: [candidate-validation, production-hold]",
  );
});

Deno.test("video ingress suites remain in both candidate selectors", async () => {
  const source = await Deno.readTextFile(
    new URL(
      "../../../../.github/workflows/supabase-candidate-validation.yml",
      import.meta.url,
    ),
  );
  for (const suite of ["handler_test.ts", "route_test.ts"]) {
    assertEquals(
      source.split(`supabase/functions/upload-observation-video/${suite}`)
        .length - 1,
      2,
    );
  }
});

Deno.test("video source RPC suite remains in both candidate selectors", async () => {
  const source = await Deno.readTextFile(
    new URL(
      "../../../../.github/workflows/supabase-candidate-validation.yml",
      import.meta.url,
    ),
  );
  assertEquals(
    source.split(
      "supabase/functions/_shared/analysisHistory/videoSourceReservationRepository_test.ts",
    ).length - 1,
    2,
  );
});

Deno.test("candidate gate executes source contention only inside the disposable database lifetime", async () => {
  const source = await Deno.readTextFile(
    new URL("supabase-candidate-validation.yml", workflowsDirectory),
  );
  const start = source.indexOf("- name: Start disposable database");
  const catalogs = source.indexOf(
    "- name: Validate database security catalogs",
  );
  const suite = source.indexOf(
    "- name: Qualify initial media source contention",
  );
  const stop = source.indexOf("- name: Stop disposable database");
  assertEquals(
    start >= 0 && catalogs > start && suite > catalogs && stop > suite,
    true,
  );
  const step = source.slice(suite, stop);
  assertStringIncludes(
    step,
    "PYTHONDONTWRITEBYTECODE=1 python3 supabase/scripts/test_initial_media_source_contention.py",
  );
  assertStringIncludes(step, "--disposable-container supabase_db_merian");
  assertEquals(step.includes("secrets."), false);
  assertEquals(step.includes("continue-on-error:"), false);
  assertStringIncludes(source, "permissions:\n  contents: read");
});

Deno.test("candidate C1 suites reset only the disposable database and retain bounded evidence", async () => {
  const source = await Deno.readTextFile(
    new URL("supabase-candidate-validation.yml", workflowsDirectory),
  );
  const catalogs = source.indexOf(
    "- name: Validate database security catalogs",
  );
  const suite = source.indexOf(
    "- name: Qualify atomic admission C1 boundaries",
  );
  const evidence = source.indexOf(
    "- name: Retain atomic admission C1 evidence",
  );
  const stop = source.indexOf("- name: Stop disposable database");
  assertEquals(
    catalogs >= 0 && suite > catalogs && evidence > suite && stop > evidence,
    true,
  );
  const step = source.slice(suite, evidence);
  assertStringIncludes(
    step,
    "for c1_suite in explicit terminal terminal-held session-authority explicit-edges cross-owner recovery-order counter-images counter-order scan-delete-order account-order registry-order ghost-order account-batch admitted-expiry legacy-media-expiry historical-no-media-expiry resource; do",
  );
  assertStringIncludes(step, "supabase db reset --local --yes");
  assertStringIncludes(
    step,
    "PYTHONDONTWRITEBYTECODE=1 python3 supabase/scripts/test_initial_atomic_admission_c1.py",
  );
  assertStringIncludes(step, "--disposable-container supabase_db_merian");
  assertStringIncludes(
    step,
    '--evidence-directory "$RUNNER_TEMP/initial-atomic-c1"',
  );
  assertStringIncludes(
    step,
    '--replay-manifest "$RUNNER_TEMP/initial-atomic-c1/$c1_suite-replay.json"',
  );
  assertStringIncludes(step, '--suite "$c1_suite"');
  assertEquals(step.includes("secrets."), false);
  assertEquals(step.includes("continue-on-error:"), false);
  const loop = step.indexOf(
    "for c1_suite in explicit terminal terminal-held session-authority explicit-edges cross-owner recovery-order counter-images counter-order scan-delete-order account-order registry-order ghost-order account-batch admitted-expiry legacy-media-expiry historical-no-media-expiry resource; do",
  );
  const reset = step.indexOf("supabase db reset --local --yes");
  const manifest = step.indexOf(
    'python3 - "$RUNNER_TEMP/initial-atomic-c1/$c1_suite-replay.json"',
  );
  const execute = step.indexOf(
    "PYTHONDONTWRITEBYTECODE=1 python3 supabase/scripts/test_initial_atomic_admission_c1.py",
  );
  const done = step.indexOf("\n          done", execute);
  assertEquals(
    loop >= 0 && reset > loop && manifest > reset && execute > manifest &&
      done > execute,
    true,
  );
  assertEquals(step.split("supabase db reset --local --yes").length, 2);
  assertEquals(step.split("test_initial_atomic_admission_c1.py").length, 2);
  assertStringIncludes(step.slice(manifest, execute), '"state": "ready"');
  assertStringIncludes(step.slice(manifest, execute), '"migration_hashes"');
  const retained = source.slice(evidence, stop);
  assertStringIncludes(retained, "if: always()");
  assertStringIncludes(retained, "if-no-files-found: error");
  assertStringIncludes(
    retained,
    "path: ${{ runner.temp }}/initial-atomic-c1/*.json",
  );
});

Deno.test("private handoff CI owns fresh projects after ordinary database disposal and retains failure evidence", async () => {
  const source = await Deno.readTextFile(
    new URL("supabase-candidate-validation.yml", workflowsDirectory),
  );
  const stop = source.indexOf("- name: Stop disposable database");
  const suite = source.indexOf(
    "- name: Qualify private handoff runtime on owned fresh databases",
  );
  const evidence = source.indexOf(
    "- name: Retain private handoff qualification evidence",
  );
  const snapshot = source.indexOf(
    "- name: Snapshot remaining private handoff ownership",
  );
  const summary = source.indexOf("- name: Summarize candidate evidence");
  assert(
    stop >= 0 && suite > stop && snapshot > suite && evidence > snapshot &&
      summary > evidence,
  );
  assertStringIncludes(
    source.slice(stop, suite),
    "run: supabase stop --no-backup",
  );
  const step = source.slice(suite, snapshot);
  assertStringIncludes(step, "timeout-minutes: 115");
  assertStringIncludes(
    step,
    "python3 supabase/scripts/run_initial_media_handoff_qualification.py",
  );
  assertStringIncludes(
    step,
    '--suite all --evidence-directory "$RUNNER_TEMP/initial-media-handoff-qualification"',
  );
  for (
    const forbidden of [
      "secrets.",
      "continue-on-error:",
      "if: always()",
      "db reset",
      "--container",
      "--workdir",
      "--replay-manifest",
    ]
  ) {
    assertEquals(step.includes(forbidden), false, forbidden);
  }
  const retained = source.slice(evidence, summary);
  const recovery = source.slice(snapshot, evidence);
  assertStringIncludes(recovery, "if: always()");
  assertStringIncludes(
    recovery,
    '--snapshot-ownership --evidence-directory "$RUNNER_TEMP/initial-media-handoff-qualification"',
  );
  assertEquals(recovery.includes("--suite"), false);
  assertStringIncludes(retained, "if: always()");
  assertStringIncludes(retained, "if-no-files-found: error");
  assertStringIncludes(
    retained,
    "path: ${{ runner.temp }}/initial-media-handoff-qualification/**",
  );
  assertEquals(retained.includes("committed-disposable-state"), false);
});

Deno.test("composition ingress and receipt suites remain in both candidate selectors", async () => {
  const source = await Deno.readTextFile(
    new URL(
      "../../../../.github/workflows/supabase-candidate-validation.yml",
      import.meta.url,
    ),
  );
  for (
    const suite of [
      "reserve-observation-analysis-source/composition_route_test.ts",
      "_shared/analysisHistory/compositionRepository_test.ts",
      "_shared/analysisHistory/compositionUpload_test.ts",
      "upload-observation-composition/handler_test.ts",
      "upload-observation-composition/route_test.ts",
      "erase-observation-evidence/receipt_test.ts",
      "erase-observation-evidence/storage_test.ts",
    ]
  ) assertEquals(source.split(`supabase/functions/${suite}`).length - 1, 2);
});
