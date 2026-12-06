// Evidence-based grouping for Core-first stability/performance tests.
// Absence of a log error is not proof of Web Platform compatibility.
export function inspectDiagnostics(diagnostic = "") {
  const clean = diagnostic.replace(/\x1b\[[0-?]*[ -/]*[@-~]/g, "");
  const outcome = [...clean.matchAll(/^\s*outcome\s*=\s*([a-z_]+)\s*$/gmi)].at(-1)?.[1] ?? null;
  const challengeBlock = clean.split(/challenge status[^\n]*\n/i).at(-1);
  const hasChallenge = /challenge status/i.test(clean);
  const status = hasChallenge ? challengeBlock.match(/^\s*http_status\s*=\s*(\d{3})\s*$/mi)?.[1] : null;
  const blocked = hasChallenge && /^\s*blocking_confirmed\s*=\s*true\s*$/mi.test(challengeBlock);
  const jsErrorHint = /JsException|uncaught|(?:Type|Reference|Syntax|Range)Error:|script eval watchdog terminate|client-side exception/i.test(clean);
  const networkErrorHint = /navigate failed|SslConnectError|CouldntConnect|CouldntResolveHost|script fetch error|Unsupported transfer URL/i.test(clean);
  const nativeCrashHint = /Segmentation fault at address|thread \d+ panic:|panic: reached unreachable code/i.test(clean);
  const phaseNames = {"fetch root response headers":"http_headers","fetch root first HTML chunk":"http_first_html","fetch root HTML body complete":"http_body_complete","fetch lifecycle outcome":"lifecycle","fetch snapshot start":"snapshot","fetch sidecar start":"sidecar_export","fetch sidecar done":"sidecar_done","fetch dump start":"stdout_export","fetch dump done":"stdout_done","fetch cookie persist start":"cookie_persist","fetch cookie persist done":"cookie_done","fetch browser teardown start":"browser_teardown","fetch browser teardown done":"browser_teardown_done"};
  const phaseTimings = {};
  let lastFetchPhase = null;
  for (const m of clean.matchAll(/^\s*INFO\s+app\s*:\s*(fetch (?:root response headers|root first HTML chunk|root HTML body complete|lifecycle outcome|snapshot start|sidecar start|sidecar done|dump start|dump done|cookie persist start|cookie persist done|browser teardown start|browser teardown done))[^\n]*?\[\+(\d+)ms\]/gm)) {
    lastFetchPhase = phaseNames[m[1]];
    phaseTimings[lastFetchPhase] = Number(m[2]);
  }
  return {waitOutcome:outcome,httpStatus:status ? Number(status) : null,blockingConfirmed:blocked,jsErrorHint,networkErrorHint,nativeCrashHint,lastFetchPhase,phaseTimings};
}

export function classifyCorpusRow(row) {
  if (row.status === "CRASH" || row.nativeCrashHint || row.status === "TIMEOUT" || row.status === "NO_HTML" || row.status === "PARTIAL_HTML") return "STABILITY";
  if (row.status !== "DOCUMENT_CAPTURED" || row.jsErrorHint || row.networkErrorHint ||
      row.blockingConfirmed || (row.httpStatus != null && row.httpStatus >= 400)) return "COMPATIBILITY_BACKLOG";
  // A positive lifecycle observation and HTTP evidence are mandatory for a
  // candidate; old warn-only logs must not silently promote a site.
  if (row.waitOutcome !== "completed" || row.httpStatus == null ||
      row.httpStatus < 200 || row.httpStatus >= 300 || !row.title?.trim()) return "NEEDS_VERIFICATION";
  return "PERFORMANCE_CANDIDATE";
}

export function percentile(values, q) {
  if (!values.length) return null;
  const sorted = [...values].sort((a,b)=>a-b);
  return sorted[Math.max(0,Math.ceil(sorted.length*q)-1)];
}

function stats(rows, field) {
  const values = rows.map(r=>r.metrics?.[field]).filter(Number.isFinite);
  return {samples:values.length,p50:percentile(values,.5),p95:percentile(values,.95),max:values.length?Math.max(...values):null};
}

export function buildCorpus(records, expectedRepeat = 1) {
  const groups = new Map();
  for (const row of records) {
    if (!groups.has(row.id)) groups.set(row.id,[]);
    groups.get(row.id).push(row);
  }
  const result = {performanceCandidates:[],compatibilityBacklog:[],stability:[],needsVerification:[],siteMetrics:[]};
  for (const rows of groups.values()) {
    const {id,url,category} = rows[0];
    const site = {id,url,category};
    const classifications = rows.map(classifyCorpusRow);
    const complete = rows.length === expectedRepeat && new Set(rows.map(r=>r.iteration ?? 1)).size === expectedRepeat;
    const kind = classifications.includes("STABILITY") ? "stability" :
      classifications.includes("COMPATIBILITY_BACKLOG") ? "compatibilityBacklog" :
      complete && classifications.every(x=>x==="PERFORMANCE_CANDIDATE") ? "performanceCandidates" : "needsVerification";
    result[kind].push(site);
    result.siteMetrics.push({...site,group:kind,attempts:rows.length,statuses:rows.map(r=>r.status),
      latency:stats(rows,"fetchProcessMs"),rss:stats(rows,"sampledPeakRssBytes"),
      sampledCpu:stats(rows,"sampledCpuPercent"),textChars:stats(rows,"textChars")});
  }
  // Aggregate only sites with all attempts eligible; do not hide excluded
  // sites, or mix failed/partial samples into the latency distribution.
  const eligible = new Set(result.performanceCandidates.map(s=>s.id));
  const selected = records.filter(r=>eligible.has(r.id));
  result.performance = {sites:eligible.size,attempts:selected.length,latency:stats(selected,"fetchProcessMs"),
    rss:stats(selected,"sampledPeakRssBytes"),sampledCpu:stats(selected,"sampledCpuPercent")};
  return result;
}
