import { assert, assertEquals, assertRejects, assertThrows } from "@std/assert";
import {
  historicalDatabaseURL,
  historicalGeminiModules,
  localDatabaseIdentity,
} from "./historicalGeminiDatabase.ts";
import { withHistoricalGeminiClock } from "./historicalGeminiClock.ts";

const moduleURL = () =>
  new URL(historicalGeminiModules[0], new URL("../", import.meta.url)).href;
const environment = (normal?: string, historical?: string) => ({
  get: (name: string) =>
    name === "SUPABASE_DB_TEST_URL"
      ? normal
      : name === "SUPABASE_HISTORICAL_DB_TEST_URL"
      ? historical
      : undefined,
});
const normal = "postgresql://localhost:54322/postgres";
const historical = "postgresql://127.0.0.1:55442/postgres";

Deno.test("historical DB routing never falls back or accepts a shared/remote target", () => {
  assert(historicalGeminiModules.length > 0);
  assertEquals(historicalDatabaseURL(moduleURL(), environment()), undefined);
  assertEquals(
    historicalDatabaseURL(moduleURL(), environment(normal, historical)),
    historical,
  );
  for (
    const env of [
      environment(normal),
      environment(undefined, historical),
      environment(normal, ""),
      environment(normal, normal.replace("localhost", "127.0.0.1")),
      environment(normal, "postgresql://remote:55442/postgres"),
    ]
  ) {
    assertThrows(() => historicalDatabaseURL(moduleURL(), env));
  }
  assertThrows(() =>
    historicalDatabaseURL(
      new URL("./geminiTransport_test.ts", import.meta.url).href,
      environment(normal, historical),
    )
  );
});

Deno.test("historical DB identity rejects ambiguous endpoints and normalizes loopback aliases", () => {
  assertEquals(
    localDatabaseIdentity(normal),
    localDatabaseIdentity(normal.replace("localhost", "[::1]")),
  );
  for (
    const value of [
      "not-url",
      "https://localhost/postgres",
      "postgresql://localhost:0/postgres",
      "postgresql://localhost:65536/postgres",
      normal + "?host=remote",
      normal + "#fragment",
      "postgresql://localhost/",
    ]
  ) {
    assertThrows(() => localDatabaseIdentity(value));
  }
});

Deno.test("historical DB module routing is an explicit complete checked-in allowlist", async () => {
  assertEquals(
    [...new Set(historicalGeminiModules)].sort(),
    historicalGeminiModules,
  );
  const functionsRoot = new URL("../", import.meta.url);
  const routed: string[] = [];
  for await (const entry of Deno.readDir(new URL("_tests/", functionsRoot))) {
    if (!entry.isFile || !entry.name.endsWith("Db.test.ts")) continue;
    const relative = "_tests/" + entry.name;
    const source = await Deno.readTextFile(new URL(relative, functionsRoot));
    if (source.includes('from "./historicalGeminiDatabase.ts"')) {
      routed.push(relative);
      assert(source.includes("historicalDatabaseURL(import.meta.url)"));
      assert(!source.includes('Deno.env.get("SUPABASE_DB_TEST_URL")'));
    }
  }
  assertEquals(routed.sort(), historicalGeminiModules);
  for (const relative of historicalGeminiModules) {
    const source = await Deno.readTextFile(new URL(relative, functionsRoot));
    assert(
      !source.includes("gemini-3"),
      "Mixed generation fixture needs separate routing: " + relative,
    );
  }
  const script = await Deno.readTextFile(
    new URL(
      "../../scripts/test_historical_gemini_database.py",
      import.meta.url,
    ),
  );
  assert(
    script.includes(
      '["deno", "task", "--config", "services/supabase/functions/deno.json", "test"]',
    ),
  );
  assert(script.includes('"--parallel" not in config["tasks"]["test"]'));
  assert(!script.includes('"--filter"') && !script.includes('"--ignore"'));
});

Deno.test("legacy wall clock advances and restores after success, failure and nesting", async () => {
  const original = Date.now;
  let ticks = 100;
  const advancing = () => ticks++;
  Date.now = advancing;
  try {
    await withHistoricalGeminiClock(async () => {
      const first = Date.now();
      assert(first < Date.parse("2026-11-30T00:00:00Z"));
      assert(Date.now() > first);
      const outer = Date.now;
      await withHistoricalGeminiClock(() => {
        assert(Date.now() < Date.parse("2026-11-30T00:00:00Z"));
        return Promise.resolve();
      })();
      assertEquals(Date.now, outer);
    })();
    assertEquals(Date.now, advancing);
    await assertRejects(
      withHistoricalGeminiClock(() => Promise.reject(new Error("synthetic"))),
      Error,
      "synthetic",
    );
    assertEquals(Date.now, advancing);
  } finally {
    Date.now = original;
  }
});
