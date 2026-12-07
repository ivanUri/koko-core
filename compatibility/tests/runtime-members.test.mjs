import test from "node:test";
import assert from "node:assert/strict";
import { buildMemberPlan, memberExpression, collectMembers, compareMembers, collectBehavior } from "../introspection/members.mjs";
import { classifyInventory } from "../report/classify.mjs";

const plan = [
  {id:"body",owner:"Document",name:"body",kind:"attribute",slot:"prototype",supported:true},
  {id:"head",owner:"Document",name:"head",kind:"attribute",slot:"prototype",supported:true},
  {id:"none",owner:"Document",name:"absent",kind:"attribute",slot:"prototype",supported:true},
  {id:"ctor",owner:"Document",name:"constructor",kind:"constructor",slot:"prototype",supported:false},
];
function capture(legacy) {
  class Document {}
  class HTMLDocument extends Document {}
  Object.defineProperty(legacy ? HTMLDocument.prototype : Document.prototype,"body",{
    get(){throw new Error("must not invoke getter");},configurable:true,
  });
  if (!legacy) Object.defineProperty(Document.prototype,"head",{get(){return null;},configurable:true});
  const priorDocument=Object.getOwnPropertyDescriptor(globalThis,"Document");
  const priorInstance=Object.getOwnPropertyDescriptor(globalThis,"document");
  Object.defineProperty(globalThis,"Document",{value:Document,configurable:true});
  Object.defineProperty(globalThis,"document",{value:new HTMLDocument(),configurable:true});
  try { return eval(memberExpression(plan)); }
  finally {
    for(const [name,prior] of [["Document",priorDocument],["document",priorInstance]]){
      if(prior) Object.defineProperty(globalThis,name,prior); else delete globalThis[name];
    }
  }
}
test("runtime members distinguish subclass placement, missing and unsupported without invoking getters",()=>{
  const ref=capture(false), koko=capture(true);
  assert.equal(koko[0].state,"PRESENT");
  assert.equal(koko[0].declared,null);
  assert.equal(koko[0].live.owner,"HTMLDocument");
  const source={apis:plan.map(p=>({id:p.id,status:"MISSING",presence:false}))};
  const report=compareMembers(plan,ref,koko,source,
    [{owner:"Document",name:"body",status:"PASS"}],
    [{owner:"Document",name:"body",status:"PASS"}]);
  assert.deepEqual(report.entries.map(e=>e.verdict),["PRESENT_DESCRIPTOR_DIFFERENCE","MISSING_IN_KOKO","ABSENT_IN_BOTH","UNSUPPORTED_PROBE"]);
  assert.equal(report.chromiumRelativePresencePct,50);
  assert.equal(report.behaviorCasesPassed,1);
  assert.deepEqual(report.sourceMissingRuntimePresent,["body"]);
});
test("runtime member plan respects owner kinds, static declarations and unsupported cases",()=>{
  const inventory={definitions:[
    {id:"D",name:"Document",kind:"interface"},
    {id:"N",name:"CSS",kind:"namespace"},
    {id:"M",name:"Mixin",kind:"interface-mixin"},
  ],members:[
    {id:"1",interfaceId:"D",name:"body",kind:"attribute"},
    {id:"2",interfaceId:"N",name:"escape",kind:"operation"},
    {id:"3",interfaceId:"D",name:"constructor",kind:"constructor"},
    {id:"4",interfaceId:"M",name:"foo",kind:"attribute"},
    {id:"5",interfaceId:"D",name:"x",kind:"attribute",applicable:false},
  ]};
  assert.deepEqual(buildMemberPlan(inventory).map(p=>[p.id,p.slot,p.supported]),[
    ["1","prototype",true],["2","static",true],["3","prototype",false],
  ]);
});
test("runtime unknown and failed reference cases cannot count as missing or verified",()=>{
  const p=[plan[0]];
  const source={apis:[{id:"body",status:"MISSING",presence:false}]};
  const c=capture(false).slice(0,1);
  const result=compareMembers(p,c,[{id:"body",state:"UNKNOWN"}],source,
    [{owner:"Document",name:"body",status:"FAIL"}],
    [{owner:"Document",name:"body",status:"PASS"}]);
  assert.equal(result.entries[0].verdict,"UNKNOWN");
  assert.equal(result.entries[0].behavior.verdict,"INCONCLUSIVE");
  assert.equal(result.chromiumRelativePresencePct,null);
  assert.throws(()=>compareMembers(p,c,[],source),/Incomplete/);
});
test("batch collection rejects incomplete evidence and missing behavior fixture",async()=>{
  await assert.rejects(collectMembers(async()=>[],plan,2),/Incomplete/);
  await assert.rejects(collectBehavior(async()=>false),/fixture not loaded/);
});
test("static subclass placement is evidence only, not source coverage inflation",()=>{
  const expected={source:"webref",definitions:[{id:"D",name:"Document",kind:"interface",context:"Window",category:"DOM"}],
    members:[{id:"body",interfaceId:"D",interface:"Document",name:"body",kind:"attribute",context:"Window",category:"DOM"}]};
  const actual={interfaces:[{name:"Document",members:[]},{name:"HTMLDocument",prototypeChain:["HTMLDocument","Document"],exposure:["Window"],
    members:[{kind:"attribute",name:"body",source:{file:"HTMLDocument.zig"}}]}]};
  const member=classifyInventory({expected,actual}).find(m=>m.id==="body");
  assert.equal(member.status,"MISSING");
  assert.equal(member.presence,false);
  assert.equal(member.evidence.placementCandidate.owner,"HTMLDocument");
  assert.equal(member.evidence.reviewAction,"VERIFY_RUNTIME_PLACEMENT");
});

test("composite behavior cases remain separate from descriptor presence and harness failures",()=>{
  const p=[{id:"iter",owner:"FormData",name:"iterable",kind:"iterable",supported:false}];
  const rows=[{id:"iter",state:"UNSUPPORTED_PROBE"}];
  const source={apis:[{id:"iter",status:"PARTIAL",presence:true}]};
  const pass={owner:"FormData",name:"iterable",kind:"iterable",status:"PASS"};
  const report=compareMembers(p,rows,rows,source,[pass],[pass]);
  assert.equal(report.entries[0].verdict,"UNSUPPORTED_PROBE");
  assert.equal(report.entries[0].behavior.verdict,"CASE_PASS");
  assert.equal(report.entries[0].sourceStatus,"PARTIAL");
  const error=compareMembers(p,rows,rows,source,[pass],[{...pass,status:"HARNESS_ERROR"}]);
  assert.equal(error.entries[0].behavior.verdict,"INCONCLUSIVE");
  assert.equal(error.behaviorCasesFailed,0);
});
