#!/usr/bin/env node
import { spawnSync } from "node:child_process";
import { createHash } from "node:crypto";
import { createReadStream, existsSync } from "node:fs";
import { resolve, join } from "node:path";
import { fileURLToPath } from "node:url";
import { parseArgs, readJson, writeJson, writeText } from "./lib/io.mjs";
import { compareSurfaces } from "./introspection/surface.mjs";
import { buildMemberPlan, compareMembers } from "./introspection/members.mjs";
import { sourceMetrics, evaluateSourceGate, summarizeRuntimeSurface } from "./coverage-metrics.mjs";

const root = fileURLToPath(new URL("../", import.meta.url));
const base = join(root, "coverage-results");
const profiles = ["spa-core", "spa-extended", "full"];
const [mode, ...args] = process.argv.slice(2);
const { options, positionals } = parseArgs(args);
const allowed = mode === "runtime" ? ["profile","output","chrome-bin","koko-bin","timeout","help"] :
  mode === "gate" ? ["profile","baseline","current","output","help"] :
  ["output","context","input","help"];
const usage = "Usage: coverage.mjs spa-core|spa-extended|full [--output DIR] [--context Window] [--input IDL_DIR]\n" +
  "       coverage.mjs runtime [--profile spa-core|spa-extended|full] [--chrome-bin PATH] [--koko-bin PATH] [--output DIR]\n" +
  "       coverage.mjs gate [--profile spa-core|spa-extended|full] [--baseline JSON] [--current JSON] [--output JSON]";
if (!mode || mode==="help" || options.help) { console.log(usage); process.exit(0); }
function run(...argv) {
  const r = spawnSync(process.execPath, [join(root,"compatibility/cli.mjs"), ...argv], {
    cwd:root, env:{...process.env,KOKO_DISABLE_TELEMETRY:"true"}, stdio:"inherit",
  });
  if (r.error || r.status!==0) throw r.error || new Error(argv[0]+" failed: "+(r.signal||r.status));
}
function pathOption(key, fallback) { return options[key] ? resolve(root, options[key]) : fallback; }
function checkedProfile(profile) {
  if (!profiles.includes(profile)) throw new Error("Unknown profile: "+profile);
  return profile;
}
async function source(profile, output, context="Window", input=join(root,"compatibility/upstream/webref/ed/idl")) {
  if (!existsSync(input)) throw new Error("WebRef checkout missing. Run npm run coverage:init first.");
  run("baseline","--input",input,"--output",output,"--profile",profile,"--context",context);
  const report = await readJson(join(output,"report.json"));
  console.log("[coverage] Source inventory only: "+JSON.stringify(sourceMetrics(report),null,2));
  console.log("[coverage] "+join(output,"report.md"));
}
async function binaryHash(path) {
  const hash=createHash("sha256");
  for await (const chunk of createReadStream(path)) hash.update(chunk);
  return hash.digest("hex");
}
try {
  if (positionals.length || Object.keys(options).some(k=>!allowed.includes(k)) ||
      Object.entries(options).some(([k,v])=>k!=="help"&&(typeof v!=="string"||!v))) throw new Error(usage);
  if (profiles.includes(mode)) {
    const context=options.context??"Window";
    await source(mode,pathOption("output",join(base,mode+(context==="Window"?"":"-"+context))),context,
      pathOption("input",join(root,"compatibility/upstream/webref/ed/idl")));
  } else if (mode==="runtime") {
    const profile=checkedProfile(options.profile??"spa-core");
    const output=pathOption("output",join(base,"runtime-"+profile));
    const bin=pathOption("koko-bin",join(root,"zig-out/bin/koko"));
    const timeout=Number(options.timeout??30000);
    if (!Number.isSafeInteger(timeout)||timeout<=0) throw new Error("Invalid timeout");
    if (!existsSync(bin)) throw new Error("Koko executable missing. Build with node scripts/build-with-v8.mjs dev first.");
    const hash=await binaryHash(bin);
    await source(profile,join(output,"source"));
    const inventory=await readJson(join(output,"source","webidl.json"));
    const globals=[...new Set(inventory.definitions.filter(d=>["interface","namespace"].includes(d.kind)&&d.applicable!==false).map(d=>d.name))].sort();
    if (!globals.length) throw new Error("No applicable Window interfaces selected");
    const snapshot=join(output,"surface.json");
    run("introspect","--engines","chromium-cdp,koko-cdp","--globals",globals.join(","),
      "--koko-bin",bin,"--timeout",String(timeout),"--output",snapshot,"--inventory",join(output,"source","webidl.json"),
      ...(options["chrome-bin"]?["--chrome-bin",pathOption("chrome-bin")]:[]));
    if (hash!==await binaryHash(bin)) throw new Error("Koko executable changed during collection");
    const captured=await readJson(snapshot);
    const chrome=captured.engines?.["chromium-cdp"], koko=captured.engines?.["koko-cdp"];
    const metrics=summarizeRuntimeSurface(chrome?.surface,koko?.surface,globals);
    const differences=compareSurfaces(chrome.surface,koko.surface);
    const sourceReport=await readJson(join(output,"source","report.json"));
    const memberReport=compareMembers(buildMemberPlan(inventory),chrome.members,koko.members,sourceReport,chrome.behavior,koko.behavior);
    const {entries:memberEntries,...memberMetrics}=memberReport;
    const report={schemaVersion:2,kind:"runtime-surface-comparison",profile,context:"Window",
      generatedAt:captured.generatedAt,binary:{path:bin,sha256:hash}, referenceVersion:chrome.browserVersion??null,
      kokoVersion:koko.browserVersion??null, fixture:captured.fixture, sourceMetadata:sourceReport.metadata,
      metrics, memberMetrics, descriptorDifferenceCount:differences.differences.length,
      limitations:["Own globals and selected named member descriptors in a fresh loopback HTTP Window; not general WebIDL conformance.",
      "Member presence includes observed Document/Window instance and inherited placements; descriptor differences do not prove incorrect behavior.",
      "Descriptor probes for constructors and composite bindings remain unsupported; selected semantic cases are reported separately. Overloads share descriptor evidence.",
      "Explicit local fixture cases cover selected Document, iterable, special-operation, input and constructor behavior; a passing case is not full API verification.",
      "Chromium is a comparison oracle, not the specification; secure-context and feature flags may differ.",
      "Source inventory describes the checkout; an externally supplied binary may not match that source."]};
    await writeJson(join(output,"report.json"),report);
    await writeJson(join(output,"differences.json"),differences);
    await writeJson(join(output,"members.json"),{schemaVersion:1,profile,context:"Window",fixture:captured.fixture,binary:report.binary,sourceMetadata:sourceReport.metadata,metrics:memberMetrics,entries:memberEntries});
    await writeText(join(output,"report.md"),["# Koko runtime surface — "+profile,"",
      "Global and member presence relative to Chromium, not full WebIDL behavior coverage.","",
      "| Metric | Count |","| --- | ---: |",
      ...["requested","chromiumPresent","kokoPresent","sharedPresent","chromiumRelativePresencePct"].map(k=>"| "+k+" | "+(metrics[k]??"N/A")+" |"),
      "", "## Missing in Koko relative to Chromium", ...metrics.missingInKoko.map(x=>"- "+x),
      "", "## Member comparison", "",
      "| Verdict | Entries |","| --- | ---: |",
      ...Object.entries(memberMetrics.byVerdict).sort().map(([k,v])=>"| "+k+" | "+v+" |"),
      "", "Chromium-relative member presence: "+(memberMetrics.chromiumRelativePresencePct??"N/A")+"% ("+memberMetrics.present+"/"+memberMetrics.comparable+")",
      "", "## Source missing but runtime present", ...memberEntries.filter(e=>e.sourceMissingRuntimePresent).map(e=>"- "+e.owner+"."+e.name+" — "+e.verdict),
      "", "## Members missing relative to Chromium", ...memberEntries.filter(e=>e.verdict==="MISSING_IN_KOKO").map(e=>"- "+e.owner+"."+e.name),
      "", "## Local fixture behavior", ...memberEntries.filter(e=>e.behavior).map(e=>"- "+e.owner+"."+e.name+" — "+e.behavior.verdict),
      "", "Full descriptor evidence: members.json.",
      "", "## Limitations", ...report.limitations.map(x=>"- "+x)].join("\n"));
    console.log("[coverage] Runtime global and member surface: "+join(output,"report.md"));
  } else if (mode==="gate") {
    const profile=checkedProfile(options.profile??"spa-core");
    if (profile==="spa-extended"&&!options.baseline) throw new Error("SPA extended requires --baseline JSON");
    const previous=pathOption("baseline",join(root,"compatibility/reports",profile==="full"?"webref-window":profile,"report.json"));
    const current=pathOption("current",join(base,profile,"report.json"));
    const output=pathOption("output",join(base,profile,"gate.json"));
    const result=evaluateSourceGate(await readJson(previous),await readJson(current));
    await writeJson(output,result);
    console.log(JSON.stringify(result,null,2));
    console.log("[coverage] Gate: "+output);
    if (!result.pass) process.exitCode=1;
  } else throw new Error(usage);
} catch (error) {
  console.error("[coverage] "+error.message);
  process.exitCode=2;
}
