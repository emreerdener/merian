import {
  createClient,
  isAuthApiError,
  isAuthError,
  isAuthRetryableFetchError,
  SupabaseClient,
  User,
} from "@supabase/supabase-js";
import { corsHeaders } from "./http.ts";
import { createDeadlineFetchTransport } from "./outbound.ts";
import { requirePublicApiKeyFromEnvironment } from "./publishableKey.ts";

const SUPABASE_AUTH_REQUEST_TIMEOUT_MS = 15_000;
const AUTH_UNAVAILABLE_RETRY_AFTER_SECONDS = 5;

export function bearerTokenFromAuthorizationHeader(
  authorizationHeader: string | null,
): string | null {
  const match = authorizationHeader?.match(/^Bearer\s+(.+)$/i);
  return match?.[1]?.trim() || null;
}

export function authFailureCode(message: string | undefined): string {
  const normalizedMessage = message?.toLowerCase() ?? "";
  if (normalizedMessage.includes("auth session missing")) {
    return "auth_session_missing";
  }

  return "invalid_session_token";
}

/**
 * True when Auth did not decide about the token: a network failure, timeout,
 * throttle, server error, or unreadable answer. Clients treat a 401 as evidence
 * about their session, so only a decision by Auth may produce one.
 */
export function isAuthUnavailable(error: unknown): boolean {
  if (!isAuthError(error) || isAuthRetryableFetchError(error)) return true;
  if (isAuthApiError(error)) {
    return error.status === 408 || error.status === 429 || error.status >= 500;
  }
  return error.name === "AuthUnknownError";
}

function authUnavailableResponse(): Response {
  console.error("auth_session_validation_unavailable");
  return new Response(
    JSON.stringify({
      code: "service_unavailable",
      error: "The service is temporarily unavailable.",
    }),
    {
      status: 503,
      headers: {
        ...corsHeaders,
        "Content-Type": "application/json",
        "Retry-After": String(AUTH_UNAVAILABLE_RETRY_AFTER_SECONDS),
      },
    },
  );
}

export async function requireAuth(
  req: Request,
  _supabaseAdmin: SupabaseClient,
): Promise<{ user: User | null; response: Response | null }> {
  const rawAuthHeader = req.headers.get("Authorization");
  const bearerToken = bearerTokenFromAuthorizationHeader(rawAuthHeader);

  if (!bearerToken) {
    console.error("requireAuth: Missing Authorization header in request.");
    return {
      user: null,
      response: new Response(
        JSON.stringify({
          error: "Unauthorized: Missing Authorization header.",
        }),
        {
          status: 401,
          headers: { ...corsHeaders, "Content-Type": "application/json" },
        },
      ),
    };
  }

  // Create a client scoped to the request's Bearer token to validate the JWT.
  const supabaseClient = createClient(
    Deno.env.get("SUPABASE_URL") ?? "",
    requirePublicApiKeyFromEnvironment(),
    {
      global: {
        fetch: createDeadlineFetchTransport(
          SUPABASE_AUTH_REQUEST_TIMEOUT_MS,
        ),
        headers: { Authorization: `Bearer ${bearerToken}` },
      },
    },
  );

  // Edge Functions are stateless; pass the JWT explicitly instead of relying
  // on a persisted SDK session.
  let result: Awaited<ReturnType<typeof supabaseClient.auth.getUser>>;
  try {
    result = await supabaseClient.auth.getUser(bearerToken);
  } catch {
    return { user: null, response: authUnavailableResponse() };
  }
  const { data: { user }, error: authError } = result;
  if (authError && isAuthUnavailable(authError)) {
    return { user: null, response: authUnavailableResponse() };
  }

  if (authError || !user) {
    const message = authError?.message || "Invalid or expired session token.";
    console.error("auth_session_validation_failed");
    return {
      user: null,
      response: new Response(
        JSON.stringify({
          code: authFailureCode(message),
          error: "Unauthorized: Invalid or expired session token.",
        }),
        {
          status: 401,
          headers: { ...corsHeaders, "Content-Type": "application/json" },
        },
      ),
    };
  }

  return { user, response: null };
}

export function validateVerifiedClaims(
  rawClaims: unknown,
  expectedIssuer: string,
  nowSeconds = Math.floor(Date.now() / 1000),
): { valid: true; claims: Record<string, unknown> } | {
  valid: false;
  message: string;
} {
  if (!rawClaims || typeof rawClaims !== "object" || Array.isArray(rawClaims)) {
    return { valid: false, message: "Invalid session claims." };
  }

  const claims = rawClaims as Record<string, unknown>;
  const sub = typeof claims.sub === "string" ? claims.sub : "";
  const uuidPattern =
    /^[0-9a-f]{8}-[0-9a-f]{4}-[1-8][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i;
  if (!uuidPattern.test(sub)) {
    return { valid: false, message: "Invalid session subject." };
  }

  const issuer = typeof claims.iss === "string"
    ? claims.iss.replace(/\/$/, "")
    : "";
  if (issuer !== expectedIssuer.replace(/\/$/, "")) {
    return { valid: false, message: "Invalid session issuer." };
  }

  const audiences = Array.isArray(claims.aud)
    ? claims.aud.filter((value): value is string => typeof value === "string")
    : (typeof claims.aud === "string" ? [claims.aud] : []);
  if (!audiences.includes("authenticated")) {
    return { valid: false, message: "Invalid session audience." };
  }

  const expiration = typeof claims.exp === "number" ? claims.exp : 0;
  if (!Number.isFinite(expiration) || expiration <= nowSeconds) {
    return { valid: false, message: "Session token has expired." };
  }

  if (claims.nbf != null) {
    const notBefore = typeof claims.nbf === "number" ? claims.nbf : NaN;
    if (!Number.isFinite(notBefore) || notBefore > nowSeconds + 30) {
      return { valid: false, message: "Session token is not active." };
    }
  }

  if (claims.role !== "authenticated") {
    return { valid: false, message: "Invalid session role." };
  }

  return { valid: true, claims };
}
