import { evaluateGate } from "./regression/gate.mjs";

export function sourceMetrics(report) {
  const m = report.metrics.api;
  return {
    expected: m.expected, comparable: m.comparable, present: m.presence,
    presencePct: m.comparable ? Number((100 * m.presence / m.comparable).toFixed(2)) : null,
    byStatus: m.byStatus, bindingCorrect: m.bindingCorrect,
    behaviorVerified: m.behaviorVerified, coverageTested: m.coverageTested,
  };
}

// Scope must be identical, and a source-only report must not erase existing
// registered entries merely because no behavioral tests have been attached.
export function evaluateSourceGate(baseline, current) {
  for (const [label, report] of [["baseline", baseline], ["current", current]]) {
    const m = report?.metadata;
    if (m?.scope !== "source-inventory-only" || m.lockMatches !== true ||
        !Array.isArray(report.apis) || report.apis.length === 0 ||
        !["inventorySchema", "context", "idlContentHash", "profile", "profileHash", "upstreamRevision"].every(k => Object.hasOwn(m, k))) {
      throw new Error(label + " must be a nonempty locked source baseline with scope metadata");
    }
    if (report.apis.some(a => !a.id || ![true, false, null].includes(a.presence)) ||
        new Set(report.apis.map(a => a.id)).size !== report.apis.length) {
      throw new Error(label + " contains invalid or duplicate API entries");
    }
  }
  const result = evaluateGate(baseline, current);
  const regressions = [...result.regressions];
  for (const key of ["upstreamRevision"]) {
    if (baseline.metadata[key] !== current.metadata[key]) {
      regressions.push({kind:"baseline-scope", id:key, from:baseline.metadata[key], to:current.metadata[key]});
    }
  }
  const before = new Map(baseline.apis.map(a => [a.id, a]));
  const after = new Map(current.apis.map(a => [a.id, a]));
  const improvements = [];
  for (const [id, previous] of before) {
    const next = after.get(id);
    if (!next) {
      regressions.push({kind:"missing-entry", id, name:previous.name, from:previous.status, to:"NOT_REPORTED"});
      continue;
    }
    if (previous.presence === true && next.presence !== true) {
      regressions.push({kind:"presence", id, name:previous.name, from:previous.status, to:next.status});
    } else if (["IMPLEMENTED_VERIFIED","IMPLEMENTED_UNVERIFIED","PARTIAL"].includes(previous.status) &&
        ["STUB","INCORRECT","MISSING","UNKNOWN","NOT_APPLICABLE","UNSUPPORTED_BY_DESIGN"].includes(next.status)) {
      regressions.push({kind:"implementation", id, name:previous.name, from:previous.status, to:next.status});
    }
    if (previous.presence === false && next.presence === true) {
      improvements.push({id, name:next.name, from:previous.status, to:next.status});
    }
  }
  for (const [id, next] of after) {
    if (!before.has(id)) regressions.push({kind:"unexpected-entry", id, name:next.name, to:next.status});
  }
  return {pass:regressions.length===0, regressions, improvements,
    baseline:sourceMetrics(baseline), current:sourceMetrics(current)};
}

export function summarizeRuntimeSurface(expected, actual, requested) {
  function index(surface, label) {
    if (!Array.isArray(surface?.globals)) throw new Error("Missing " + label + " runtime globals");
    const entries = new Map(surface.globals.map(g => [g.name, g]));
    if (entries.size !== surface.globals.length ||
        entries.size !== requested.length ||
        requested.some(name => typeof entries.get(name)?.present !== "boolean")) {
      throw new Error("Incomplete or duplicate " + label + " runtime surface");
    }
    return entries;
  }
  const ref = index(expected, "Chromium");
  const koko = index(actual, "Koko");
  const entries = requested.map(name => ({
    name, chromiumPresent:ref.get(name).present, kokoPresent:koko.get(name).present,
  }));
  const chromiumPresent = entries.filter(g => g.chromiumPresent).length;
  const sharedPresent = entries.filter(g => g.chromiumPresent && g.kokoPresent).length;
  return {
    requested:entries.length, chromiumPresent,
    kokoPresent:entries.filter(g=>g.kokoPresent).length, sharedPresent,
    chromiumRelativePresencePct:chromiumPresent ? Number((100 * sharedPresent / chromiumPresent).toFixed(2)) : null,
    missingInKoko:entries.filter(g=>g.chromiumPresent&&!g.kokoPresent).map(g=>g.name),
    kokoOnly:entries.filter(g=>!g.chromiumPresent&&g.kokoPresent).map(g=>g.name),
    absentInBoth:entries.filter(g=>!g.chromiumPresent&&!g.kokoPresent).map(g=>g.name),
    entries,
  };
}
