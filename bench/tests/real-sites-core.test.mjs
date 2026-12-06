import test from "node:test";
import assert from "node:assert/strict";
import { coreFetchBudget, chooseHtmlEvidence, hasHtmlEvidence } from "../adapters/koko-core.mjs";
import { inspectDiagnostics, classifyCorpusRow, buildCorpus, percentile } from "../common/core-corpus.mjs";
import { parseOptions, validateSites, classifyFailure, classifyDocument, summarize, runSites } from "../suites/real-sites-core.mjs";

test("direct real-sites validates options and catalog", () => {
  assert.equal(parseOptions(["--settle-ms","0","--site","bbc"]).settleMs,0);
  assert.throws(()=>parseOptions(["--timeout-ms","0"]));
  assert.throws(()=>parseOptions(["--wait-until","networkidle"]));
  assert.throws(()=>validateSites([{id:"../bad",url:"https://example.com"}]));
  assert.throws(()=>validateSites([{id:"a",url:"https://example.com"},{id:"b",url:"https://example.com/"}]));
  assert.throws(()=>validateSites([{id:"a",url:"file:///tmp/test"}]));
});

test("direct real-sites distinguishes capture, low content and failures", () => {
  const state = {html:"<html><body>example</body></html>",textChars:100,elementCount:6};
  assert.equal(classifyDocument(state),"DOCUMENT_CAPTURED");
  assert.equal(classifyDocument({...state,textChars:3}),"LOW_CONTENT");
  assert.equal(classifyDocument({...state,html:"<html>"}),"INCOMPLETE_HTML");
  assert.equal(classifyFailure(new Error("timed out")),"TIMEOUT");
  assert.equal(classifyFailure({message:"exited",signal:"SIGSEGV"}),"CRASH");
  assert.equal(classifyFailure({message:"exited",exitCode:1}),"PROCESS_EXIT");
});

test("a timeout does not prevent the next independent session", async () => {
  const events = [];
  let count = 0;
  const runtime = {
    async launch(){events.push("launch");},
    async newSession(){
      const n = count++;
      return {
        async navigate(){
          if (!n) throw Object.assign(new Error("Koko core fetch timed out"),{diagnostic:"timeout evidence",partialHtml:"<html>"});
          return {durationMs:12,diagnostic:""};
        },
        async evaluate(){return {html:"<html><body>example</body></html>",textChars:100,elementCount:6,title:"example"};},
        async close(){events.push("close:"+n);},
      };
    },
    async close(){events.push("runtime-close");},
  };
  const sites = validateSites([{id:"a",url:"https://example.com"},{id:"b",url:"https://example.org"}]);
  const emitted=[];
  const records = await runSites(parseOptions([]),runtime,sites,async(row,evidence)=>emitted.push({row,evidence}));
  assert.deepEqual(events,["launch","close:0","close:1","runtime-close"]);
  assert.deepEqual(records.map(r=>r.status),["TIMEOUT","DOCUMENT_CAPTURED"]);
  assert.equal(emitted[0].evidence.diagnostic,"timeout evidence");
  assert.deepEqual(summarize(records),{total:2,documentCaptured:1,htmlAvailable:2,noHtml:0,byStatus:{TIMEOUT:1,DOCUMENT_CAPTURED:1}});
});

test("direct core identifies cancellation and suspicious page titles", () => {
  assert.equal(parseOptions(["--sample-on-timeout","--log-level","debug"]).sampleOnTimeout,true);
  assert.throws(()=>parseOptions(["--log-level","invalid"]));
  assert.equal(classifyFailure({message:"exited",exitCode:1,diagnostic:"err = HostTerminationRequested"}),"TIMEOUT");
  const base = {html:"<html><body>example</body></html>",textChars:100,elementCount:6};
  for (const title of ["Just a moment...","Checking your browser before accessing example.com","Let's confirm you are human"]) {
    assert.equal(classifyDocument({...base,title}),"CHALLENGE_SUSPECTED");
  }
  for (const title of ["Error Page | eBay","Unsupported client – Canva","Page not found"]) {
    assert.equal(classifyDocument({...base,title}),"ERROR_DOCUMENT");
  }
});

test("new lanes use bounded lifecycle waits and preserve legacy defaults", () => {
  assert.equal(parseOptions([]).waitMs,0);
  assert.equal(parseOptions([]).settleMs,3000);
  const discovery = parseOptions(["--lane","discovery","--timeout-ms","10000"]);
  assert.equal(discovery.waitMs,8500);
  assert.equal(discovery.hardDeadline,true);
  assert.equal(discovery.settleMs,0);
  assert.equal(discovery.logLevel,"info");
  assert.throws(()=>parseOptions(["--lane","discovery","--wait-ms","0"]));
  assert.throws(()=>parseOptions(["--lane","discovery","--wait-ms","40000"]));
  assert.throws(()=>parseOptions(["--lane","performance"]));
  assert.throws(()=>parseOptions(["--lane","performance","--site","mdn","--repeat","1"]));
  assert.equal(parseOptions(["--lane","performance","--site","mdn"]).repeat,3);
});

test("positive evidence required; crash classification wins over timeout", () => {
  const clean = "\x1b[32mINFO app : fetch lifecycle outcome\x1b[0m\n      outcome = completed\n      until = domcontentloaded\nINFO app : challenge status\n      http_status = 200\n      blocking_confirmed = false\n";
  const diagnostic = inspectDiagnostics(clean);
  assert.equal(diagnostic.waitOutcome,"completed");
  assert.equal(diagnostic.httpStatus,200);
  const row = {id:"a",url:"https://example.org/",category:"test",status:"DOCUMENT_CAPTURED",title:"Example",...diagnostic};
  assert.equal(classifyCorpusRow(row),"PERFORMANCE_CANDIDATE");
  assert.equal(classifyCorpusRow({...row,httpStatus:null}),"NEEDS_VERIFICATION");
  assert.equal(classifyCorpusRow({...row,waitOutcome:"budget_exhausted"}),"NEEDS_VERIFICATION");
  assert.equal(classifyCorpusRow({...row,jsErrorHint:true}),"COMPATIBILITY_BACKLOG");
  assert.equal(classifyCorpusRow({...row,blockingConfirmed:true}),"COMPATIBILITY_BACKLOG");
  assert.equal(classifyFailure({message:"timed out",signal:"SIGABRT"}),"CRASH");
  assert.equal(classifyCorpusRow({...row,nativeCrashHint:true}),"STABILITY");
  assert.equal(inspectDiagnostics("WARN js : script eval watchdog terminate").jsErrorHint,true);
});

test("corpus excludes incomplete repetitions and never hides a failing attempt", () => {
  const row={id:"a",url:"https://example.org/",category:"test",status:"DOCUMENT_CAPTURED",title:"Example",httpStatus:200,waitOutcome:"completed",metrics:{fetchProcessMs:100}};
  const good=[1,2,3].map((iteration)=>({...row,iteration,metrics:{fetchProcessMs:iteration*100}}));
  assert.equal(buildCorpus(good.slice(0,2),3).needsVerification.length,1);
  assert.equal(buildCorpus(good,3).performanceCandidates.length,1);
  assert.equal(buildCorpus(good,3).performance.latency.p95,300);
  const mixed=[...good.slice(0,2),{...good[2],status:"TIMEOUT"}];
  assert.equal(buildCorpus(mixed,3).stability.length,1);
  assert.equal(buildCorpus(mixed,3).performance.latency.samples,0);
  assert.equal(percentile([],0.95),null);
});

test("discovery default has a 5-second process deadline", () => {
  const options = parseOptions(["--lane","discovery"]);
  assert.equal(options.timeoutMs,5000);
  assert.equal(options.waitMs,3500);
  assert.deepEqual(coreFetchBudget(options),{waitMs:3500,nativeMs:4000,externalMs:5000});
  assert.equal(parseOptions([]).hardDeadline,false);
  assert.equal(parseOptions(["--lane","discovery","--sample-on-timeout"]).hardDeadline,false);
  assert.throws(()=>parseOptions(["--lane","discovery","--hard-timeout","--sample-on-timeout"]));
  assert.throws(()=>parseOptions(["--lane","discovery","--timeout-ms","1000"]));
});

test("HTML evidence distinguishes raw response, DOM and no HTML",()=>{
  assert.equal(hasHtmlEvidence(""),false);
  assert.equal(hasHtmlEvidence("some log"),false);
  assert.equal(hasHtmlEvidence("<html>"),true);
  assert.deepEqual(chooseHtmlEvidence("","", "<!doctype html><title>raw</title>"),{html:"<!doctype html><title>raw</title>",source:"raw-response"});
  assert.equal(chooseHtmlEvidence("", "<html><body>DOM</body></html>","<html>raw").source,"progress-dom");
  assert.equal(classifyCorpusRow({status:"PARTIAL_HTML"}),"STABILITY");
});

test("discovery preserves partial HTML but keeps crashes and empty responses separate", async()=>{
  let index=0;
  const outcomes=[
    {message:"timed out",partialHtml:"<html><body>raw</body>",htmlSource:"raw-response",resourceMetrics:{fetchProcessMs:4250}},
    {message:"timed out",partialHtml:"",signal:"SIGKILL"},
    {message:"timed out",partialHtml:"<html>",signal:"SIGSEGV"},
  ];
  const runtime={async launch(){},async close(){},async newSession(){
    const e=outcomes[index++];
    return {async navigate(){throw Object.assign(new Error(e.message),e);},async close(){}};
  }};
  const sites=outcomes.map((_,i)=>({id:"site-"+i,url:"https://example.com/"+i,category:"test"}));
  const rows=await runSites(parseOptions(["--lane","discovery"]),runtime,sites,async()=>{});
  assert.deepEqual(rows.map(r=>r.status),["PARTIAL_HTML","TIMEOUT","CRASH"]);
  assert.deepEqual(rows.map(r=>r.htmlAvailable),[true,false,true]);
  assert.equal(rows[0].failureStatus,"TIMEOUT");
  assert.equal(rows[0].metrics.fetchProcessMs,4250);
  assert.equal(summarize(rows).noHtml,1);
});

test("synthetic base-only dumps are not website HTML evidence",()=>{
  const fake='<!DOCTYPE html><base href="https://example.com/"></base><base href="https://example.com/"></base>';
  assert.equal(hasHtmlEvidence(fake),false);
  assert.deepEqual(chooseHtmlEvidence(fake,"",""),{html:"",source:null});
  assert.equal(hasHtmlEvidence("<!doctype html><title>Real</title>"),true);
  assert.equal(classifyCorpusRow({status:"NO_HTML"}),"STABILITY");
  assert.equal(classifyDocument({html:"<html><body>Continue shopping</body></html>",title:"Amazon.com",visibleText:"Click the button below to continue shopping Continue shopping",textChars:100,elementCount:6}),"CHALLENGE_SUSPECTED");
});

test("phase diagnostics distinguish a crash during export from teardown",()=>{
  const diagnostic=inspectDiagnostics("INFO  app : fetch root response headers . . [+80ms]\nINFO  app : fetch sidecar start . . [+900ms]\nINFO  app : fetch sidecar done . . [+920ms]\nINFO  app : fetch dump start . . [+921ms]\nINFO  app : fetch dump done . . [+940ms]\nINFO  app : fetch browser teardown start . . [+950ms]\nSegmentation fault at address 0x1");
  assert.equal(diagnostic.lastFetchPhase,"browser_teardown");
  assert.equal(diagnostic.phaseTimings.http_headers,80);
  assert.equal(diagnostic.phaseTimings.stdout_done,940);
  assert.equal(diagnostic.nativeCrashHint,true);
});
