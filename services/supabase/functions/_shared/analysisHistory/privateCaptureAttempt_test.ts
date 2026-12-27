import { assertEquals } from "@std/assert";
import type { SupabaseClient } from "@supabase/supabase-js";
import { releasePrivateCaptureAttempt } from "./privateCaptureAttempt.ts";

const reservation = { id: "reservation", leaseToken: "lease", attemptCount: 2 };

function client(reply: () => Promise<{ data: unknown; error: unknown }>) {
  const calls: unknown[] = [];
  const value = {
    rpc(name: string, args: unknown) {
      calls.push([name, args]);
      return { abortSignal: reply };
    },
  } as unknown as SupabaseClient;
  return { calls, value };
}

Deno.test("a private attempt is released only by an explicit SQL confirmation", async () => {
  for (
    const [reply, expected] of [
      [() => Promise.resolve({ data: true, error: null }), true],
      [() => Promise.resolve({ data: false, error: null }), false],
      [() => Promise.resolve({ data: "true", error: null }), false],
      [() => Promise.resolve({ data: true, error: { message: "x" } }), false],
      [() => Promise.reject(new Error("timeout")), false],
    ] as const
  ) {
    const db = client(reply);
    assertEquals(
      await releasePrivateCaptureAttempt(db.value, "owner", reservation),
      expected,
    );
    assertEquals(db.calls, [["release_private_capture_attempt", {
      p_owner: "owner",
      p_reservation: "reservation",
      p_lease_token: "lease",
      p_attempt_count: 2,
    }]]);
  }
});
