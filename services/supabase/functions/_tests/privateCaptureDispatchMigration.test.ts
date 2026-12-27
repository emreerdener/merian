import { assert } from "@std/assert";

Deno.test("private Capture permit survives accounting pruning and requires atomic fresh authority", async () => {
  const sql = await Deno.readTextFile(
    new URL(
      "../../migrations/20261121083202_fence_private_capture_primary_dispatch.sql",
      import.meta.url,
    ),
  );
  const table =
    sql.split("CREATE TABLE internal.private_capture_primary_dispatch (")[1]
      .split(");")[0];
  assert(
    table.includes(
      "PRIMARY KEY REFERENCES internal.ordinary_initial_evidence(scan_id) ON DELETE CASCADE",
    ),
  );
  assert(!table.includes("REFERENCES internal.ai_quota_reservations"));
  assert(!table.includes("REFERENCES internal.identification_invocations"));
  for (
    const invariant of [
      "primary_dispatch_fence_version INTEGER NOT NULL DEFAULT 0",
      "SET DEFAULT 1",
      "permit.dispatch_transaction=pg_current_xact_id()",
      "BEFORE INSERT OR UPDATE ON internal.ai_quota_reservations",
      "BEFORE INSERT ON internal.identification_invocations",
      "private_capture_dispatch_consumed",
      "pg_try_advisory_xact_lock",
      "internal.capture_source_admission_stops",
      "retired_at IS NOT NULL",
      "p_scan IN (original_analysis_id,request_id)",
      "FROM PUBLIC,anon,authenticated,service_role",
    ]
  ) {
    assert(sql.includes(invariant), invariant);
  }
  assert(!sql.includes("GRANT EXECUTE"));
});

Deno.test("private dispatch rejects stale isolation before classifying any writer", async () => {
  const sql = await Deno.readTextFile(
    new URL(
      "../../migrations/20261121092320_require_current_capture_dispatch_snapshot.sql",
      import.meta.url,
    ),
  );
  for (
    const signature of [
      "internal.lock_private_capture_dispatch(uuid,uuid)",
      "internal.guard_private_capture_quota_state()",
      "internal.guard_private_capture_invocation()",
    ]
  ) assert(sql.includes(signature));
  assert(sql.includes("analysis_history_current_snapshot_required"));
  assert(sql.includes("ERRCODE=''25000''"));
  assert(sql.includes("replace(definition,anchor,guard)"));
  assert(sql.includes("private_capture_snapshot_guard_drift"));
});

Deno.test("unbound refund exception changes only isolation and preserves every guard", async () => {
  const sql = await Deno.readTextFile(
    new URL(
      "../../migrations/20261121095704_preserve_unbound_quota_refund_isolation.sql",
      import.meta.url,
    ),
  );
  for (
    const invariant of [
      "TG_OP<>''UPDATE''",
      "OLD.state=''reserved'' AND NEW.state=''refunded''",
      "OLD.original_analysis_id IS NULL AND NEW.original_analysis_id IS NULL",
      "NEW.refund_count=OLD.refund_count+1",
      "to_jsonb(NEW)-ARRAY[''state'',''refunded_at'',''refund_count'',''updated_at'']",
      "IS NOT DISTINCT FROM (to_jsonb(OLD)",
      "private_capture_refund_snapshot_guard_drift",
      "replace(definition,anchor,replacement)",
    ]
  ) assert(sql.includes(invariant), invariant);
  assert(!sql.includes("RETURN NEW"));
  assert(!sql.includes("GRANT "));
});

Deno.test("first quota binding is exact, unused and drift checked", async () => {
  const sql = await Deno.readTextFile(
    new URL(
      "../../migrations/20261227032829_allow_first_private_capture_quota_binding.sql",
      import.meta.url,
    ),
  );
  for (
    const invariant of [
      "OLD.original_analysis_id IS NULL AND NEW.original_analysis_id=OLD.request_id",
      "OLD.state='reserved' AND NEW.state='reserved'",
      "NEW.lease_token=OLD.lease_token AND NEW.attempt_count=OLD.attempt_count",
      "e.owner_id=NEW.user_id",
      "e.primary_dispatch_fence_version=1",
      "e.retired_at IS NULL AND e.sealed_at IS NULL AND e.accepted_result IS NULL",
      "NOT EXISTS(SELECT 1 FROM internal.private_capture_primary_dispatch",
      "NOT EXISTS(SELECT 1 FROM internal.capture_source_admission_stops",
      "private_capture_first_binding_guard_drift",
    ]
  ) assert(sql.includes(invariant), invariant);
  assert(!sql.includes("GRANT "));
});

Deno.test("follow-up AI requests bypass only the primary identification guard", async () => {
  const sql = await Deno.readTextFile(
    new URL(
      "../../migrations/20261227163515_allow_scan_followup_ai_quota.sql",
      import.meta.url,
    ),
  );
  for (
    const invariant of [
      "NEW.operation=OLD.operation AND OLD.operation NOT IN ('scan_identification','scan_audio_identification')",
      "internal.guard_private_capture_quota_state()",
      "private_capture_followup_guard_drift",
    ]
  ) assert(sql.includes(invariant), invariant);
  assert(!sql.includes("GRANT "));
  assert(!sql.includes("DROP TRIGGER"));
});

Deno.test("a failed private attempt is given up exactly, boundedly and never after a result", async () => {
  const sql = await Deno.readTextFile(
    new URL(
      "../../migrations/20261227173053_release_failed_private_capture_attempt.sql",
      import.meta.url,
    ),
  );
  for (
    const invariant of [
      "evidence.accepted_result IS NOT NULL OR evidence.sealed_at IS NOT NULL OR evidence.retired_at IS NOT NULL",
      "internal.scan_deletion_tombstones",
      "internal.capture_source_admission_stops",
      "internal.account_deletion_jobs",
      "reservation_id=p_reservation AND attempt_count=p_attempt FOR UPDATE",
      "internal.identification_invocations WHERE scan_id=p_scan AND user_id=p_owner)>=3",
      "IS DISTINCT FROM permit.lease_sha256",
      "quota.state<>'committed'",
      "internal.require_service_role()",
      "interval '10 minutes'",
      "private_capture_recovery_drift",
      "internal.release_private_capture_permit(UUID,UUID,UUID,INTEGER) FROM PUBLIC,anon,authenticated,service_role",
    ]
  ) assert(sql.includes(invariant), invariant);
  assert(!sql.includes("DELETE FROM internal.identification_invocations"));
  assert(!sql.includes("DELETE FROM internal.gemini_invocation_receipts"));
});
