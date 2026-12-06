#!/usr/bin/env node
import { createHash } from "node:crypto";
import { createReadStream } from "node:fs";
import { appendFile, mkdir, readFile, writeFile } from "node:fs/promises";
import { dirname, join, resolve } from "node:path";
import { fileURLToPath, pathToFileURL } from "node:url";
import { KokoCoreAdapter, coreFetchBudget, hasHtmlEvidence } from "../adapters/koko-core.mjs";
import { inspectDiagnostics, classifyCorpusRow, buildCorpus } from "../common/core-corpus.mjs";

const projectRoot = resolve(dirname(fileURLToPath(import.meta.url)), "../..");
const defaults = {
  kokoBin: join(projectRoot, "zig-out/bin/koko"),
  siteFile: join(projectRoot, "bench/real-sites-100.json"),
  timeoutMs: 30000, settleMs: 3000, waitUntil: "domcontentloaded",
  output: resolve("bench-results/core-real-world-100"),
  saveHtml: false, allowFailures: false, site: null, logLevel: "warn", sampleOnTimeout: false,
  lane: "legacy", repeat: 1, limit: null, waitMs: 0, sampleMs: 100, hardDeadline: false,
};
const usage = "Usage: node bench/suites/real-sites-core.mjs [--lane legacy|discovery|performance] [--site-file PATH] [--site ID] [--repeat N] [--limit N] [--wait-ms N] [--sample-ms N] [--koko-bin PATH] [--timeout-ms N] [--hard-timeout] [--settle-ms N] [--wait-until domcontentloaded|load] [--output DIR] [--save-html] [--log-level warn|info|debug] [--sample-on-timeout] [--allow-failures]";
export function parseOptions(args) {
  const options = {...defaults};
  const explicit = new Set();
  for (let i = 0; i < args.length; i++) {
    const key = args[i];
    explicit.add(key);
    if (key === "--hard-timeout") { options.hardDeadline = true; continue; }
    if (key === "--save-html") { options.saveHtml = true; continue; }
    if (key === "--sample-on-timeout") { options.sampleOnTimeout = true; continue; }
    if (key === "--allow-failures") { options.allowFailures = true; continue; }
    const field = {"--site-file":"siteFile","--site":"site","--koko-bin":"kokoBin","--timeout-ms":"timeoutMs","--settle-ms":"settleMs","--wait-until":"waitUntil","--output":"output","--log-level":"logLevel","--lane":"lane","--repeat":"repeat","--limit":"limit","--wait-ms":"waitMs","--sample-ms":"sampleMs"}[key];
    if (!field) throw new Error("Unknown option: " + key);
    const value = args[++i];
    if (!value || value.startsWith("--")) throw new Error("Missing value: " + key);
    if (["timeoutMs","settleMs","waitMs","repeat","limit","sampleMs"].includes(field)) {
      const number = Number(value);
      const min = field === "sampleMs" ? 50 : ["settleMs","waitMs"].includes(field) ? 0 : 1;
      const max = field === "repeat" ? 30 : field === "limit" ? 10000 : 300000;
      if (!Number.isSafeInteger(number) || number < min || number > max) throw new Error("Invalid " + key);
      options[field] = number;
    } else if (["siteFile","kokoBin","output"].includes(field)) options[field] = resolve(value);
    else options[field] = value;
  }
  if (!["domcontentloaded","load"].includes(options.waitUntil)) throw new Error("Invalid --wait-until");
  if (!["warn","info","debug"].includes(options.logLevel)) throw new Error("Invalid --log-level");
  if (!["legacy","discovery","performance"].includes(options.lane)) throw new Error("Invalid --lane");
  if (options.lane !== "legacy") {
    if (!explicit.has("--timeout-ms")) options.timeoutMs = 5000;
    // Diagnostic sampling retains its explicitly requested extended timeout.
    if (!options.sampleOnTimeout) options.hardDeadline = true;
    if (!explicit.has("--wait-ms")) options.waitMs = options.timeoutMs;
    if (!explicit.has("--settle-ms")) options.settleMs = 0;
    if (!explicit.has("--log-level")) options.logLevel = "info";
    if (!explicit.has("--sample-ms")) options.sampleMs = 250;
    if (options.waitMs <= 0 || options.waitMs > options.timeoutMs) throw new Error("Lifecycle budget must be positive and <= timeout");
    if (options.logLevel === "warn") throw new Error("Discovery/performance requires info or debug lifecycle logs");
    if (options.lane === "performance") {
      if (!explicit.has("--site-file") && !options.site) throw new Error("Performance lane requires an explicitly selected corpus (--site-file or --site)");
      if (!explicit.has("--repeat")) options.repeat = 3;
      if (options.repeat < 3) throw new Error("Performance lane requires at least 3 repetitions");
      if (options.logLevel !== "info" || options.sampleOnTimeout) throw new Error("Performance lane requires info logs without timeout stack sampling; use discovery for diagnostics");
    }
  }
  if (options.hardDeadline && options.sampleOnTimeout) throw new Error("Hard timeout cannot include post-deadline native sampling");
  if (options.hardDeadline) {
    const budget = coreFetchBudget({...options});
    options.waitMs = budget.waitMs;
  }
  return options;
}

export function validateSites(input) {
  if (!Array.isArray(input) || !input.length) throw new Error("Expected nonempty site catalog");
  const ids = new Set(), urls = new Set();
  return input.map(site => {
    if (!site || typeof site.id !== "string" || !/^[a-z0-9][a-z0-9_-]{0,79}$/.test(site.id)) throw new Error("Invalid site ID");
    if (typeof site.url !== "string") throw new Error("Invalid URL: " + site.id);
    const url = new URL(site.url);
    if (!["http:","https:"].includes(url.protocol) || url.username || url.password) throw new Error("Invalid URL: " + site.id);
    if (ids.has(site.id) || urls.has(url.href)) throw new Error("Duplicate site: " + site.id);
    ids.add(site.id); urls.add(url.href);
    return {id:site.id,url:url.href,category:String(site.category ?? "unspecified")};
  });
}

export function classifyFailure(error) {
  const message = String(error?.message ?? error);
  if (["SIGSEGV","SIGABRT","SIGBUS","SIGILL"].includes(error?.signal) || inspectDiagnostics(error?.diagnostic).nativeCrashHint) return "CRASH";
  if (/timed out|HostTerminationRequested/i.test(message + " " + (error?.diagnostic ?? ""))) return "TIMEOUT";
  if (error?.signal || (error?.exitCode != null && error.exitCode !== 0)) return "PROCESS_EXIT";
  if (/incomplete HTML/i.test(message)) return "INCOMPLETE_HTML";
  return "ERROR";
}

export function classifyDocument(state) {
  if (typeof state?.html !== "string" || !/<html\b/i.test(state.html) || !/<\/html\s*>/i.test(state.html)) return "INCOMPLETE_HTML";
  const title = (state.title ?? "").trim();
  if (/\bclick the button below to continue shopping\b/i.test(state.visibleText ?? "")) return "CHALLENGE_SUSPECTED";
  if (/^(just a moment(?:\.{3}|…)?|checking your browser\b.*|let.s confirm you are human\b.*)$/i.test(title)) return "CHALLENGE_SUSPECTED";
  if (/^(error page\b.*|unsupported client\b.*|page not found\b.*|access denied\b.*)$/i.test(title)) return "ERROR_DOCUMENT";
  if (state.textChars < 50 || state.elementCount < 5) return "LOW_CONTENT";
  return "DOCUMENT_CAPTURED";
}

export function summarize(records) {
  const counts = {};
  for (const row of records) counts[row.status] = (counts[row.status] ?? 0) + 1;
  const htmlAvailable = records.filter(r=>r.htmlAvailable ?? (r.metrics?.htmlBytes > 0)).length;
  return {total:records.length,documentCaptured:counts.DOCUMENT_CAPTURED ?? 0,htmlAvailable,noHtml:records.length-htmlAvailable,byStatus:counts};
}

export async function runSites(options, runtime, sites, emit) {
  const records = [];
  await runtime.launch();
  try {
    for (let iteration = 1; iteration <= options.repeat; iteration++) {
    for (const site of sites) {
      const startedAt = new Date().toISOString();
      const started = performance.now();
      let session, diagnostic = "", html = "";
      const row = {...site,iteration,startedAt,status:"ERROR",metrics:{}};
      try {
        session = await runtime.newSession();
        const nav = await session.navigate(site.url, {waitUntil:options.waitUntil,timeoutMs:options.timeoutMs,settleMs:options.settleMs,waitMs:options.waitMs});
        const state = await session.evaluate(); // reads serialized HTML locally; no JS/CDP command
        diagnostic = nav.diagnostic ?? "";
        html = state.html;
        row.status = classifyDocument(state);
        row.htmlSource = "final-dom";
        row.title = state.title;
        row.stateSource = state.stateSource;
        row.httpStatus = nav.httpStatus ?? null;
        row.finalUrl = state.finalUrl ?? null;
        row.metrics = {
          fetchProcessMs:nav.fetchProcessMs, durationMs:nav.durationMs,
          htmlBytes:Buffer.byteLength(html),textChars:state.textChars,elementCount:state.elementCount,
          sampledPeakRssBytes:nav.sampledPeakRssBytes,sampledCpuPercent:nav.sampledCpuPercent,resourceSamples:nav.resourceSamples,
        };
      } catch (error) {
        row.status = classifyFailure(error);
        row.error = String(error?.message ?? error);
        row.exitCode = error?.exitCode ?? null;
        row.signal = error?.signal ?? null;
        diagnostic = error?.diagnostic ?? "";
        html = error?.partialHtml ?? "";
        Object.assign(row.metrics,error?.resourceMetrics ?? {},{htmlBytes:Buffer.byteLength(html)});
        row.htmlSource = error?.htmlSource ?? (hasHtmlEvidence(html) ? "stdout" : null);
        if (options.lane === "discovery" && hasHtmlEvidence(html) && ["TIMEOUT","INCOMPLETE_HTML","PROCESS_EXIT"].includes(row.status)) {
          row.failureStatus = row.status;
          row.status = "PARTIAL_HTML";
        }
      } finally {
        try { await session?.close(); } catch (error) {
          row.cleanupError = String(error);
          row.status = "ERROR";
        }
      }
      row.htmlAvailable = hasHtmlEvidence(html);
      if (!row.htmlAvailable && row.status === "INCOMPLETE_HTML") {
        row.failureStatus = row.status;
        row.status = "NO_HTML";
      }
      row.wallMs = Math.round(performance.now() - started);
      // Log hints are not a complete JS exception census.
      row.diagnosticBytes = Buffer.byteLength(diagnostic);
      const diagnostics = inspectDiagnostics(diagnostic);
      Object.assign(row,diagnostics,{httpStatus:row.httpStatus ?? diagnostics.httpStatus});
      row.corpusGroup = classifyCorpusRow(row);
      await emit(row, {diagnostic, html});
      records.push(row);
    }
    }
  } finally { await runtime.close(); }
  return records;
}

async function main() {
  const args = process.argv.slice(2);
  if (args.includes("--help")) { console.log(usage); return; }
  const options = parseOptions(args);
  const catalog = validateSites(JSON.parse(await readFile(options.siteFile,"utf8")));
  const selected = options.site ? catalog.filter(s=>s.id===options.site) : catalog;
  const sites = options.limit == null ? selected : selected.slice(0,options.limit);
  if (!sites.length) throw new Error("Unknown site ID: " + options.site);
  const hash = createHash("sha256");
  for await (const chunk of createReadStream(options.kokoBin)) hash.update(chunk);
  const binarySha256 = hash.digest("hex");
  // A unique run directory avoids overwriting logs or mixing interrupted runs.
  await mkdir(options.output,{recursive:true});
  const runDir = await import("node:fs/promises").then(fs => fs.mkdtemp(join(options.output,"run-")));
  await mkdir(join(runDir,"logs"));
  if (options.saveHtml) await mkdir(join(runDir,"html"));
  const metadata = {schemaVersion:3,mode:"direct-core",binarySha256,options,requested:sites.length,requestedAttempts:sites.length*options.repeat,
    startedAt:new Date().toISOString(),limitations:[
      "Native fetch and serialized HTML, no CDP or Chromium. Discovery may retain raw response or progress DOM as PARTIAL_HTML; never a compatibility pass.",
      "DOCUMENT_CAPTURED is not a compatibility pass: HTTP status, final URL, JS execution completeness, challenge pages and hydration are not verified.",
      "HTML-derived text and element counts are approximations; JS error hints depend on warning logs.",
      options.hardDeadline ? "Hard process deadline includes observation and cancellation reserve; process reaping, log writing and profile cleanup may add wall time." : "Adapter adds settle time and termination grace to the configured timeout.",
      "Performance candidates are provisional; validate content and site behavior before treating them as stable.",
      "Latency includes cold process startup and teardown. Sampled CPU percent is not CPU time; RSS sampling can miss peaks."
    ]};
  await writeFile(join(runDir,"metadata.json"),JSON.stringify(metadata,null,2)+"\n");
  const runtime = new KokoCoreAdapter({...options,projectRoot});
  console.log("Direct core "+options.lane+": "+sites.length+" sites x "+options.repeat+"; output: "+runDir);
  const records = await runSites(options,runtime,sites,async (row,evidence)=>{
    const stem = options.repeat === 1 ? row.id : row.id+"-"+row.iteration;
    row.logFile = "logs/"+stem+".log";
    await writeFile(join(runDir,row.logFile),evidence.diagnostic);
    if (options.saveHtml && evidence.html) {
      row.htmlFile = "html/"+stem+".html";
      await writeFile(join(runDir,row.htmlFile),evidence.html);
    }
    await appendFile(join(runDir,"results.jsonl"),JSON.stringify(row)+"\n");
    console.log("  "+row.id+" koko-core: "+row.status+" ("+row.wallMs+" ms)"+(row.error?" "+row.error:""));
  });
  const summary = summarize(records);
  const corpus = buildCorpus(records, options.repeat);
  for (const [file,items] of [
    ["performance-candidates.json",corpus.performanceCandidates],
    ["compatibility-backlog.json",corpus.compatibilityBacklog],
    ["stability-corpus.json",corpus.stability],
    ["needs-verification.json",corpus.needsVerification],
    ["no-html-corpus.json",[...new Map(records.filter(r=>!r.htmlAvailable).map(({id,url,category})=>[id,{id,url,category}])).values()]],
  ]) await writeFile(join(runDir,file),JSON.stringify(items,null,2)+"\n");
  await writeFile(join(runDir,"report.json"),JSON.stringify({...metadata,completedAt:new Date().toISOString(),summary,corpus,records},null,2)+"\n");
  console.log(JSON.stringify({...summary,performance:corpus.performance,groups:{
    performanceCandidates:corpus.performanceCandidates.length,compatibilityBacklog:corpus.compatibilityBacklog.length,
    stability:corpus.stability.length,needsVerification:corpus.needsVerification.length
  }},null,2));
  if (!options.allowFailures && (records.some(r=>r.status!=="DOCUMENT_CAPTURED") ||
      (options.lane === "performance" && corpus.performanceCandidates.length!==sites.length))) process.exitCode=1;
}
if (process.argv[1] && pathToFileURL(resolve(process.argv[1])).href === import.meta.url) {
  main().catch(error=>{console.error("direct-core: "+error.message);process.exitCode=2;});
}
