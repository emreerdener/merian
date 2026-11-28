import { assert, assertEquals, assertStringIncludes } from "@std/assert";

const workflow = await Deno.readTextFile(
  new URL(
    "../../../.github/workflows/private-evidence-recovery-observation.yml",
    import.meta.url,
  ),
);
const primary = workflow.split("\n  guardian:")[0];
const guardian = workflow.split("\n  guardian:")[1];

Deno.test("recovery observation is manual, main-only, protected and serialized", () => {
  assertStringIncludes(workflow, "workflow_dispatch:");
  assert(!/inputs:|inputs\.authorization/.test(workflow));
  assert(!/\n {2}(schedule|push|pull_request|workflow_run):/.test(workflow));
  assert(
    !/pull_request_target|secrets: inherit|contents: write|actions: write/.test(
      workflow,
    ),
  );
  assertStringIncludes(workflow, "group: supabase-production-deploy");
  assertStringIncludes(workflow, "cancel-in-progress: false");
  assertEquals((workflow.match(/environment: Production/g) ?? []).length, 2);
  assertEquals((workflow.match(/github.run_attempt == 1/g) ?? []).length, 2);
  assertEquals(
    (workflow.match(/github.ref == 'refs\/heads\/main'/g) ?? []).length,
    2,
  );
  assertEquals((workflow.match(/persist-credentials: false/g) ?? []).length, 2);
  assertEquals(
    (workflow.match(/ref: \$\{\{ github.sha \}\}/g) ?? []).length,
    2,
  );
  assertStringIncludes(primary, "timeout-minutes: 285");
  assertStringIncludes(guardian, "timeout-minutes: 15");
});

Deno.test("primary cannot invoke guardian, restart, reconciliation or slot clearing", () => {
  assertStringIncludes(primary, "hosted.py");
  assert(
    !/guardian\.py|protect\.sql|reconcile_restart|restart_operator|execute_sql/
      .test(primary),
  );
  assertStringIncludes(
    primary,
    "SUPABASE_ACCESS_TOKEN: ${{ secrets.SUPABASE_ACCESS_TOKEN }}",
  );
  assert(!/security find|git credential|\/Users\/|self-hosted/.test(workflow));
});

Deno.test("one guardian send requires uploaded reservation and retains ambiguity", () => {
  assertStringIncludes(guardian, "needs: observe");
  assertStringIncludes(
    guardian,
    "EVIDENCE_RECOVERY_APPROVAL: ${{ vars.EVIDENCE_RECOVERY_APPROVAL }}",
  );
  assertStringIncludes(guardian, "always()");
  const reserve = guardian.indexOf(
    "name: Persist reservation before possible SQL send",
  );
  const send = guardian.indexOf("name: Send one protective pause and verify");
  assert(reserve > 0 && send > reserve);
  assertStringIncludes(guardian, "steps.reservation.outcome == 'success'");
  assertEquals((guardian.match(/send --evidence-dir/g) ?? []).length, 1);
  assertStringIncludes(guardian, "guard-send-reservation.json");
  assertStringIncludes(guardian, "if-no-files-found: error");
  assertStringIncludes(guardian, "retention-days: 30");
  assert(!/restart|reconcile|clear-slot/.test(guardian));
});

Deno.test("hosted recovery Python behavioral and failure tests", async () => {
  const result = await new Deno.Command("bash", {
    args: [
      "-c",
      "PYTHONDONTWRITEBYTECODE=1 python3 -B -m unittest discover -s services/supabase/scripts/private_evidence_observation -p 'test_*.py'",
    ],
    stdout: "piped",
    stderr: "piped",
  }).output();
  assertEquals(result.code, 0, new TextDecoder().decode(result.stderr));
});

Deno.test("readiness is a separate short read-only workflow without protection", async () => {
  const readiness = await Deno.readTextFile(
    new URL(
      "../../../.github/workflows/private-evidence-observer-readiness.yml",
      import.meta.url,
    ),
  );
  assertStringIncludes(readiness, "timeout-minutes: 10");
  assertStringIncludes(readiness, "RECOVERY_OBSERVER_MODE: readiness");
  assertStringIncludes(readiness, "prepare --evidence-dir");
  assert(
    !/guardian|protect.sql|EVIDENCE_RECOVERY_APPROVAL|observe --evidence-dir/
      .test(readiness),
  );
});

Deno.test("observation budget covers bounded wait, bootstrap, window and finalization", () => {
  const stepMinutes = Number(
    primary.match(
      /name: Observe separately authorized[\s\S]*?timeout-minutes: (\d+)/,
    )?.[1],
  );
  const jobMinutes = Number(primary.match(/timeout-minutes: (\d+)/)?.[1]);
  assert(stepMinutes >= 15 + 5 + 240 + 15);
  assert(jobMinutes >= stepMinutes + 10);
});
