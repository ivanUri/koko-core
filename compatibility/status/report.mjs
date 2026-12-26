import { classifyImplementation } from "../bindings/descriptors.mjs";

const STATUSES = ["stub", "partial", "implemented", "verified", "out_of_scope"];

function emptyCounts() {
  return Object.fromEntries(STATUSES.map((status) => [status, 0]));
}

function actualNames(actual) {
  return new Set((actual?.interfaces ?? []).map((item) => item.name));
}

function handwrittenActual(actual) {
  if (!actual || !Array.isArray(actual.interfaces)) return actual;
  return {
    ...actual,
    interfaces: actual.interfaces.filter((item) => {
      const file = item.source?.file ?? "";
      return !file.includes("/modules/webref/") && !file.includes("/generated_stubs/") &&
        !(file.includes("/modules/") && file.includes("/generated/"));
    }),
  };
}

function duplicateCount(values) {
  const seen = new Set();
  let duplicates = 0;
  for (const value of values) {
    if (seen.has(value)) duplicates += 1;
    seen.add(value);
  }
  return duplicates;
}

/**
 * Produce the review artifact used by P0. Structural completeness counts
 * declarations present in the pinned manifest; functional completeness is
 * deliberately based only on explicit verified status and never inferred from
 * a generated fallback or a static source match.
 */
export function buildStatusReport(manifest, actual = null) {
  actual = handwrittenActual(actual);
  const definitionCounts = emptyCounts();
  const memberCounts = emptyCounts();
  const missingDefinitions = [];
  const missingMembers = [];
  const owners = new Map();
  const definitions = manifest.definitions ?? [];
  const members = manifest.members ?? [];
  const names = actualNames(actual);
  const current = classifyImplementation(manifest, actual);

  for (const definition of definitions) {
    const status = current.definitions.get(definition.id)?.status ?? definition.implementation?.status ?? (names.has(definition.name) ? "implemented" : "stub");
    definitionCounts[status] = (definitionCounts[status] ?? 0) + 1;
    const owner = current.definitions.get(definition.id)?.owner ?? definition.implementation?.owner;
    if (owner) owners.set(owner, (owners.get(owner) ?? 0) + 1);
    if (["stub", "partial"].includes(status)) missingDefinitions.push(definition.id);
  }
  for (const member of members) {
    const status = current.members.get(member.id)?.status ?? member.implementation?.status ?? "stub";
    memberCounts[status] = (memberCounts[status] ?? 0) + 1;
    if (["stub", "partial"].includes(status)) missingMembers.push(member.id);
  }

  const structural = {
    definitions: { represented: definitions.length, total: manifest.counts?.definitions ?? definitions.length, complete: definitions.length === (manifest.counts?.definitions ?? definitions.length) },
    members: { represented: members.length, total: manifest.counts?.members ?? members.length, complete: members.length === (manifest.counts?.members ?? members.length) },
  };
  const functional = {
    definitionsVerified: definitionCounts.verified,
    membersVerified: memberCounts.verified,
    explicitlyVerifiedOnly: true,
  };
  return {
    schemaVersion: 1,
    kind: "koko-p0-status-report",
    source: manifest.source ?? "webref",
    context: manifest.context ?? "Window",
    contentHash: manifest.contentHash ?? null,
    counts: {
      definitions: definitionCounts,
      members: memberCounts,
      owners: Object.fromEntries([...owners.entries()].sort((a, b) => a[0].localeCompare(b[0]))),
      structural,
      functional,
      unmappedDefinitions: missingDefinitions.length,
      unmappedMembers: missingMembers.length,
      duplicateDefinitions: duplicateCount(definitions.map((definition) => definition.id)),
      duplicateMembers: duplicateCount(members.map((member) => member.id)),
      duplicateDefinitionNames: duplicateCount(definitions.map((definition) => definition.name)),
    },
    missing: {
      definitions: missingDefinitions.sort(),
      members: missingMembers.sort(),
    },
  };
}
