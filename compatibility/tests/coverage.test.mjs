import test from "node:test";
import assert from "node:assert/strict";
import { sourceMetrics, evaluateSourceGate, summarizeRuntimeSurface } from "../coverage-metrics.mjs";
import { surfaceExpression } from "../introspection/surface.mjs";
const metadata={scope:"source-inventory-only",lockMatches:true,inventorySchema:5,context:"Window",idlContentHash:"same",profile:"spa-core",profileHash:"same",upstreamRevision:"same"};
function report(present=true,status=present?"IMPLEMENTED_UNVERIFIED":"MISSING") {
  return {metadata:{...metadata},apis:[{id:"a",name:"A",presence:present,status}],tests:[],
    metrics:{api:{expected:1,comparable:1,presence:Number(present),byStatus:{[status]:1}}}};
}
test("source gate catches unverified source API disappearance and stubs",()=>{
  assert.equal(evaluateSourceGate(report(),report(false)).pass,false);
  assert.equal(evaluateSourceGate(report(),report(true,"STUB")).pass,false);
  assert.equal(evaluateSourceGate(report(),report()).pass,true);
  assert.equal(evaluateSourceGate(report(false),report()).improvements.length,1);
  assert.equal(sourceMetrics(report()).presencePct,100);
});
test("source gate rejects scope drift, missing and duplicate IDs",()=>{
  const current=report();current.metadata.upstreamRevision="different";
  assert.equal(evaluateSourceGate(report(),current).pass,false);
  const dup=report();dup.apis.push(dup.apis[0]);
  assert.throws(()=>evaluateSourceGate(report(),dup),/duplicate/);
  const missing=report();missing.apis=[{id:"b",presence:true,status:"IMPLEMENTED_UNVERIFIED"}];
  assert.equal(evaluateSourceGate(report(),missing).pass,false);
});
test("runtime summary counts only Chromium-relative own globals",()=>{
  const requested=["A","B","C"];
  const ref={globals:[{name:"A",present:true},{name:"B",present:true},{name:"C",present:false}]};
  const actual={globals:[{name:"A",present:true},{name:"B",present:false},{name:"C",present:true}]};
  const m=summarizeRuntimeSurface(ref,actual,requested);
  assert.equal(m.chromiumRelativePresencePct,50);
  assert.deepEqual(m.missingInKoko,["B"]);
  assert.deepEqual(m.kokoOnly,["C"]);
  assert.throws(()=>summarizeRuntimeSurface(ref,{globals:[]},requested),/Incomplete/);
});
test("surface introspection handles primitive and accessor globals without invoking getters",()=>{
  const key="__kokoCoverageGetter";
  Object.defineProperty(globalThis,key,{configurable:true,get(){throw new Error("getter invoked");}});
  try {
    const result=eval(surfaceExpression({globals:[key,"undefined","NaN","Object","__not_a_global__"]}));
    assert.deepEqual(result.globals.map(g=>g.present),[true,true,true,true,false]);
  } finally { delete globalThis[key]; }
});
