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

test("report joins declaration owners when legacy typedef shares interface name",()=>{
  const expected={source:"fixture",...resolveDefinitions({
    definitions:parseWebIDL(`[Exposed=Window] interface DOMImplementation {
      [NewObject] XMLDocument createDocument(DOMString? namespace, [LegacyNullToEmptyString] DOMString qualifiedName, optional DocumentType? doctype = null);
    };
    typedef dom::DOMImplementation DOMImplementation;
    interface Child : DOMImplementation {};`),
    includes:[],source:"fixture",context:"Window"
  })};
  const report=validateReport(buildReport({expected,actual:{source:"koko",interfaces:[]}}));
  const operations=report.apis.filter(a=>a.name==="DOMImplementation.createDocument");
  assert.equal(operations.length,1);
  assert.equal(operations[0].id,"DOMImplementation/operation/createDocument/e824148773002ff8180cf4c5");
  assert.equal(operations[0].status,"MISSING");
  assert.equal(expected.definitions.find(d=>d.name==="Child").inheritanceChain[0],"DOMImplementation");
  assert.ok(expected.diagnostics.some(d=>d.kind==="conflicting-declaration-kinds"&&d.name==="DOMImplementation"));
});
test("same-name declarations with members retain separate globally unique IDs",()=>{
  const expected={source:"fixture",...resolveDefinitions({
    definitions:parseWebIDL("interface Same { undefined f(); }; namespace Same { undefined f(); };"),
    includes:[],source:"fixture",context:"Window"
  })};
  assert.equal(new Set(expected.members.map(m=>m.id)).size,2);
  const report=validateReport(buildReport({expected,actual:{source:"koko",interfaces:[]}}));
  assert.equal(report.apis.filter(a=>a.name==="Same.f").length,2);
  assert.equal(new Set(report.apis.map(a=>a.id)).size,report.apis.length);
});
