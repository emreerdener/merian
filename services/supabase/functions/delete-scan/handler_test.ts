import { assertEquals } from "@std/assert";
import type { SupabaseClient } from "@supabase/supabase-js";
import { handleScanDeletion } from "./handler.ts";

Deno.test("legacy history deletion stops before media lookup, erasure and completion", async () => {
  const calls: string[] = [];
  const client = {
    rpc(name: string) {
      calls.push(name);
      if (name !== "request_scan_deletion") {
        throw new Error("Unexpected erasure completion");
      }
      return Promise.resolve({
        data: "legacy_observation_delete_requires_upgrade",
        error: null,
      });
    },
    from() {
      throw new Error("Legacy rejection must not reach media discovery");
    },
  } as unknown as SupabaseClient;
  const response = await handleScanDeletion(
    "00000000-0000-4000-8000-00000000d203",
    "00000000-0000-4000-8000-00000000d204",
    client,
  );
  assertEquals(response.status, 409);
  assertEquals(await response.json(), {
    error: "Update Merian to review and delete this saved scan.",
    code: "legacy_observation_delete_requires_upgrade",
  });
  assertEquals(calls, ["request_scan_deletion"]);
});

Deno.test("explicit history deletion fences, then completes the same scan", async () => {
  const calls: string[] = [];
  const client = {
    rpc(name: string) {
      calls.push(name);
      return Promise.resolve({
        data: name === "complete_scan_deletion" ? true : "accepted",
        error: null,
      });
    },
    from(table: string) {
      calls.push(table);
      assertEquals(table, "scans");
      const query = {
        select: () => query,
        eq: () => query,
        maybeSingle: () => Promise.resolve({ data: null, error: null }),
      };
      return query;
    },
  } as unknown as SupabaseClient;
  const response = await handleScanDeletion(
    "00000000-0000-4000-8000-00000000d203",
    "00000000-0000-4000-8000-00000000d204",
    client,
    true,
  );
  assertEquals(response.status, 200);
  assertEquals(await response.json(), {
    success: true,
    message: "Scan deleted.",
  });
  assertEquals(calls, [
    "request_observation_deletion",
    "scans",
    "complete_scan_deletion",
  ]);
});
