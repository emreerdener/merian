/** Test-only routing. Historical admission never changes the live test database. */
export const historicalGeminiModules: readonly string[] = [
  "_tests/complimentaryScansConcurrencyDb.test.ts",
  "_tests/initialAnalysisAdmissionDb.test.ts",
  "_tests/initialAnalysisCancellationDb.test.ts",
  "_tests/initialAnalysisMediaAllocationDb.test.ts",
  "_tests/initialAnalysisStorageConcurrencyDb.test.ts",
  "_tests/initialMediaVerificationDb.test.ts",
  "_tests/insightChatExecutionFenceConcurrencyDb.test.ts",
  "_tests/insightChatProtectedReplyConcurrencyDb.test.ts",
  "_tests/insightChatRoutingConcurrencyDb.test.ts",
  "_tests/observationAnalysisExecutionStatusConcurrencyDb.test.ts",
  "_tests/observationAnalysisFundingConcurrencyDb.test.ts",
  "_tests/observationAnalysisRecoveryConcurrencyDb.test.ts",
  "_tests/observationAnalysisRetirementConcurrencyDb.test.ts",
  "_tests/observationAnalysisSourceDiscoveryConcurrencyDb.test.ts",
  "_tests/observationAudioAdmissionConcurrencyDb.test.ts",
  "_tests/observationCompositionExecutionDb.test.ts",
  "_tests/observationEvidenceErasureConcurrencyDb.test.ts",
  "_tests/observationPhotoCopyConcurrencyDb.test.ts",
  "_tests/observationPhotoModerationConcurrencyDb.test.ts",
  "_tests/observationPhotoReadConcurrencyDb.test.ts",
  "_tests/observationProtectedAnalysisConcurrencyDb.test.ts",
  "_tests/observationPublicationIntentConcurrencyDb.test.ts",
  "_tests/observationPublicationModerationOutcomeConcurrencyDb.test.ts",
  "_tests/observationPublicationOperationConcurrencyDb.test.ts",
  "_tests/observationSourceCompletionConcurrencyDb.test.ts",
  "_tests/observationSourceDispatchConcurrencyDb.test.ts",
  "_tests/observationSourceExecutionLocksConcurrencyDb.test.ts",
  "_tests/observationSourceFundingConcurrencyDb.test.ts",
  "_tests/observationSourceInitialAdmissionConcurrencyDb.test.ts",
  "_tests/observationSourceQuotaHoldsConcurrencyDb.test.ts",
  "_tests/observationSourceRetirementConcurrencyDb.test.ts",
  "_tests/observationVideoEvidenceDb.test.ts",
  "_tests/privateCaptureDispatchConcurrencyDb.test.ts",
];

type Environment = { get(name: string): string | undefined };
const root = new URL("../", import.meta.url).href;

export function localDatabaseIdentity(value: string): string {
  let parsed: URL;
  try {
    parsed = new URL(value);
  } catch {
    throw new Error("Historical tests require distinct loopback databases");
  }
  if (
    !["postgres:", "postgresql:"].includes(parsed.protocol) ||
    !["127.0.0.1", "localhost", "[::1]"].includes(parsed.hostname) ||
    parsed.search || parsed.hash ||
    (parsed.port !== "" &&
      (!/^[0-9]+$/.test(parsed.port) || Number(parsed.port) < 1 ||
        Number(parsed.port) > 65535)) ||
    !/^\/[a-zA-Z0-9_-]+$/.test(parsed.pathname)
  ) {
    throw new Error("Historical tests require distinct loopback databases");
  }
  return `${parsed.port || "5432"}${parsed.pathname}`;
}

export function historicalDatabaseURL(
  moduleURL: string,
  environment: Environment = Deno.env,
): string | undefined {
  if (
    !moduleURL.startsWith(root) ||
    !historicalGeminiModules.includes(moduleURL.slice(root.length))
  ) {
    throw new Error("Module is not reviewed for historical Gemini admission");
  }
  const ordinary = environment.get("SUPABASE_DB_TEST_URL");
  const historical = environment.get("SUPABASE_HISTORICAL_DB_TEST_URL");
  if (ordinary === undefined && historical === undefined) return undefined;
  if (
    !ordinary || !historical ||
    localDatabaseIdentity(ordinary) === localDatabaseIdentity(historical)
  ) {
    throw new Error("Historical tests require distinct loopback databases");
  }
  return historical;
}
