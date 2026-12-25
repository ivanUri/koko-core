import { readJson, writeJson } from "../lib/io.mjs";

// SPA-oriented initial policy; not measured website frequency.
const core=new Set(["Window","Document","Node","Element","HTMLElement","Event","EventTarget","CustomEvent","MutationObserver","CustomElementRegistry","ShadowRoot","Request","Response","Headers","URL","URLSearchParams","History","Location","CSSStyleDeclaration"]);
const secondary=new Set(["IntersectionObserver","ResizeObserver","ReadableStream","WritableStream","TransformStream","Storage","IDBFactory","Worker","SharedWorker","ServiceWorker","Cache","CacheStorage"]);
function priorityFor(api) {
  const name=api.interface??api.name.split(".")[0];
  if(["INCORRECT","MISSING","PARTIAL","STUB"].includes(api.status)) return core.has(name)?"P0":secondary.has(name)?"P1":"P2";
  return api.status==="IMPLEMENTED_UNVERIFIED"&&(core.has(name)||secondary.has(name))?"P2":"P3";
}

export function generateTasks(report) {
  const groups = new Map();
  for (const api of report.apis ?? []) {
    if (!["MISSING", "PARTIAL", "STUB", "INCORRECT", "IMPLEMENTED_UNVERIFIED", "UNKNOWN"].includes(api.status)) continue;
    const key = api.interface ?? api.name.split(".")[0];
    const task = groups.get(key) ?? { key, category: api.category ?? "OTHER", interface: api.interface ?? api.name.split(".")[0], apiIds: [], statuses: new Set(), statusCounts: {}, sources: [], specifications: new Set(), priority: "P3" };
    if (api.evidence?.placementCandidate) (task.verifyPlacementIds ??= []).push(api.id);
    task.apiIds.push(api.id); task.statuses.add(api.status); task.statusCounts[api.status]=(task.statusCounts[api.status]??0)+1; if (api.source) { task.sources.push(api.source); if (api.source.spec) task.specifications.add(api.source.spec); }
    if (["P0", "P1", "P2", "P3"].indexOf(priorityFor(api)) < ["P0", "P1", "P2", "P3"].indexOf(task.priority)) task.priority = priorityFor(api);
    groups.set(key, task);
  }
  return [...groups.values()].sort((a, b) => a.priority.localeCompare(b.priority) || a.key.localeCompare(b.key)).map(task => ({
    id: "compat/"+task.key,
    title: `Improve ${task.interface} compatibility`,
    priority: task.priority,
    priorityBasis: "spa-policy-v1",
    status: [...task.statuses].sort().join(","),
    category: task.category,
    interface: task.interface,
    specifications: [...task.specifications].sort(),
    implementationOwner: null,
    checkpoint: "source-inventory",
    apiIds: task.apiIds.sort(),
    dependencies: [],
    ...(task.verifyPlacementIds ? { verifyPlacementIds: task.verifyPlacementIds.sort() } : {}),
    acceptanceCriteria: ["Run the relevant WebIDL and deterministic behavior tests", "Preserve the WebIDL exception and receiver semantics", "Add a regression fixture without third-party network"],
    sources: task.sources,
    statusCounts: task.statusCounts,
  }));
}

if (import.meta.url === `file://${process.argv[1]}`) {
  const report = await readJson(process.argv[2]);
  report.tasks = generateTasks(report);
  await writeJson(process.argv[3], report.tasks);
}
