import {
  assert,
  assertEquals,
  assertMatch,
  assertStringIncludes,
} from "@std/assert";

const scriptsDirectory = new URL("./", import.meta.url);
const toolingGatePath = new URL(
  "test_supabase_tooling.sh",
  scriptsDirectory,
);
const dtoContractGatePath = new URL(
  "validate_edge_dto_contract.sh",
  scriptsDirectory,
);
const migrationContractGatePath = new URL(
  "validate_migration_contracts.sh",
  scriptsDirectory,
);
const iosProjectGuardrailPath = new URL(
  "../../../.github/workflows/ios-project-guardrails.yml",
  scriptsDirectory,
);
const deployWorkflowPath = new URL(
  "../../../.github/workflows/deploy.yml",
  scriptsDirectory,
);
const candidateWorkflowPath = new URL(
  "../../../.github/workflows/supabase-candidate-validation.yml",
  scriptsDirectory,
);
const databaseCatalogGatePath = new URL(
  "test_database_catalogs.sh",
  scriptsDirectory,
);
const supabaseCliVersionGatePath = new URL(
  "require_supabase_cli_version.sh",
  scriptsDirectory,
);
const makefilePath = new URL(
  "../../../Makefile",
  scriptsDirectory,
);
const dependabotPath = new URL(
  "../../../.github/dependabot.yml",
  scriptsDirectory,
);

Deno.test("RevenueCat shell cleanup Make target exposes only its dedicated apply key", async () => {
  const makefile = await Deno.readTextFile(makefilePath);
  const target = makefile.match(
    /^cleanup-revenuecat-shells:\n[\s\S]*?(?=^[A-Za-z0-9_-]+:|(?![\s\S]))/m,
  )?.[0] ?? "";

  assertMatch(
    target,
    /--allow-env=REVENUECAT_CLEANUP_V2_API_KEY,REVENUECAT_PROJECT_ID/,
  );
  assert(
    !target.includes("REVENUECAT_SECRET_API_KEY"),
    "Provider deletion must not receive the broader grant/webhook key variable.",
  );
});

Deno.test("RevenueCat prelaunch reset Make target exposes only its dedicated destructive key", async () => {
  const makefile = await Deno.readTextFile(makefilePath);
  const target = makefile.match(
    /^reset-revenuecat-customers-prelaunch:\n[\s\S]*?(?=^[A-Za-z0-9_-]+:|(?![\s\S]))/m,
  )?.[0] ?? "";

  assertMatch(
    target,
    /--allow-env=REVENUECAT_PRELAUNCH_RESET_V2_API_KEY/,
  );
  assert(
    !target.includes("REVENUECAT_CLEANUP_V2_API_KEY") &&
      !target.includes("REVENUECAT_SECRET_API_KEY") &&
      !target.includes("SUPABASE"),
    "The full provider reset must receive neither normal cleanup/grant credentials nor Supabase access.",
  );
});

Deno.test("account grant Make targets cannot mutate RevenueCat", async () => {
  const makefile = await Deno.readTextFile(makefilePath);
  const legacyTarget = makefile.match(
    /^grant-beta-pro:\n[\s\S]*?(?=^[A-Za-z0-9_-]+:|(?![\s\S]))/m,
  )?.[0] ?? "";
  const ledgerTarget = makefile.match(
    /^grant-account-access:\n[\s\S]*?(?=^[A-Za-z0-9_-]+:|(?![\s\S]))/m,
  )?.[0] ?? "";

  assert(!legacyTarget.includes("--allow-net"));
  assert(!legacyTarget.includes("--allow-env"));
  assert(!legacyTarget.includes("REVENUECAT_SECRET_API_KEY"));
  assertMatch(
    ledgerTarget,
    /--allow-env=MERIAN_DATABASE_URL,MERIAN_ACCOUNT_ACCESS_GRANT_APPLY_CONFIRMATION/,
  );
  assert(ledgerTarget.includes("grant_account_access_entitlements.ts"));
  assert(!ledgerTarget.includes("REVENUECAT"));
});

Deno.test("Supabase tooling gate discovers every standard TypeScript test", async () => {
  const gate = await Deno.readTextFile(toolingGatePath);
  const testFiles: string[] = [];
  for await (const entry of Deno.readDir(scriptsDirectory)) {
    if (entry.isFile && entry.name.endsWith("_test.ts")) {
      testFiles.push(entry.name);
    }
  }

  assert(testFiles.includes("audit_ghost_users_test.ts"));
  assert(testFiles.includes("cleanup_ghost_users_test.ts"));
  assertMatch(
    gate,
    /for source in services\/supabase\/scripts\/\*\.ts/,
  );
  assertMatch(
    gate,
    /for test_file in services\/supabase\/scripts\/\*_test\.ts/,
  );
  assertStringIncludes(
    gate,
    ",.agents,",
    "Documentation link validation must be able to resolve checked-in agent skill targets.",
  );
  assert(
    !gate.includes("audit_ghost_users_test.ts") &&
      !gate.includes("cleanup_ghost_users_test.ts"),
    "Ghost tooling tests must be discovered rather than maintained in a selected list.",
  );
});

Deno.test("Supabase tooling gate covers the isolated DTO and shell graphs", async () => {
  const [gate, dtoContractGate] = await Promise.all([
    Deno.readTextFile(toolingGatePath),
    Deno.readTextFile(dtoContractGatePath),
  ]);

  assertMatch(
    gate,
    /bash services\/supabase\/scripts\/validate_edge_dto_contract\.sh/,
  );
  assertMatch(
    gate,
    /bash services\/supabase\/scripts\/check_secret_shaped_literals\.sh/,
  );
  assertMatch(
    dtoContractGate,
    /--config services\/supabase\/scripts\/validate_edge_dtos\.deno\.json[\s\S]*services\/supabase\/scripts\/validate_edge_dtos_test\.ts/,
  );
  assertMatch(
    dtoContractGate,
    /services\/supabase\/scripts\/validate_captured_media_dtos_test\.ts/,
  );
  assertMatch(
    dtoContractGate,
    /dto_validator_read_allowlist="apps\/ios"/,
  );
  assertMatch(
    dtoContractGate,
    /services\/supabase\/functions\/_shared\/identify\/contract_test\.ts/,
  );
  assertMatch(
    dtoContractGate,
    /services\/supabase\/functions\/_shared\/capturedMediaContract_test\.ts/,
  );
  assertMatch(
    gate,
    /shell_sources=\(services\/supabase\/scripts\/\*\.sh\)/,
  );
  assertMatch(
    gate,
    /shell_tests=\(services\/supabase\/scripts\/\*_test\.sh\)/,
  );
  assertMatch(
    gate,
    /--allow-read=services\/supabase,\.github\/workflows,\.github\/actions\/setup-deno,\.github\/CODEOWNERS,\.github\/dependabot\.yml,\.agents,AGENTS\.md,Makefile,README\.md,CHANGELOG\.md,docs,apps,skills,scripts\/check-ios-release-prep\.sh,scripts\/validate-ios-archive\.sh,scripts\/validate-ios-critical-test-results\.sh,scripts\/test-validate-ios-critical-test-results\.sh,scripts\/config\/ios-runtime-audit\.json/,
  );
  assertMatch(gate, /--allow-read=[^\n]*,resources/);
  assertMatch(gate, /--allow-run=bash/);
});

Deno.test("migration contract gate discovers tests for local and deploy validation", async () => {
  const [gate, workflow, makefile] = await Promise.all([
    Deno.readTextFile(migrationContractGatePath),
    Deno.readTextFile(candidateWorkflowPath),
    Deno.readTextFile(makefilePath),
  ]);
  const migrationContractTests: string[] = [];
  const testsDirectory = new URL("../functions/_tests/", scriptsDirectory);

  for await (const entry of Deno.readDir(testsDirectory)) {
    if (
      entry.isFile &&
      (entry.name.includes("Migration") ||
        entry.name.startsWith("migration")) &&
      entry.name.endsWith(".test.ts")
    ) {
      migrationContractTests.push(entry.name);
    }
  }

  assert(
    migrationContractTests.length > 0,
    "The migration contract suite must not be empty.",
  );
  assertMatch(gate, /functions\/_tests\/\*Migration\*\.test\.ts/);
  assertMatch(gate, /functions\/_tests\/migration\*\.test\.ts/);
  assertMatch(gate, /--allow-read=services\/supabase/);
  for (const testFile of migrationContractTests) {
    assert(
      !gate.includes(testFile),
      `${testFile} must be discovered rather than explicitly selected.`,
    );
  }
  assertMatch(
    workflow,
    /run: bash supabase\/scripts\/validate_migration_contracts\.sh/,
  );
  assertMatch(
    makefile,
    /validate-supabase-migrations:[\s\S]*bash services\/supabase\/scripts\/validate_migration_contracts\.sh/,
  );
});

Deno.test("focused DwC-A tests can read every transitive contract root", async () => {
  const workflow = await Deno.readTextFile(candidateWorkflowPath);
  const stepStart = workflow.indexOf(
    "- name: Test Darwin Core export boundary",
  );
  const stepEnd = workflow.indexOf(
    "- name: Test production workflow security",
    stepStart,
  );

  assert(
    stepStart >= 0 && stepEnd > stepStart,
    "The focused DwC-A workflow step must exist before its permission contract can be checked.",
  );
  const step = workflow.slice(stepStart, stepEnd);
  assertMatch(
    step,
    /--allow-read=[^\n]*supabase\/tests/,
  );
  assertMatch(
    step,
    /--allow-read=[^\n]*\.\.\/apps\/ios/,
  );
  assertMatch(
    step,
    /dwcaDownloadAndScanFinalizationMigrationContract\.test\.ts/,
  );
});

Deno.test("focused species stats tests can read their catalog contract", async () => {
  const workflow = await Deno.readTextFile(candidateWorkflowPath);
  const stepStart = workflow.indexOf(
    "- name: Test public species observation stats boundary",
  );
  const stepEnd = workflow.indexOf(
    "- name: Validate authoritative AI quota coverage",
    stepStart,
  );

  assert(
    stepStart >= 0 && stepEnd > stepStart,
    "The focused species stats workflow step must exist before its permission contract can be checked.",
  );
  const step = workflow.slice(stepStart, stepEnd);
  assertMatch(
    step,
    /--allow-read=[^\n]*supabase\/tests\/species_observation_stats_security\.sql/,
  );
  assertMatch(
    step,
    /speciesObservationStatsMigrationContract\.test\.ts/,
  );
});

Deno.test("workflow action SHA pins receive weekly dependency updates", async () => {
  const dependabot = await Deno.readTextFile(dependabotPath);

  assertMatch(dependabot, /package-ecosystem: "github-actions"/);
  assertMatch(dependabot, /directory: "\/"/);
  assertMatch(dependabot, /interval: "weekly"/);
});

Deno.test("database catalog gate discovers every SQL fixture", async () => {
  const [gate, cliVersionGate, workflow, makefile] = await Promise.all([
    Deno.readTextFile(databaseCatalogGatePath),
    Deno.readTextFile(supabaseCliVersionGatePath),
    Deno.readTextFile(candidateWorkflowPath),
    Deno.readTextFile(makefilePath),
  ]);
  const databaseTests: string[] = [];
  const databaseTestsDirectory = new URL(
    "../tests/",
    scriptsDirectory,
  );
  for await (const entry of Deno.readDir(databaseTestsDirectory)) {
    if (entry.isFile && entry.name.endsWith(".sql")) {
      databaseTests.push(entry.name);
    }
  }

  assert(
    databaseTests.length > 0,
    "The database catalog suite must not be empty.",
  );
  assertMatch(
    gate,
    /catalog_tests=\(services\/supabase\/tests\/\*\.sql\)/,
  );
  assertMatch(
    gate,
    /if \[ "\$\{#catalog_tests\[@\]\}" -eq 0 \]/,
  );
  assertMatch(gate, /SUPABASE_TELEMETRY_DISABLED/);
  assertMatch(
    gate,
    /bash "\$catalog_script_dir\/require_supabase_cli_version\.sh"/,
  );
  assertMatch(
    cliVersionGate,
    /required_supabase_cli_version="2\.109\.1"/,
  );
  assertMatch(
    workflow,
    /version: 2\.109\.1[\s\S]*run: bash supabase\/scripts\/require_supabase_cli_version\.sh/,
  );
  assertMatch(
    gate,
    /\^Files=\$\{expected_file_count\}, Tests=\[1-9\]\[0-9\]\*,/,
  );
  assertMatch(gate, /\^Result: PASS/);
  for (const testFile of databaseTests) {
    assert(
      !gate.includes(testFile),
      `${testFile} must be discovered rather than explicitly selected.`,
    );
  }
  assertMatch(
    workflow,
    /run: bash supabase\/scripts\/test_database_catalogs\.sh/,
  );
  assert(
    !workflow.includes("supabase test db --local"),
    "The deploy workflow must delegate catalog discovery to the shared gate.",
  );
  assertMatch(
    makefile,
    /test-supabase-privileged-routines:[\s\S]*bash services\/supabase\/scripts\/require_supabase_cli_version\.sh[\s\S]*bash services\/supabase\/scripts\/test_database_catalogs\.sh/,
  );
  assertMatch(
    makefile,
    /db-push:[\s\S]*bash services\/supabase\/scripts\/require_supabase_cli_version\.sh/,
  );
  assertMatch(
    makefile,
    /functions-deploy:[\s\S]*bash services\/supabase\/scripts\/require_supabase_cli_version\.sh/,
  );
  assert(
    !makefile.includes("services/supabase/tests/account_deletion_security.sql"),
    "The local make target must not maintain a selected catalog list.",
  );
});

Deno.test("production deploy enforces the Field trip invoker ACL after migrations", async () => {
  const workflow = await Deno.readTextFile(deployWorkflowPath);
  const migrationPush = workflow.indexOf("- name: Push Database Migrations");
  const captureAudit = workflow.indexOf(
    "- name: Enforce Field trip capture-context invoker privileges",
  );
  const nextMutation = workflow.indexOf(
    "- name: Synchronize optional AI quota hashing override",
    captureAudit,
  );

  assert(
    migrationPush >= 0 && captureAudit > migrationPush &&
      nextMutation > captureAudit,
    "The read-only capture-context ACL audit must run after migration push and before later production mutation.",
  );
  const auditStep = workflow.slice(captureAudit, nextMutation);
  assertMatch(
    auditStep,
    /MERIAN_DATABASE_URL="\$SUPABASE_DB_PUSH_URL"[\s\S]*audit_field_trip_capture_context_acl\.ts[\s\S]*--enforce/,
  );
  assertMatch(auditStep, /--allow-env/);
  assertMatch(auditStep, /--allow-net/);
});

Deno.test("iOS project guardrail runs the DTO contract gate for all app sources", async () => {
  const workflow = await Deno.readTextFile(iosProjectGuardrailPath);

  assertMatch(workflow, /- "apps\/ios\/\*\*"/);
  assertMatch(
    workflow,
    /- "services\/supabase\/functions\/_shared\/identify\/contract\.ts"/,
  );
  assertMatch(
    workflow,
    /- "services\/supabase\/functions\/_shared\/identify\/schema\.ts"/,
  );
  assertMatch(
    workflow,
    /- "services\/supabase\/functions\/_shared\/capturedMediaContract\.ts"/,
  );
  assertMatch(
    workflow,
    /- "services\/supabase\/scripts\/validate_captured_media_dtos\.ts"/,
  );
  assertMatch(
    workflow,
    /uses: \.\/\.github\/actions\/setup-deno/,
  );
  assertMatch(
    workflow,
    /run: bash services\/supabase\/scripts\/validate_edge_dto_contract\.sh/,
  );
  assertEquals(
    [...workflow.matchAll(/- "scripts\/validate-ios-exported-ipa[.]sh"/g)]
      .length,
    2,
    "Pull-request and main-push project guardrails must both cover the exported-IPA validator.",
  );
});

Deno.test("production deploy plans every runtime change since the last actual deploy", async () => {
  const workflow = await Deno.readTextFile(deployWorkflowPath);

  for (
    const requiredFragment of [
      "fetch-depth: 0",
      "actions: read",
      "supabase/scripts/resolve_deployed_health_monitor_modes.ts",
      "--latest-successful-deploy-sha",
      "--allow-env=GITHUB_TOKEN,GITHUB_REPOSITORY,GITHUB_SHA",
      "--allow-net=api.github.com",
      "--allow-run=git",
      'git merge-base --is-ancestor "$last_deployed_sha" "$GITHUB_SHA"',
      "Planning from last successful production deploy: $last_deployed_sha",
      '--base "$last_deployed_sha"',
      '--head "$GITHUB_SHA"',
      "Unable to resolve a safe successful deploy baseline; planning a full deployment.",
    ]
  ) {
    assert(
      workflow.includes(requiredFragment),
      `Cumulative production deployment contract is missing: ${requiredFragment}`,
    );
  }

  const planIndex = workflow.indexOf(
    "- name: Plan affected Edge Function deployment",
  );
  const planEndIndex = workflow.indexOf(
    "- name: Prepare database connection URL",
    planIndex,
  );
  const databasePushIndex = workflow.indexOf(
    "- name: Push Database Migrations",
  );
  assert(
    planIndex >= 0 &&
      planEndIndex > planIndex &&
      databasePushIndex > planIndex,
    "The cumulative function plan must be resolved before production migration begins.",
  );
  const planStep = workflow.slice(planIndex, planEndIndex);
  assertStringIncludes(planStep, 'if ! last_deployed_sha="$(');
  assertStringIncludes(planStep, 'last_deployed_sha=""');
  assert(
    !planStep.includes(".workflow_runs[0].head_sha") &&
      !planStep.includes("last_success_sha") &&
      !planStep.includes("per_page=1"),
    "The planner must not treat the newest green workflow as an actual deployment.",
  );

  const fullDeployFallbacks =
    workflow.match(/--all > "\$plan_file"/g)?.length ?? 0;
  assert(
    fullDeployFallbacks >= 2,
    "Manual dispatch and an unsafe or unavailable baseline must both select the full fleet.",
  );
});

Deno.test("production deploy fences the separate scan-recovery migration transactions", async () => {
  const workflow = await Deno.readTextFile(deployWorkflowPath);

  for (
    const requiredFragment of [
      "recovery_predeploy_required=false",
      "20260729173000_recover_media_abandoned_owned_scans.sql",
      "20260729200000_harden_media_abandoned_scan_recovery_proof.sql",
      'echo "recovery_predeploy_required=$recovery_predeploy_required" >> "$GITHUB_OUTPUT"',
      "if: steps.production-scope.outputs.should_deploy == 'true' && (steps.function-plan.outputs.recovery_predeploy_required == 'true')",
    ]
  ) {
    assert(
      workflow.includes(requiredFragment),
      `Recovery migration transaction fence is missing: ${requiredFragment}`,
    );
  }

  const enabledBranches =
    workflow.match(/recovery_predeploy_required=true/g)?.length ?? 0;
  assert(
    enabledBranches >= 3,
    "Manual, migration-diff, and unsafe-baseline paths must all predeploy the fail-closed consumers.",
  );

  const planIndex = workflow.indexOf(
    "- name: Plan affected Edge Function deployment",
  );
  const connectionIndex = workflow.indexOf(
    "- name: Prepare database connection URL",
  );
  const predeployIndex = workflow.indexOf(
    "- name: Deploy fail-closed recovery consumers before compatibility migrations",
  );
  const databasePushIndex = workflow.indexOf(
    "- name: Push Database Migrations",
  );
  const finalDeployIndex = workflow.indexOf(
    "- name: Deploy affected Edge Functions",
  );
  assert(
    planIndex >= 0 &&
      connectionIndex > planIndex &&
      predeployIndex > connectionIndex &&
      databasePushIndex > predeployIndex &&
      finalDeployIndex > databasePushIndex,
    "Fail-closed recovery consumers must deploy after planning and before either migration transaction; the cumulative exact-SHA plan deploys afterward.",
  );

  const predeployEnd = workflow.indexOf(
    "\n      - name:",
    predeployIndex + 1,
  );
  assert(predeployEnd > predeployIndex);
  const predeployBlock = workflow.slice(predeployIndex, predeployEnd);
  for (
    const functionName of [
      "generate-upload-urls",
      "check-scan-status",
      "share-scan-to-explore",
    ]
  ) {
    assert(
      predeployBlock.includes(functionName),
      `Recovery predeploy is missing ${functionName}.`,
    );
  }
  assertMatch(
    predeployBlock,
    /deploy_function_batches\.sh[\s\S]*"\$pre_migration_plan"[\s\S]*"\$PROJECT_ID"/,
  );
  assert(
    !predeployBlock.includes("identify-multimodal"),
    "The structured-proof producer is not compatible until its schema migration commits.",
  );
  assert(
    !predeployBlock.includes("request-community-identification"),
    "Community identification imports Explore publication helpers but does not accept recovery_scan or invoke owner-row recovery; it belongs only in the final cumulative deployment.",
  );
});

Deno.test("production deploy predeploys the Ghost mapper before Ghost migrations", async () => {
  const workflow = await Deno.readTextFile(deployWorkflowPath);

  for (
    const requiredFragment of [
      "ghost_merge_predeploy_required=false",
      ":(glob,top)services/supabase/migrations/*ghost*merge*.sql",
      ":(top)services/supabase/functions/merge-ghost-profile",
      ":(top)services/supabase/functions/reconcile-ghost-profile-merges",
      'echo "ghost_merge_predeploy_required=$ghost_merge_predeploy_required" >> "$GITHUB_OUTPUT"',
      "if: steps.production-scope.outputs.should_deploy == 'true' && (steps.function-plan.outputs.ghost_merge_predeploy_required == 'true')",
    ]
  ) {
    assert(
      workflow.includes(requiredFragment),
      `Ghost merge compatibility fence is missing: ${requiredFragment}`,
    );
  }

  const enabledBranches =
    workflow.match(/ghost_merge_predeploy_required=true/g)?.length ?? 0;
  assert(
    enabledBranches >= 3,
    "Manual, Ghost-diff, and unsafe-baseline paths must all predeploy the Ghost mapper.",
  );

  const predeployIndex = workflow.indexOf(
    "- name: Deploy Ghost merge mapper before Ghost merge migrations",
  );
  const databasePushIndex = workflow.indexOf(
    "- name: Push Database Migrations",
  );
  const finalDeployIndex = workflow.indexOf(
    "- name: Deploy affected Edge Functions",
  );
  assert(
    predeployIndex >= 0 &&
      databasePushIndex > predeployIndex &&
      finalDeployIndex > databasePushIndex,
    "The Ghost mapper and cleanup worker must deploy before Ghost migrations; the cumulative exact-SHA plan deploys afterward.",
  );

  const predeployEnd = workflow.indexOf(
    "\n      - name:",
    predeployIndex + 1,
  );
  assert(predeployEnd > predeployIndex);
  const predeployBlock = workflow.slice(predeployIndex, predeployEnd);
  for (
    const functionName of [
      "merge-ghost-profile",
      "reconcile-ghost-profile-merges",
    ]
  ) {
    assert(
      predeployBlock.includes(functionName),
      `Ghost compatibility predeploy is missing ${functionName}.`,
    );
  }
  assertMatch(
    predeployBlock,
    /deploy_function_batches\.sh[\s\S]*"\$ghost_merge_plan"[\s\S]*"\$PROJECT_ID"/,
  );
});

Deno.test("production deploy activates Field Chat only after every bundle", async () => {
  const workflow = await Deno.readTextFile(deployWorkflowPath);
  for (
    const requiredFragment of [
      "field_chat_cutover_required=false",
      "20260824210544_preserve_field_chat_daily_usage.sql",
      'echo "field_chat_cutover_required=$field_chat_cutover_required" >> "$GITHUB_OUTPUT"',
      "verify_field_chat_cutover.ts",
      "activate_field_chat_cutover.ts",
      "get_field_chat_admission_cutover_status",
      "X-Merian-Field-Chat-Contract",
      "X-Merian-Field-Chat-Bundle-SHA256",
      "atomic-admission-v1",
      "generate_field_chat_deployment_identity.ts",
      "finalize_field_chat_function_plan.ts",
      "steps.final-function-plan.outputs.plan_file",
      "field_chat_ready_forced",
      "steps.field-chat-cutover.outputs.status == 'pending'",
      "steps.field-chat-cutover.outputs.status == 'ready'",
      "field_chat_admission_cutover_invalid_activation",
      "insight-chat",
      "explore-post-chat",
      "species-dictionary-chat",
    ]
  ) {
    assert(
      workflow.includes(requiredFragment),
      `Field Chat cutover workflow contract is missing: ${requiredFragment}`,
    );
  }

  const push = workflow.indexOf("- name: Push Database Migrations");
  const status = workflow.indexOf(
    "- name: Verify Field Chat admission cutover from database time",
  );
  const finalPlan = workflow.indexOf(
    "- name: Finalize Edge Function plan from Field Chat database state",
  );
  const firstSecretMutation = workflow.indexOf(
    "- name: Synchronize optional AI quota hashing override",
  );
  const deploy = workflow.indexOf("- name: Deploy affected Edge Functions");
  const liveBundleProof = workflow.indexOf(
    "- name: Verify corrected Field Chat bundles are serving",
  );
  const activation = workflow.indexOf(
    "- name: Activate Field Chat admission after all bundles deploy",
  );
  assert(
    push >= 0 && status > push && finalPlan > status &&
      firstSecretMutation > finalPlan &&
      deploy > firstSecretMutation && liveBundleProof > deploy &&
      activation > liveBundleProof,
    "Database eligibility must be verified after migration, while one-way activation must follow deployment and live contract proof for all three bundles.",
  );
  const activationBlockEnd = workflow.indexOf(
    "\n      - name:",
    activation + 1,
  );
  const activationBlock = workflow.slice(activation, activationBlockEnd);
  for (
    const functionName of [
      "insight-chat",
      "explore-post-chat",
      "species-dictionary-chat",
    ]
  ) {
    assert(
      workflow.slice(
        workflow.indexOf("field_chat_cutover_required=false"),
        status,
      )
        .includes(functionName),
      `The cutover planner must force-select ${functionName}.`,
    );
  }
  assertStringIncludes(activationBlock, "--plan");
  assertStringIncludes(activationBlock, "GITHUB_SHA");
  assertStringIncludes(
    activationBlock,
    "steps.final-function-plan.outputs.plan_file",
  );

  const finalPlanEnd = workflow.indexOf("\n      - name:", finalPlan + 1);
  const finalPlanBlock = workflow.slice(finalPlan, finalPlanEnd);
  assertStringIncludes(finalPlanBlock, "FIELD_CHAT_CUTOVER_STATUS");
  assertStringIncludes(finalPlanBlock, "finalize_field_chat_function_plan.ts");
  assertStringIncludes(finalPlanBlock, "field_chat_ready_forced");
});

Deno.test("production deploy records disposable-CI Ghost proof without hosted staging", async () => {
  const workflow = await Deno.readTextFile(deployWorkflowPath);

  for (
    const requiredFragment of [
      "- name: Record Ghost merge disposable-CI proof",
      "if: steps.production-scope.outputs.should_deploy == 'true' && (steps.function-plan.outputs.ghost_merge_predeploy_required == 'true')",
      "The exact release SHA passed the disposable database replay",
      "No hosted staging project or operator-managed SHA variable is required.",
    ]
  ) {
    assert(
      workflow.includes(requiredFragment),
      `Ghost disposable-CI proof is missing: ${requiredFragment}`,
    );
  }
  assert(
    !workflow.includes("GHOST_MERGE_STAGING_APPROVED_SHA"),
    "Production deploy must not require a paid hosted staging project or manual SHA attestation.",
  );

  const planIndex = workflow.indexOf(
    "- name: Plan affected Edge Function deployment",
  );
  const proofIndex = workflow.indexOf(
    "- name: Record Ghost merge disposable-CI proof",
  );
  const ghostPredeployIndex = workflow.indexOf(
    "- name: Deploy Ghost merge mapper before Ghost merge migrations",
  );
  const databasePushIndex = workflow.indexOf(
    "- name: Push Database Migrations",
  );
  assert(
    planIndex >= 0 &&
      proofIndex > planIndex &&
      ghostPredeployIndex > proofIndex &&
      databasePushIndex > ghostPredeployIndex,
    "Disposable-CI proof must finish before the Ghost predeploy and database mutation.",
  );
});

Deno.test("production deploy scopes optional OpenAI synchronization before Function deployment", async () => {
  const workflow = await Deno.readTextFile(deployWorkflowPath);
  const validation = workflow.indexOf("--validate-only");
  const databasePush = workflow.indexOf("supabase db push");
  const synchronization = workflow.indexOf(
    "      - name: Synchronize optional OpenAI API key and verify digest",
  );
  const functionDeploy = workflow.indexOf("Deploy affected Edge Functions");
  assert(validation >= 0 && validation < databasePush);
  assert(synchronization > databasePush && synchronization < functionDeploy);
  const step = workflow.slice(
    synchronization,
    workflow.indexOf("      - name:", synchronization + 1),
  );
  assertStringIncludes(
    step,
    "NATUREBOOK_OPENAI_API_KEY: ${{ secrets.NATUREBOOK_OPENAI_API_KEY }}",
  );
  assertStringIncludes(
    step,
    "--allow-env=PATH,SUPABASE_ACCESS_TOKEN,NATUREBOOK_OPENAI_API_KEY",
  );
  assertStringIncludes(step, "--allow-run=supabase");
  assertStringIncludes(step, "supabase/scripts/sync_openai_edge_secret.ts");
  assertStringIncludes(step, '--project-ref "$PROJECT_ID"');
  assertStringIncludes(
    step,
    "if: steps.production-scope.outputs.should_deploy == 'true'",
  );
  assert(!step.includes("continue-on-error"));
  assert(!step.includes("GITHUB_ENV") && !step.includes("GITHUB_OUTPUT"));
  assert(
    !step.includes("OPENAI_EVALUATION_API_KEY") &&
      !step.includes("secrets.OPENAI_API_KEY"),
  );
});

Deno.test("production deploy reports aggregate Explore publication health", async () => {
  const workflow = await Deno.readTextFile(deployWorkflowPath);
  const synchronizeIndex = workflow.indexOf(
    "Synchronize active server API key to Edge fallback",
  );
  const digestVerificationIndex = workflow.indexOf(
    "verify_edge_secret_digest.ts",
  );
  const functionDeployIndex = workflow.indexOf(
    "Deploy affected Edge Functions",
  );

  assert(synchronizeIndex >= 0);
  assert(digestVerificationIndex > synchronizeIndex);
  assert(functionDeployIndex > digestVerificationIndex);
  assertMatch(
    workflow,
    /supabase secrets list[\s\S]*--output json[\s\S]*--allow-env=MERIAN_SUPABASE_SERVER_API_KEY[\s\S]*verify_edge_secret_digest\.ts[\s\S]*--secret-name MERIAN_SUPABASE_SERVER_API_KEY/,
  );

  assertMatch(
    workflow,
    /\/rest\/v1\/rpc\/get_explore_publication_health_summary/,
  );
  assertMatch(
    workflow,
    /server_headers=\([\s\S]*apikey: \$\{SUPABASE_SERVER_API_KEY\}[\s\S]*if \[\[ "\$SUPABASE_SERVER_API_KEY" != sb_secret_\* \]\][\s\S]*Authorization: Bearer \$\{SUPABASE_SERVER_API_KEY\}/,
  );
  assert(
    !workflow.includes("x-supabase-server-key"),
    "Internal service calls must use Supabase's standard apikey transport.",
  );
  assertMatch(
    workflow,
    /post_server_json\(\)[\s\S]*"\$\{server_headers\[@\]\}"/,
  );
  assertMatch(
    workflow,
    /Response body withheld because internal endpoints may contain sensitive operational data/,
  );
  assert(
    !workflow.includes('cat "$smoke_response_file" >&2'),
    "Failed internal smoke responses must not be copied into Actions logs.",
  );
  assertMatch(
    workflow,
    /publication_health_response[\s\S]*post_server_json[\s\S]*get_explore_publication_health_summary/,
  );
  assertMatch(
    workflow,
    /dwca_cleanup_response[\s\S]*post_server_json[\s\S]*reconcile-dwca-archive-cleanup[\s\S]*health_status == "healthy"[\s\S]*health_status == "warning"/,
  );
  assertMatch(
    workflow,
    /publication_health_response[\s\S]*affected_author_count[\s\S]*missing_media_item_count/,
  );
  assertMatch(
    workflow,
    /owned_incidents_response[\s\S]*post_server_json[\s\S]*get_owned_explore_media_incidents/,
  );
  assertMatch(workflow, /--connect-timeout 10[\s\S]*--max-time 60/);
});

Deno.test("production deploy proves critical scan RPC readiness without mutation", async () => {
  const workflow = await Deno.readTextFile(deployWorkflowPath);

  for (
    const requiredFragment of [
      "probe_server_rpc_validation_boundary()",
      'local endpoint="/rest/v1/rpc/${rpc_name}"',
      '.code == "22023" and .message == $expected_message',
      '"ensure_scan_user_profile"',
      '"scan_user_profile_invalid_user"',
      '"publish_scan_to_explore_atomically"',
      '"Explore media count is outside the supported range"',
      '"request_community_identification_atomically"',
      '"Community request identifiers are required"',
      '"recover_missing_owned_scan"',
      '"invalid_scan_recovery"',
      '"get_media_abandoned_scan_recovery_proofs"',
      '"invalid_media_abandoned_recovery_proof_request"',
      '"get_field_chat_daily_usage"',
      '"field_chat_invalid_usage_request"',
      '"activate_field_chat_admission_cutover"',
      '"field_chat_admission_cutover_invalid_activation"',
      '"reserve_field_chat_send"',
      '"field_chat_invalid_request"',
      '"recover_stale_field_chat_quota"',
      '"field_chat_invalid_recovery_request"',
      '"issue_signout_purchase_handoff"',
      '"signout_handoff_invalid_source"',
      '"complete_signout_purchase_handoff"',
      '"signout_handoff_invalid"',
      '"claim_revenuecat_reconciliation_for_user"',
      '"revenuecat_invalid_reconciliation_user"',
      '"begin_purchase_principal_resolution"',
      '"purchase_principal_invalid_resolution"',
      '"complete_purchase_principal_resolution"',
      '"prepare_purchase_principal_signout_rotation"',
      '"claim_purchase_principal_signout_rotation"',
      '"cancel_purchase_principal_signout_rotation"',
      '"purchase_principal_signout_rotation_invalid"',
      '"record_account_access_grant"',
      '"account_access_grant_invalid"',
      '"resolve_revenuecat_identity_subjects"',
      '"apply_revenuecat_identity_state"',
      '"schedule_revenuecat_identity_reconciliation"',
      '"claim_purchase_principal_reconciliations"',
      '"apply_purchase_principal_reconciliation"',
      '"fail_purchase_principal_reconciliation"',
      '"/rest/v1/rpc/get_revenuecat_reconciliation_health"',
      '"/rest/v1/rpc/get_purchase_principal_health"',
      '"/rest/v1/rpc/get_purchase_principal_signout_rotation_health"',
      "prepared_count",
      "expired_prepared_count",
      "oldest_prepared_age_seconds",
      "completed_last_24h",
      "cancelled_last_24h",
      "signout_prepared_count",
      "signout_bound_count",
      "oldest_signout_pending_age_seconds",
      "critical_service_rpc_names=(",
      "critical_service_rpc_payloads=(",
      "Critical service RPC smoke names and payloads are misaligned.",
      "A public Supabase API credential unexpectedly reached the service-only",
      "Data API schema cache, routine grant, and database logs",
      "response bodies and request identifiers are intentionally withheld",
    ]
  ) {
    assert(
      workflow.includes(requiredFragment),
      `Critical production RPC smoke contract is missing: ${requiredFragment}`,
    );
  }

  for (
    const criticalRoute of [
      "generate-upload-urls",
      "identify-multimodal",
      "check-scan-status",
      "share-scan-to-explore",
      "get-scan-explore-share-state",
      "get-explore-composer-media",
      "get-explore-media-incidents",
      "insight-chat",
      "explore-post-chat",
      "species-dictionary-chat",
      "species-discovery-search",
      "resolve-species-dictionary",
      "confirm-observation-analysis",
      "retire-observation-analysis",
      "confirm-scan-species",
      "request-community-identification",
      "review-scan-identification",
      "transfer-signout-purchases",
      "resolve-purchase-principal",
      "delete-scan",
    ]
  ) {
    assert(
      workflow.includes(`            ${criticalRoute}\n`),
      `Explicit critical-route smoke is missing: ${criticalRoute}`,
    );
  }

  const rpcProbeIndex = workflow.indexOf(
    "probe_server_rpc_validation_boundary \\",
  );
  const publicDenialIndex = workflow.indexOf(
    "critical_service_rpc_names=(",
  );
  const credentialedBusinessSmokeIndex = workflow.indexOf(
    'status_response="$(',
  );
  assert(
    rpcProbeIndex >= 0 &&
      publicDenialIndex > rpcProbeIndex &&
      credentialedBusinessSmokeIndex > publicDenialIndex,
    "No-write RPC readiness and public-denial probes must precede credentialed production business smokes.",
  );
  const productionSmokeIndex = workflow.indexOf(
    "- name: Smoke test production backend endpoints",
  );
  assert(
    productionSmokeIndex >= 0,
    "Production smoke step must remain present.",
  );
  const productionSmoke = workflow.slice(productionSmokeIndex);
  const smokeCurlCount = productionSmoke.match(/curl -sS/g)?.length ?? 0;
  const boundedSmokeCurlCount =
    productionSmoke.match(/--max-filesize 1048576/g)?.length ?? 0;
  // Includes the server-only public-web Explore pagination denial probe.
  assertEquals(smokeCurlCount, 10);
  assertEquals(
    boundedSmokeCurlCount,
    smokeCurlCount,
    "Every production smoke response must have a fixed download-size ceiling.",
  );
  assert(
    !workflow.includes('cat "$rpc_validation_response_file"'),
    "Critical RPC validation responses must never be copied into Actions logs.",
  );
});

Deno.test("direct main validation is independent of the cumulative production scope", async () => {
  const workflow = await Deno.readTextFile(deployWorkflowPath);
  const triggers = workflow.slice(0, workflow.indexOf("\njobs:"));
  assertMatch(triggers, /push:\n\s+branches:\n\s+- main/);
  assert(!triggers.includes("paths:"));
  assert(!triggers.includes("concurrency:"));
  const scope = workflow.slice(
    workflow.indexOf("  production-scope:"),
    workflow.indexOf("  production-hold:"),
  );
  assertStringIncludes(scope, "needs: candidate-validation");
  assertStringIncludes(scope, "--latest-successful-deploy-sha");
  assertStringIncludes(
    scope,
    "DEPLOY_BASE_SHA: ${{ steps.baseline.outputs.sha }}",
  );
  assertStringIncludes(scope, "detect_production_source_changes.sh");
  assertStringIncludes(
    scope,
    "if: ${{ !cancelled() && needs.candidate-validation.result == 'success' }}",
  );
  assert(!scope.includes("if: always()"));
  assert(!scope.includes("secrets."));
  assert(!scope.includes("environment: Production"));
  const hold = workflow.slice(
    workflow.indexOf("  production-hold:"),
    workflow.indexOf("  deploy:"),
  );
  assertStringIncludes(hold, "needs: [candidate-validation, production-scope]");
  assertStringIncludes(
    hold,
    "if: ${{ !cancelled() && needs.candidate-validation.result == 'success' && needs.production-scope.result == 'success' && needs.production-scope.outputs.should_deploy == 'true' }}",
  );
  assert(!hold.includes("if: always()"));
  assertStringIncludes(hold, "verify_production_hold_candidate.sh");
  assertStringIncludes(
    hold,
    "steps.candidate.outputs.current == 'true' && steps.release-hold.outputs.deploy_allowed == 'true'",
  );
  assertEquals(
    hold.match(/if: steps\.candidate\.outputs\.current == 'true'/g)?.length,
    2,
    "Only the current candidate may set up Deno and evaluate release holds.",
  );
  assertStringIncludes(hold, "steps.candidate.outputs.status == 'superseded'");

  const deploy = workflow.slice(workflow.indexOf("  deploy:"));
  assertStringIncludes(
    deploy,
    "needs: [candidate-validation, production-hold]",
  );
  assertStringIncludes(
    deploy,
    "if: ${{ !cancelled() && needs.candidate-validation.result == 'success' && needs.production-hold.result == 'success' && needs.production-hold.outputs.deploy_allowed == 'true' }}",
  );
  assertStringIncludes(deploy, "group: supabase-production-deploy");
  assertStringIncludes(deploy, "cancel-in-progress: false");
  const lockedScope = deploy.indexOf(
    "- name: Recheck production scope under the deployment lock",
  );
  const credentials = deploy.indexOf(
    "- name: Verify automatic Production release controls",
  );
  assert(lockedScope >= 0 && credentials > lockedScope);
  assertStringIncludes(
    deploy.slice(lockedScope, credentials),
    "--latest-successful-deploy-sha",
  );
  for (
    const step of deploy.slice(credentials).split(/(?=^ {6}- name: )/m)
      .filter(Boolean)
  ) {
    assertStringIncludes(
      step,
      "if: steps.production-scope.outputs.should_deploy == 'true'",
    );
    assert(!step.includes("always()"));
  }
  for (
    const duplicate of [
      "supabase db start",
      "test_supabase_tooling.sh",
      "python3 -B supabase/scripts/test_historical_gemini_database.py --normal-container supabase_db_merian",
      "Validate shared Edge runtime checks",
    ]
  ) {
    assert(
      !deploy.includes(duplicate),
      `Duplicate validation in production: ${duplicate}`,
    );
  }
  const candidate = await Deno.readTextFile(candidateWorkflowPath);
  for (
    const step of [
      "Validate shared Edge runtime checks",
      "Test shared Edge helpers",
      "Test internal service credential boundary",
      "Test durable account deletion boundary",
      "Test public species observation stats boundary",
      "Validate authoritative AI quota coverage",
      "Test RevenueCat webhook boundary",
      "Test Darwin Core export boundary",
    ]
  ) {
    assertEquals(candidate.split(`- name: ${step}\n`).length - 1, 1);
  }
});
