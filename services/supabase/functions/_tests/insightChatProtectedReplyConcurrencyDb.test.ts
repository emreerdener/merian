import { historicalDatabaseURL } from "./historicalGeminiDatabase.ts";
import { assert, assertEquals } from "@std/assert";
import { deriveFieldChatAssistantMessageId } from "../_shared/fieldChat/response.ts";
import { Client } from "https://deno.land/x/postgres@v0.19.3/mod.ts";
const url = historicalDatabaseURL(import.meta.url);
for (
  const scenario of [
    "reply before replay",
    "reply before conflicting reply",
    "reply before deletion",
    "deletion before reply",
  ]
) {
  Deno.test({
    name: `Protected original-grant reply serializes ${scenario}`,
    ignore: !url,
    async fn() {
      assert(
        url &&
          ["127.0.0.1", "localhost", "[::1]"].includes(new URL(url).hostname),
      );
      const [observer, first, second] = [
        new Client(url),
        new Client(url),
        new Client(url),
      ];
      const owner = crypto.randomUUID(),
        scan = crypto.randomUUID(),
        request = crypto.randomUUID();
      let rollout: Record<string, unknown> | undefined,
        cutover: Record<string, unknown> | undefined;
      let policies: unknown;
      try {
        for (const db of [observer, first, second]) await db.connect();
        const helpers = await Deno.readTextFile(
          new URL(
            "../../tests/insight_chat_execution_fence.sql",
            import.meta.url,
          ),
        );
        await observer.queryArray(
          helpers.split("-- BEGIN EXECUTION FENCE HELPERS\n")[1].split(
            "-- END EXECUTION FENCE HELPERS",
          )[0],
        );
        rollout =
          (await observer.queryObject<{ data: Record<string, unknown> }>(
            "SELECT to_jsonb(r) data FROM internal.observation_history_rollout r",
          )).rows[0].data;
        cutover =
          (await observer.queryObject<{ data: Record<string, unknown> }>(
            "SELECT to_jsonb(r) data FROM internal.field_chat_admission_cutover r",
          )).rows[0].data;
        policies = (await observer.queryObject<{ data: unknown }>(
          "SELECT jsonb_agg(to_jsonb(p)) data FROM internal.ai_quota_policies p WHERE operation='insight_chat_reply'",
        )).rows[0].data;
        for (const db of [observer, first, second]) {
          await db.queryArray(
            "SELECT set_config('request.jwt.claims','{\"role\":\"service_role\"}',FALSE)",
          );
        }
        await observer.queryArray("SELECT pg_temp.seed_fenced_chat($1,$2)", [
          owner,
          scan,
        ]);
        await observer.queryArray("SELECT pg_temp.open_fenced_chat()");
        const conversation = crypto.randomUUID();
        assertEquals(
          (await observer.queryObject<{ id: string }>(
            "SELECT internal.insight_chat_assistant_id($1,$2)::text id",
            [conversation, request],
          )).rows[0].id,
          await deriveFieldChatAssistantMessageId(conversation, request),
        );
        await observer.queryArray(
          "SELECT public.reserve_protected_insight_chat_quota($1,$2,$3,'Question',NULL,1,repeat('a',64))",
          [owner, scan, request],
        );
        const grant = (await observer.queryObject<
          { reservation_id: string; lease_token: string }
        >(
          "SELECT reservation_id,lease_token FROM internal.insight_chat_execution_fences WHERE scan_id=$1 AND client_message_id=$2",
          [scan, request],
        )).rows[0];
        await observer.queryArray(
          "SELECT public.reserve_protected_insight_chat_send_with_context($1,$2,$3,'Question',$4,NULL,1,$5,$6)",
          [
            owner,
            conversation,
            scan,
            request,
            grant.reservation_id,
            grant.lease_token,
          ],
        );
        await observer.queryArray(
          "SELECT public.grant_protected_insight_chat_dispatch($1,$2,$3,$4,$5)",
          [owner, scan, request, grant.reservation_id, grant.lease_token],
        );
        const message = (await observer.queryObject<{ message_id: string }>(
          "SELECT message_id FROM internal.insight_chat_execution_fences WHERE scan_id=$1 AND client_message_id=$2",
          [scan, request],
        )).rows[0].message_id;
        const payload = {
          answer: "Synthetic answer",
          model: "gemini-2.5-flash",
          is_refusal: false,
          refusal_reason: null,
          usage: {
            prompt_tokens: 10,
            candidate_tokens: 5,
            thinking_tokens: 0,
            total_tokens: 15,
            cached_tokens: 0,
            modality_breakdown: {
              prompt: { text: 10 },
              cached: {},
              candidates: { text: 5 },
              tool: {},
            },
          },
        };
        const complete = (db: Client, changed = false) =>
          db.queryObject<{ receipt: unknown }>(
            "SELECT public.complete_protected_insight_chat_reply($1,$2,$3,'Question',NULL,1,$4,$5,$6,$7,$8) receipt",
            [
              owner,
              scan,
              request,
              message,
              conversation,
              grant.reservation_id,
              grant.lease_token,
              JSON.stringify({
                ...payload,
                answer: changed ? "Changed" : payload.answer,
              }),
            ],
          );
        const erase = (db: Client) =>
          db.queryObject("SELECT public.request_scan_deletion($1,$2)", [
            scan,
            owner,
          ]);
        await first.queryArray("BEGIN");
        await second.queryArray("BEGIN");
        const blocker = (await first.queryObject<{ pid: number }>(
          "SELECT pg_backend_pid() pid",
        )).rows[0].pid;
        const waiter = (await second.queryObject<{ pid: number }>(
          "SELECT pg_backend_pid() pid",
        )).rows[0].pid;
        if (scenario === "deletion before reply") await erase(first);
        else await complete(first);
        const pending = (scenario === "reply before deletion"
          ? erase(second)
          : complete(second, scenario === "reply before conflicting reply"))
          .then(
            (result) => ({ ok: true as const, result }),
            (error) => ({
              ok: false as const,
              code: error.fields?.code as string,
              message: error.message as string,
            }),
          );
        let blocked = false;
        for (let n = 0; n < 100; n++) {
          blocked = (await observer.queryObject<{ blocked: boolean }>(
            "SELECT $1::int=ANY(pg_blocking_pids($2::int)) blocked",
            [blocker, waiter],
          )).rows[0].blocked;
          if (blocked) {
            break;
          }
          await new Promise((resolve) =>
            setTimeout(resolve, 20)
          );
        }
        assert(blocked, "Expected deterministic row-lock serialization");
        await first.queryArray("COMMIT");
        const result = await pending;
        if (scenario === "reply before conflicting reply") {
          assert(!result.ok);
          assertEquals(result.code, "23505");
          assert(result.message.includes("field_chat_reply_conflict"));
          await second.queryArray("ROLLBACK");
        } else if (scenario === "deletion before reply") {
          assert(!result.ok);
          assertEquals(result.code, "P0002");
          assert(result.message.includes("field_chat_subject_not_found"));
          await second.queryArray("ROLLBACK");
        } else {
          assert(result.ok);
          await second.queryArray("COMMIT");
        }
        assertEquals(
          (await observer.queryObject<{ count: number }>(
            "SELECT count(*)::int count FROM public.insight_chat_messages WHERE user_id=$1 AND role='assistant'",
            [owner],
          )).rows[0].count,
          scenario === "deletion before reply" ? 0 : 1,
        );
        assertEquals(
          (await observer.queryObject<{ count: number }>(
            "SELECT count(*)::int count FROM public.ai_usage_events WHERE user_id=$1 AND operation='insight_chat_reply'",
            [owner],
          )).rows[0].count,
          scenario === "deletion before reply" ? 0 : 1,
        );
      } finally {
        for (const db of [first, second]) {
          await db.queryArray("ROLLBACK").catch(() => {});
        }
        try {
          await observer.queryArray("DELETE FROM public.scans WHERE id=$1", [
            scan,
          ]);
          await observer.queryArray("DELETE FROM public.users WHERE id=$1", [
            owner,
          ]);
          await observer.queryArray("DELETE FROM auth.users WHERE id=$1", [
            owner,
          ]);
          if (rollout) {
            await observer.queryArray(
              "UPDATE internal.observation_history_rollout SET chat_context_enabled=$1,chat_execution_enabled=$2,reader_enabled=$3,enrollment_enabled=$4,saved_import_enabled=$5",
              [
                rollout.chat_context_enabled,
                rollout.chat_execution_enabled,
                rollout.reader_enabled,
                rollout.enrollment_enabled,
                rollout.saved_import_enabled,
              ],
            );
          }
          if (cutover) {
            await observer.queryArray(
              "UPDATE internal.field_chat_admission_cutover SET (seeded_at,not_before_utc,activated_at,activated_candidate_sha,activated_migration_sha256,activated_explore_bundle_sha256,activated_insight_bundle_sha256,activated_species_dictionary_bundle_sha256,beta_early_activation_at,beta_original_not_before_utc)=(SELECT seeded_at,not_before_utc,activated_at,activated_candidate_sha,activated_migration_sha256,activated_explore_bundle_sha256,activated_insight_bundle_sha256,activated_species_dictionary_bundle_sha256,beta_early_activation_at,beta_original_not_before_utc FROM jsonb_populate_record(NULL::internal.field_chat_admission_cutover,$1))",
              [JSON.stringify(cutover)],
            );
          }
          if (policies) {
            await observer.queryArray(
              "UPDATE internal.ai_quota_policies p SET daily_limit=r.daily_limit,user_window_limit=r.user_window_limit,ip_window_limit=r.ip_window_limit FROM jsonb_populate_recordset(NULL::internal.ai_quota_policies,$1) r WHERE p.operation=r.operation AND p.effective_plan=r.effective_plan",
              [JSON.stringify(policies)],
            );
          }
        } finally {
          for (const db of [observer, first, second]) await db.end();
        }
      }
    },
  });
}
