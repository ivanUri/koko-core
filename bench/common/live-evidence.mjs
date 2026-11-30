import { mkdir, writeFile } from "node:fs/promises";
import path from "node:path";
import { createHash } from "node:crypto";

function messageText(value, fallback = "") {
  if (value == null) return fallback;
  if (typeof value === "object" && "message" in value) return String(value.message ?? fallback);
  return String(value);
}

export function classify(message, status) {
  const text = messageText(message);
  if (/timed out|timeout/i.test(text)) return "timeout";
  if (/TypeError|ReferenceError|SyntaxError|NotSupportedError/i.test(text)) return "javascript-webapi";
  if (/SIGSEGV|SIGABRT|panic|segmentation fault/i.test(text)) return "crash";
  if (Number(status) >= 400 || /HTTP [45]\d\d/.test(text)) return "http";
  if (/TLS|DNS|certificate|connection refused/i.test(text)) return "network";
  if (/incomplete HTML|Document validation/i.test(text)) return "document";
  return "unclassified";
}
export function collectErrors(report) {
  const errors = [], groups = new Map();
  for (const {baseline,results} of report.runs) for (const r of results) {
    const messages = new Set();
    if (!r.success) messages.add(messageText(r.error, "Unknown failure"));
    for (const line of messageText(r.diagnostic).split(/\r?\n/)) {
      const clean = line.replace(/\x1b\[[0-9;]*m/g,"").trim();
      if (/console\.error|TypeError|ReferenceError|SyntaxError|NotSupportedError|\bpanic\b|\bERROR\b/i.test(clean)) messages.add(clean);
    }
    for (const message of messages) {
      const normalizedMessage = messageText(message);
      const category = classify(normalizedMessage,r.httpStatus);
      const signature = normalizedMessage.replace(/\[\+\d+(?:\.\d+)?s\]/g,"").replace(/0x[0-9a-f]+/gi,"<address>").trim();
      const id = createHash("sha256").update(category+"\n"+signature).digest("hex").slice(0,20);
      const record = {id,category,message:normalizedMessage,baseline,url:r.url,index:r.index,stage:r.stage??null,success:r.success,exportFile:r.exportFile??null,diagnosticFile:r.diagnosticFile??null};
      errors.push(record);
      if (!groups.has(id)) groups.set(id,{id,category,signature,occurrences:0,sites:new Set(),examples:[]});
      const g=groups.get(id);g.occurrences++;g.sites.add(r.url);if(g.examples.length<5)g.examples.push(record);
    }
  }
  return {errors,groups:[...groups.values()].map(({sites,...g})=>({...g,affectedSites:sites.size,urls:[...sites]})).sort((a,b)=>b.affectedSites-a.affectedSites)};
}
const escape = value => String(value??"").replace(/[&<>"']/g,c=>({"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;","'":"&#39;"}[c]));
export async function writeEvidenceReports(report, directory) {
  await mkdir(directory, {recursive: true});
  const {errors,groups}=collectErrors(report);
  const json=(name,value)=>writeFile(path.join(directory,name),JSON.stringify(value,null,2)+"\n");
  await Promise.all([json("errors.json",errors),json("error-groups.json",groups),json("metrics.json",report.runs.map(r=>r.summary)),json("manifest.json",{schemaVersion:report.schemaVersion,commit:report.commit,binarySha256:report.binarySha256,host:report.host,options:report.options,startedAt:report.startedAt}),writeFile(path.join(directory,"retry-urls.txt"),[...new Set(report.runs.flatMap(r=>r.results.filter(x=>!x.success).map(x=>x.url)))].join("\n")+"\n"),writeFile(path.join(directory,"report.html"),'<!doctype html><meta charset="utf-8"><meta http-equiv="Content-Security-Policy" content="default-src \'none\'; style-src \'unsafe-inline\'"><title>Koko live report</title><style>body{font:15px system-ui;margin:32px}td,th{padding:8px;border-bottom:1px solid #ddd;text-align:left}table{width:100%;overflow-wrap:anywhere}</style><h1>Koko live report</h1><p>Commit '+escape(report.commit)+'</p><h2>Error groups</h2><table><tr><th>Category</th><th>Sites</th><th>Signature</th></tr>'+groups.map(g=>'<tr><td>'+escape(g.category)+'</td><td>'+g.affectedSites+'</td><td>'+escape(g.signature)+'</td></tr>').join("")+'</table><h2>Sites</h2><table><tr><th>URL</th><th>Result</th><th>HTML path (untrusted)</th></tr>'+report.runs.flatMap(r=>r.results.map(x=>'<tr><td>'+escape(x.url)+'</td><td>'+ (x.success?"OK":"FAIL")+'</td><td>'+escape(x.exportFile)+'</td></tr>')).join("")+'</table>')]);
}
