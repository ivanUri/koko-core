import test from "node:test";
import assert from "node:assert/strict";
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
  assert.deepEqual(summarize(records),{total:2,documentCaptured:1,byStatus:{TIMEOUT:1,DOCUMENT_CAPTURED:1}});
});
