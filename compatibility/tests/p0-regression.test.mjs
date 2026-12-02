import assert from "node:assert/strict";
import test from "node:test";
import {evaluateGate} from "../regression/gate.mjs";
import {buildReport,validateReport} from "../report/classify.mjs";
import {resolveDefinitions} from "../webidl/resolver.mjs";
import {parseWebIDL} from "../webidl/parser.mjs";
import {generateTasks} from "../tasks/generate.mjs";
test("gate rejects disappearing verified API and passing test",()=>{
  const baseline={apis:[{id:"api",status:"IMPLEMENTED_VERIFIED"}],tests:[{id:"test",status:"PASS"}]};
  assert.equal(evaluateGate(baseline,{apis:[],tests:[]}).regressions.length,2);
  assert.equal(evaluateGate(baseline,baseline).pass,true);
});
test("gate rejects mismatched baseline scope",()=>{
  assert.equal(evaluateGate({metadata:{idlContentHash:"sha256:1"}},{metadata:{idlContentHash:"sha256:2"}}).pass,false);
});
test("report excludes Worker-only interfaces in Window scope",()=>{
  const expected={source:"fixture",...resolveDefinitions({definitions:parseWebIDL("[Exposed=Worker] interface WorkerOnly { undefined f(); }; [Exposed=Window] interface Element { undefined query(); };"),includes:[],source:"fixture",context:"Window"})};
  const report=validateReport(buildReport({expected,actual:{source:"koko",interfaces:[]}}));
  assert.equal(report.apis.find(a=>a.name==="WorkerOnly").status,"NOT_APPLICABLE");
  assert.equal(report.apis.find(a=>a.name==="WorkerOnly.f").presence,null);
  assert.equal(generateTasks(report).find(t=>t.interface==="Element").priority,"P0");
  assert.equal(generateTasks(report).some(t=>t.interface==="WorkerOnly"),false);
});
