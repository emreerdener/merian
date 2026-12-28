import { assert, assertEquals } from "@std/assert";
import {
  authFailureCode,
  bearerTokenFromAuthorizationHeader,
  isAuthUnavailable,
  requireAuth,
  validateVerifiedClaims,
} from "../_shared/auth.ts";
import {
  AuthApiError,
  AuthRetryableFetchError,
  AuthSessionMissingError,
  AuthUnknownError,
  type SupabaseClient,
} from "@supabase/supabase-js";

Deno.test("bearerTokenFromAuthorizationHeader extracts bearer token", () => {
  assertEquals(
    bearerTokenFromAuthorizationHeader(
      "Bearer eyJhbGciOiJFUzI1NiJ9.payload.signature",
    ),
    "eyJhbGciOiJFUzI1NiJ9.payload.signature",
  );
});

Deno.test("bearerTokenFromAuthorizationHeader accepts lowercase scheme", () => {
  assertEquals(
    bearerTokenFromAuthorizationHeader("bearer token-123"),
    "token-123",
  );
});

Deno.test("bearerTokenFromAuthorizationHeader rejects missing or malformed header", () => {
  assertEquals(bearerTokenFromAuthorizationHeader(null), null);
  assertEquals(bearerTokenFromAuthorizationHeader(""), null);
  assertEquals(bearerTokenFromAuthorizationHeader("apikey token-123"), null);
  assertEquals(bearerTokenFromAuthorizationHeader("Bearer   "), null);
});

Deno.test("authFailureCode maps missing sessions to a stable code", () => {
  assertEquals(
    authFailureCode("error getting user: Auth session missing!"),
    "auth_session_missing",
  );
});

Deno.test("authFailureCode maps other failures to invalid session token", () => {
  assertEquals(authFailureCode("JWT expired"), "invalid_session_token");
  assertEquals(authFailureCode(undefined), "invalid_session_token");
});

Deno.test("only a decision by Auth counts as a rejected session", () => {
  for (
    const error of [
      new TypeError("network failure"),
      new AuthRetryableFetchError("fetch failed", 0),
      new AuthRetryableFetchError("bad gateway", 502),
      new AuthApiError("server error", 500, "unexpected_failure"),
      new AuthApiError("slow down", 429, "over_request_rate_limit"),
      new AuthApiError("timeout", 408, "request_timeout"),
      new AuthUnknownError("not JSON", new Error("parse")),
    ]
  ) {
    assertEquals(isAuthUnavailable(error), true, error.message);
  }
  for (
    const error of [
      new AuthSessionMissingError(),
      new AuthApiError("expired", 403, "bad_jwt"),
      new AuthApiError("gone", 403, "session_not_found"),
      new AuthApiError("banned", 403, "user_banned"),
    ]
  ) {
    assertEquals(isAuthUnavailable(error), false, error.message);
  }
});

Deno.test("requireAuth reports an Auth outage as a retryable 503", async () => {
  const environment = {
    SUPABASE_URL: "https://project.supabase.co",
    SUPABASE_ANON_KEY: "",
    SUPABASE_PUBLISHABLE_KEYS:
      '{"default":"sb_publishable_abcdefghijklmnopqrstuvwxyz"}',
  };
  const previous = new Map(
    Object.keys(environment).map((name) => [name, Deno.env.get(name)]),
  );
  const originalFetch = globalThis.fetch;
  const originalConsoleError = console.error;
  const logs: unknown[][] = [];
  try {
    for (const [name, value] of Object.entries(environment)) {
      Deno.env.set(name, value);
    }
    console.error = (...values: unknown[]) => logs.push(values);
    const answers: Array<[() => Promise<Response>, number, string]> = [
      [
        () => Promise.reject(new TypeError("private network detail")),
        503,
        "service_unavailable",
      ],
      [
        () => Promise.resolve(Response.json({ msg: "down" }, { status: 500 })),
        503,
        "service_unavailable",
      ],
      [
        () =>
          Promise.resolve(
            Response.json({ error_code: "bad_jwt", msg: "expired" }, {
              status: 403,
            }),
          ),
        401,
        "invalid_session_token",
      ],
    ];
    for (const [answer, status, code] of answers) {
      globalThis.fetch = () => answer();
      const { user, response } = await requireAuth(
        new Request("https://project.supabase.co/functions/v1/test", {
          headers: { Authorization: "Bearer header.payload.signature" },
        }),
        {} as SupabaseClient,
      );
      assertEquals(user, null);
      assertEquals(response?.status, status);
      assertEquals(
        response?.headers.get("Retry-After"),
        status === 503 ? "5" : null,
      );
      assertEquals((await response?.json()).code, code);
    }
    assertEquals(JSON.stringify(logs).includes("private network"), false);
  } finally {
    globalThis.fetch = originalFetch;
    console.error = originalConsoleError;
    for (const [name, value] of previous) {
      if (value === undefined) Deno.env.delete(name);
      else Deno.env.set(name, value);
    }
  }
});

const validClaims = {
  sub: "019f6650-34cc-7dc0-a31b-e8ec3d8eadd6",
  iss: "https://project.supabase.co/auth/v1",
  aud: "authenticated",
  exp: 2_000_000_000,
  iat: 1_900_000_000,
  role: "authenticated",
};

Deno.test("validateVerifiedClaims accepts valid anonymous authenticated claims", () => {
  const result = validateVerifiedClaims(
    { ...validClaims, is_anonymous: true },
    "https://project.supabase.co/auth/v1",
    1_950_000_000,
  );
  assertEquals(result.valid, true);
});

Deno.test("validateVerifiedClaims rejects expired claims", () => {
  const result = validateVerifiedClaims(
    { ...validClaims, exp: 1_900_000_000 },
    "https://project.supabase.co/auth/v1",
    1_950_000_000,
  );
  assertEquals(result.valid, false);
});

Deno.test("validateVerifiedClaims rejects malformed issuer, audience, and subject", () => {
  assertEquals(
    validateVerifiedClaims(
      { ...validClaims, iss: "https://attacker.invalid/auth/v1" },
      "https://project.supabase.co/auth/v1",
      1_950_000_000,
    ).valid,
    false,
  );
  assertEquals(
    validateVerifiedClaims(
      { ...validClaims, aud: "service" },
      "https://project.supabase.co/auth/v1",
      1_950_000_000,
    ).valid,
    false,
  );
  assertEquals(
    validateVerifiedClaims(
      { ...validClaims, sub: "not-a-uuid" },
      "https://project.supabase.co/auth/v1",
      1_950_000_000,
    ).valid,
    false,
  );
});

Deno.test("validateVerifiedClaims rejects service-role replay on the public auth path", () => {
  const result = validateVerifiedClaims(
    { ...validClaims, role: "service_role" },
    "https://project.supabase.co/auth/v1",
    1_950_000_000,
  );
  assertEquals(result.valid, false);
});

Deno.test("claims authentication shares the pinned SDK and remains opt-in", async () => {
  const [denoConfigSource, authSource, claimsAuthSource, edgeHandlerSource] =
    await Promise.all([
      Deno.readTextFile(new URL("../deno.json", import.meta.url)),
      Deno.readTextFile(new URL("../_shared/auth.ts", import.meta.url)),
      Deno.readTextFile(new URL("../_shared/claimsAuth.ts", import.meta.url)),
      Deno.readTextFile(new URL("../_shared/edgeHandler.ts", import.meta.url)),
    ]);
  const denoConfig = JSON.parse(denoConfigSource) as {
    imports?: Record<string, string>;
  };

  assertEquals(
    denoConfig.imports?.["@supabase/supabase-js"],
    "npm:@supabase/supabase-js@2.119.2",
  );
  assertEquals(claimsAuthSource.includes("@supabase/supabase-js"), true);
  assertEquals(authSource.includes("@supabase/supabase-js"), true);
  assertEquals(claimsAuthSource.includes("https://esm.sh"), false);
  assertEquals(authSource.includes("https://esm.sh"), false);
  assertEquals(edgeHandlerSource.includes("claimsAuth"), false);
  assertEquals(edgeHandlerSource.includes("requireClaimsAuth"), false);
  assert(
    !authSource.includes("error: `Unauthorized: ${message}`"),
    "The established auth path must not expose provider diagnostics.",
  );
  assert(
    !claimsAuthSource.includes("error: `Unauthorized: ${message}`"),
    "Claims auth must not expose provider diagnostics.",
  );
  assert(
    !authSource.includes('failed.", authError'),
    "Established auth logs must not serialize provider errors.",
  );
  assert(
    !claimsAuthSource.includes('failed.", error'),
    "Claims-auth logs must not serialize provider errors.",
  );
});
