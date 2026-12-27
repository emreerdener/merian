import { assertEquals, assertRejects } from "@std/assert";
import { createClient } from "@supabase/supabase-js";
import { fetchOwnedScan } from "./db.ts";

const ownerId = "00000000-0000-4000-8000-000000000001";
const scanId = "00000000-0000-4000-8000-000000000002";

const selectedRoutine = "/rpc/get_insight_chat_selected_identification";

for (const withoutZoom of [false, true]) {
  Deno.test(`owned scan retrieves saved traits (zoom fallback: ${withoutZoom})`, async () => {
    let requests = 0;
    let selections = 0;
    const client = createClient("https://supabase.invalid", "test-key", {
      auth: { persistSession: false, autoRefreshToken: false },
      global: {
        fetch: (input) => {
          const url = new URL(
            input instanceof Request ? input.url : String(input),
          );
          if (url.pathname.endsWith(selectedRoutine)) {
            selections++;
            return Promise.resolve(Response.json(null));
          }
          requests++;
          assertEquals(url.pathname, "/rest/v1/scans");
          assertEquals(url.searchParams.get("id"), `eq.${scanId}`);
          const selected = url.searchParams.get("select")?.split(",") ?? [];
          assertEquals(selected.includes("extracted_visual_traits"), true);
          assertEquals(selected.includes("inference_tier"), true);
          assertEquals(selected.includes("identification_provenance"), true);
          assertEquals(selected.includes("zoom_factor"), requests === 1);
          if (withoutZoom && requests === 1) {
            return Promise.resolve(Response.json({
              code: "42703",
              message: "column scans.zoom_factor does not exist",
            }, { status: 400 }));
          }
          return Promise.resolve(Response.json({
            id: scanId,
            user_id: ownerId,
            extracted_visual_traits: ["White border spots"],
            inference_tier: "flash",
            identification_provenance: null,
          }));
        },
      },
    });
    const scan = await fetchOwnedScan(ownerId, scanId, client);
    assertEquals(scan?.extracted_visual_traits, ["White border spots"]);
    assertEquals(scan?.identification_provenance, null);
    assertEquals(scan?.inference_tier, "flash");
    assertEquals(requests, withoutZoom ? 2 : 1);
    assertEquals(selections, 1);
  });
}

Deno.test("saved traits do not bypass owned scan authorization", async () => {
  const client = createClient("https://supabase.invalid", "test-key", {
    auth: { persistSession: false, autoRefreshToken: false },
    global: {
      fetch: () =>
        Promise.resolve(Response.json({
          id: scanId,
          user_id: "00000000-0000-4000-8000-000000000003",
          extracted_visual_traits: ["White border spots"],
        })),
    },
  });
  await assertRejects(
    () => fetchOwnedScan(ownerId, scanId, client),
    Error,
    "You do not have permission to chat about this scan.",
  );
});

for (const failed of [false, true]) {
  Deno.test(`selected history identification ${failed ? "failure is not hidden" : "replaces only identification"}`, async () => {
    const client = createClient("https://supabase.invalid", "test-key", {
      auth: { persistSession: false, autoRefreshToken: false },
      global: {
        fetch: async (input, init) => {
          const request = new Request(input, init);
          if (!new URL(request.url).pathname.endsWith(selectedRoutine)) {
            return Response.json({
              id: scanId,
              user_id: ownerId,
              time_of_day: "morning",
              ai_reasoning: "Original",
              sex: "male",
            });
          }
          assertEquals(await request.json(), {
            p_owner_id: ownerId,
            p_scan_id: scanId,
          });
          return failed
            ? Response.json({ message: "unavailable" }, { status: 503 })
            : Response.json({ ai_reasoning: "Selected", sex: null });
        },
      },
    });
    const read = () => fetchOwnedScan(ownerId, scanId, client);
    if (failed) {
      await assertRejects(read, Error, "Failed to fetch selected");
      return;
    }
    const scan = await read();
    assertEquals(scan?.ai_reasoning, "Selected");
    assertEquals(scan?.sex, null);
    assertEquals(scan?.time_of_day, "morning");
  });
}
