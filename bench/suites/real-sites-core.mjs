#!/usr/bin/env node
import { createHash } from "node:crypto";
import { createReadStream } from "node:fs";
import { appendFile, mkdir, readFile, writeFile } from "node:fs/promises";
import { dirname, join, resolve } from "node:path";
import { fileURLToPath, pathToFileURL } from "node:url";
import { KokoCoreAdapter } from "../adapters/koko-core.mjs";

const projectRoot = resolve(dirname(fileURLToPath(import.meta.url)), "../..");
const defaults = {
  kokoBin: join(projectRoot, "zig-out/bin/koko"),
  siteFile: join(projectRoot, "bench/real-sites-100.json"),
  timeoutMs: 30000, settleMs: 3000, waitUntil: "domcontentloaded",
  output: resolve("bench-results/core-real-world-100"),
  saveHtml: false, allowFailures: false, site: null, logLevel: "warn", sampleOnTimeout: false,
};
const usage = "Usage: node bench/suites/real-sites-core.mjs [--site-file PATH] [--site ID] [--koko-bin PATH] [--timeout-ms N] [--settle-ms N] [--wait-until domcontentloaded|load] [--output DIR] [--save-html] [--log-level warn|info|debug] [--sample-on-timeout] [--allow-failures]";
export function parseOptions(args) {
  const options = {...defaults};
  for (let i = 0; i < args.length; i++) {
    const key = args[i];
    if (key === "--save-html") { options.saveHtml = true; continue; }
    if (key === "--sample-on-timeout") { options.sampleOnTimeout = true; continue; }
    if (key === "--allow-failures") { options.allowFailures = true; continue; }
    const field = {"--site-file":"siteFile","--site":"site","--koko-bin":"kokoBin","--timeout-ms":"timeoutMs","--settle-ms":"settleMs","--wait-until":"waitUntil","--output":"output","--log-level":"logLevel"}[key];
    if (!field) throw new Error("Unknown option: " + key);
    const value = args[++i];
    if (!value || value.startsWith("--")) throw new Error("Missing value: " + key);
    if (field === "timeoutMs" || field === "settleMs") {
      const number = Number(value);
      if (!Number.isSafeInteger(number) || number < (field === "timeoutMs" ? 1 : 0) || number > 300000) throw new Error("Invalid " + key);
      options[field] = number;
    } else if (["siteFile","kokoBin","output"].includes(field)) options[field] = resolve(value);
    else options[field] = value;
  }
  if (!["domcontentloaded","load"].includes(options.waitUntil)) throw new Error("Invalid --wait-until");
  if (!["warn","info","debug"].includes(options.logLevel)) throw new Error("Invalid --log-level");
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
  if (/timed out|HostTerminationRequested/i.test(message + " " + (error?.diagnostic ?? ""))) return "TIMEOUT";
  if (error?.signal === "SIGSEGV" || error?.signal === "SIGABRT" || error?.signal === "SIGBUS" || error?.signal === "SIGILL") return "CRASH";
  if (error?.signal || (error?.exitCode != null && error.exitCode !== 0)) return "PROCESS_EXIT";
  if (/incomplete HTML/i.test(message)) return "INCOMPLETE_HTML";
  return "ERROR";
}

export function classifyDocument(state) {
  if (typeof state?.html !== "string" || !/<html\b/i.test(state.html) || !/<\/html\s*>/i.test(state.html)) return "INCOMPLETE_HTML";
  const title = (state.title ?? "").trim();
  if (/^(just a moment(?:\.{3}|…)?|checking your browser\b.*|let.s confirm you are human\b.*)$/i.test(title)) return "CHALLENGE_SUSPECTED";
  if (/^(error page\b.*|unsupported client\b.*|page not found\b.*|access denied\b.*)$/i.test(title)) return "ERROR_DOCUMENT";
  if (state.textChars < 50 || state.elementCount < 5) return "LOW_CONTENT";
  return "DOCUMENT_CAPTURED";
}

export function summarize(records) {
  const counts = {};
  for (const row of records) counts[row.status] = (counts[row.status] ?? 0) + 1;
  return {total:records.length,documentCaptured:counts.DOCUMENT_CAPTURED ?? 0,byStatus:counts};
}

export async function runSites(options, runtime, sites, emit) {
  const records = [];
  await runtime.launch();
  try {
    for (const site of sites) {
      const startedAt = new Date().toISOString();
      const started = performance.now();
      let session, diagnostic = "", html = "";
      const row = {...site,startedAt,status:"ERROR",metrics:{}};
      try {
        session = await runtime.newSession();
        const nav = await session.navigate(site.url, {waitUntil:options.waitUntil,timeoutMs:options.timeoutMs,settleMs:options.settleMs});
        const state = await session.evaluate(); // reads serialized HTML locally; no JS/CDP command
        diagnostic = nav.diagnostic ?? "";
        html = state.html;
        row.status = classifyDocument(state);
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
        row.metrics.htmlBytes = Buffer.byteLength(html);
      } finally {
        try { await session?.close(); } catch (error) {
          row.cleanupError = String(error);
          row.status = "ERROR";
        }
      }
      row.wallMs = Math.round(performance.now() - started);
      // Log hints are not a complete JS exception census.
      row.diagnosticBytes = Buffer.byteLength(diagnostic);
      row.jsErrorHint = /JsException|uncaught|TypeError:|ReferenceError:|SyntaxError:/i.test(diagnostic);
      await emit(row, {diagnostic, html});
      records.push(row);
    }
  } finally { await runtime.close(); }
  return records;
}

async function main() {
  const args = process.argv.slice(2);
  if (args.includes("--help")) { console.log(usage); return; }
  const options = parseOptions(args);
  const catalog = validateSites(JSON.parse(await readFile(options.siteFile,"utf8")));
  const sites = options.site ? catalog.filter(s=>s.id===options.site) : catalog;
  if (!sites.length) throw new Error("Unknown site ID: " + options.site);
  const hash = createHash("sha256");
  for await (const chunk of createReadStream(options.kokoBin)) hash.update(chunk);
  const binarySha256 = hash.digest("hex");
  // A unique run directory avoids overwriting logs or mixing interrupted runs.
  await mkdir(options.output,{recursive:true});
  const runDir = await import("node:fs/promises").then(fs => fs.mkdtemp(join(options.output,"run-")));
  await mkdir(join(runDir,"logs"));
  if (options.saveHtml) await mkdir(join(runDir,"html"));
  const metadata = {schemaVersion:1,mode:"direct-core",binarySha256,options,requested:sites.length,
    startedAt:new Date().toISOString(),limitations:[
      "Native fetch and serialized HTML, no CDP or Chromium.",
      "DOCUMENT_CAPTURED is not a compatibility pass: HTTP status, final URL, JS execution completeness, challenge pages and hydration are not verified.",
      "HTML-derived text and element counts are approximations; JS error hints depend on warning logs.",
      "Adapter adds settle time and termination grace to the configured timeout."
    ]};
  await writeFile(join(runDir,"metadata.json"),JSON.stringify(metadata,null,2)+"\n");
  const runtime = new KokoCoreAdapter({...options,projectRoot});
  console.log("Direct core: "+sites.length+" sites; output: "+runDir);
  const records = await runSites(options,runtime,sites,async (row,evidence)=>{
    row.logFile = "logs/"+row.id+".log";
    await writeFile(join(runDir,row.logFile),evidence.diagnostic);
    if (options.saveHtml && evidence.html) {
      row.htmlFile = "html/"+row.id+".html";
      await writeFile(join(runDir,row.htmlFile),evidence.html);
    }
    await appendFile(join(runDir,"results.jsonl"),JSON.stringify(row)+"\n");
    console.log("  "+row.id+" koko-core: "+row.status+" ("+row.wallMs+" ms)"+(row.error?" "+row.error:""));
  });
  const summary = summarize(records);
  await writeFile(join(runDir,"report.json"),JSON.stringify({...metadata,completedAt:new Date().toISOString(),summary,records},null,2)+"\n");
  console.log(JSON.stringify(summary,null,2));
  if (!options.allowFailures && records.some(r=>r.status!=="DOCUMENT_CAPTURED")) process.exitCode=1;
}
if (process.argv[1] && pathToFileURL(resolve(process.argv[1])).href === import.meta.url) {
  main().catch(error=>{console.error("direct-core: "+error.message);process.exitCode=2;});
}
