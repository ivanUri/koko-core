// Classify canonical registration sources without changing the registry order.
export function classifyRegistrationSources(files, policy) {
  if (policy?.schemaVersion !== 1 || !Array.isArray(policy.groups)) throw new Error("Invalid layer policy");
  const groups = policy.groups;
  const families = new Set();
  for (const group of groups) {
    if (!["engine", "core", "modules"].includes(group.layer) || typeof group.family !== "string" || !group.family ||
        families.has(group.family) || !Array.isArray(group.selectors) || !group.selectors.length ||
        group.selectors.some(s => typeof s !== "string" || !/^src\/(core\/|engine[.\/])/.test(s) ||
          s.includes("..") || !(s.endsWith("/") || s.endsWith(".zig")))) throw new Error("Invalid layer group");
    families.add(group.family);
  }
  const entries = [...new Set(files)].sort().map(file => {
    const matching = groups.filter(g => g.selectors.some(s => s.endsWith("/") ? file.startsWith(s) : file === s));
    if (matching.length !== 1) return {file, status: matching.length ? "ambiguous" : "unclassified", families: matching.map(g => g.family)};
    return {file, status: "classified", layer: matching[0].layer, family: matching[0].family};
  });
  return {entries, unresolved: entries.filter(e => e.status !== "classified")};
}
