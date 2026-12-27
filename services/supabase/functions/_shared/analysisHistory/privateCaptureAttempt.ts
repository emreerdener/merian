import type { SupabaseClient } from "@supabase/supabase-js";
import type { AIQuotaReservation } from "../aiQuota.ts";

/**
 * End one private capture attempt that its live worker knows left no result.
 * Best effort: an unavailable or refused release keeps the attempt held, and
 * SQL gives up an abandoned attempt later. Never authorizes provider work.
 */
export async function releasePrivateCaptureAttempt(
  client: SupabaseClient,
  owner: string,
  reservation: Pick<AIQuotaReservation, "id" | "leaseToken" | "attemptCount">,
): Promise<boolean> {
  try {
    const { data, error } = await client.rpc(
      "release_private_capture_attempt",
      {
        p_owner: owner,
        p_reservation: reservation.id,
        p_lease_token: reservation.leaseToken,
        p_attempt_count: reservation.attemptCount,
      },
    ).abortSignal(AbortSignal.timeout(5_000));
    return !error && data === true;
  } catch {
    return false;
  }
}
