#!/usr/bin/env node
import { createServer } from "node:http";
import { once } from "node:events";
import { createHash } from "node:crypto";
import { createReadStream } from "node:fs";
import { mkdir, writeFile } from "node:fs/promises";
import { resolve, dirname } from "node:path";
import { fileURLToPath } from "node:url";
import os from "node:os";
import { KokoCoreAdapter } from "../adapters/koko-core.mjs";
import { summarizeRecords } from "../common/statistics.mjs";

const projectRoot = resolve(dirname(fileURLToPath(import.meta.url)), "../..");
const options = {
  kokoBin: resolve(projectRoot, "zig-out/bin/koko"),
  nodes: 1000,
  iterations: 30,
  warmup: 5,
  timeoutMs: 45000,
  settleMs: 100,
  output: "bench-results/direct-core.json",
};
for (let i = 2; i < process.argv.length; i++) {
  const key = process.argv[i];
  if (key === "--help") {
    console.log("Usage: node bench/suites/direct-core.mjs [--koko-bin PATH] [--nodes N] [--iterations N] [--warmup N] [--timeout-ms N] [--settle-ms N] [--output PATH]");
    process.exit(0);
  }
  const value = process.argv[++i];
  if (!value) throw new Error("Missing value for " + key);
  if (key === "--koko-bin") options.kokoBin = resolve(value);
  else if (key === "--output") options.output = value;
  else {
    const field = { "--nodes": "nodes", "--iterations": "iterations", "--warmup": "warmup", "--timeout-ms": "timeoutMs", "--settle-ms": "settleMs" }[key];
    if (!field) throw new Error("Unknown option " + key);
    const n = Number(value);
    const max = { nodes: 100000, iterations: 100, warmup: 20, timeoutMs: 300000, settleMs: 10000 }[field];
    const minimum = field === "warmup" || field === "settleMs" ? 0 : 1;
    if (!Number.isSafeInteger(n) || n < minimum || n > max) throw new Error("Invalid " + key);
    options[field] = n;
  }
}
const n = options.nodes;
const staticNodes = Array.from({length:n}, (_,i) => '<div data-bench-node="' + i + '">node</div>').join("");
const script = code => '<script>' + code + '</script>';
const page = body => '<!doctype html><html><head><title>Core fixture</title><style>.hot{width:37px;height:11px}</style></head><body>' + body + '</body></html>';
const marker = "document.body.setAttribute('data-bench-result','pass')";
const fixtures = {
  static: page(staticNodes + '<div data-bench-result="pass"></div>'),
  dynamic: page(script("for(let i=0;i<"+n+";i++){let e=document.createElement('div');e.setAttribute('data-bench-node',i);document.body.appendChild(e)};"+marker)),
  geometry: page(staticNodes + script("let e=document.querySelector('[data-bench-node]');e.className='hot';if(e.getBoundingClientRect().width===37&&e.getBoundingClientRect().height===11){"+marker+"}")),
  churn: page(script("for(let i=0;i<"+n+";i++){let e=document.createElement('div');document.body.appendChild(e);e.remove()};if(document.body.querySelectorAll('div').length===0){"+marker+"}")),
  iframe: page(script("let f=document.createElement('iframe');f.onload=()=>{if(f.contentDocument?.body?.textContent==='frame-ok'){"+marker+"}};f.srcdoc='<body>frame-ok</body>';document.body.appendChild(f)")),
  worker: page(script("let w=new Worker('/worker.js');w.onmessage=e=>{if(e.data===42){"+marker+";w.terminate()}};w.postMessage(21)")),
  messaging: page(script("let c=new MessageChannel();c.port2.onmessage=e=>{if(e.data===42){"+marker+";c.port1.close();c.port2.close()}};c.port1.postMessage(42)")),
  wasm: page(script("WebAssembly.instantiate(new Uint8Array([0,97,115,109,1,0,0,0])).then(r=>{if(r.instance instanceof WebAssembly.Instance){"+marker+"}})")),
  typedarray: page(script("let a=new Uint8ClampedArray(4);a[0]=300;a[1]=-1;a[2]=12;if(a[0]===255&&a[1]===0&&a.subarray(2)[0]===12){"+marker+"}")),
  observer: page(script("let e=document.createElement('div');document.body.appendChild(e);let o=new MutationObserver(r=>{if(r.some(x=>x.attributeName==='data-test')){o.disconnect();"+marker+"}});o.observe(e,{attributes:true});e.setAttribute('data-test','1')")),
  shadow: page(script("let h=document.createElement('div');document.body.appendChild(h);let r=h.attachShadow({mode:'open'});r.innerHTML='<style>span{width:37px;display:block}</style><span>x</span>';if(r.querySelector('span').getBoundingClientRect().width===37){"+marker+"}")),
};
const server = createServer((req,res) => {
  const pathname = new URL(req.url,"http://127.0.0.1").pathname;
  if (pathname === "/worker.js") { res.writeHead(200, {"content-type":"application/javascript","cache-control":"no-store"}); res.end("onmessage=e=>postMessage(e.data*2)"); return; }
  const body = Object.hasOwn(fixtures, pathname.slice(1)) ? fixtures[pathname.slice(1)] : null;
  res.writeHead(body ? 200 : 404, {"content-type":"text/html; charset=utf-8","cache-control":"no-store"});
  res.end(body ?? "missing");
});
const hash = createHash("sha256");
for await (const chunk of createReadStream(options.kokoBin)) hash.update(chunk);
const binarySha256 = hash.digest("hex");
const records = [];
const runtime = new KokoCoreAdapter({...options,projectRoot});
// Shadow is intentionally synchronous: the fixture completes its assertion in
// the same script turn.  It exercises Shadow DOM style/layout behavior, not an
// asynchronous lifecycle.  Keep the settle policy for the other workloads
// that actually wait on a callback or message.
const asyncWorkloads = new Set(["iframe", "worker", "messaging", "wasm", "observer"]);
function failureDetails(error) {
  const value = error instanceof Error ? error : new Error(String(error));
  const details = { error: value.message };
  if (typeof value.partialHtml === "string") details.partialHtmlBytes = Buffer.byteLength(value.partialHtml);
  if (typeof value.diagnostic === "string") details.diagnosticBytes = Buffer.byteLength(value.diagnostic);
  if (typeof value.failureKind === "string") details.failureKind = value.failureKind;
  if (value.exitCode !== undefined) details.exitCode = value.exitCode;
  if (value.signal !== undefined) details.signal = value.signal;
  return details;
}
try {
  server.listen(0,"127.0.0.1");
  await once(server,"listening");
  await runtime.launch();
  for (let i=0;i<options.warmup+options.iterations;i++) {
    const names = Object.keys(fixtures);
    for (let offset=0;offset<names.length;offset++) {
      const workload = names[(offset+i)%names.length];
      let session;
      const record = {
        suite:"direct-core",
        workload:workload+"-"+n,
        baseline:"koko-core",
        warmup:i<options.warmup,
        iteration:i,
        success:false,
        metrics:{},
        details: {
          fixtureNodeCount: n,
          asyncCompletion: asyncWorkloads.has(workload),
          settleMs: options.settleMs,
        },
      };
      try {
        session = await runtime.newSession();
        const nav = await session.navigate("http://127.0.0.1:"+server.address().port+"/"+workload,{timeoutMs:options.timeoutMs,settleMs:options.settleMs});
        const state = await session.evaluate();
        // Remove script source before inspecting serialized DOM markers.
        const html = state.html.replace(/<script\b[\s\S]*?<\/script\s*>/gi,"");
        if (!/\bdata-bench-result=["']pass["']/.test(html)) {
          // Preserve the returned document as evidence.  In particular, a
          // missing marker may represent a real engine failure (for example,
          // unsupported Shadow DOM style/layout), not a failed fetch.
          throw Object.assign(new Error("Missing correctness marker"), {
            partialHtml: html,
            failureKind: "correctness-marker",
          });
        }
        if (["static","dynamic","geometry"].includes(workload) && (html.match(/\bdata-bench-node=/g)?.length ?? 0)!==n) throw new Error("DOM count mismatch");
        record.success = true;
        record.metrics = {durationMs:nav.durationMs,fetchProcessMs:nav.fetchProcessMs,resourceSamples:nav.resourceSamples,sampledPeakRssBytes:nav.sampledPeakRssBytes,sampledCpuPercent:nav.sampledCpuPercent};
      } catch(error) {
        const failure = failureDetails(error);
        record.error = failure.error;
        delete failure.error;
        record.details = {...record.details, ...failure};
      }
      finally {
        try { await session?.close(); } catch (error) {
          record.success=false;
          record.error=[record.error,String(error)].filter(Boolean).join("; ");
        }
        records.push(record);
      }
    }
  }
} finally { await runtime.close(); if(server.listening) await new Promise(r=>server.close(r)); }
const report = {
  schemaVersion: 2,
  host:{platform:process.platform,arch:process.arch,cpu:os.cpus()[0]?.model,cpus:os.cpus().length,memory:os.totalmem(),node:process.version},
  binarySha256,
  options,
  fixtureContract: "deterministic loopback fixtures; node-count applies to static/dynamic/geometry/churn; all workloads use the configured settle policy for stable serialization and observation, while shadow's assertion is synchronous",
  completionPolicy: {waitUntil: "domcontentloaded", settleMs: options.settleMs},
  measurement:"isolated fetch process per navigation; sampled process-tree RSS and ps CPU snapshots, not engine phase timing",
  records,
  groups:summarizeRecords(records),
};
await mkdir(dirname(resolve(options.output)),{recursive:true});
await writeFile(options.output,JSON.stringify(report,null,2)+"\n");
console.log(JSON.stringify(report.groups,null,2));
if(records.some(r=>!r.success)) process.exitCode=1;
