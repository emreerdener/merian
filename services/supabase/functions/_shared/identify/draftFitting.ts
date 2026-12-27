import {
  type ContractNode,
  ContractValueError,
  identifyWireEnvelopeContract,
  parseContract,
} from "./contract.ts";

const PROSE_LENGTH = 500;
const primaryIdentityFields: readonly string[] = [
  "scientific_name",
  "common_name",
];

/**
 * Fit an otherwise usable provider draft to presentation limits before strict
 * validation. Providers treat length, count and range limits as guidance, and
 * one long sentence must not discard a completed identification. Text and lists
 * are shortened, whole-number scores are rounded into range, and an unusable
 * optional value or list item is omitted. Required facts, types and enums, the
 * confidence score and the primary identity are never altered: those still fail
 * parsing.
 */
export function fitModelDraft(contract: ContractNode, value: unknown): unknown {
  if (value === null || value === undefined) return value;
  switch (contract.kind) {
    case "string": {
      if (typeof value !== "string") return value;
      if (value.trim() === "" && contract.nullable) return null;
      // Names and labels are shorter than prose and are never cut.
      if (
        contract.enum || contract.maxLength === undefined ||
        contract.maxLength < PROSE_LENGTH || value.length <= contract.maxLength
      ) return value;
      // Never split a surrogate pair at the storage limit.
      const head = value.slice(0, contract.maxLength - 1);
      return `${head.replace(/[\uD800-\uDBFF]$/, "").trimEnd()}…`;
    }
    case "integer":
      // An unbounded integer is an identifier, not a score or count.
      return typeof value === "number" && Number.isFinite(value) &&
          contract.maximum < Number.MAX_SAFE_INTEGER
        ? Math.min(
          contract.maximum,
          Math.max(contract.minimum, Math.round(value)),
        )
        : value;
    case "array":
      return Array.isArray(value)
        ? value.map((item) => fitModelDraft(contract.items, item))
          .filter((item) => isContractValue(contract.items, item))
          .slice(0, contract.maxItems)
        : value;
    case "object": {
      if (!isJsonObject(value)) return value;
      const result: Record<string, unknown> = { ...value };
      for (const [name, definition] of Object.entries(contract.fields)) {
        if (value[name] === undefined) continue;
        const fitted = fitModelDraft(definition.contract, value[name]);
        if (
          !definition.required && !primaryIdentityFields.includes(name) &&
          !isContractValue(definition.contract, fitted)
        ) delete result[name];
        else result[name] = fitted;
      }
      return result;
    }
    default:
      return value;
  }
}

const hydratedDetailFields = [
  "alternative_common_names",
  "candidates",
  "gbif_taxon_key",
  "group_tags",
  "insight_data",
  "iucn_red_list_status",
  "reference_image_url",
  "species_insights",
  "taxonomy",
  "wikipedia_overview",
  "wikipedia_url",
] as const;

/**
 * Omit or shorten unusable dictionary detail added after identification. One
 * bad cached value would otherwise reject every observation of that species.
 * Identity, confidence, provenance and unnamed fields are left for the strict
 * envelope parser.
 */
export function fitHydratedDetail<T extends object>(payload: T): T {
  const result = { ...payload } as Record<string, unknown>;
  for (const name of hydratedDetailFields) {
    if (result[name] === undefined) continue;
    const { contract, required } =
      identifyWireEnvelopeContract.fields.data.contract.fields[name];
    result[name] = fitModelDraft(contract, result[name]);
    if (!required && !isContractValue(contract, result[name])) {
      delete result[name];
    }
  }
  return result as T;
}

function isContractValue(contract: ContractNode, value: unknown): boolean {
  try {
    parseContract(contract, value);
    return true;
  } catch (error) {
    if (error instanceof ContractValueError) return false;
    throw error;
  }
}

function isJsonObject(value: unknown): value is Record<string, unknown> {
  return typeof value === "object" && value !== null && !Array.isArray(value);
}

/** Field paths only: provider text and rejected values are never included. */
export function contractFailurePaths(error: unknown): string[] {
  return error instanceof ContractValueError
    ? [...new Set(error.issues.map((issue) => issue.path))].slice(0, 10)
    : [];
}
